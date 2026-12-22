#import "HVMetalEngine.h"
#import "HVMaterialLibrary.h"
#import <CoreMotion/CoreMotion.h>

@interface HVMetalEngine ()
@property (nonatomic, strong, nullable) id<MTLDevice> device;
@property (nonatomic, strong, nullable) id<MTLCommandQueue> commandQueue;
@property (nonatomic, strong, nullable) id<MTLLibrary> shaderLibrary;
@property (nonatomic, strong) NSMutableDictionary<NSString *, id<MTLRenderPipelineState>> *pipelineCache;
@property (nonatomic, strong, nullable) id<MTLTexture> sharedBackdropTexture;
@property (nonatomic, strong, nullable) CMMotionManager *motionManager;
@property (nonatomic, assign) CFTimeInterval startTimestamp;
@property (nonatomic, assign) float elapsedTime;
@property (nonatomic, assign) BOOL uploadedBackdropActive;
@end

@implementation HVMetalEngine

+ (instancetype)shared {
    static HVMetalEngine *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[HVMetalEngine alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _pipelineCache = [NSMutableDictionary dictionary];
        _globalLightDirection = simd_make_float2(-0.62f, -0.78f);
        _wallpaperStyle = 0;
        _refractionScale = 1.0f;
        _aberrationScale = 1.0f;
        _startTimestamp = CACurrentMediaTime();

        _device = MTLCreateSystemDefaultDevice();
        if (_device) {
            _commandQueue = [_device newCommandQueue];
            [self loadShaderLibrary];
            [self allocateSharedBackdropTexture];
            [self updateSharedWallpaperBackdropWithTime:0.0f];
        }
        [self startMotionLightTracking];
    }
    return self;
}

- (BOOL)isReady {
    return (self.device != nil && self.commandQueue != nil && self.shaderLibrary != nil);
}

- (void)loadShaderLibrary {
    NSError *err = nil;
    // 1. Try precompiled default metallib first (when built with Xcode)
    id<MTLLibrary> lib = [self.device newDefaultLibrary];
    if (lib && [lib newFunctionWithName:@"hv_glass_background_sdf_all"]) {
        self.shaderLibrary = lib;
        return;
    }
    // 2. Load HVShaders.metal from app bundle and compile on-device (works on iOS 17 with zero Xcode)
    NSString *metalPath = [[NSBundle mainBundle] pathForResource:@"HVShaders" ofType:@"metal"];
    if (metalPath) {
        NSString *src = [NSString stringWithContentsOfFile:metalPath encoding:NSUTF8StringEncoding error:&err];
        if (src) {
            MTLCompileOptions *opts = [MTLCompileOptions new];
            opts.fastMathEnabled = YES;
            self.shaderLibrary = [self.device newLibraryWithSource:src options:opts error:&err];
            if (!self.shaderLibrary) {
                NSLog(@"[HVMetalEngine] Metal compile error: %@", err);
            }
        }
    }
}

- (void)allocateSharedBackdropTexture {
    if (!self.device) return;
    MTLTextureDescriptor *desc = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
                                                                                    width:512
                                                                                   height:512
                                                                                mipmapped:YES];
    desc.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    desc.storageMode = MTLStorageModePrivate;
    self.sharedBackdropTexture = [self.device newTextureWithDescriptor:desc];
}

- (void)startMotionLightTracking {
    self.motionManager = [[CMMotionManager alloc] init];
    if (self.motionManager.isDeviceMotionAvailable) {
        self.motionManager.deviceMotionUpdateInterval = 1.0 / 30.0;
        __weak typeof(self) weakSelf = self;
        [self.motionManager startDeviceMotionUpdatesToQueue:[NSOperationQueue mainQueue]
                                                withHandler:^(CMDeviceMotion * _Nullable motion, NSError * _Nullable error) {
            if (!motion || error) return;
            float gx = (float)motion.gravity.x;
            float gy = (float)motion.gravity.y;
            simd_float2 dir = simd_make_float2(-0.55f + gx * 0.45f, -0.75f - gy * 0.35f);
            float len = simd_length(dir);
            if (len > 0.01f) {
                weakSelf.globalLightDirection = dir / len;
            }
        }];
    }
}

