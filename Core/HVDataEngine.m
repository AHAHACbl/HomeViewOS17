#import "HVDataEngine.h"
#import "HVFirmwareSound.h"
#import "HVMetalEngine.h"
#import <AVFoundation/AVFoundation.h>
#import <HomeKit/HomeKit.h>

NSNotificationName const HVDataEngineDidUpdateNotification = @"HVDataEngineDidUpdateNotification";
NSNotificationName const HVDataEngineTimerTickNotification = @"HVDataEngineTimerTickNotification";
NSNotificationName const HVDataEngineSystemStateDidChangeNotification = @"HVDataEngineSystemStateDidChangeNotification";

@implementation HVHomeAccessory @end
@implementation HVHomeCamera @end
@implementation HVTimerItem @end
@implementation HVAlarmItem @end
@implementation HVWeatherSnapshot @end
@implementation HVStockQuote @end
@implementation HVCalendarEvent @end
@implementation HVReminderItem @end
@implementation HVRecipeItem @end
@implementation HVUserProfile @end
@implementation HVFaceConfig @end

@interface HVDataEngine () <HMHomeManagerDelegate>
@property (nonatomic, strong, nullable) NSTimer *countdownTimer;
@property (nonatomic, strong, nullable) AVAudioEngine *audioEngine;
@property (nonatomic, strong, nullable) AVAudioSourceNode *soundscapeNode;
@property (nonatomic, strong, nullable) AVAudioPlayer *soundscapePlayer;
@property (nonatomic, strong, nullable) HMHomeManager *homeManager;
@property (nonatomic, assign) uint32_t noiseSeed;
@property (nonatomic, assign) float lpStateL;
@property (nonatomic, assign) float lpStateR;
@property (nonatomic, assign) float lp2StateL;
@property (nonatomic, assign) float lp2StateR;
@property (nonatomic, assign) double audioPhase;
@end

@implementation HVDataEngine

+ (instancetype)shared {
    static HVDataEngine *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[HVDataEngine alloc] init];
    });
    return inst;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _brightness = [UIScreen mainScreen].brightness > 0.05 ? [UIScreen mainScreen].brightness : 0.78;
        _volume = 0.62;
        _wifiEnabled = YES;
        _silentMode = NO;
        _redNightMode = NO;
        _levelOfDetail = HVLevelOfDetailNear;
        _iconAppearanceMode = HVIconAppearanceDefault;
        _fullscreenStageMode = NO;
        _noiseSeed = 0x12345678;

        [self seedDefaultFaces];
        [self seedSmartHomeAndCameras];
        [self seedWeather];
        [self seedTimersAlarmsClocks];
        [self seedMediaAndSoundscapes];
        [self seedStocksCalendarRemindersRecipes];
        [self seedProfiles];
        [self seedCheckInAndIntercom];
        [self startTickLoop];
        [self refreshLiveWeather];
    }
    return self;
}

- (void)seedDefaultFaces {
    self.faces = [NSMutableArray array];
    for (NSInteger i = 0; i < HVFaceKindCount; i++) {
        HVFaceConfig *cfg = [HVFaceConfig new];
        cfg.identifier = [NSString stringWithFormat:@"face_%ld", (long)i];
        cfg.kind = (HVFaceKind)i;
        cfg.lookIndex = 0;
        cfg.styleIndex = (i == HVFaceKindHomeModular) ? 1 : 0; // Home Modular defaults to iconic 6-tile Hero layout!
        cfg.lookIndex = (i == HVFaceKindHomeModular) ? 2 : 0; // material3_light pearl wallpaper (ug_12)
        cfg.fontIndex = 0;
        [self.faces addObject:cfg];
    }
    self.activeFaceIndex = 0;
}

