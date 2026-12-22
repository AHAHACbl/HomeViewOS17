#import <UIKit/UIKit.h>
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVFirmwareSound.h"

NS_ASSUME_NONNULL_BEGIN

/// Full-bleed HomeView apps reconstructed from the official user-guide screens
/// (homeview-references/apple-screenshots/ug_*.png): Home (incl. Thermostat detail), timers, alarms, Weather, World Clock, Intercom, Music, Soundscapes.
@interface HVFullAppViewController : UIViewController
@property (nonatomic, copy, readonly) NSString *appIdentifier;
@property (nonatomic, copy, nullable) void (^onClose)(void);
@property (nonatomic, copy, nullable) void (^onOpenApp)(NSString *appID);
@property (nonatomic, copy, nullable) void (^onTriggerSiri)(NSString *prompt);
- (instancetype)initWithAppIdentifier:(NSString *)appIdentifier;
- (void)tickWithTime:(float)time;
@end

@interface HVFullAppFactory : NSObject
+ (BOOL)supportsAppIdentifier:(NSString *)appID;
+ (nullable HVFullAppViewController *)appForIdentifier:(NSString *)appID;
@end

NS_ASSUME_NONNULL_END