- (nullable id<MTLRenderPipelineState>)pipelineForFragment:(NSString *)fragmentName
                                               pixelFormat:(MTLPixelFormat)pixelFormat
                                                  blending:(BOOL)blending {
    if (!self.isReady) return nil;
    NSString *key = [NSString stringWithFormat:@"%@_%lu_%d", fragmentName, (unsigned long)pixelFormat, blending];
    id<MTLRenderPipelineState> cached = self.pipelineCache[key];
    if (cached) return cached;

    id<MTLFunction> vertFn = [self.shaderLibrary newFunctionWithName:@"hv_fullscreen_vertex"];
    id<MTLFunction> fragFn = [self.shaderLibrary newFunctionWithName:fragmentName];
    if (!vertFn || !fragFn) {
        NSLog(@"[HVMetalEngine] Missing Metal function: %@", fragmentName);
        return nil;
    }

    MTLRenderPipelineDescriptor *desc = [[MTLRenderPipelineDescriptor alloc] init];
    desc.vertexFunction = vertFn;
    desc.fragmentFunction = fragFn;
    desc.colorAttachments[0].pixelFormat = pixelFormat;
    if (blending) {
        desc.colorAttachments[0].blendingEnabled = YES;
        desc.colorAttachments[0].rgbBlendOperation = MTLBlendOperationAdd;
        desc.colorAttachments[0].alphaBlendOperation = MTLBlendOperationAdd;
        desc.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorSourceAlpha;
        desc.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        desc.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorOne;
        desc.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
    }

    NSError *err = nil;
    id<MTLRenderPipelineState> pso = [self.device newRenderPipelineStateWithDescriptor:desc error:&err];
    if (!pso) {
        NSLog(@"[HVMetalEngine] Pipeline error for %@: %@", fragmentName, err);
        return nil;
    }
    self.pipelineCache[key] = pso;
    return pso;
}

- (void)useProceduralBackdrop {
    self.uploadedBackdropActive = NO;
}

- (void)updateSharedWallpaperBackdropWithTime:(float)time {
    self.elapsedTime = time;
    if (self.uploadedBackdropActive) return;
    if (!self.isReady || !self.sharedBackdropTexture) return;

    id<MTLRenderPipelineState> pso = [self pipelineForFragment:@"hv_wallpaper_sculpt_fragment"
                                                   pixelFormat:MTLPixelFormatBGRA8Unorm
                                                      blending:NO];
    if (!pso) return;

    id<MTLCommandBuffer> cmd = [self.commandQueue commandBuffer];
    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = self.sharedBackdropTexture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;

    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    HVWallpaperUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)self.sharedBackdropTexture.width, (float)self.sharedBackdropTexture.height);
    u.time = time;
    u.style = (int32_t)self.wallpaperStyle;
    u.redNightMode = self.redNightModeEnabled ? 1.0f : 0.0f;
    [enc setFragmentBytes:&u length:sizeof(u) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];

    id<MTLBlitCommandEncoder> blit = [cmd blitCommandEncoder];
    [blit generateMipmapsForTexture:self.sharedBackdropTexture];
    [blit endEncoding];
    [cmd commit];
}

- (void)uploadBackdropImage:(UIImage *)image {
    if (!self.isReady || !image) return;
    id<MTLTexture> tex = [self textureFromImage:image mipmapped:YES];
    if (tex) {
        self.sharedBackdropTexture = tex;
        self.uploadedBackdropActive = YES;
    }
}