- (void)seedSmartHomeAndCameras {
    self.accessories = [NSMutableArray array];
    NSArray *defs = @[
        @[@"acc_thermo", @"Thermostat", @"Living Room", @"thermometer.medium", @(HVAccessoryKindThermostat), @YES, @68.0, [UIColor colorWithRed:1.0 green:0.58 blue:0.12 alpha:1.0]],
        @[@"acc_scene_morning", @"Morning Routine", @"Scene", @"sun.max.fill", @(HVAccessoryKindScene), @YES, @100.0, [UIColor colorWithRed:1.0 green:0.78 blue:0.18 alpha:1.0]],
        @[@"acc_lock_front", @"Door Lock", @"Front Door", @"lock.fill", @(HVAccessoryKindLock), @YES, @1.0, [UIColor colorWithRed:0.25 green:0.82 blue:0.48 alpha:1.0]],
        @[@"acc_light_entry", @"Lights", @"Entryway", @"light.recessed.fill", @(HVAccessoryKindLight), @YES, @85.0, [UIColor colorWithRed:1.0 green:0.84 blue:0.32 alpha:1.0]],
        @[@"acc_scene_night", @"Good Night", @"Scene", @"moon.stars.fill", @(HVAccessoryKindScene), @NO, @0.0, [UIColor colorWithRed:0.45 green:0.48 blue:1.0 alpha:1.0]],
        @[@"acc_light_kitchen", @"Island Pendant", @"Kitchen", @"lamp.ceiling.fill", @(HVAccessoryKindLight), @YES, @70.0, [UIColor colorWithRed:1.0 green:0.80 blue:0.30 alpha:1.0]],
        @[@"acc_blinds_living", @"Shades", @"Living Room", @"blinds.horizontal.open", @(HVAccessoryKindBlinds), @YES, @60.0, [UIColor colorWithRed:0.36 green:0.72 blue:0.98 alpha:1.0]],
        @[@"acc_fan_bed", @"Air Purifier", @"Bedroom", @"fan.fill", @(HVAccessoryKindFan), @NO, @40.0, [UIColor colorWithRed:0.30 green:0.82 blue:0.86 alpha:1.0]],
        @[@"acc_intercom", @"Intercom", @"All Rooms", @"waveform", @(HVAccessoryKindIntercom), @NO, @0.0, [UIColor colorWithRed:0.98 green:0.42 blue:0.38 alpha:1.0]]
    ];
    for (NSArray *d in defs) {
        HVHomeAccessory *a = [HVHomeAccessory new];
        a.identifier = d[0]; a.name = d[1]; a.room = d[2]; a.symbolName = d[3];
        a.kind = [d[4] integerValue]; a.isOn = [d[5] boolValue]; a.value = [d[6] doubleValue];
        a.accentColor = d[7];
        [self.accessories addObject:a];
    }

    self.cameras = [NSMutableArray array];
    NSArray *camDefs = @[
        @[@"cam_front", @"Front Doorbell", @"Entryway", [UIColor colorWithRed:0.36 green:0.60 blue:0.86 alpha:1], [UIColor colorWithRed:0.22 green:0.36 blue:0.24 alpha:1], @YES],
        @[@"cam_back",  @"Backyard Patio", @"Garden",   [UIColor colorWithRed:0.28 green:0.52 blue:0.72 alpha:1], [UIColor colorWithRed:0.18 green:0.32 blue:0.20 alpha:1], @NO],
        @[@"cam_drive", @"Driveway",       @"Exterior", [UIColor colorWithRed:0.22 green:0.28 blue:0.42 alpha:1], [UIColor colorWithRed:0.24 green:0.24 blue:0.26 alpha:1], @NO],
        @[@"cam_live",  @"Living Room",    @"Interior", [UIColor colorWithRed:0.46 green:0.40 blue:0.34 alpha:1], [UIColor colorWithRed:0.26 green:0.22 blue:0.18 alpha:1], @NO]
    ];
    for (NSArray *c in camDefs) {
        HVHomeCamera *cam = [HVHomeCamera new];
        cam.identifier = c[0]; cam.name = c[1]; cam.room = c[2];
        cam.skyColor = c[3]; cam.groundColor = c[4]; cam.motionDetected = [c[5] boolValue];
        [self.cameras addObject:cam];
    }
}

- (void)seedWeather {
    HVWeatherSnapshot *w = [HVWeatherSnapshot new];
    w.cityName = @"San Francisco";
    w.currentTempF = 65;
    w.highTempF = 72;
    w.lowTempF = 55;
    w.feelsLikeF = 64;
    w.conditionText = @"Mostly Sunny";
    w.symbolName = @"cloud.sun.fill";
    w.conditionCode = 1;
    w.humidityPercent = 53;
    w.windMPH = 2;
    w.aqi = 34;
    w.uvIndex = 5;
    w.sunriseText = @"6:48 AM";
    w.sunsetText = @"7:32 PM";
    w.moonPhase = @"Waxing Gibbous";
    w.hourly = @[
        @{@"h": @"Now", @"t": @64, @"sym": @"cloud.sun.fill"},
        @{@"h": @"1PM", @"t": @66, @"sym": @"sun.max.fill"},
        @{@"h": @"2PM", @"t": @68, @"sym": @"sun.max.fill"},
        @{@"h": @"3PM", @"t": @69, @"sym": @"sun.max.fill"},
        @{@"h": @"4PM", @"t": @67, @"sym": @"cloud.sun.fill"},
        @{@"h": @"5PM", @"t": @64, @"sym": @"cloud.sun.fill"},
        @{@"h": @"6PM", @"t": @61, @"sym": @"cloud.fill"},
        @{@"h": @"7PM", @"t": @58, @"sym": @"sunset.fill"}
    ];
    w.daily = @[
        @{@"d": @"Today", @"lo": @51, @"hi": @69, @"sym": @"cloud.sun.fill"},
        @{@"d": @"Tue",   @"lo": @50, @"hi": @72, @"sym": @"sun.max.fill"},
        @{@"d": @"Wed",   @"lo": @52, @"hi": @66, @"sym": @"cloud.rain.fill"},
        @{@"d": @"Thu",   @"lo": @49, @"hi": @68, @"sym": @"cloud.sun.fill"}
    ];
    self.weather = w;
}

