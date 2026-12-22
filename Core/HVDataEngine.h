#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "HVDesignTokens.h"

NS_ASSUME_NONNULL_BEGIN

extern NSNotificationName const HVDataEngineDidUpdateNotification;
extern NSNotificationName const HVDataEngineTimerTickNotification;
extern NSNotificationName const HVDataEngineSystemStateDidChangeNotification;

typedef NS_ENUM(NSInteger, HVAccessoryKind) {
    HVAccessoryKindLight = 0,
    HVAccessoryKindThermostat,
    HVAccessoryKindLock,
    HVAccessoryKindScene,
    HVAccessoryKindFan,
    HVAccessoryKindBlinds,
    HVAccessoryKindOutlet,
    HVAccessoryKindIntercom
};

@interface HVHomeAccessory : NSObject
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *symbolName;
@property (nonatomic, assign) HVAccessoryKind kind;
@property (nonatomic, assign) BOOL isOn;
@property (nonatomic, assign) CGFloat value; // brightness 0..100, temp in °F, etc.
@property (nonatomic, strong) UIColor *accentColor;
@end

@interface HVHomeCamera : NSObject
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, strong) UIColor *skyColor;
@property (nonatomic, strong) UIColor *groundColor;
@property (nonatomic, assign) BOOL motionDetected;
@property (nonatomic, assign) BOOL audioEnabled;
@end

@interface HVTimerItem : NSObject
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *label;
@property (nonatomic, assign) NSTimeInterval totalDuration;
@property (nonatomic, assign) NSTimeInterval remaining;
@property (nonatomic, assign) BOOL isRunning;
@end

@interface HVAlarmItem : NSObject
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, assign) NSInteger hour;
@property (nonatomic, assign) NSInteger minute;
@property (nonatomic, copy) NSString *label;
@property (nonatomic, copy) NSString *repeatSummary;
@property (nonatomic, assign) BOOL enabled;
@end

@interface HVWeatherSnapshot : NSObject
@property (nonatomic, copy) NSString *cityName;
@property (nonatomic, assign) NSInteger currentTempF;
@property (nonatomic, assign) NSInteger highTempF;
@property (nonatomic, assign) NSInteger lowTempF;
@property (nonatomic, assign) NSInteger feelsLikeF;
@property (nonatomic, copy) NSString *conditionText;
@property (nonatomic, copy) NSString *symbolName;
@property (nonatomic, assign) NSInteger conditionCode; // 0=Sunny,1=PartlyCloudy,2=Rain,3=Snow,4=Night
@property (nonatomic, assign) NSInteger humidityPercent;
@property (nonatomic, assign) NSInteger windMPH;
@property (nonatomic, assign) NSInteger aqi;
@property (nonatomic, assign) NSInteger uvIndex;
@property (nonatomic, copy) NSString *sunriseText;
@property (nonatomic, copy) NSString *sunsetText;
@property (nonatomic, copy) NSString *moonPhase;
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *hourly;
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *daily;
@end

@interface HVStockQuote : NSObject
@property (nonatomic, copy) NSString *symbol;
@property (nonatomic, copy) NSString *company;
@property (nonatomic, assign) double price;
@property (nonatomic, assign) double changePercent;
@property (nonatomic, strong) NSArray<NSNumber *> *sparkline;
@end

@interface HVCalendarEvent : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *timeRange;
@property (nonatomic, copy) NSString *location;
@property (nonatomic, strong) UIColor *calendarColor;
@end

@interface HVReminderItem : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *dueText;
@property (nonatomic, assign) BOOL completed;
@end

@interface HVRecipeItem : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, strong) UIColor *accentColor;
@property (nonatomic, strong) NSArray<NSString *> *ingredients;
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *steps; // {text, timerSeconds}
@end

@interface HVUserProfile : NSObject
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *displayName;
@property (nonatomic, copy) NSString *initials;
@property (nonatomic, strong) UIColor *avatarColor;
@property (nonatomic, assign) BOOL isGuest;
@end

@interface HVFaceConfig : NSObject
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, assign) HVFaceKind kind;
@property (nonatomic, assign) NSInteger lookIndex;
@property (nonatomic, assign) NSInteger styleIndex; // e.g., Home 4/6/9-tile, Weather view, Analog style
@property (nonatomic, assign) NSInteger fontIndex;
@end

@interface HVDataEngine : NSObject

+ (instancetype)shared;

// Active Faces Deck (Rushmore PosterModel)
@property (nonatomic, strong) NSMutableArray<HVFaceConfig *> *faces;
@property (nonatomic, assign) NSInteger activeFaceIndex;

// Smart Home & Cameras
@property (nonatomic, strong) NSMutableArray<HVHomeAccessory *> *accessories;
@property (nonatomic, strong) NSMutableArray<HVHomeCamera *> *cameras;
@property (nonatomic, assign) BOOL homeKitEnabled;

// Weather
@property (nonatomic, strong) HVWeatherSnapshot *weather;
- (void)refreshLiveWeather;