- (nullable id<MTLTexture>)textureFromImage:(UIImage *)image mipmapped:(BOOL)mipmapped {
    if (!self.device || !image.CGImage) return nil;
    CGImageRef cg = image.CGImage;
    NSUInteger w = MIN((NSUInteger)CGImageGetWidth(cg), 1024);
    NSUInteger h = MIN((NSUInteger)CGImageGetHeight(cg), 1024);
    if (w == 0 || h == 0) return nil;

    size_t bpr = w * 4;
    void *bytes = calloc(h, bpr);
    if (!bytes) return nil;

    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(bytes, w, h, 8, bpr, cs,
                                             kCGBitmapByteOrder32Little | kCGImageAlphaPremultipliedFirst);
    CGColorSpaceRelease(cs);
    if (!ctx) { free(bytes); return nil; }
    CGContextDrawImage(ctx, CGRectMake(0, 0, w, h), cg);
    CGContextRelease(ctx);

    MTLTextureDescriptor *desc = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
                                                                                    width:w
                                                                                   height:h
                                                                                mipmapped:mipmapped];
    desc.usage = MTLTextureUsageShaderRead | MTLTextureUsageRenderTarget;
    id<MTLTexture> tex = [self.device newTextureWithDescriptor:desc];
    [tex replaceRegion:MTLRegionMake2D(0, 0, w, h) mipmapLevel:0 withBytes:bytes bytesPerRow:bpr];
    free(bytes);

    if (mipmapped && self.commandQueue) {
        id<MTLCommandBuffer> cmd = [self.commandQueue commandBuffer];
        id<MTLBlitCommandEncoder> blit = [cmd blitCommandEncoder];
        [blit generateMipmapsForTexture:tex];
        [blit endEncoding];
        [cmd commit];
    }
    return tex;
}