- (void)refreshLiveWeather {
    NSURL *url = [NSURL URLWithString:@"https://api.open-meteo.com/v1/forecast?latitude=37.7749&longitude=-122.4194&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m&daily=temperature_2m_max,temperature_2m_min&temperature_unit=fahrenheit&wind_speed_unit=mph&timezone=auto"];
    if (!url) return;
    __weak typeof(self) weakSelf = self;
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithURL:url completionHandler:^(NSData *data, NSURLResponse *resp, NSError *err) {
        if (err || !data) return;
        NSDictionary *json = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
        NSDictionary *cur = json[@"current"];
        if (![cur isKindOfClass:[NSDictionary class]]) return;
        dispatch_async(dispatch_get_main_queue(), ^{
            HVWeatherSnapshot *w = weakSelf.weather;
            w.currentTempF = [cur[@"temperature_2m"] integerValue];
            w.feelsLikeF = [cur[@"apparent_temperature"] integerValue];
            w.humidityPercent = [cur[@"relative_humidity_2m"] integerValue];
            w.windMPH = [cur[@"wind_speed_10m"] integerValue];
            NSInteger code = [cur[@"weather_code"] integerValue];
            if (code == 0) { w.conditionText = @"Sunny"; w.symbolName = @"sun.max.fill"; w.conditionCode = 0; }
            else if (code <= 3) { w.conditionText = @"Partly Cloudy"; w.symbolName = @"cloud.sun.fill"; w.conditionCode = 1; }
            else if (code >= 51 && code <= 67) { w.conditionText = @"Rain"; w.symbolName = @"cloud.rain.fill"; w.conditionCode = 2; }
            else if (code >= 71 && code <= 77) { w.conditionText = @"Snow"; w.symbolName = @"cloud.snow.fill"; w.conditionCode = 3; }
            NSDictionary *daily = json[@"daily"];
            NSArray *hi = daily[@"temperature_2m_max"];
            NSArray *lo = daily[@"temperature_2m_min"];
            if (hi.count > 0 && lo.count > 0) {
                w.highTempF = [hi[0] integerValue];
                w.lowTempF = [lo[0] integerValue];
            }
            [weakSelf notifyDataUpdated];
        });
    }];
    [task resume];
}

- (void)seedTimersAlarmsClocks {
    self.timers = [NSMutableArray array];
    HVTimerItem *t1 = [HVTimerItem new];
    t1.identifier = @"timer_1"; t1.label = @"Soup Simmer"; t1.totalDuration = 15 * 60; t1.remaining = 10 * 60 + 56; t1.isRunning = NO;
    HVTimerItem *t2 = [HVTimerItem new];
    t2.identifier = @"timer_2"; t2.label = @"Tea Steep"; t2.totalDuration = 5 * 60; t2.remaining = 5 * 60; t2.isRunning = NO;
    [self.timers addObjectsFromArray:@[t1, t2]];

    self.alarms = [NSMutableArray array];
    NSArray *alDefs = @[
        @[@"al_1", @7, @0,  @"Wake up ☀️",   @"Every day", @YES],
        @[@"al_2", @20, @15,@"Water plants 🪴", @"Every Tuesday", @YES],
        @[@"al_3", @22, @15,@"Wind Down",    @"Weeknights", @NO]
    ];
    for (NSArray *a in alDefs) {
        HVAlarmItem *item = [HVAlarmItem new];
        item.identifier = a[0]; item.hour = [a[1] integerValue]; item.minute = [a[2] integerValue];
        item.label = a[3]; item.repeatSummary = a[4]; item.enabled = [a[5] boolValue];
        [self.alarms addObject:item];
    }

    // World Clock app reference order (ug_09): Cupertino, New York, Geneva, Shanghai
    self.worldCities = @[
        @{@"city": @"Cupertino", @"tz": @"America/Los_Angeles", @"abbr": @"CUP"},
        @{@"city": @"New York",  @"tz": @"America/New_York",    @"abbr": @"NYC"},
        @{@"city": @"Geneva",    @"tz": @"Europe/Zurich",       @"abbr": @"GVA"},
        @{@"city": @"Shanghai",  @"tz": @"Asia/Shanghai",       @"abbr": @"SHA"}
    ];
}

