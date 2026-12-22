#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// HomeView first-run Setup / onboarding flow, built from the J490 Setup.app resources and
/// verbatim Setup.app localization strings (Welcome, tutorial gestures, recognition).
@interface HVSetupViewController : UIViewController
@property (nonatomic, copy, nullable) void (^onFinish)(void);
@end

NS_ASSUME_NONNULL_END
