// Offscreen Metal shader preview harness for HomeViewOS17 (macOS host tool).
// Compile:
//   clang -fobjc-arc -framework Foundation -framework Metal -framework CoreGraphics -framework ImageIO \
//         -framework UniformTypeIdentifiers Tools/shader_preview.m -o build/shader_preview
// Run:
//   ./build/shader_preview Shaders/HVShaders.metal build/previews
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <CoreGraphics/CoreGraphics.h>
#import <ImageIO/ImageIO.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
#import <simd/simd.h>

typedef struct {
    simd_float2 viewSize; simd_float2 backdropSize; simd_float4 backdropRect;
    float cornerRadius; float circularity; float pad0; float pad1;
    float innerRefractionAmount; float innerRefractionHeight; float outerRefractionAmount; float outerRefractionHeight;
    float aberrationAmount; float aberrationHeight; float aberrationOffset; float blurRadius;
    float edgeBleedBlurRadius; float edgeBleedAmount; float edgeBleedHeight; float edgeBleedOpacity;
    simd_float4 faceCM0; simd_float4 faceCM1; simd_float4 faceCM2; simd_float4 tintColor;
    float faceOpacity; float refractionOpacity; float darkMode; float redNightMode;
    simd_float2 keyLightDir; float highlightHeight; float highlightSpread; float highlightAmount;
    float highlightIntensity; float pressAmount; float shadowOpacity;
    simd_float2 shadowOffset; float shadowRadius; float ringShadowWidth; float ringShadowOpacity;
    float time; simd_float2 touchUV;
} GlassU;

typedef struct { simd_float2 viewSize; float time; float embossStrength; float sheenPhase; float redNightMode; simd_float2 lightDir; simd_float4 tintColor; } TimeU;
typedef struct { simd_float2 viewSize; float time; float intensity; float audioLevel; float cornerRadius; float mode; float redNightMode; } SiriU;
typedef struct { simd_float2 viewSize; float time; int32_t condition; float redNightMode; float pad0; float pad1; float pad2; } WeatherU;
typedef struct { simd_float2 viewSize; float time; int32_t style; float redNightMode; float pad0; float pad1; float pad2; } WallU;
typedef struct { simd_float2 viewSize; float time; int32_t scene; float intensity; float redNightMode; float pad0; float pad1; } SoundU;
typedef struct { simd_float2 viewSize; float time; float progress; float mode; float pad0; float pad1; float pad2; } ShockU;
typedef struct { simd_float4 ramp[5]; float time; float darkMode; float redNightMode; float pad; } FlowU;
typedef struct { simd_float2 viewSize; float time; float hourAngle; float minuteAngle; float secondAngle; float redNightMode; float pad; simd_float4 bgColor; simd_float4 handColor; simd_float4 accentColor; simd_float2 lightDir; } FadeU;

static id<MTLDevice> dev; static id<MTLCommandQueue> queue; static id<MTLLibrary> lib;

static id<MTLTexture> makeTex(NSUInteger w, NSUInteger h, MTLPixelFormat fmt, BOOL mip) {
    MTLTextureDescriptor *d = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:fmt width:w height:h mipmapped:mip];
    d.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    d.storageMode = MTLStorageModeShared;
    return [dev newTextureWithDescriptor:d];
}

static id<MTLRenderPipelineState> pso(NSString *frag, MTLPixelFormat fmt, BOOL blend) {
    MTLRenderPipelineDescriptor *d = [MTLRenderPipelineDescriptor new];
    d.vertexFunction = [lib newFunctionWithName:@"hv_fullscreen_vertex"];
    d.fragmentFunction = [lib newFunctionWithName:frag];
    d.colorAttachments[0].pixelFormat = fmt;
    if (blend) {
        d.colorAttachments[0].blendingEnabled = YES;
        d.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorSourceAlpha;
        d.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        d.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorOne;
        d.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
    }
    NSError *e = nil;
    id<MTLRenderPipelineState> p = [dev newRenderPipelineStateWithDescriptor:d error:&e];
    if (!p) fprintf(stderr, "PSO %s: %s\n", frag.UTF8String, e.localizedDescription.UTF8String);
    return p;
}

