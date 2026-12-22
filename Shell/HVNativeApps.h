#import <UIKit/UIKit.h>
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVMetalEngine.h"
#import "HVLiquidGlassView.h"
#import "HVFaceBase.h"

NS_ASSUME_NONNULL_BEGIN

/// Session-persistent state for the rich native HomeView apps (Messages, Find My, TV,
/// Sing, FaceTime, Mirror...). The firmware stores equivalents in app-group defaults
/// and UserProfilesModel; here everything is in-memory + lightweight NSUserDefaults.
@interface HVExtrasStore : NSObject
+ (instancetype)shared;

// Messages
@property (nonatomic, strong) NSMutableArray<NSMutableDictionary *> *threads;

// Find My
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *findMyItems;
@property (nonatomic, assign) NSInteger findMySelectedIndex;

// FaceTime
@property (nonatomic, assign) BOOL faceTimeMuted;
@property (nonatomic, assign) BOOL faceTimeVideoOn;
@property (nonatomic, assign) BOOL faceTimeCenterStage;
@property (nonatomic, assign) BOOL faceTimeConnected;
@property (nonatomic, assign) NSTimeInterval faceTimeSeconds;

// TV Remote
@property (nonatomic, assign) BOOL tvPowered;
@property (nonatomic, assign) NSInteger tvInputIndex;
@property (nonatomic, assign) NSInteger tvVolume; // 0..100
@property (nonatomic, assign) BOOL tvPlaying;

// Sing
@property (nonatomic, assign) NSInteger singTrackIndex;
@property (nonatomic, assign) BOOL singPlaying;
@property (nonatomic, assign) NSTimeInterval singElapsed;

// Mirror
@property (nonatomic, assign) NSInteger mirrorFilterIndex;
@property (nonatomic, assign) BOOL mirrorCenterStage;

// Photos
@property (nonatomic, assign) NSInteger photoSelectedIndex;
@property (nonatomic, assign) NSInteger photoCollectionIndex;

// Safari Lite
@property (nonatomic, assign) NSInteger safariPageIndex;
@end

/// Base class for full-screen native apps hosted by HVAppHostViewController.
@interface HVNativeAppViewController : UIViewController
@property (nonatomic, copy, readonly) NSString *appIdentifier;
@property (nonatomic, copy, readonly) NSString *appTitle;
@property (nonatomic, copy, nullable) void (^onClose)(void);
@property (nonatomic, copy, nullable) void (^onOpenApp)(NSString *appID);
@property (nonatomic, copy, nullable) void (^onTriggerSiri)(NSString *prompt);
@property (nonatomic, assign) BOOL redNightMode;
@property (nonatomic, strong, readonly) UIView *contentView;
@property (nonatomic, strong, readonly) UIButton *closeButton;
@property (nonatomic, strong, readonly) UIView *redTint;
- (instancetype)initWithAppIdentifier:(NSString *)appIdentifier title:(NSString *)title;
- (void)buildContent;
- (void)layoutContentInBounds:(CGRect)bounds;
- (void)tickWithTime:(float)time;
@end

/// Factory for the apps that have dedicated rich interfaces.
@interface HVNativeAppFactory : NSObject
+ (BOOL)supportsAppIdentifier:(NSString *)appID;
+ (nullable HVNativeAppViewController *)nativeAppForIdentifier:(NSString *)appID;
@end

NS_ASSUME_NONNULL_END