- (void)seedMediaAndSoundscapes {
    self.musicLibrary = @[
        @{@"title": @"Fever Dream", @"artist": @"Alex Warren", @"album": @"You'll Be Alright, Kid", @"c1": [UIColor colorWithRed:0.18 green:0.38 blue:0.64 alpha:1], @"c2": [UIColor colorWithRed:0.52 green:0.74 blue:0.92 alpha:1]},
        @{@"title": @"Midnight Glass", @"artist": @"Solarium Trio", @"album": @"Ambient Sessions", @"c1": [UIColor colorWithRed:0.36 green:0.18 blue:0.58 alpha:1], @"c2": [UIColor colorWithRed:0.86 green:0.36 blue:0.62 alpha:1]},
        @{@"title": @"Golden Hour", @"artist": @"Pacific Coast", @"album": @"Coastline", @"c1": [UIColor colorWithRed:0.82 green:0.42 blue:0.18 alpha:1], @"c2": [UIColor colorWithRed:0.98 green:0.76 blue:0.34 alpha:1]}
    ];
    self.currentTrackIndex = 0;
    self.nowPlayingTitle = self.musicLibrary[0][@"title"];
    self.nowPlayingArtist = self.musicLibrary[0][@"artist"];
    self.nowPlayingAlbum = self.musicLibrary[0][@"album"];
    self.trackProgress = 0.38;

    self.podcastEpisodes = @[
        @{@"show": @"Design Matters", @"episode": @"Liquid Interfaces & Optical Materials", @"remaining": @"24m left", @"color": [UIColor colorWithRed:0.56 green:0.24 blue:0.88 alpha:1]},
        @{@"show": @"The Daily Dish", @"episode": @"Autumn Soups in 30 Minutes", @"remaining": @"18m left", @"color": [UIColor colorWithRed:0.88 green:0.38 blue:0.22 alpha:1]}
    ];
    self.currentPodcastIndex = 0;

    // Real SoundScapes scenes shipped in the firmware (SSResourceLocator.framework audio + SoundScapesApp icons).
    self.soundscapes = @[
        @{@"id": @"rain",       @"title": @"Rain",        @"symbol": @"cloud.rain.fill",   @"color": [UIColor colorWithRed:0.24 green:0.56 blue:0.88 alpha:1], @"scene": @0},
        @{@"id": @"ocean",      @"title": @"Ocean",       @"symbol": @"water.waves",       @"color": [UIColor colorWithRed:0.10 green:0.58 blue:0.72 alpha:1], @"scene": @1},
        @{@"id": @"fire",       @"title": @"Fireplace",   @"symbol": @"flame.fill",        @"color": [UIColor colorWithRed:0.95 green:0.40 blue:0.12 alpha:1], @"scene": @2},
        @{@"id": @"stream",     @"title": @"Stream",      @"symbol": @"drop.fill",         @"color": [UIColor colorWithRed:0.18 green:0.72 blue:0.76 alpha:1], @"scene": @3},
        @{@"id": @"forest",     @"title": @"Forest",      @"symbol": @"leaf.fill",         @"color": [UIColor colorWithRed:0.24 green:0.64 blue:0.38 alpha:1], @"scene": @4},
        @{@"id": @"night",      @"title": @"Night",       @"symbol": @"moon.stars.fill",   @"color": [UIColor colorWithRed:0.24 green:0.28 blue:0.64 alpha:1], @"scene": @5},
        @{@"id": @"whitenoise", @"title": @"Soft Noise",  @"symbol": @"waveform",          @"color": [UIColor colorWithRed:0.42 green:0.48 blue:0.58 alpha:1], @"scene": @6}
    ];
    self.activeSoundscapeIndex = 0;
}

- (void)seedStocksCalendarRemindersRecipes {
    NSMutableArray *st = [NSMutableArray array];
    NSArray *stDefs = @[
        @[@"AAPL", @"Apple Inc.",      @248.62, @1.84,  @[@241, @242.5, @242, @244.1, @243.8, @245.5, @246.2, @247.0, @246.4, @248.1, @248.6]],
        @[@"NVDA", @"NVIDIA Corp.",    @142.30, @2.95,  @[@136, @137.2, @138.0, @137.5, @139.2, @140.1, @139.8, @141.0, @141.7, @142.3]],
        @[@"MSFT", @"Microsoft",       @454.18, @0.62,  @[@450, @451.2, @450.8, @452.0, @451.6, @453.1, @452.9, @453.8, @454.2]],
        @[@"GOOG", @"Alphabet",        @196.45, @-0.48, @[@198, @197.8, @198.1, @197.4, @197.0, @196.8, @197.1, @196.6, @196.45]],
        @[@"TSLA", @"Tesla Inc.",      @312.80, @3.12,  @[@301, @303.5, @302.8, @306.0, @307.4, @308.9, @310.2, @311.5, @312.8]]
    ];
    for (NSArray *s in stDefs) {
        HVStockQuote *q = [HVStockQuote new];
        q.symbol = s[0]; q.company = s[1]; q.price = [s[2] doubleValue]; q.changePercent = [s[3] doubleValue]; q.sparkline = s[4];
        [st addObject:q];
    }
    self.stocks = st;

    self.calendarEvents = [NSMutableArray array];
    NSArray *evDefs = @[
        @[@"Design Review", @"10:30 – 11:15 AM", @"Studio A", [UIColor colorWithRed:0.20 green:0.56 blue:1.0 alpha:1]],
        @[@"Lunch w/ Maya", @"12:30 – 1:30 PM",  @"Caffe Macs", [UIColor colorWithRed:0.25 green:0.78 blue:0.42 alpha:1]],
        @[@"HomeKit Sync",  @"3:00 – 3:45 PM",   @"Living Room", [UIColor colorWithRed:1.0 green:0.60 blue:0.12 alpha:1]],
        @[@"Dinner Prep",   @"6:30 – 7:30 PM",   @"Kitchen", [UIColor colorWithRed:0.95 green:0.32 blue:0.46 alpha:1]]
    ];
    for (NSArray *e in evDefs) {
        HVCalendarEvent *ev = [HVCalendarEvent new];
        ev.title = e[0]; ev.timeRange = e[1]; ev.location = e[2]; ev.calendarColor = e[3];
        [self.calendarEvents addObject:ev];
    }

    self.reminders = [NSMutableArray array];
    NSArray *remDefs = @[
        @[@"Water patio plants", @"Today, 5:00 PM", @NO],
        @[@"Pick up sourdough loaf", @"Today, 6:00 PM", @NO],
        @[@"Order espresso beans", @"Tomorrow", @YES],
        @[@"Replace air purifier filter", @"Friday", @NO]
    ];
    for (NSArray *r in remDefs) {
        HVReminderItem *item = [HVReminderItem new];
        item.title = r[0]; item.dueText = r[1]; item.completed = [r[2] boolValue];
        [self.reminders addObject:item];
    }

    HVRecipeItem *soup = [HVRecipeItem new];
    soup.title = @"Butternut Squash Soup";
    soup.subtitle = @"Home Cookbook • 35 min • Serves 4";
    soup.accentColor = [UIColor colorWithRed:0.94 green:0.52 blue:0.10 alpha:1];
    soup.ingredients = @[@"1 medium butternut squash, cubed", @"1 yellow onion & 3 cloves garlic", @"4 cups vegetable broth", @"1 tbsp fresh sage & olive oil", @"1/2 cup coconut cream"];
    soup.steps = @[
        @{@"text": @"Sauté diced onion and garlic in olive oil over medium heat until translucent.", @"timer": @300},
        @{@"text": @"Add cubed squash, fresh sage, and vegetable broth. Bring to a boil, then simmer.", @"timer": @900},
        @{@"text": @"Blend until silky smooth, swirl in cream, and top with toasted pepitas.", @"timer": @180}
    ];
    HVRecipeItem *pasta = [HVRecipeItem new];
    pasta.title = @"Lemon Ricotta Pasta";
    pasta.subtitle = @"Weeknight Kitchen • 20 min • Serves 2";
    pasta.accentColor = [UIColor colorWithRed:0.92 green:0.76 blue:0.18 alpha:1];
    pasta.ingredients = @[@"250g rigatoni", @"1 cup whole-milk ricotta", @"Zest & juice of 1 Meyer lemon", @"1/2 cup grated Parmigiano", @"Fresh basil & cracked pepper"];
    pasta.steps = @[
        @{@"text": @"Boil salted water and cook rigatoni until al dente.", @"timer": @600},
        @{@"text": @"Whisk ricotta, lemon zest, Parmigiano, and 1/2 cup pasta water.", @"timer": @120},
        @{@"text": @"Toss pasta with sauce and finish with basil leaves.", @"timer": @60}
    ];
    self.recipes = @[soup, pasta];
}