// Timers & Alarms & World Clocks
@property (nonatomic, strong) NSMutableArray<HVTimerItem *> *timers;
@property (nonatomic, strong) NSMutableArray<HVAlarmItem *> *alarms;
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *worldCities;
- (HVTimerItem *)startNewTimerWithLabel:(NSString *)label duration:(NSTimeInterval)duration;
- (void)toggleTimer:(HVTimerItem *)timer;
- (void)resetTimer:(HVTimerItem *)timer;
- (nullable HVTimerItem *)activeRunningTimer;

// Media (Music & Podcasts)
@property (nonatomic, copy) NSString *nowPlayingTitle;
@property (nonatomic, copy) NSString *nowPlayingArtist;
@property (nonatomic, copy) NSString *nowPlayingAlbum;
@property (nonatomic, assign) BOOL isMusicPlaying;
@property (nonatomic, assign) CGFloat trackProgress; // 0..1
@property (nonatomic, assign) NSInteger currentTrackIndex;
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *musicLibrary;
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *podcastEpisodes;
@property (nonatomic, assign) NSInteger currentPodcastIndex;
@property (nonatomic, assign) BOOL isPodcastPlaying;
- (void)toggleMusicPlayback;
- (void)nextMusicTrack;
- (void)previousMusicTrack;
- (void)togglePodcastPlayback;

// Procedural AVAudioEngine Soundscapes (Rain, Ocean, Fire, Stream, Forest, Night, Balanced/Dark Noise)
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *soundscapes;
@property (nonatomic, assign) NSInteger activeSoundscapeIndex;
@property (nonatomic, assign) BOOL isSoundscapePlaying;
- (void)toggleSoundscapeAtIndex:(NSInteger)index;
- (void)stopSoundscape;

// Stocks, Calendar, Reminders, Now Cooking
@property (nonatomic, strong) NSArray<HVStockQuote *> *stocks;
@property (nonatomic, strong) NSMutableArray<HVCalendarEvent *> *calendarEvents;
@property (nonatomic, strong) NSMutableArray<HVReminderItem *> *reminders;
@property (nonatomic, strong) NSArray<HVRecipeItem *> *recipes;

// Check In (Check In.app — LiveActivityManager / CheckInManager)
@property (nonatomic, assign) BOOL checkInActive;
@property (nonatomic, copy) NSString *checkInDestination;
@property (nonatomic, copy) NSString *checkInContactName;
@property (nonatomic, assign) NSInteger checkInETAMinutes;
@property (nonatomic, strong, nullable) NSDate *checkInArrivalDate;
- (void)startCheckInTo:(NSString *)destination contact:(NSString *)contact etaMinutes:(NSInteger)minutes;
- (void)cancelCheckIn;

// Intercom (Intercom.app — AnnounceHelper / AnnouncePlaybackManager)
@property (nonatomic, strong) NSArray<NSDictionary<NSString *, id> *> *intercomRooms;
@property (nonatomic, strong) NSMutableArray<NSDictionary<NSString *, id> *> *intercomAnnouncements;
@property (nonatomic, assign) NSInteger intercomRoomIndex;
@property (nonatomic, assign) BOOL intercomTalking;
- (void)sendIntercomAnnouncement:(NSString *)text toRoomIndex:(NSInteger)roomIndex;

// Multi-User Profiles (UserProfilesProvider) & Privacy Shroud
@property (nonatomic, strong) NSArray<HVUserProfile *> *profiles;
@property (nonatomic, assign) NSInteger activeProfileIndex;
@property (nonatomic, readonly) HVUserProfile *activeProfile;
@property (nonatomic, assign) BOOL privacyShroudLocked;

// System Shell State (BreadBoard / CupBoard)
@property (nonatomic, assign) CGFloat brightness;         // 0..1
@property (nonatomic, assign) CGFloat volume;             // 0..1
- (void)setVolume:(CGFloat)volume;
@property (nonatomic, assign) BOOL silentMode;
@property (nonatomic, assign) BOOL wifiEnabled;
@property (nonatomic, assign) BOOL redNightMode;
@property (nonatomic, assign) HVLevelOfDetail levelOfDetail;
@property (nonatomic, assign) HVIconAppearanceMode iconAppearanceMode;
@property (nonatomic, assign) BOOL fullscreenStageMode;   // NO = 1:1 544x544 scaled squircle, YES = Full iOS screen
@property (nonatomic, assign) BOOL privacyCameraActive;
@property (nonatomic, assign) BOOL privacyMicActive;

// Actions
- (void)toggleAccessory:(HVHomeAccessory *)acc;
- (void)adjustThermostat:(HVHomeAccessory *)thermostat delta:(CGFloat)delta;
- (void)selectProfileAtIndex:(NSInteger)index;
- (void)enableHomeKitBridge;
- (void)notifySystemStateChanged;
- (void)notifyDataUpdated;

@end

NS_ASSUME_NONNULL_END