static void renderPass(id<MTLTexture> dst, NSString *frag, const void *bytes, NSUInteger len, NSArray *textures, BOOL blend, BOOL generateMips) {
    id<MTLRenderPipelineState> p = pso(frag, dst.pixelFormat, blend);
    if (!p) return;
    MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
    rp.colorAttachments[0].texture = dst;
    rp.colorAttachments[0].loadAction = MTLLoadActionClear;
    rp.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    rp.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLCommandBuffer> cb = [queue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cb renderCommandEncoderWithDescriptor:rp];
    [enc setRenderPipelineState:p];
    for (NSUInteger i = 0; i < textures.count; i++) if (textures[i] != [NSNull null]) [enc setFragmentTexture:textures[i] atIndex:i];
    if (bytes) [enc setFragmentBytes:bytes length:len atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    if (generateMips) {
        id<MTLBlitCommandEncoder> b = [cb blitCommandEncoder];
        [b generateMipmapsForTexture:dst];
        [b endEncoding];
    }
    [cb commit];
    [cb waitUntilCompleted];
}

static void saveTexture(id<MTLTexture> tex, NSString *name) {
    NSUInteger w = tex.width, h = tex.height, bpr = w * 4;
    NSMutableData *data = [NSMutableData dataWithLength:bpr * h];
    [tex getBytes:data.mutableBytes bytesPerRow:bpr fromRegion:MTLRegionMake2D(0, 0, w, h) mipmapLevel:0];
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGDataProviderRef prov = CGDataProviderCreateWithCFData((__bridge CFDataRef)data);
    CGImageRef img = CGImageCreate(w, h, 8, 32, bpr, cs, kCGBitmapByteOrder32Little | kCGImageAlphaPremultipliedFirst, prov, NULL, false, kCGRenderingIntentDefault);
    NSURL *url = [NSURL fileURLWithPath:name];
    CGImageDestinationRef dst = CGImageDestinationCreateWithURL((__bridge CFURLRef)url, (__bridge CFStringRef)@"public.png", 1, NULL);
    CGImageDestinationAddImage(dst, img, NULL);
    CGImageDestinationFinalize(dst);
    CFRelease(dst); CGImageRelease(img); CGDataProviderRelease(prov); CGColorSpaceRelease(cs);
}

static id<MTLTexture> textureFromBytes(const void *bytes, NSUInteger w, NSUInteger h, MTLPixelFormat fmt) {
    id<MTLTexture> t = makeTex(w, h, fmt, NO);
    [t replaceRegion:MTLRegionMake2D(0, 0, w, h) mipmapLevel:0 withBytes:bytes bytesPerRow:w * 4];
    return t;
}

static GlassU defaultGlass(CGSize size, CGFloat cr, float presetDark, float blur, float faceOpacity) {
    GlassU u = {0};
    u.viewSize = simd_make_float2(size.width, size.height); u.backdropSize = simd_make_float2(600, 600);
    u.backdropRect = simd_make_float4(0.06f, 0.06f, 0.88f, 0.88f);
    u.cornerRadius = cr; u.circularity = 0; u.pad0 = 1.45f; u.pad1 = 0.02f;
    u.innerRefractionAmount = 24; u.innerRefractionHeight = 28; u.outerRefractionAmount = 6; u.outerRefractionHeight = 10;
    u.aberrationAmount = 6.5f; u.aberrationHeight = 18; u.aberrationOffset = 0.5f; u.blurRadius = blur;
    u.edgeBleedBlurRadius = 24; u.edgeBleedAmount = 14; u.edgeBleedHeight = 20; u.edgeBleedOpacity = 0.42f;
    u.faceCM0 = simd_make_float4(0.921f, -0.265f, -0.027f, 0.235f);
    u.faceCM1 = simd_make_float4(-0.079f, 0.735f, -0.027f, 0.235f);
    u.faceCM2 = simd_make_float4(-0.079f, -0.265f, 0.973f, 0.235f);
    u.tintColor = simd_make_float4(1, 1, 1, 0.11f);
    u.faceOpacity = faceOpacity; u.refractionOpacity = 1; u.darkMode = presetDark;
    u.keyLightDir = simd_make_float2(-0.62f, -0.78f); u.highlightHeight = 6.5f; u.highlightSpread = 0.14f; u.highlightAmount = 2.6f;
    u.highlightIntensity = 0.85f; u.shadowOpacity = 0.26f; u.shadowOffset = simd_make_float2(0, 5);
    u.shadowRadius = 14; u.ringShadowWidth = 4; u.ringShadowOpacity = 0.12f; u.time = 1.7f; u.touchUV = simd_make_float2(0.5f, 0.5f);
    return u;
}

int main(int argc, char **argv) { @autoreleasepool {
    if (argc < 3) { fprintf(stderr, "usage: shader_preview shaders.metal outdir\n"); return 2; }
    dev = MTLCreateSystemDefaultDevice(); queue = [dev newCommandQueue];
    NSString *src = [NSString stringWithContentsOfFile:@(argv[1]) encoding:NSUTF8StringEncoding error:nil];
    MTLCompileOptions *opts = [MTLCompileOptions new]; opts.fastMathEnabled = YES;
    NSError *err = nil; lib = [dev newLibraryWithSource:src options:opts error:&err];
    if (!lib) { fprintf(stderr, "compile: %s\n", err.localizedDescription.UTF8String); return 1; }
    NSString *out = @(argv[2]); [[NSFileManager defaultManager] createDirectoryAtPath:out withIntermediateDirectories:YES attributes:nil error:nil];
    printf("Device: %s — %lu functions\n", dev.name.UTF8String, (unsigned long)lib.functionNames.count);

    // 1. Wallpaper + mipmapped backdrop
    id<MTLTexture> wall = makeTex(600, 600, MTLPixelFormatBGRA8Unorm, YES);
    WallU wu = {0}; wu.viewSize = simd_make_float2(600, 600); wu.time = 1.5f; wu.style = 0;
    renderPass(wall, @"hv_wallpaper_sculpt_fragment", &wu, sizeof(wu), @[], NO, YES);
    saveTexture(wall, [out stringByAppendingPathComponent:@"wallpaper_warm_sand.png"]);

    // 2. Liquid Glass over the wallpaper
    id<MTLTexture> glassTex = makeTex(600, 600, MTLPixelFormatBGRA8Unorm, NO);
    GlassU gu = defaultGlass(CGSizeMake(600, 600), 96, 0, 9, 0.22f);
    renderPass(glassTex, @"hv_glass_background_sdf_all", &gu, sizeof(gu), @[wall], NO, NO);
    saveTexture(glassTex, [out stringByAppendingPathComponent:@"glass_liquid_home_tile.png"]);

    // 2b. Pressed glass lens
    GlassU gu2 = gu; gu2.touchUV = simd_make_float2(0.42f, 0.55f); gu2.pressAmount = 1.0f;
    renderPass(glassTex, @"hv_glass_background_sdf_all", &gu2, sizeof(gu2), @[wall], NO, NO);
    saveTexture(glassTex, [out stringByAppendingPathComponent:@"glass_pressed_lens.png"]);

    // 3. Weather atmosphere conditions
    for (int c = 0; c < 5; c++) {
        id<MTLTexture> t = makeTex(480, 480, MTLPixelFormatBGRA8Unorm, NO);
        WeatherU u = {0}; u.viewSize = simd_make_float2(480, 480); u.time = 2.2f; u.condition = c;
        renderPass(t, @"hv_weather_atmosphere_fragment", &u, sizeof(u), @[], NO, NO);
        saveTexture(t, [out stringByAppendingPathComponent:[NSString stringWithFormat:@"weather_%d.png", c]]);
    }

    // 4. Siri orb
    id<MTLTexture> siri = makeTex(512, 512, MTLPixelFormatBGRA8Unorm, NO);
    SiriU su = {0}; su.viewSize = simd_make_float2(512, 512); su.time = 2.4f; su.intensity = 1.0f; su.cornerRadius = 96; su.mode = 1;
    renderPass(siri, @"hv_siri_effect_fragment", &su, sizeof(su), @[], YES, NO);
    saveTexture(siri, [out stringByAppendingPathComponent:@"siri_orb.png"]);
    SiriU su0 = su; su0.mode = 0;
    renderPass(siri, @"hv_siri_effect_fragment", &su0, sizeof(su0), @[], YES, NO);
    saveTexture(siri, [out stringByAppendingPathComponent:@"siri_edge.png"]);

    // 5. Soundscapes (8 scenes tiled 4x2)
    id<MTLTexture> scAll = makeTex(4 * 300, 2 * 300, MTLPixelFormatBGRA8Unorm, NO);
    for (int sc = 0; sc < 8; sc++) {
        id<MTLTexture> t = makeTex(300, 300, MTLPixelFormatBGRA8Unorm, NO);
        SoundU u = {0}; u.viewSize = simd_make_float2(300, 300); u.time = 3.0f; u.scene = sc; u.intensity = 1.0f;
        renderPass(t, @"hv_soundscapes_vfx_fragment", &u, sizeof(u), @[], NO, NO);
        saveTexture(t, [out stringByAppendingPathComponent:[NSString stringWithFormat:@"soundscape_%d.png", sc]]);
    }
    // 6. Shockwave + Cerberus
    id<MTLTexture> sh = makeTex(480, 480, MTLPixelFormatBGRA8Unorm, NO);
    ShockU shu = {0}; shu.viewSize = simd_make_float2(480, 480); shu.time = 1.3f; shu.progress = 0.55f; shu.mode = 0;
    renderPass(sh, @"hv_shockwave_cerberus_fragment", &shu, sizeof(shu), @[], YES, NO);
    saveTexture(sh, [out stringByAppendingPathComponent:@"shockwave.png"]);
    ShockU shu2 = shu; shu2.mode = 1;
    renderPass(sh, @"hv_shockwave_cerberus_fragment", &shu2, sizeof(shu2), @[], YES, NO);
    saveTexture(sh, [out stringByAppendingPathComponent:@"cerberus_shimmer.png"]);

    // 7. Fade heightfield dial (procedural height map via CoreGraphics)
    uint8_t *hm = calloc(512 * 512 * 4, 1);
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(hm, 512, 512, 8, 512 * 4, cs, kCGBitmapByteOrder32Little | kCGImageAlphaPremultipliedFirst);
    CGContextSetRGBFillColor(ctx, 0.42, 0.42, 0.42, 1); CGContextFillRect(ctx, CGRectMake(0, 0, 512, 512));
    CGContextSetRGBFillColor(ctx, 0.95, 0.95, 0.95, 1);
    CGContextSelectFont(ctx, "Helvetica-Bold", 128, kCGEncodingMacRoman);
    CGContextSetTextDrawingMode(ctx, kCGTextFill);
    const char *nums[] = {"12", "3", "6", "9"};
    CGPoint pos[] = {{208, 410}, {390, 250}, {220, 58}, {36, 250}};
    for (int i = 0; i < 4; i++) { CGContextSaveGState(ctx); CGContextSetTextMatrix(ctx, CGAffineTransformIdentity); CGContextShowTextAtPoint(ctx, pos[i].x, pos[i].y, nums[i], strlen(nums[i])); CGContextRestoreGState(ctx); }
    CGContextRelease(ctx); CGColorSpaceRelease(cs);
    id<MTLTexture> height = textureFromBytes(hm, 512, 512, MTLPixelFormatBGRA8Unorm); free(hm);
    id<MTLTexture> fade = makeTex(512, 512, MTLPixelFormatBGRA8Unorm, NO);
    FadeU fu = {0}; fu.viewSize = simd_make_float2(512, 512); fu.time = 1.0f; fu.hourAngle = 0.8f; fu.minuteAngle = 2.1f; fu.secondAngle = 4.2f;
    fu.bgColor = simd_make_float4(0.84f, 0.72f, 0.74f, 1); fu.handColor = simd_make_float4(0.45f, 0.25f, 0.28f, 1); fu.accentColor = simd_make_float4(0.88f, 0.36f, 0.56f, 1);
    fu.lightDir = simd_make_float2(-0.5f, -0.8f);
    renderPass(fade, @"hv_fade_heightfield_fragment", &fu, sizeof(fu), @[height], NO, NO);
    saveTexture(fade, [out stringByAppendingPathComponent:@"fade_dial.png"]);

    // 8. MaterialTimeKit glass numerals (glyph mask via CoreGraphics)
    uint8_t *gm = calloc(512 * 512 * 4, 1);
    ctx = CGBitmapContextCreate(gm, 512, 512, 8, 512 * 4, CGColorSpaceCreateDeviceRGB(), kCGImageAlphaPremultipliedFirst | kCGBitmapByteOrder32Little);
    CGContextClearRect(ctx, CGRectMake(0, 0, 512, 512));
    CGContextSetRGBFillColor(ctx, 1, 1, 1, 1);
    CGContextSelectFont(ctx, "HelveticaNeue-UltraLight", 180, kCGEncodingMacRoman);
    CGContextSetTextDrawingMode(ctx, kCGTextFill);
    CGContextSetTextMatrix(ctx, CGAffineTransformIdentity);
    CGContextShowTextAtPoint(ctx, 78, 190, "10:09", 5);
    CGContextRelease(ctx);
    id<MTLTexture> mask = textureFromBytes(gm, 512, 512, MTLPixelFormatBGRA8Unorm); free(gm);
    id<MTLTexture> mt = makeTex(512, 512, MTLPixelFormatBGRA8Unorm, NO);
    TimeU tu = {0}; tu.viewSize = simd_make_float2(512, 512); tu.time = 1.2f; tu.embossStrength = 0.85f; tu.sheenPhase = 0.3f;
    tu.lightDir = simd_make_float2(-0.5f, -0.8f); tu.tintColor = simd_make_float4(1, 1, 1, 0.92f);
    renderPass(mt, @"hv_material_time_glass", &tu, sizeof(tu), @[mask, wall], NO, NO);
    saveTexture(mt, [out stringByAppendingPathComponent:@"material_time_glass.png"]);

    // 9. Flow ramp render over synthetic dye/velocity fields
    NSUInteger fs = 384;
    uint8_t *dye = calloc(fs * fs * 4, 1), *vel = calloc(fs * fs * 4, 1);
    for (NSUInteger y = 0; y < fs; y++) for (NSUInteger x = 0; x < fs; x++) {
        float u = (float)x / fs, v = (float)y / fs;
        float d = 0.5f + 0.5f * sinf(u * 7.0f + sinf(v * 5.0f) * 1.7f) * cosf(v * 6.0f - u * 2.0f);
        uint8_t *p = dye + (y * fs + x) * 4; p[0] = (uint8_t)(d * 255); p[1] = (uint8_t)(d * 180); p[2] = (uint8_t)(d * 255); p[3] = 255;
        float vx = 0.5f + 0.5f * sinf(v * 8.0f + u * 3.0f), vy = 0.5f + 0.5f * cosf(u * 9.0f - v * 2.0f);
        uint8_t *q = vel + (y * fs + x) * 4; q[0] = (uint8_t)(vx * 255); q[1] = (uint8_t)(vy * 255); q[2] = 0; q[3] = 128;
    }
    id<MTLTexture> dyeTex = textureFromBytes(dye, fs, fs, MTLPixelFormatBGRA8Unorm);
    id<MTLTexture> velTex = textureFromBytes(vel, fs, fs, MTLPixelFormatBGRA8Unorm);
    free(dye); free(vel);
    id<MTLTexture> flow = makeTex(fs, fs, MTLPixelFormatBGRA8Unorm, NO);
    FlowU fl = {0};
    fl.ramp[0] = simd_make_float4(0.780f, 0.761f, 0.894f, 1); fl.ramp[1] = simd_make_float4(0.902f, 0.502f, 0.773f, 1);
    fl.ramp[2] = simd_make_float4(0.984f, 0.380f, 0.702f, 1); fl.ramp[3] = simd_make_float4(0.290f, 0.635f, 0.898f, 1);
    fl.ramp[4] = simd_make_float4(0.286f, 0.376f, 0.894f, 1); fl.time = 2.0f;
    renderPass(flow, @"hv_flow_ramp_render", &fl, sizeof(fl), @[dyeTex, velTex], NO, NO);
    saveTexture(flow, [out stringByAppendingPathComponent:@"flow_ramp.png"]);

    printf("Wrote previews to %s\n", out.UTF8String);
} return 0; }