- (void)seedProfiles {
    HVUserProfile *p1 = [HVUserProfile new];
    p1.identifier = @"u_alex"; p1.displayName = @"Alex"; p1.initials = @"A"; p1.avatarColor = [UIColor colorWithRed:0.22 green:0.56 blue:0.98 alpha:1];
    HVUserProfile *p2 = [HVUserProfile new];
    p2.identifier = @"u_maya"; p2.displayName = @"Maya"; p2.initials = @"M"; p2.avatarColor = [UIColor colorWithRed:0.92 green:0.34 blue:0.56 alpha:1];
    HVUserProfile *p3 = [HVUserProfile new];
    p3.identifier = @"u_guest"; p3.displayName = @"Guest"; p3.initials = @"G"; p3.avatarColor = [UIColor colorWithRed:0.46 green:0.50 blue:0.56 alpha:1]; p3.isGuest = YES;
    self.profiles = @[p1, p2, p3];
    self.activeProfileIndex = 0;
}

- (void)seedCheckInAndIntercom {
    self.checkInDestination = @"Home";
    self.checkInContactName = @"Maya";
    self.checkInETAMinutes = 18;
    self.checkInActive = NO;
    self.intercomRooms = @[
        @{@"name": @"Everywhere", @"symbol": @"house.fill", @"detail": @"All HomePods"},
        @{@"name": @"Kitchen", @"symbol": @"fork.knife", @"detail": @"HomePod mini"},
        @{@"name": @"Living Room", @"symbol": @"sofa.fill", @"detail": @"HomePod"},
        @{@"name": @"Bedroom", @"symbol": @"bed.double.fill", @"detail": @"HomePod mini"}
    ];
    self.intercomAnnouncements = [NSMutableArray arrayWithObjects:
        @{@"room": @"Kitchen", @"text": @"Dinner is ready!", @"time": @"6:42 PM", @"from": @"Alex"},
        @{@"room": @"Everywhere", @"text": @"Heading out for a walk.", @"time": @"5:15 PM", @"from": @"Maya"},
        nil];
    self.intercomRoomIndex = 0;
    self.intercomTalking = NO;
}

- (void)startCheckInTo:(NSString *)destination contact:(NSString *)contact etaMinutes:(NSInteger)minutes {
    self.checkInDestination = destination.length ? destination : @"Home";
    self.checkInContactName = contact.length ? contact : @"Maya";
    self.checkInETAMinutes = MAX(1, minutes);
    self.checkInArrivalDate = [NSDate dateWithTimeIntervalSinceNow:self.checkInETAMinutes * 60.0];
    self.checkInActive = YES;
    [[HVFirmwareSound shared] playUISound:@"home_device_notification" volume:0.8f];
    [self notifyDataUpdated];
}

- (void)cancelCheckIn {
    self.checkInActive = NO;
    self.checkInArrivalDate = nil;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.6f];
    [self notifyDataUpdated];
}

