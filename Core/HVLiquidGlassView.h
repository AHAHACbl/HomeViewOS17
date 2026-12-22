#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
#import <QuartzCore/QuartzCore.h>
#import "HVDesignTokens.h"
#import "HVMetalEngine.h"

NS_ASSUME_NONNULL_BEGIN

// Real-time GPU Metal Liquid Glass surface implementing QuartzCore's glass_background_sdf_all
@interface HVLiquidGlassView : UIView

@property (nonatomic, assign) HVGlassPreset preset;
@property (nonatomic, assign) CGFloat glassCornerRadius;
@property (nonatomic, assign) CGFloat circularity; // 0 = Apple squircle, 1 = circle/capsule
@property (nonatomic, strong, nullable) UIColor *glassTintColor;
@property (nonatomic, assign) BOOL interactivePressEffect;
/// Continuous render cadence for HVGlassDisplayDriver: 0 = on-demand only (icons, static chrome),
/// 1 = every frame, 2 = 30 fps, 3 = 20 fps. Touches always render immediately regardless.
@property (nonatomic, assign) NSUInteger renderInterval;
@property (nonatomic, assign, readonly) BOOL isPressed;
@property (nonatomic, strong, readonly) UIView *contentView;

// Optional reference coordinate view (typically the HomeView 544x544 stage) for true positional refraction
@property (nonatomic, weak, nullable) UIView *backdropReferenceView;
/// Optional HomeFace button sound style (@"Glass" or @"Regular", nil = silent). Plays the original
/// HomeFace.appex Assets.car WAVs on touch down/up (button_small_press_NN / button_small_release_NN).
@property (nonatomic, copy, nullable) NSString *homeFaceSoundStyle;
// Optional custom backdrop texture (otherwise uses HVMetalEngine.shared.sharedBackdropTexture)
@property (nonatomic, strong, nullable) id<MTLTexture> customBackdropTexture;

- (instancetype)initWithPreset:(HVGlassPreset)preset cornerRadius:(CGFloat)cornerRadius;
- (void)renderGlassNow;
- (void)setPressProgress:(CGFloat)progress touchUV:(CGPoint)uv;

@end

// IconRendering-inspired Liquid Glass App Icon (Default / Dark / Clear / Tinted)
@interface HVGlassIconView : UIControl

@property (nonatomic, copy) NSString *appIdentifier;
@property (nonatomic, copy) NSString *appTitle;
@property (nonatomic, copy) NSString *symbolName;
@property (nonatomic, strong) UIColor *primaryColor;
@property (nonatomic, strong) UIColor *secondaryColor;
@property (nonatomic, assign) HVIconAppearanceMode appearanceMode;
@property (nonatomic, strong) UIColor *customTintColor;
/// Optional original firmware app icon image (from Assets.car, in Resources/Icons or subdirectory).
@property (nonatomic, copy, nullable) NSString *iconImageResource;
- (void)setIconImageResource:(nullable NSString *)resource;

- (instancetype)initWithAppID:(NSString *)appID
                        title:(NSString *)title
                       symbol:(NSString *)symbol
                 primaryColor:(UIColor *)primary
               secondaryColor:(UIColor *)secondary;

- (void)refreshAppearance;

@end

// Shared CADisplayLink coordinator that updates live Liquid Glass surfaces efficiently (30-60fps)
@interface HVGlassDisplayDriver : NSObject
+ (instancetype)shared;
- (void)registerGlassView:(HVLiquidGlassView *)view;
- (void)unregisterGlassView:(HVLiquidGlassView *)view;
- (void)requestImmediatePass;
@end

NS_ASSUME_NONNULL_END
