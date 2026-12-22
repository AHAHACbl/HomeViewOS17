#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVMetalEngine.h"
#import "HVLiquidGlassView.h"

NS_ASSUME_NONNULL_BEGIN

// Slice 4: Top Floating Live Activity Liquid Glass Pill (Compact <-> Expanded)
@interface HVLiveActivityPillView : UIView
@property (nonatomic, assign, readonly) BOOL isExpanded;
@property (nonatomic, copy, nullable) void (^onOpenApp)(NSString *appID);
- (void)refreshStateAnimated:(BOOL)animated;
@end

// Slice 6: PumpkinSiriSystemUI + DesignLibrary Metal Edge Glow & Floating Siri Orb
@interface HVSiriOverlayView : UIView
@property (nonatomic, assign, readonly) BOOL isActive;
@property (nonatomic, copy, nullable) void (^onDismiss)(void);
- (void)presentWithPrompt:(nullable NSString *)initialPrompt;
- (void)dismiss;
- (void)tickWithTime:(float)time;
@end

// Slice 7: Cerberus Face Recognition & Multi-User Privacy Shroud
@interface HVCerberusShroudView : UIView
@property (nonatomic, copy, nullable) void (^onUnlocked)(void);
- (void)presentShroud;
- (void)dismissShroud;
- (void)tickWithTime:(float)time;
@end

// Slice 5 & 8: ProximityControlUI Handoff Shockwave & Liquid Glass Notification Banner
@interface HVHandoffAndBannerLayer : UIView
- (void)triggerHandoffShockwaveWithTitle:(NSString *)title subtitle:(NSString *)subtitle;
- (void)showBannerWithTitle:(NSString *)title subtitle:(NSString *)subtitle symbol:(NSString *)symbol;
- (void)tickWithTime:(float)time;
@end

// Slice 2: Charcuterie AppShell Full-Screen Hosted Apps Controller
@interface HVAppHostViewController : UIViewController
@property (nonatomic, copy, readonly) NSString *appIdentifier;
@property (nonatomic, copy, nullable) void (^onDismiss)(void);
@property (nonatomic, copy, nullable) void (^onTriggerSiri)(NSString *prompt);
@property (nonatomic, copy, nullable) void (^onTriggerHandoff)(void);
- (instancetype)initWithAppIdentifier:(NSString *)appID;
- (void)tickDisplayLinkWithTime:(float)time;
@end

NS_ASSUME_NONNULL_END