- (void)sendIntercomAnnouncement:(NSString *)text toRoomIndex:(NSInteger)roomIndex {
    NSString *trimmed = [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) return;
    NSInteger idx = MAX(0, MIN(roomIndex, (NSInteger)self.intercomRooms.count - 1));
    NSDictionary *room = self.intercomRooms[idx];
    NSDateFormatter *df = [NSDateFormatter new]; df.dateFormat = @"h:mm a";
    NSDictionary *item = @{@"room": room[@"name"], @"text": trimmed, @"time": [df stringFromDate:[NSDate date]],
                           @"from": self.activeProfile.displayName ?: @"Alex"};
    [self.intercomAnnouncements insertObject:item atIndex:0];
    self.intercomRoomIndex = idx;
    [[HVFirmwareSound shared] playBundledSoundFile:@"Intercom_mic_open-Announce.wav" volume:0.9f];
    [self notifyDataUpdated];
}

- (HVUserProfile *)activeProfile {
    if (self.activeProfileIndex >= 0 && self.activeProfileIndex < (NSInteger)self.profiles.count) {
        return self.profiles[self.activeProfileIndex];
    }
    return self.profiles.firstObject;
}

- (void)startTickLoop {
    __weak typeof(self) weakSelf = self;
    self.countdownTimer = [NSTimer scheduledTimerWithTimeInterval:1.0 repeats:YES block:^(NSTimer * _Nonnull timer) {
        BOOL changed = NO;
        for (HVTimerItem *t in weakSelf.timers) {
            if (t.isRunning) {
                t.remaining = MAX(0, t.remaining - 1.0);
                if (t.remaining <= 0) {
                    t.isRunning = NO;
                    [[HVFirmwareSound shared] playUISound:@"alarm" volume:0.85f];
                }
                changed = YES;
            }
        }
        if (weakSelf.isMusicPlaying) {
            weakSelf.trackProgress += 0.005;
            if (weakSelf.trackProgress >= 1.0) weakSelf.trackProgress = 0.0;
            changed = YES;
        }
        if (weakSelf.checkInActive && weakSelf.checkInArrivalDate && [weakSelf.checkInArrivalDate timeIntervalSinceNow] <= 0) {
            weakSelf.checkInActive = NO;
            weakSelf.checkInArrivalDate = nil;
            changed = YES;
        }
        if (changed) {
            [[NSNotificationCenter defaultCenter] postNotificationName:HVDataEngineTimerTickNotification object:weakSelf];
        }
    }];
    [[NSRunLoop mainRunLoop] addTimer:self.countdownTimer forMode:NSRunLoopCommonModes];
}

#pragma mark - Timers

- (HVTimerItem *)startNewTimerWithLabel:(NSString *)label duration:(NSTimeInterval)duration {
    HVTimerItem *t = [HVTimerItem new];
    t.identifier = [[NSUUID UUID] UUIDString];
    t.label = label.length ? label : @"Timer";
    t.totalDuration = MAX(10, duration);
    t.remaining = t.totalDuration;
    t.isRunning = YES;
    [self.timers insertObject:t atIndex:0];
    [[HVFirmwareSound shared] playUISound:@"Tink" volume:0.7f];
    [self notifyDataUpdated];
    return t;
}

- (void)toggleTimer:(HVTimerItem *)timer {
    if (timer.remaining <= 0) timer.remaining = timer.totalDuration;
    timer.isRunning = !timer.isRunning;
    [[HVFirmwareSound shared] playUISound:(timer.isRunning ? @"Tink" : @"Tock") volume:0.6f];
    [self notifyDataUpdated];
}

- (void)resetTimer:(HVTimerItem *)timer {
    timer.isRunning = NO;
    timer.remaining = timer.totalDuration;
    [self notifyDataUpdated];
}

- (nullable HVTimerItem *)activeRunningTimer {
    for (HVTimerItem *t in self.timers) {
        if (t.isRunning) return t;
    }
    return nil;
}

#pragma mark - Media & Procedural AVAudioEngine Soundscapes

- (void)toggleMusicPlayback {
    self.isMusicPlaying = !self.isMusicPlaying;
    if (self.isMusicPlaying && self.isSoundscapePlaying) { self.isSoundscapePlaying = NO; [self.soundscapePlayer stop]; if (self.audioEngine.isRunning) [self.audioEngine stop]; }
    if (self.isMusicPlaying) {
        self.isPodcastPlaying = NO;
        [self stopSoundscape];
    }
    [self notifyDataUpdated];
}

- (void)nextMusicTrack {
    self.currentTrackIndex = (self.currentTrackIndex + 1) % (NSInteger)self.musicLibrary.count;
    NSDictionary *tr = self.musicLibrary[self.currentTrackIndex];
    self.nowPlayingTitle = tr[@"title"];
    self.nowPlayingArtist = tr[@"artist"];
    self.nowPlayingAlbum = tr[@"album"];
    self.trackProgress = 0.0;
    [self notifyDataUpdated];
}

- (void)previousMusicTrack {
    self.currentTrackIndex = (self.currentTrackIndex - 1 + (NSInteger)self.musicLibrary.count) % (NSInteger)self.musicLibrary.count;
    NSDictionary *tr = self.musicLibrary[self.currentTrackIndex];
    self.nowPlayingTitle = tr[@"title"];
    self.nowPlayingArtist = tr[@"artist"];
    self.nowPlayingAlbum = tr[@"album"];
    self.trackProgress = 0.0;
    [self notifyDataUpdated];
}