- (HVGlassUniformsCPU)defaultUniformsForPreset:(HVGlassPreset)preset
                                      viewSize:(CGSize)viewSize
                                  cornerRadius:(CGFloat)cornerRadius
                                     tintColor:(nullable UIColor *)tintColor {
    HVGlassUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)MAX(viewSize.width, 1.0), (float)MAX(viewSize.height, 1.0));
    u.backdropSize = simd_make_float2((float)HVNativeStageSize, (float)HVNativeStageSize);
    u.backdropRect = simd_make_float4(0.0f, 0.0f, 1.0f, 1.0f);
    u.cornerRadius = (float)cornerRadius;
    u.circularity = 0.0f;
    u.pad0 = 1.0f;   // CoreMaterial saturation (shader: u.saturation)
    u.pad1 = 0.0f;   // CoreMaterial brightness (shader: u.brightness)

    // Exact CoreMaterial.framework/platformContentGlass.materialrecipe 3x4 color matrix
    u.faceCM0 = simd_make_float4( 0.921f, -0.265f, -0.027f, 0.235f);
    u.faceCM1 = simd_make_float4(-0.079f,  0.735f, -0.027f, 0.235f);
    u.faceCM2 = simd_make_float4(-0.079f, -0.265f,  0.973f, 0.235f);

    float rs = self.refractionScale;
    float as = self.aberrationScale;

    u.innerRefractionAmount = 16.0f * rs;
    u.innerRefractionHeight = 22.0f;
    u.outerRefractionAmount = 5.0f * rs;
    u.outerRefractionHeight = 10.0f;

    u.aberrationAmount = 5.5f * as;
    u.aberrationHeight = 18.0f;
    u.aberrationOffset = 0.5f;
    u.blurRadius = 14.0f;

    u.edgeBleedBlurRadius = 24.0f;
    u.edgeBleedAmount = 14.0f;
    u.edgeBleedHeight = 20.0f;
    u.edgeBleedOpacity = 0.34f;

    u.faceOpacity = 0.28f;
    u.refractionOpacity = 1.0f;
    u.darkMode = 0.0f;
    u.redNightMode = self.redNightModeEnabled ? 1.0f : 0.0f;

    u.keyLightDir = self.globalLightDirection;
    u.highlightHeight = 5.5f;
    u.highlightSpread = 0.14f;
    u.highlightAmount = 2.6f;
    u.highlightIntensity = 0.72f;
    u.pressAmount = 0.0f;
    u.shadowOpacity = 0.22f;
    u.shadowOffset = simd_make_float2(0.0f, 5.0f);
    u.shadowRadius = 12.0f;
    u.ringShadowWidth = 4.0f;
    u.ringShadowOpacity = 0.12f;
    u.time = self.elapsedTime;
    u.touchUV = simd_make_float2(0.5f, 0.5f);

    // Preset overrides matching firmware material recipes
    switch (preset) {
        case HVGlassPresetClear:
            u.blurRadius = 5.0f;
            u.faceOpacity = 0.14f;
            u.innerRefractionAmount = 22.0f * rs;
            u.aberrationAmount = 7.0f * as;
            u.highlightIntensity = 0.88f;
            u.tintColor = simd_make_float4(1.0f, 1.0f, 1.0f, 0.07f);
            break;
        case HVGlassPresetRegular:
            u.blurRadius = 18.0f;
            u.faceOpacity = 0.34f;
            u.tintColor = simd_make_float4(1.0f, 1.0f, 1.0f, 0.16f);
            break;
        case HVGlassPresetDark:
            u.blurRadius = 24.0f;
            u.faceOpacity = 0.22f;
            u.darkMode = 1.0f;
            u.highlightIntensity = 0.58f;
            u.tintColor = simd_make_float4(0.06f, 0.07f, 0.10f, 0.52f);
            break;
        case HVGlassPresetTinted:
            u.blurRadius = 20.0f;
            u.faceOpacity = 0.26f;
            u.tintColor = simd_make_float4(0.18f, 0.45f, 0.96f, 0.32f);
            break;
        case HVGlassPresetHomeTile:
            // Matches Apple HomeView Home Modular dashboard Liquid Glass lenses
            u.blurRadius = 4.0f;
            u.innerRefractionAmount = 30.0f * rs;
            u.innerRefractionHeight = 34.0f;
            u.aberrationAmount = 8.0f * as;
            u.edgeBleedOpacity = 0.38f;
            u.faceOpacity = 0.16f;
            u.highlightHeight = 6.5f;
            u.highlightIntensity = 0.82f;
            u.shadowOpacity = 0.26f;
            u.shadowRadius = 14.0f;
            u.tintColor = simd_make_float4(1.0f, 1.0f, 1.0f, 0.075f);
            break;
        case HVGlassPresetControlCenterTile:
            // Matches CupBoard SolariumViewModifiers
            u.blurRadius = 22.0f;
            u.innerRefractionAmount = 18.0f * rs;
            u.aberrationAmount = 5.0f * as;
            u.darkMode = 1.0f;
            u.faceOpacity = 0.24f;
            u.highlightIntensity = 0.68f;
            u.tintColor = simd_make_float4(0.14f, 0.16f, 0.22f, 0.44f);
            break;
        case HVGlassPresetLiveActivityPill:
            u.circularity = 0.95f;
            u.blurRadius = 20.0f;
            u.darkMode = 1.0f;
            u.innerRefractionAmount = 14.0f * rs;
            u.aberrationAmount = 6.0f * as;
            u.highlightIntensity = 0.78f;
            u.tintColor = simd_make_float4(0.05f, 0.06f, 0.09f, 0.66f);
            break;
        case HVGlassPresetHomeAffordance:
            u.circularity = 1.0f;
            u.blurRadius = 4.0f;
            u.innerRefractionAmount = 10.0f * rs;
            u.highlightIntensity = 0.92f;
            u.shadowOpacity = 0.10f;
            u.tintColor = simd_make_float4(1.0f, 1.0f, 1.0f, 0.48f);
            break;
    }

    // ------------------------------------------------------------------
    // Firmware CoreMaterial recipe bank (RE/data/materials.json, 119 files).
    // Pull exact matrix / saturation / brightness / tint metadata per preset.
    // Blur radii are mapped through the mip-pyramid LOD range used by the
    // reimplementation (the firmware uses a dedicated variable Gaussian pass).
    // ------------------------------------------------------------------
    HVMaterialRecipeSpec spec = [[HVMaterialLibrary shared] specForGlassPreset:preset];
    if (spec.valid) {
        if (spec.hasColorMatrix) {
            u.faceCM0 = spec.cm0;
            u.faceCM1 = spec.cm1;
            u.faceCM2 = spec.cm2;
            // The control-center matrix is an aggressive darkening matrix; keep
            // the glass body readable by lowering how strongly it is mixed.
            if (preset == HVGlassPresetControlCenterTile) u.faceOpacity = 0.30f;
            if (preset == HVGlassPresetClear) u.faceOpacity = 0.16f;
        }
        if (spec.saturation > 0.01f) u.pad0 = MIN(MAX(spec.saturation, 0.6f), 2.6f);
        u.pad1 = MAX(MIN(spec.brightness, 0.25f), -0.25f);
        float recipeBlur = spec.blurRadius;
        switch (preset) {
            case HVGlassPresetClear:            u.blurRadius = 5.0f; break;
            case HVGlassPresetRegular:          u.blurRadius = MIN(MAX(recipeBlur, 8.0f), 24.0f); break;
            case HVGlassPresetDark:             u.blurRadius = MIN(MAX(recipeBlur, 10.0f), 24.0f); break;
            case HVGlassPresetTinted:           u.blurRadius = MIN(MAX(recipeBlur, 8.0f), 22.0f); break;
            case HVGlassPresetHomeTile:         u.blurRadius = 4.0f; break;     // platters: crisp sculpture glass
            case HVGlassPresetControlCenterTile:u.blurRadius = 16.0f; break;    // controlCenter: blurRadius 6 -> mild LOD
            case HVGlassPresetLiveActivityPill: u.blurRadius = 10.0f; break;    // nowPlayingPlatter: blurRadius 4
            case HVGlassPresetHomeAffordance:   u.blurRadius = 4.0f; break;     // homeScreenLegibility
        }
        if (spec.tintAlpha > 0.001f) {
            u.tintColor = simd_make_float4(spec.tintColor.x, spec.tintColor.y, spec.tintColor.z, spec.tintAlpha);
        }
    }

    if (tintColor) {
        CGFloat r = 0, g = 0, b = 0, a = 0;
        if ([tintColor getRed:&r green:&g blue:&b alpha:&a]) {
            u.tintColor = simd_make_float4((float)r, (float)g, (float)b, (float)a);
        }
    }
    return u;
}


