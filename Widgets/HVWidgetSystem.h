#import <UIKit/UIKit.h>
#import "HVDesignTokens.h"
#import "HVDataEngine.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, HVWidgetKind) {
    HVWidgetKindCalendarDate = 0,
    HVWidgetKindCalendarMonth,
    HVWidgetKindAnalogClock,
    HVWidgetKindDigitalClock,
    HVWidgetKindWorldClock,
    HVWidgetKindWeatherForecast,
    HVWidgetKindWeatherDetails,
    HVWidgetKindWeatherSunMoon,
    HVWidgetKindHomeAccessory,
    HVWidgetKindTimers,
    HVWidgetKindAlarms,
    HVWidgetKindMusicNowPlaying,
    HVWidgetKindPodcasts,
    HVWidgetKindSoundscapes,
    HVWidgetKindStocks,
    HVWidgetKindReminders,
    HVWidgetKindCheckIn,
    HVWidgetKindIntercom,
    HVWidgetKindHomeScene,
    HVWidgetKindWeatherPrecip,
    HVWidgetKindCamera,
    HVWidgetKindCount
};

@protocol HVWidgetInteractionDelegate <NSObject>
@optional
- (void)widgetDidRequestOpenApp:(NSString *)appIdentifier;
@end

@interface HVWidgetView : UIView

@property (nonatomic, assign) HVWidgetKind kind;
@property (nonatomic, strong) UIColor *themeForegroundColor;
@property (nonatomic, strong) UIColor *themeAccentColor;
@property (nonatomic, assign) BOOL useDarkStyle;
@property (nonatomic, assign) BOOL useGlassCard;
@property (nonatomic, assign) NSInteger itemIndex; // e.g., accessory index or city index or stock index
@property (nonatomic, assign) BOOL useHomeFaceClockArt;
/// Home Modular subtle clock: 12 white hour ticks + white hands, no numerals (matches HomeView home face).
@property (nonatomic, assign) BOOL homeMinimalClockStyle;
@property (nonatomic, weak, nullable) id<HVWidgetInteractionDelegate> delegate;

+ (NSString *)displayNameForKind:(HVWidgetKind)kind;
+ (NSString *)symbolForKind:(HVWidgetKind)kind;
+ (NSString *)companionAppIDForKind:(HVWidgetKind)kind;

- (instancetype)initWithKind:(HVWidgetKind)kind;
- (void)refreshContent;
- (void)tickClock;

@end

// Vertically swipeable Smart Stack matching Charcuterie's WidgetStackViewModel
@interface HVWidgetStackView : UIView

@property (nonatomic, strong) NSMutableArray<NSNumber *> *widgetKinds; // array of @(HVWidgetKind)
@property (nonatomic, assign) NSInteger currentIndex;
@property (nonatomic, strong) UIColor *themeForegroundColor;
@property (nonatomic, strong) UIColor *themeAccentColor;
@property (nonatomic, assign) BOOL useDarkStyle;
@property (nonatomic, assign) BOOL useGlassCard;
@property (nonatomic, weak, nullable) id<HVWidgetInteractionDelegate> delegate;

- (instancetype)initWithWidgetKinds:(NSArray<NSNumber *> *)kinds;
- (void)reloadWidgets;
- (void)tickClocks;
- (void)advanceToNextWidget;

@end

NS_ASSUME_NONNULL_END
