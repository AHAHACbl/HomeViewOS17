#import <UIKit/UIKit.h>
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVLiquidGlassView.h"
#import "HVWidgetSystem.h"
#import "HVFaceBase.h"

NS_ASSUME_NONNULL_BEGIN

// Slice 0B: Rushmore Face Switcher (0.643x switcher scale) + Customizer + Add-Face Gallery
@interface HVRushmoreViewController : UIViewController
@property (nonatomic, copy, nullable) void (^onSelectFaceIndex)(NSInteger index);
@property (nonatomic, copy, nullable) void (^onFacesChanged)(void);
@property (nonatomic, copy, nullable) void (^onDismiss)(void);
@property (nonatomic, copy, nullable) void (^onOpenWidgetGallery)(void);
- (void)reloadCarouselAnimated:(BOOL)animated;
- (void)openAddGallery;
- (void)openStyleEditorScreen;
@end

// Slice 1: Charcuterie Swipe-Up App & Widget Drawer (Greeting + Smart Stacks + Liquid Glass Icon Grid)
@interface HVAppDrawerViewController : UIViewController
@property (nonatomic, copy, nullable) void (^onLaunchApp)(NSString *appID);
@property (nonatomic, copy, nullable) void (^onDismiss)(void);
@property (nonatomic, copy, nullable) void (^onOpenWidgetGallery)(void);
- (void)refreshGreetingAndIcons;
- (void)addPinnedWidget:(HVWidgetKind)kind;
- (void)tickWidgets;
- (void)toggleStyleEditor;
@end

// Slice 3: CupBoard Swipe-Down Control Center (Solarium Liquid Glass Sliders, Profile Pill, Home Recs, Now Playing)
@interface HVCupBoardViewController : UIViewController
@property (nonatomic, copy, nullable) void (^onDismiss)(void);
@property (nonatomic, copy, nullable) void (^onOpenApp)(NSString *appID);
@property (nonatomic, copy, nullable) void (^onTriggerSiri)(void);
@property (nonatomic, copy, nullable) void (^onTriggerHandoff)(void);
@property (nonatomic, copy, nullable) void (^onLockPrivacyShroud)(void);
- (void)refreshControls;
@end

NS_ASSUME_NONNULL_END