- (void)togglePodcastPlayback {
    self.isPodcastPlaying = !self.isPodcastPlaying;
    if (self.isPodcastPlaying) {
        self.isMusicPlaying = NO;
        [self stopSoundscape];
    }
    [self notifyDataUpdated];
}

- (void)toggleSoundscapeAtIndex:(NSInteger)index {
    if (self.isSoundscapePlaying && self.activeSoundscapeIndex == index) {
        [self stopSoundscape];
        return;
    }
    self.activeSoundscapeIndex = MAX(0, MIN(index, (NSInteger)self.soundscapes.count - 1));
    self.isSoundscapePlaying = YES;
    self.isMusicPlaying = NO;
    self.isPodcastPlaying = NO;
    if (![self startOriginalSoundscapeAudio]) {
        [self startProceduralAudioEngine];
    }
    [self notifyDataUpdated];
}

- (BOOL)startOriginalSoundscapeAudio {
    // Original SoundScapes source recordings extracted from SSResourceLocator.framework.
    NSArray<NSString *> *files = @[@"rain", @"ocean", @"fireplace", @"stream", @"forest", @"night", @"whitenoise"];
    NSString *fid = files[(NSUInteger)MAX(0, self.activeSoundscapeIndex) % files.count];
    NSString *path = [[NSBundle mainBundle] pathForResource:[@"Sounds/SoundScapes/" stringByAppendingString:fid] ofType:@"m4a"];
    if (!path) return NO;
    AVAudioSession *session = [AVAudioSession sharedInstance];
    [session setCategory:AVAudioSessionCategoryPlayback withOptions:AVAudioSessionCategoryOptionMixWithOthers error:nil];
    [session setActive:YES error:nil];
    if (self.audioEngine.isRunning) [self.audioEngine stop];
    [self.soundscapePlayer stop];
    NSError *err = nil;
    self.soundscapePlayer = [[AVAudioPlayer alloc] initWithContentsOfURL:[NSURL fileURLWithPath:path] error:&err];
    if (!self.soundscapePlayer) return NO;
    self.soundscapePlayer.numberOfLoops = -1;
    self.soundscapePlayer.volume = (float)MAX(0.0, MIN(1.0, self.volume)) * 0.9f;
    [self.soundscapePlayer prepareToPlay];
    return [self.soundscapePlayer play];
}

- (void)stopSoundscape {
    self.isSoundscapePlaying = NO;
    [self.soundscapePlayer stop];
    self.soundscapePlayer = nil;
    if (self.audioEngine.isRunning) {
        [self.audioEngine stop];
    }
    [self notifyDataUpdated];
}

- (void)setVolume:(CGFloat)volume {
    _volume = MAX(0.0, MIN(1.0, volume));
    self.soundscapePlayer.volume = (float)_volume * 0.9f;
}

- (void)startProceduralAudioEngine {
    AVAudioSession *session = [AVAudioSession sharedInstance];
    [session setCategory:AVAudioSessionCategoryPlayback withOptions:AVAudioSessionCategoryOptionMixWithOthers error:nil];
    [session setActive:YES error:nil];

    if (!self.audioEngine) {
        self.audioEngine = [[AVAudioEngine alloc] init];
        AVAudioFormat *fmt = [[AVAudioFormat alloc] initStandardFormatWithSampleRate:44100.0 channels:2];
        __weak typeof(self) weakSelf = self;
        self.soundscapeNode = [[AVAudioSourceNode alloc] initWithFormat:fmt renderBlock:^OSStatus(BOOL *isSilence, const AudioTimeStamp *timestamp, AVAudioFrameCount frameCount, AudioBufferList *outputData) {
            HVDataEngine *strong = weakSelf;
            if (!strong || !strong.isSoundscapePlaying || strong.silentMode) {
                *isSilence = YES;
                for (UInt32 c = 0; c < outputData->mNumberBuffers; c++) {
                    memset(outputData->mBuffers[c].mData, 0, outputData->mBuffers[c].mDataByteSize);
                }
                return noErr;
            }
            float *outL = (float *)outputData->mBuffers[0].mData;
            float *outR = outputData->mNumberBuffers > 1 ? (float *)outputData->mBuffers[1].mData : outL;
            NSInteger scene = strong.activeSoundscapeIndex;
            float gain = (float)strong.volume * 0.22f;
            uint32_t seed = strong.noiseSeed;
            float lpL = strong.lpStateL, lpR = strong.lpStateR;
            float lp2L = strong.lp2StateL, lp2R = strong.lp2StateR;
            double ph = strong.audioPhase;

            // Cutoff coefficient tailored to each Soundscape (Rain / Ocean / Fire / Stream / Forest / Night / Noise)
            float cutoff = (scene == 7) ? 0.035f : (scene == 1 ? 0.06f : (scene == 2 ? 0.09f : (scene == 0 ? 0.18f : 0.12f)));
            for (AVAudioFrameCount i = 0; i < frameCount; i++) {
                seed = seed * 1664525u + 1013904223u;
                float wL = ((float)(seed >> 8) / 16777216.0f) * 2.0f - 1.0f;
                seed = seed * 1664525u + 1013904223u;
                float wR = ((float)(seed >> 8) / 16777216.0f) * 2.0f - 1.0f;
                lpL += cutoff * (wL - lpL);
                lpR += cutoff * (wR - lpR);
                lp2L += (cutoff * 0.45f) * (lpL - lp2L);
                lp2R += (cutoff * 0.45f) * (lpR - lp2R);
                ph += 1.0 / 44100.0;

                float mod = 1.0f;
                if (scene == 1) { // Slow ocean surf envelope
                    mod = 0.45f + 0.55f * (0.5f + 0.5f * (float)sin(ph * 0.72));
                } else if (scene == 2) { // Fireplace gentle crackle
                    float crackle = (fabsf(wL) > 0.996f) ? (wL * 1.4f) : 0.0f;
                    outL[i] = (lp2L * 1.3f + crackle) * gain;
                    outR[i] = (lp2R * 1.3f + crackle * 0.6f) * gain;
                    continue;
                } else if (scene == 5) { // Night gentle harmonic cricket shimmer
                    float chirp = (float)sin(ph * 26000.0) * (float)(sin(ph * 8.0) > 0.6 ? 0.04 : 0.0);
                    outL[i] = (lp2L * 0.6f + chirp) * gain;
                    outR[i] = (lp2R * 0.6f + chirp * 0.8f) * gain;
                    continue;
                }
                outL[i] = lp2L * mod * gain;
                outR[i] = lp2R * mod * gain;
            }
            strong.noiseSeed = seed;
            strong.lpStateL = lpL; strong.lpStateR = lpR;
            strong.lp2StateL = lp2L; strong.lp2StateR = lp2R;
            strong.audioPhase = ph;
            return noErr;
        }];
        [self.audioEngine attachNode:self.soundscapeNode];
        [self.audioEngine connect:self.soundscapeNode to:self.audioEngine.mainMixerNode format:fmt];
    }
    if (!self.audioEngine.isRunning) {
        [self.audioEngine startAndReturnError:nil];
    }
}

