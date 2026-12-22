#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
#import <simd/simd.h>
#import "HVDesignTokens.h"

NS_ASSUME_NONNULL_BEGIN

// Exact CPU-side mirror of HVGlassUniforms in HVShaders.metal
typedef struct {
    simd_float2 viewSize;
    simd_float2 backdropSize;
    simd_float4 backdropRect;
    float cornerRadius;
    float circularity;
    float pad0;
    float pad1;

    float innerRefractionAmount;
    float innerRefractionHeight;
    float outerRefractionAmount;
    float outerRefractionHeight;

    float aberrationAmount;
    float aberrationHeight;
    float aberrationOffset;
    float blurRadius;

    float edgeBleedBlurRadius;
    float edgeBleedAmount;
    float edgeBleedHeight;
    float edgeBleedOpacity;

    simd_float4 faceCM0;
    simd_float4 faceCM1;
    simd_float4 faceCM2;
    simd_float4 tintColor;
    float faceOpacity;
    float refractionOpacity;
    float darkMode;
    float redNightMode;

    simd_float2 keyLightDir;
    float highlightHeight;
    float highlightSpread;
    float highlightAmount;
    float highlightIntensity;
    float pressAmount;
    float shadowOpacity;

    simd_float2 shadowOffset;
    float shadowRadius;
    float ringShadowWidth;
    float ringShadowOpacity;
    float time;
    simd_float2 touchUV;
} HVGlassUniformsCPU;


// Exact CPU-side mirror of HVQCGlassParams in HVShaders.metal (QuartzCore CA::OGL::Metal glass pipeline)
typedef struct {
    simd_float4 sdf_arg;
    simd_float4 sdf_tr;
    simd_float4 sdf_arg2;
    simd_float4 displacement_mat;
    simd_float4 face_cm0;
    simd_float4 face_cm1;
    simd_float4 face_cm2;
    simd_float4 bleed_cm0;
    simd_float4 bleed_cm1;
    simd_float4 bleed_cm2;
    simd_float4 shadow_cm0;
    simd_float4 shadow_cm1;
    simd_float4 shadow_cm2;
    simd_float4 backdropRect;
    simd_float4 tintColor;
    simd_float2 shadow_offset;
    simd_float2 bleed_darken;
    simd_float2 ring_shadow_offset;
    simd_float2 key_fill_highlight_dir;
    simd_float2 aberration_dir;
    simd_float2 viewSize;
    simd_float2 touchUV;
    simd_float2 pad2;
    float inner_refraction_amount;
    float inner_refraction_inv_height;
    float outer_refraction_amount;
    float outer_refraction_inv_height;
    float refraction_threshold0;
    float refraction_threshold1;
    float blur_radius;
    float edge_bleed_blur_radius;
    float edge_bleed_amount;
    float edge_bleed_inv_height;
    float shadow_amount;
    float shadow_inv_height;
    float shadow_blur_radius;
    float shadow_inv_radius;
    float shadow_contribution;
    float shadow_face_opacity;
    float blur_alpha0;
    float blur_alpha1;
    float blur_alpha2;
    float blur_alpha3;
    float blur_dist0;
    float blur_dist1;
    float blur_dist2;
    float blur_dist3;
    float edge_bleed_dist0;
    float edge_bleed_dist1;
    float edge_bleed_opacity;
    float face_opacity;
    float shadow_dist_offset;
    float shadow_opacity;
    float refraction_opacity;
    float holding_tone_opacity;
    float sdr_shadow_dist0;
    float sdr_shadow_inv;
    float ring_shadow_stroke_width;
    float ring_shadow_radius;
    float ring_shadow_opacity;
    float ring_shadow_mask;
    float key_fill_highlight_height;
    float key_fill_highlight_spread;
    float key_fill_highlight_amount;
    float key_fill_highlight_effect_offset;
    float key_fill_highlight_color_bias;
    float blur_fill_blur_radius;
    float blur_fill_lighten_opacity;
    float blur_fill_darken_opacity;
    float blur_fill_normal_opacity;
    float aberration_amount;
    float inv_aberration_height;
    float aberration_offset;
    float sdr_white_value;
    float clamp_limit;
    float face_color_matrix_max_luma_complement;
    float preserve_hue;
    float blur_fill_enabled;
    float stroke_mode;
    float highlight_extension;
    float wants_highlight_bias_correction;
    float saturation;
    float brightness;
    float pressAmount;
    float highlightIntensity;
    float redNightMode;
    float time;
} HVQCGlassParamsCPU;

typedef struct {
    simd_float2 viewSize;
    float time;
    float embossStrength;
    float sheenPhase;
    float redNightMode;
    simd_float2 lightDir;
    simd_float4 tintColor;
} HVMaterialTimeUniformsCPU;

