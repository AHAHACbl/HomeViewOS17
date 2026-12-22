#import <UIKit/UIKit.h>
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVWidgetSystem.h"

NS_ASSUME_NONNULL_BEGIN

/// Chrono widget gallery (all 21 live HVWidgetView kinds) with category filtering,
/// full-size Liquid Glass preview and "Add Widget" action.
@interface HVWidgetGalleryViewController : UIViewController

@property (nonatomic, copy, nullable) void (^onDismiss)(void);
@property (nonatomic, copy, nullable) void (^onOpenWidgetApp)(NSString *appID);
@property (nonatomic, copy, nullable) void (^onAddWidgetKind)(HVWidgetKind kind);

- (void)reloadGallery;

@end

NS_ASSUME_NONNULL_END