#pragma mark - Actions & HomeKit Bridge

- (void)toggleAccessory:(HVHomeAccessory *)acc {
    acc.isOn = !acc.isOn;
    [[HVFirmwareSound shared] playUISound:(acc.isOn ? @"Tink" : @"Tock") volume:0.45f];
    if (acc.kind == HVAccessoryKindScene && [acc.name isEqualToString:@"Good Night"]) {
        for (HVHomeAccessory *other in self.accessories) {
            if (other.kind == HVAccessoryKindLight) other.isOn = NO;
            if (other.kind == HVAccessoryKindLock) other.isOn = YES;
        }
    }
    [self notifyDataUpdated];
}

- (void)adjustThermostat:(HVHomeAccessory *)thermostat delta:(CGFloat)delta {
    thermostat.value = MAX(58.0, MIN(82.0, thermostat.value + delta));
    thermostat.isOn = YES;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.35f];
    [self notifyDataUpdated];
}

- (void)selectProfileAtIndex:(NSInteger)index {
    self.activeProfileIndex = MAX(0, MIN(index, (NSInteger)self.profiles.count - 1));
    [[HVFirmwareSound shared] playUISound:@"home_device_user_switch" volume:0.8f];
    self.privacyShroudLocked = self.activeProfile.isGuest;
    [self notifySystemStateChanged];
}

- (void)setBrightness:(CGFloat)brightness {
    _brightness = MAX(0.05, MIN(1.0, brightness));
    [UIScreen mainScreen].brightness = _brightness;
    [self notifySystemStateChanged];
}

- (void)setRedNightMode:(BOOL)redNightMode {
    _redNightMode = redNightMode;
    [HVMetalEngine shared].redNightModeEnabled = redNightMode;
    [self notifySystemStateChanged];
}

- (void)enableHomeKitBridge {
    if (self.homeManager) return;
    self.homeKitEnabled = YES;
    self.homeManager = [[HMHomeManager alloc] init];
    self.homeManager.delegate = self;
    [self notifySystemStateChanged];
}

- (void)homeManagerDidUpdateHomes:(HMHomeManager *)manager {
    HMHome *primary = manager.primaryHome ?: manager.homes.firstObject;
    if (!primary || primary.accessories.count == 0) return;
    NSMutableArray<HVHomeAccessory *> *imported = [NSMutableArray array];
    for (HMAccessory *ha in primary.accessories) {
        HVHomeAccessory *acc = [HVHomeAccessory new];
        acc.identifier = ha.uniqueIdentifier.UUIDString;
        acc.name = ha.name;
        acc.room = ha.room.name ?: @"Home";
        acc.symbolName = @"lightbulb.fill";
        acc.kind = HVAccessoryKindLight;
        acc.isOn = ha.isReachable;
        acc.value = 80.0;
        acc.accentColor = [UIColor colorWithRed:1.0 green:0.80 blue:0.24 alpha:1];
        [imported addObject:acc];
        if (imported.count >= 9) break;
    }
    if (imported.count > 0) {
        self.accessories = imported;
        [self notifyDataUpdated];
    }
}

- (void)notifySystemStateChanged {
    [[NSNotificationCenter defaultCenter] postNotificationName:HVDataEngineSystemStateDidChangeNotification object:self];
}

- (void)notifyDataUpdated {
    [[NSNotificationCenter defaultCenter] postNotificationName:HVDataEngineDidUpdateNotification object:self];
}

@end
