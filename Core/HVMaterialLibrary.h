#import <Foundation/Foundation.h>
#import <simd/simd.h>
#import "HVDesignTokens.h"

NS_ASSUME_NONNULL_BEGIN

// One CoreMaterial / MaterialKit recipe, decoded from the firmware's binary plist
// (RE/data/materials.json, 119 files extracted from HomeView OS 27.3 24V669).
typedef struct {
    BOOL valid;
    BOOL hasColorMatrix;
    BOOL blurAtEnd;
    BOOL averageColorEnabled;
    float blurRadius;
    float saturation;
    float brightness;
    float luminanceAmount;
    float zoom;
    float backdropScale;
    float tintAlpha;
    simd_float4 luminanceValues;
    simd_float4 tintColor;
    // CoreMaterial 3x4 RGB color matrix: rows R/G/B, each (x,y,z,bias)
    simd_float4 cm0;
    simd_float4 cm1;
    simd_float4 cm2;
} HVMaterialRecipeSpec;

/// Runtime registry for every material recipe shipped in HomeView OS 27.3.
@interface HVMaterialLibrary : NSObject

+ (instancetype)shared;

@property (nonatomic, readonly) NSUInteger recipeCount;
@property (nonatomic, readonly) NSArray<NSString *> *allRecipeNames;

- (nullable NSDictionary *)recipeNamed:(NSString *)shortName;
- (HVMaterialRecipeSpec)specForRecipeNamed:(NSString *)shortName;
- (nullable NSDictionary *)styleNamed:(NSString *)styleName;
- (HVMaterialRecipeSpec)specForGlassPreset:(HVGlassPreset)preset;

// Build a 3x4 matrix spec from an explicit colorMatrix dictionary (optional helper for tools).
+ (HVMaterialRecipeSpec)specFromRecipeDictionary:(NSDictionary *)dict;

@end

NS_ASSUME_NONNULL_END
