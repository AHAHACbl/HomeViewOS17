#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
#import <QuartzCore/QuartzCore.h>
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVMetalEngine.h"
#import "HVLiquidGlassView.h"
#import "HVWidgetSystem.h"

NS_ASSUME_NONNULL_BEGIN

@protocol HVFaceHostDelegate <NSObject>
- (void)faceDidRequestOpenApp:(NSString *)appIdentifier;
- (void)faceDidRequestIntercom;
- (void)faceDidRequestWidgetGallery;
@end

// Live Metal Sculpted Wallpaper View (used behind Home Modular & other glass faces)
@interface HVMetalWallpaperView : UIView
@property (nonatomic, assign) NSInteger wallpaperStyle;
- (void)renderFrameWithTime:(float)time;
@end

// Base controller for all 11 HomeView Ambient Faces (PRPosterRoleAmbient)
@interface HVFaceViewController : UIViewController

@property (nonatomic, strong) HVFaceConfig *config;
@property (nonatomic, assign) HVLevelOfDetail levelOfDetail;
@property (nonatomic, assign) BOOL redNightMode;
@property (nonatomic, weak, nullable) id<HVFaceHostDelegate> hostDelegate;

- (instancetype)initWithConfig:(HVFaceConfig *)config;
- (void)applyConfigAnimated:(BOOL)animated;
- (void)applyLevelOfDetail:(HVLevelOfDetail)lod animated:(BOOL)animated;
- (void)applyRedNightMode:(BOOL)redMode;
- (void)tickDisplayLinkWithTime:(float)time;

// Customization descriptors for Rushmore PosterEditor
- (NSArray<NSString *> *)availableLookNames;
- (NSArray<NSString *> *)availableStyleNames;
- (BOOL)supportsFontCustomization;

@end

// Animated Live Security Camera Feed View (used in Home Modular & Home Cameras faces)
@interface HVCameraFeedView : UIView
@property (nonatomic, strong) HVHomeCamera *camera;
@property (nonatomic, assign) BOOL showRoomOverlay;
- (instancetype)initWithCamera:(HVHomeCamera *)camera;
- (void)tickAnimationWithTime:(float)time;
@end

NS_ASSUME_NONNULL_END