typedef struct {
    simd_float2 viewSize;
    float time;
    float intensity;
    float audioLevel;
    float cornerRadius;
    float mode;
    float redNightMode;
} HVSiriUniformsCPU;

typedef struct {
    simd_float2 texelSize;
    float dt;
    float dissipation;
    float curlStrength;
    float splatRadius;
    simd_float2 splatPos;
    simd_float2 splatForce;
    float splatDye;
    float time;
} HVFluidSimUniformsCPU;

typedef struct {
    simd_float4 ramp[5];
    float time;
    float darkMode;
    float redNightMode;
    float pad;
} HVFlowRenderUniformsCPU;

typedef struct {
    simd_float2 viewSize;
    float time;
    float hourAngle;
    float minuteAngle;
    float secondAngle;
    float redNightMode;
    float pad;
    simd_float4 bgColor;
    simd_float4 handColor;
    simd_float4 accentColor;
    simd_float2 lightDir;
} HVFadeUniformsCPU;

typedef struct {
    simd_float2 viewSize;
    float time;
    int32_t condition;
    float redNightMode;
    float pad0;
    float pad1;
    float pad2;
} HVWeatherUniformsCPU;

typedef struct {
    simd_float2 viewSize;
    float time;
    int32_t style;
    float redNightMode;
    float pad0;
    float pad1;
    float pad2;
} HVWallpaperUniformsCPU;

typedef struct {
    simd_float2 viewSize;
    float time;
    int32_t scene;
    float intensity;
    float redNightMode;
    float pad0;
    float pad1;
} HVSoundscapeUniformsCPU;

typedef struct {
    simd_float2 viewSize;
    float time;
    float progress;
    float mode;
    float pad0;
    float pad1;
    float pad2;
} HVShockwaveUniformsCPU;

@interface HVMetalEngine : NSObject

+ (instancetype)shared;

@property (nonatomic, readonly, nullable) id<MTLDevice> device;
@property (nonatomic, readonly, nullable) id<MTLCommandQueue> commandQueue;
@property (nonatomic, readonly, nullable) id<MTLLibrary> shaderLibrary;
@property (nonatomic, readonly) BOOL isReady;

// Global light direction driven by CoreMotion tilt + interactive touch
@property (nonatomic, assign) simd_float2 globalLightDirection;
// Global wallpaper style (0=WarmSand, 1=CobaltWave, 2=Emerald, 3=Rose, 4=Obsidian)
@property (nonatomic, assign) NSInteger wallpaperStyle;
// Global Liquid Glass refraction / aberration scale (user-tunable in Settings)
@property (nonatomic, assign) float refractionScale;
@property (nonatomic, assign) float aberrationScale;
@property (nonatomic, assign) BOOL redNightModeEnabled;

// Shared live mipmapped backdrop texture (updated for Liquid Glass views)
@property (nonatomic, readonly, nullable) id<MTLTexture> sharedBackdropTexture;
@property (nonatomic, readonly) float elapsedTime;

// Render pipeline factory (cached by fragment function name + pixel format + blending)
- (nullable id<MTLRenderPipelineState>)pipelineForFragment:(NSString *)fragmentName
                                               pixelFormat:(MTLPixelFormat)pixelFormat
                                                  blending:(BOOL)blending;

// Update the shared backdrop texture (procedural sculptural wallpaper or UIView snapshot) and build mipmap pyramid
- (void)updateSharedWallpaperBackdropWithTime:(float)time;
- (void)uploadBackdropImage:(UIImage *)image;
- (void)useProceduralBackdrop;

// Utility: convert UIImage -> MTLTexture
- (nullable id<MTLTexture>)textureFromImage:(UIImage *)image mipmapped:(BOOL)mipmapped;

// Recovered QuartzCore CA::OGL::Metal glass_background_sdf_all parameters (see RE/analysis/shaders).
- (HVQCGlassParamsCPU)qcParamsForPreset:(HVGlassPreset)preset
                               viewSize:(CGSize)viewSize
                              glassSize:(CGSize)glassSize
                           cornerRadius:(CGFloat)cornerRadius
                              tintColor:(nullable UIColor *)tintColor
                           backdropRect:(simd_float4)backdropRect
                           circularity:(float)circularity;

// Helper: populate HVGlassUniformsCPU for a QuartzCore / CoreMaterial preset
- (HVGlassUniformsCPU)defaultUniformsForPreset:(HVGlassPreset)preset
                                      viewSize:(CGSize)viewSize
                                  cornerRadius:(CGFloat)cornerRadius
                                     tintColor:(nullable UIColor *)tintColor;

@end

NS_ASSUME_NONNULL_END