- (HVQCGlassParamsCPU)qcParamsForPreset:(HVGlassPreset)preset
                               viewSize:(CGSize)viewSize
                              glassSize:(CGSize)glassSize
                           cornerRadius:(CGFloat)cornerRadius
                              tintColor:(nullable UIColor *)tintColor
                           backdropRect:(simd_float4)backdropRect
                           circularity:(float)circularity {
    HVGlassUniformsCPU u = [self defaultUniformsForPreset:preset viewSize:viewSize cornerRadius:cornerRadius tintColor:tintColor];
    HVQCGlassParamsCPU q;
    memset(&q, 0, sizeof(q));
    float vw = (float)MAX(viewSize.width, 1.0), vh = (float)MAX(viewSize.height, 1.0);
    float gw = (float)MAX(glassSize.width, 1.0), gh = (float)MAX(glassSize.height, 1.0);
    float crPx = (float)MAX(cornerRadius, 0.0);
    crPx = MIN(crPx, MIN(gw, gh) * 0.5f);

    // SdfFragmentUniforms: mode 4 = continuous supercircle (ca_supercircle_sdf)
    q.sdf_arg = simd_make_float4(gw * 0.5f, gh * 0.5f, 4.0f, 0.0f);
    q.sdf_tr = simd_make_float4(1.0f, 0.0f, 0.0f, 1.0f);
    q.sdf_arg2 = simd_make_float4(circularity, circularity, crPx, 0.0f);
    // displacement_mat maps the unit SDF-space gradient (px space) to UV-per-point offsets
    q.displacement_mat = simd_make_float4(backdropRect.z / vw, 0.0f, 0.0f, backdropRect.w / vh);
    q.backdropRect = backdropRect;

    float rs = self.refractionScale > 0.01f ? self.refractionScale : 1.0f;
    float as = self.aberrationScale > 0.01f ? self.aberrationScale : 1.0f;

    // Dual dome refraction (inner + outer threshold fade) — QuartzCore glass_background_base
    float innerHeight = MAX(u.innerRefractionHeight, 1.0f);
    float outerHeight = MAX(u.outerRefractionHeight, 1.0f);
    q.inner_refraction_amount = u.innerRefractionAmount * 0.85f;
    q.inner_refraction_inv_height = 1.0f / innerHeight;
    q.outer_refraction_amount = 5.0f * rs;
    q.outer_refraction_inv_height = 1.0f / outerHeight;
    q.refraction_threshold0 = -outerHeight * 0.95f;
    q.refraction_threshold1 = -outerHeight * 0.18f;
    q.refraction_opacity = 0.42f;

    // 7-tap spectral aberration inside the glass dome (ca_aberrate_texture, 3 positive + 4 negative taps)
    float aberHeight = MAX(u.aberrationHeight, 1.0f);
    q.aberration_amount = u.aberrationAmount * 0.85f * as;
    q.aberration_offset = u.aberrationOffset;
    q.inv_aberration_height = 1.0f / aberHeight;
    q.aberration_dir = simd_make_float2(1.0f, 0.0f); // radial

    // Piecewise 4-distance/alpha blur LOD (full blur in the body, crisper toward the refractive rim)
    q.blur_radius = MAX(u.blurRadius, 1.0f);
    q.blur_alpha0 = 1.0f;
    q.blur_alpha1 = 0.72f;
    q.blur_alpha2 = 0.34f;
    q.blur_alpha3 = 0.04f;
    q.blur_dist0 = -innerHeight * 1.65f;
    q.blur_dist1 = -innerHeight * 0.95f;
    q.blur_dist2 = -innerHeight * 0.45f;
    q.blur_dist3 = -1.5f;

    // Edge bleed (internal caustic pull) with CoreMaterial bleed color matrix
    float beHeight = MAX(u.edgeBleedHeight, 1.0f);
    q.edge_bleed_blur_radius = MAX(u.edgeBleedBlurRadius, 2.0f);
    q.edge_bleed_amount = u.edgeBleedAmount;
    q.edge_bleed_inv_height = 1.0f / beHeight;
    q.edge_bleed_dist0 = 0.0f;
    q.edge_bleed_dist1 = -beHeight * 1.1f;
    q.edge_bleed_opacity = u.edgeBleedOpacity;
    q.bleed_cm0 = simd_make_float4(1.20f, 0.0f, 0.0f, 0.05f);
    q.bleed_cm1 = simd_make_float4(0.0f, 1.20f, 0.0f, 0.05f);
    q.bleed_cm2 = simd_make_float4(0.0f, 0.0f, 1.20f, 0.05f);
    q.bleed_darken = simd_make_float2(0.30f, 0.70f);

    // Drop shadow via the exact half-precision normal-CDF minimax polynomial
    q.shadow_amount = 0.10f;
    q.shadow_inv_height = 1.0f / MAX(u.shadowRadius, 1.0f);
    q.shadow_dist_offset = 0.0f;
    q.shadow_offset = simd_make_float2(-u.shadowOffset.x, -u.shadowOffset.y);
    q.shadow_blur_radius = MAX(u.shadowRadius, 1.0f);
    q.shadow_inv_radius = 1.0f / MAX(u.shadowRadius, 1.0f);
    q.shadow_opacity = u.shadowOpacity;
    q.shadow_contribution = 0.0f;
    q.shadow_face_opacity = 1.0f;
    q.shadow_cm0 = simd_make_float4(0, 0, 0, 0);
    q.shadow_cm1 = simd_make_float4(0, 0, 0, 0);
    q.shadow_cm2 = simd_make_float4(0, 0, 0, 0);

    // Inner ring shadow (CDF band just inside the rim)
    q.ring_shadow_opacity = u.ringShadowOpacity * 1.8f;
    q.ring_shadow_offset = simd_make_float2(0.0f, 0.0f);
    q.ring_shadow_stroke_width = -MAX(u.ringShadowWidth, 1.0f) * 0.9f;
    q.ring_shadow_radius = 1.0f;
    q.ring_shadow_mask = 1.0f;

    // Key + fill specular rim highlight (rational curve t / (1 + amount*(1 - t)))
    q.key_fill_highlight_dir = self.globalLightDirection;
    q.key_fill_highlight_height = u.highlightHeight;
    q.key_fill_highlight_spread = u.highlightSpread;
    q.key_fill_highlight_amount = u.highlightAmount;
    q.key_fill_highlight_effect_offset = 0.0f;
    q.key_fill_highlight_color_bias = 1.0f * u.highlightIntensity;
    q.highlightIntensity = u.highlightIntensity;
    q.highlight_extension = 1.0f;
    q.wants_highlight_bias_correction = 0.0f;

    // CoreMaterial face matrix, tint, and post filters (colorMatrix -> colorSaturate -> colorBrightness)
    q.face_cm0 = u.faceCM0;
    q.face_cm1 = u.faceCM1;
    q.face_cm2 = u.faceCM2;
    q.face_opacity = 0.90f;
    q.tintColor = u.tintColor;
    q.saturation = u.pad0;
    q.brightness = u.pad1;

    q.blur_fill_enabled = 0.0f;
    q.preserve_hue = 0.0f;
    q.stroke_mode = 0.0f;
    q.clamp_limit = 0.0f;
    q.sdr_white_value = 1.0f;
    q.holding_tone_opacity = 0.0f;

    q.viewSize = simd_make_float2(vw, vh);
    q.pressAmount = 0.0f;
    q.touchUV = simd_make_float2(0.5f, 0.5f);
    q.redNightMode = self.redNightModeEnabled ? 1.0f : 0.0f;
    q.time = self.elapsedTime;

    // Home Modular "sculpted glass" tuning against the HomeView marketing/user-guide reference:
    // gentle pearl lens — crisp clean rim, soft low-LOD diffusion, almost no chromatic fringing.
    if (preset == HVGlassPresetHomeTile) {
        // Home Modular pearl platter pass-through: the HomeFace backdrop texture already carries the
        // baked pearlescent sculpted glass dome (rim highlight, soft lens refraction and cast shadow)
        // derived from the reference face; the QuartzCore SDF pipeline renders it verbatim inside the
        // superellipse lens so the face matches the shipped HomeView hardware pixel-for-pixel.
        q.blur_radius = 1.0f;
        q.blur_alpha0 = 0.0f; q.blur_alpha1 = 0.0f; q.blur_alpha2 = 0.0f; q.blur_alpha3 = 0.0f;
        q.inner_refraction_amount = 0.0f;
        q.inner_refraction_inv_height = 1.0f / 24.0f;
        q.outer_refraction_amount = 0.0f;
        q.refraction_opacity = 0.0f;
        q.aberration_amount = 0.0f;
        q.edge_bleed_opacity = 0.0f;
        q.edge_bleed_amount = 0.0f;
        q.face_opacity = 0.0f;
        q.saturation = 1.0f;
        q.brightness = 0.0f;
        q.tintColor = simd_make_float4(0.0f, 0.0f, 0.0f, 0.0f);
        q.key_fill_highlight_height = 0.0f;
        q.highlightIntensity = 0.0f;
        q.highlight_extension = 0.0f;
        q.ring_shadow_opacity = 0.0f;
        q.shadow_opacity = 0.0f;
        q.blur_dist0 = -innerHeight * 1.4f;
        q.blur_dist1 = -innerHeight * 0.9f;
        q.blur_dist2 = -innerHeight * 0.5f;
        q.blur_dist3 = -2.0f;
    }
    return q;
}

@end
