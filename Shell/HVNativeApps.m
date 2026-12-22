#import "HVNativeApps.h"

#pragma mark - Helpers

static UIColor *HVHex(uint32_t hex, CGFloat alpha) {
    return [UIColor colorWithRed:((hex >> 16) & 0xFF) / 255.0
                           green:((hex >> 8) & 0xFF) / 255.0
                            blue:(hex & 0xFF) / 255.0
                           alpha:alpha];
}

static UILabel *HVNativeLabel(NSString *text, CGFloat size, UIFontWeight weight, UIColor *color) {
    UILabel *l = [[UILabel alloc] init];
    l.text = text;
    l.font = [UIFont systemFontOfSize:size weight:weight];
    l.textColor = color;
    l.backgroundColor = [UIColor clearColor];
    return l;
}

static CAGradientLayer *HVNativeGradient(NSArray<UIColor *> *colors, CGPoint start, CGPoint end) {
    CAGradientLayer *g = [CAGradientLayer layer];
    NSMutableArray *cg = [NSMutableArray array];
    for (UIColor *c in colors) [cg addObject:(id)c.CGColor];
    g.colors = cg;
    g.startPoint = start;
    g.endPoint = end;
    return g;
}

static UIButton *HVNativeIconButton(NSString *symbol, CGFloat pointSize, UIColor *tint, id target, SEL action) {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    UIImageSymbolConfiguration *cfg = [UIImageSymbolConfiguration configurationWithPointSize:pointSize weight:UIImageSymbolWeightSemibold];
    [b setImage:[UIImage systemImageNamed:symbol withConfiguration:cfg] forState:UIControlStateNormal];
    b.tintColor = tint;
    b.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.16];
    b.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.22].CGColor;
    b.layer.borderWidth = 1.0;
    if (target) [b addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    return b;
}

static UIButton *HVNativeTextButton(NSString *title, UIFontWeight weight, UIColor *bg, UIColor *fg, id target, SEL action) {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    [b setTitle:title forState:UIControlStateNormal];
    [b setTitleColor:fg forState:UIControlStateNormal];
    b.titleLabel.font = [UIFont systemFontOfSize:14.0 weight:weight];
    b.backgroundColor = bg;
    [HVDesignTokens applySquircleRadius:18.0 toLayer:b.layer];
    if (target) [b addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    return b;
}

static UITextField *HVNativeTextField(NSString *placeholder) {
    UITextField *tf = [[UITextField alloc] init];
    tf.placeholder = placeholder;
    tf.textColor = [UIColor whiteColor];
    tf.font = [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];
    tf.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.10];
    tf.layer.cornerRadius = 18.0;
    tf.layer.cornerCurve = kCACornerCurveContinuous;
    tf.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.16].CGColor;
    tf.layer.borderWidth = 1.0;
    tf.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 14, 36)];
    tf.leftViewMode = UITextFieldViewModeAlways;
    tf.returnKeyType = UIReturnKeySend;
    tf.autocorrectionType = UITextAutocorrectionTypeNo;
    return tf;
}

#pragma mark - HVExtrasStore

@implementation HVExtrasStore

+ (instancetype)shared {
    static HVExtrasStore *inst;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ inst = [[HVExtrasStore alloc] init]; });
    return inst;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _faceTimeConnected = YES;
        _faceTimeVideoOn = YES;
        _faceTimeCenterStage = YES;
        _tvPowered = YES;
        _tvInputIndex = 0;
        _tvVolume = 42;
        _tvPlaying = NO;
        _singTrackIndex = 0;
        _singPlaying = NO;
        _mirrorFilterIndex = 0;
        _mirrorCenterStage = YES;
        [self seedThreads];
        [self seedFindMy];
    }
    return self;
}

- (void)seedThreads {
    _threads = [NSMutableArray array];
    NSArray *defs = @[
        @[@"Maya Chen", @"MC", [UIColor systemPinkColor], @[
            @[@"Are we still on for dinner at 7?", @NO, @"5:42 PM"],
            @[@"Yes! I’m picking up the sourdough on the way.", @YES, @"5:44 PM"],
            @[@"Perfect. The kitchen display says the soup timer has 10 minutes left 😋", @NO, @"5:47 PM"]
        ]],
        @[@"Mom", @"M", [UIColor systemOrangeColor], @[
            @[@"Call me when you get home, sweetheart.", @NO, @"3:12 PM"],
            @[@"Will do! Starting a Check In so you’ll know when I arrive.", @YES, @"3:18 PM"]
        ]],
        @[@"Home", @"H", [UIColor systemGreenColor], @[
            @[@"Front Door: Package detected.", @NO, @"2:01 PM"],
            @[@"Good Night scene ran automatically at 10:30 PM.", @NO, @"Yesterday"]
        ]],
        @[@"Design Team", @"DT", [UIColor systemBlueColor], @[
            @[@"The Liquid Glass prototypes are ready for review.", @NO, @"11:20 AM"],
            @[@"Opening the HomeView dashboard on the wall display now.", @YES, @"11:26 AM"]
        ]]
    ];
    for (NSArray *d in defs) {
        NSMutableArray *msgs = [NSMutableArray array];
        for (NSArray *m in d[3]) [msgs addObject:[@{@"text": m[0], @"fromMe": m[1], @"time": m[2]} mutableCopy]];
        [_threads addObject:[@{@"name": d[0], @"initials": d[1], @"color": d[2], @"messages": msgs} mutableCopy]];
    }
}

- (void)seedFindMy {
    _findMyItems = @[
        @{@"name": @"AirPods Pro", @"symbol": @"airpodspro", @"detail": @"Home · Living Room", @"distance": @"12 ft", @"color": [UIColor systemGrayColor], @"x": @0.62, @"y": @0.36},
        @{@"name": @"Keys", @"symbol": @"key.fill", @"detail": @"Kitchen counter", @"distance": @"45 ft", @"color": [UIColor systemOrangeColor], @"x": @0.30, @"y": @0.58},
        @{@"name": @"Backpack", @"symbol": @"backpack.fill", @"detail": @"Blue Bottle Coffee", @"distance": @"0.3 mi", @"color": [UIColor systemBlueColor], @"x": @0.74, @"y": @0.70},
        @{@"name": @"Maya", @"symbol": @"person.fill", @"detail": @"Cupertino", @"distance": @"1.2 mi", @"color": [UIColor systemPinkColor], @"x": @0.22, @"y": @0.28}
    ];
    _findMySelectedIndex = 0;
}

@end

#pragma mark - Base Native App Controller

@interface HVNativeAppViewController ()
@property (nonatomic, strong) CAGradientLayer *bgGradient;
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) UIButton *closeButton;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIView *redTint;
@property (nonatomic, assign) CFTimeInterval lastTickTime;
@end

@implementation HVNativeAppViewController

- (instancetype)initWithAppIdentifier:(NSString *)appIdentifier title:(NSString *)title {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _appIdentifier = [appIdentifier copy];
        _appTitle = [title copy];
        _lastTickTime = CACurrentMediaTime();
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.view.clipsToBounds = YES;

    _bgGradient = HVNativeGradient(@[HVHex(0x10131A, 1), HVHex(0x1C2130, 1), HVHex(0x0B0D12, 1)],
                                   CGPointMake(0, 0), CGPointMake(1, 1));
    [self.view.layer addSublayer:_bgGradient];

    _contentView = [[UIView alloc] init];
    _contentView.backgroundColor = [UIColor clearColor];
    _contentView.clipsToBounds = YES;
    [self.view addSubview:_contentView];

    _closeButton = HVNativeIconButton(@"xmark", 15, [UIColor whiteColor], self, @selector(closeTapped));
    _closeButton.layer.cornerRadius = 18.0;
    [self.view addSubview:_closeButton];

    _titleLabel = HVNativeLabel(self.appTitle, 19, UIFontWeightBold, [UIColor whiteColor]);
    _titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:_titleLabel];

    _redTint = [[UIView alloc] init];
    _redTint.backgroundColor = [UIColor colorWithRed:0.55 green:0.02 blue:0.0 alpha:0.34];
    _redTint.userInteractionEnabled = NO;
    _redTint.hidden = YES;
    [self.view addSubview:_redTint];

    _redNightMode = [HVDataEngine shared].redNightMode;
    _redTint.hidden = !_redNightMode;

    [self buildContent];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(dataDidUpdate) name:HVDataEngineDidUpdateNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(systemStateDidChange) name:HVDataEngineSystemStateDidChangeNotification object:nil];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)dataDidUpdate {}
- (void)systemStateDidChange {
    self.redNightMode = [HVDataEngine shared].redNightMode;
    self.redTint.hidden = !self.redNightMode;
}

- (void)closeTapped {
    if (self.onClose) self.onClose();
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect b = self.view.bounds;
    self.bgGradient.frame = b;
    self.closeButton.frame = CGRectMake(46, 23, 36, 36);
    self.titleLabel.frame = CGRectMake(90, 26, MAX(10, b.size.width - 180), 28);
    self.contentView.frame = CGRectMake(0, 66, b.size.width, MAX(10, b.size.height - 66));
    self.redTint.frame = b;
    [self.view bringSubviewToFront:self.redTint];
    [self layoutContentInBounds:self.contentView.bounds];
}

- (void)buildContent {}
- (void)layoutContentInBounds:(CGRect)bounds {}
- (void)tickWithTime:(float)time {}

- (void)setRedNightMode:(BOOL)redNightMode {
    _redNightMode = redNightMode;
    self.redTint.hidden = !redNightMode;
}

@end

#pragma mark - 1. Intercom (Intercom.app)

@interface HVIntercomAppViewController : HVNativeAppViewController <UITextFieldDelegate>
@property (nonatomic, strong) NSMutableArray<UIButton *> *roomButtons;
@property (nonatomic, strong) UIButton *talkButton;
@property (nonatomic, strong) UITextField *quickField;
@property (nonatomic, strong) UIButton *sendButton;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UILabel *feedLabel;
@property (nonatomic, strong) NSMutableArray<UIView *> *waveBars;
@end

@implementation HVIntercomAppViewController
- (void)buildContent {
    _roomButtons = [NSMutableArray array];
    _waveBars = [NSMutableArray array];
    for (NSInteger i = 0; i < (NSInteger)[HVDataEngine shared].intercomRooms.count; i++) {
        UIButton *b = HVNativeTextButton([HVDataEngine shared].intercomRooms[i][@"name"], UIFontWeightSemibold,
                                         [UIColor colorWithWhite:1 alpha:0.12], [UIColor whiteColor], self, @selector(roomTapped:));
        b.tag = i; b.titleLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightSemibold];
        [self.contentView addSubview:b]; [_roomButtons addObject:b];
    }
    _talkButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_talkButton setTitle:@"Hold to Talk" forState:UIControlStateNormal];
    [_talkButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    _talkButton.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    _talkButton.backgroundColor = [UIColor systemGreenColor];
    _talkButton.layer.cornerRadius = 52.0;
    _talkButton.layer.shadowColor = [UIColor systemGreenColor].CGColor;
    _talkButton.layer.shadowOpacity = 0.45;
    _talkButton.layer.shadowRadius = 18;
    _talkButton.layer.shadowOffset = CGSizeZero;
    [_talkButton addTarget:self action:@selector(talkDown) forControlEvents:UIControlEventTouchDown];
    [_talkButton addTarget:self action:@selector(talkUp) forControlEvents:(UIControlEventTouchUpInside | UIControlEventTouchUpOutside | UIControlEventTouchCancel)];
    [self.contentView addSubview:_talkButton];

    for (NSInteger i = 0; i < 7; i++) {
        UIView *bar = [[UIView alloc] init];
        bar.backgroundColor = [UIColor colorWithWhite:1 alpha:0.85];
        bar.layer.cornerRadius = 2.5;
        [self.contentView addSubview:bar];
        [_waveBars addObject:bar];
    }
    _statusLabel = HVNativeLabel(@"Tap a room, then hold the button to announce", 12.5, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.65]);
    _statusLabel.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:_statusLabel];

    _quickField = HVNativeTextField(@"Or type a quick announcement…");
    _quickField.returnKeyType = UIReturnKeySend;
    _quickField.delegate = self;
    [self.contentView addSubview:_quickField];
    _sendButton = HVNativeTextButton(@"Send", UIFontWeightBold, [UIColor systemGreenColor], [UIColor whiteColor], self, @selector(sendTapped));
    [self.contentView addSubview:_sendButton];
    _feedLabel = HVNativeLabel(@"", 12.5, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.82]);
    _feedLabel.numberOfLines = 0;
    _feedLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    [self.contentView addSubview:_feedLabel];
    [self refreshUI];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField { [self sendTapped]; return YES; }

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height;
    CGFloat pad = 16, gap = 6;
    CGFloat rw = (w - pad * 2 - gap * 3) / 4.0;
    for (NSInteger i = 0; i < (NSInteger)self.roomButtons.count; i++) {
        self.roomButtons[i].frame = CGRectMake(pad + i * (rw + gap), 6, rw, 32);
    }
    self.talkButton.frame = CGRectMake((w - 100) * 0.5, 48, 100, 100);
    self.talkButton.layer.cornerRadius = 50.0;
    CGFloat barW = 5, barGap = 7;
    CGFloat total = self.waveBars.count * barW + (self.waveBars.count - 1) * barGap;
    for (NSInteger i = 0; i < (NSInteger)self.waveBars.count; i++) {
        self.waveBars[i].frame = CGRectMake((w - total) * 0.5 + i * (barW + barGap), 168, barW, 6);
    }
    self.statusLabel.frame = CGRectMake(pad, 190, w - pad * 2, 18);
    self.quickField.frame = CGRectMake(pad, 218, w - pad * 2 - 72, 38);
    self.sendButton.frame = CGRectMake(w - pad - 64, 218, 64, 38);
    self.feedLabel.frame = CGRectMake(pad, 270, w - pad * 2, MAX(40, h - 286));
}

- (void)roomTapped:(UIButton *)b {
    [HVDataEngine shared].intercomRoomIndex = b.tag;
    [self refreshUI];
}

- (void)talkDown {
    [HVDataEngine shared].intercomTalking = YES;
    self.talkButton.transform = CGAffineTransformMakeScale(0.94, 0.94);
    [self refreshUI];
}

- (void)talkUp {
    HVDataEngine *d = [HVDataEngine shared];
    if (d.intercomTalking) {
        d.intercomTalking = NO;
        NSString *msg = self.quickField.text.length ? self.quickField.text : [NSString stringWithFormat:@"Hello from %@!", d.activeProfile.displayName];
        self.quickField.text = @"";
        [d sendIntercomAnnouncement:msg toRoomIndex:d.intercomRoomIndex];
    }
    [UIView animateWithDuration:0.25 animations:^{ self.talkButton.transform = CGAffineTransformIdentity; }];
    [self refreshUI];
}

- (void)sendTapped {
    HVDataEngine *d = [HVDataEngine shared];
    NSString *msg = self.quickField.text.length ? self.quickField.text : @"Dinner is ready!";
    self.quickField.text = @"";
    [d sendIntercomAnnouncement:msg toRoomIndex:d.intercomRoomIndex];
    [self refreshUI];
}

- (void)dataDidUpdate { [self refreshUI]; }

- (void)refreshUI {
    HVDataEngine *d = [HVDataEngine shared];
    for (NSInteger i = 0; i < (NSInteger)self.roomButtons.count; i++) {
        BOOL sel = (i == d.intercomRoomIndex);
        self.roomButtons[i].backgroundColor = sel ? [UIColor systemGreenColor] : [UIColor colorWithWhite:1 alpha:0.12];
    }
    NSDictionary *room = d.intercomRooms[MAX(0, MIN(d.intercomRoomIndex, (NSInteger)d.intercomRooms.count - 1))];
    self.statusLabel.text = d.intercomTalking ? [NSString stringWithFormat:@"Broadcasting to %@…", room[@"name"]] : [NSString stringWithFormat:@"Ready to announce to %@", room[@"name"]];
    [self.talkButton setTitle:(d.intercomTalking ? @"Listening…" : @"Hold to Talk") forState:UIControlStateNormal];
    NSMutableArray *lines = [NSMutableArray array];
    for (NSInteger i = 0; i < MIN(4, (NSInteger)d.intercomAnnouncements.count); i++) {
        NSDictionary *a = d.intercomAnnouncements[i];
        [lines addObject:[NSString stringWithFormat:@"%@  ·  %@\n“%@”", a[@"from"], a[@"room"], a[@"text"]]];
    }
    self.feedLabel.text = lines.count ? [lines componentsJoinedByString:@"\n\n"] : @"No announcements yet.";
}

- (void)tickWithTime:(float)time {
    HVDataEngine *d = [HVDataEngine shared];
    for (NSInteger i = 0; i < (NSInteger)self.waveBars.count; i++) {
        CGFloat amp = d.intercomTalking ? 34.0 : 6.0;
        CGFloat h = 5.0 + amp * (0.5 + 0.5 * sinf(time * (d.intercomTalking ? 11.0 : 2.2) + i * 0.9));
        CGRect f = self.waveBars[i].frame;
        f.size.height = MAX(4.0, h);
        f.origin.y = 170.0 - f.size.height * 0.5;
        self.waveBars[i].frame = f;
        self.waveBars[i].backgroundColor = d.intercomTalking ? [UIColor colorWithRed:0.35 green:1.0 blue:0.62 alpha:0.95] : [UIColor colorWithWhite:1 alpha:0.35];
    }
}
@end

#pragma mark - 2. Check In (Check In.app)

@interface HVCheckInAppViewController : HVNativeAppViewController
@property (nonatomic, strong) UITextField *destinationField;
@property (nonatomic, strong) UISlider *etaSlider;
@property (nonatomic, strong) UILabel *etaValueLabel;
@property (nonatomic, strong) UISegmentedControl *contactControl;
@property (nonatomic, strong) UIView *ringHost;
@property (nonatomic, strong) CAShapeLayer *ringTrack;
@property (nonatomic, strong) CAShapeLayer *ringProgress;
@property (nonatomic, strong) UILabel *countdownLabel;
@property (nonatomic, strong) UILabel *countdownSub;
@property (nonatomic, strong) UIButton *startButton;
@property (nonatomic, copy) NSArray<NSString *> *contacts;
@end

@implementation HVCheckInAppViewController
- (void)buildContent {
    _contacts = @[@"Maya", @"Mom", @"Alex"];
    UILabel *intro = HVNativeLabel(@"Let someone know when you arrive safely.", 13, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.62]);
    intro.textAlignment = NSTextAlignmentCenter;
    intro.tag = 801; [self.contentView addSubview:intro];

    _destinationField = HVNativeTextField(@"Where are you going?");
    _destinationField.text = [HVDataEngine shared].checkInDestination;
    _destinationField.returnKeyType = UIReturnKeyDone;
    [self.contentView addSubview:_destinationField];

    UILabel *etaCaption = HVNativeLabel(@"Arrival time", 12.5, UIFontWeightSemibold, [UIColor colorWithWhite:1 alpha:0.72]);
    etaCaption.tag = 802; [self.contentView addSubview:etaCaption];
    _etaValueLabel = HVNativeLabel(@"18 min", 14, UIFontWeightBold, [UIColor systemBlueColor]);
    _etaValueLabel.textAlignment = NSTextAlignmentRight;
    _etaValueLabel.tag = 803; [self.contentView addSubview:_etaValueLabel];
    _etaSlider = [[UISlider alloc] init];
    _etaSlider.minimumValue = 1; _etaSlider.maximumValue = 60; _etaSlider.value = [HVDataEngine shared].checkInETAMinutes;
    _etaSlider.minimumTrackTintColor = [UIColor systemBlueColor];
    _etaSlider.tag = 804;
    [_etaSlider addTarget:self action:@selector(etaChanged) forControlEvents:UIControlEventValueChanged];
    [self.contentView addSubview:_etaSlider];

    _contactControl = [[UISegmentedControl alloc] initWithItems:_contacts];
    _contactControl.selectedSegmentIndex = 0;
    _contactControl.tag = 805;
    [self.contentView addSubview:_contactControl];

    _ringHost = [[UIView alloc] init]; _ringHost.tag = 806;
    [self.contentView addSubview:_ringHost];
    _ringTrack = [CAShapeLayer layer];
    _ringTrack.fillColor = [UIColor clearColor].CGColor;
    _ringTrack.strokeColor = [UIColor colorWithWhite:1 alpha:0.12].CGColor;
    _ringTrack.lineWidth = 8.0;
    [_ringHost.layer addSublayer:_ringTrack];
    _ringProgress = [CAShapeLayer layer];
    _ringProgress.fillColor = [UIColor clearColor].CGColor;
    _ringProgress.strokeColor = [UIColor systemBlueColor].CGColor;
    _ringProgress.lineWidth = 8.0;
    _ringProgress.lineCap = kCALineCapRound;
    [_ringHost.layer addSublayer:_ringProgress];

    _countdownLabel = HVNativeLabel(@"Ready", 34, UIFontWeightBold, [UIColor whiteColor]);
    _countdownLabel.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:_countdownLabel];
    _countdownSub = HVNativeLabel(@"", 12.5, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.65]);
    _countdownSub.textAlignment = NSTextAlignmentCenter;
    _countdownSub.numberOfLines = 2;
    [self.contentView addSubview:_countdownSub];

    _startButton = HVNativeTextButton(@"Start Check In", UIFontWeightBold, [UIColor systemBlueColor], [UIColor whiteColor], self, @selector(startTapped));
    [self.contentView addSubview:_startButton];
    [self refreshUI];
    [self tickWithTime:0];
}

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 22;
    [self.contentView viewWithTag:801].frame = CGRectMake(pad, 4, w - pad * 2, 18);
    self.destinationField.frame = CGRectMake(pad, 26, w - pad * 2, 38);
    [self.contentView viewWithTag:802].frame = CGRectMake(pad, 74, 120, 18);
    self.etaValueLabel.frame = CGRectMake(w - pad - 100, 74, 100, 18);
    self.etaSlider.frame = CGRectMake(pad - 2, 94, w - pad * 2 + 4, 28);
    self.contactControl.frame = CGRectMake(pad, 128, w - pad * 2, 32);
    CGFloat ring = MIN(132, h - 290);
    self.ringHost.frame = CGRectMake((w - ring) * 0.5, 170, ring, ring);
    self.countdownLabel.frame = CGRectMake(pad, 170 + ring * 0.5 - 24, w - pad * 2, 40);
    self.countdownSub.frame = CGRectMake(pad, 170 + ring * 0.5 + 14, w - pad * 2, 34);
    self.startButton.frame = CGRectMake((w - 196) * 0.5, h - 74, 196, 44);
}

- (void)etaChanged {
    self.etaValueLabel.text = [NSString stringWithFormat:@"%ld min", (long)round(self.etaSlider.value)];
    if (![HVDataEngine shared].checkInActive) [self refreshUI];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect rb = self.ringHost.bounds;
    if (rb.size.width > 4) {
        UIBezierPath *path = [UIBezierPath bezierPathWithArcCenter:CGPointMake(CGRectGetMidX(rb), CGRectGetMidY(rb))
                                                            radius:rb.size.width * 0.5 - 8
                                                        startAngle:-M_PI_2 endAngle:M_PI_2 * 3 clockwise:YES];
        self.ringTrack.path = path.CGPath;
        self.ringProgress.path = path.CGPath;
    }
}

- (void)startTapped {
    HVDataEngine *d = [HVDataEngine shared];
    if (d.checkInActive) {
        [d cancelCheckIn];
    } else {
        [self.destinationField resignFirstResponder];
        NSString *contact = self.contacts[MAX(0, MIN(self.contactControl.selectedSegmentIndex, (NSInteger)self.contacts.count - 1))];
        [d startCheckInTo:(self.destinationField.text.length ? self.destinationField.text : @"Home") contact:contact etaMinutes:(NSInteger)round(self.etaSlider.value)];
    }
    [self refreshUI];
    [self tickWithTime:0];
}

- (void)refreshUI {
    HVDataEngine *d = [HVDataEngine shared];
    BOOL active = d.checkInActive;
    self.destinationField.enabled = !active;
    self.etaSlider.enabled = !active;
    self.contactControl.enabled = !active;
    [self.startButton setTitle:(active ? @"Cancel Check In" : @"Start Check In") forState:UIControlStateNormal];
    self.startButton.backgroundColor = active ? [UIColor colorWithWhite:1 alpha:0.18] : [UIColor systemBlueColor];
    if (!active) {
        self.countdownLabel.text = @"Ready";
        self.countdownSub.text = [NSString stringWithFormat:@"We’ll notify %@ when you arrive at %@.", self.contacts[MAX(0, MIN(self.contactControl.selectedSegmentIndex, (NSInteger)self.contacts.count - 1))], (self.destinationField.text.length ? self.destinationField.text : @"Home")];
        self.ringProgress.strokeEnd = 0.025;
    }
}

- (void)dataDidUpdate { [self refreshUI]; [self tickWithTime:0]; }

- (void)tickWithTime:(float)time {
    HVDataEngine *d = [HVDataEngine shared];
    if (!d.checkInActive || !d.checkInArrivalDate) return;
    NSInteger secs = MAX(0, (NSInteger)ceil([d.checkInArrivalDate timeIntervalSinceNow]));
    self.countdownLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)(secs / 60), (long)(secs % 60)];
    self.countdownSub.text = [NSString stringWithFormat:@"Checked in with %@\nArriving at %@", d.checkInContactName, d.checkInDestination];
    CGFloat total = MAX(1.0, d.checkInETAMinutes * 60.0);
    CGFloat remaining = MAX(0.0, (CGFloat)secs / total);
    self.ringProgress.strokeEnd = 1.0 - remaining;
    self.ringProgress.strokeColor = [UIColor systemBlueColor].CGColor;
}
@end

#pragma mark - 3. FaceTime

@interface HVFaceTimeAppViewController : HVNativeAppViewController
@property (nonatomic, strong) UIView *remoteTile;
@property (nonatomic, strong) CAGradientLayer *remoteGradient;
@property (nonatomic, strong) UILabel *initialsLabel;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UILabel *timerLabel;
@property (nonatomic, strong) UILabel *reactionLabel;
@property (nonatomic, strong) UIView *pipTile;
@property (nonatomic, strong) CAGradientLayer *pipGradient;
@property (nonatomic, strong) NSMutableArray<UIButton *> *controlButtons;
@property (nonatomic, strong) UIButton *endButton;
@property (nonatomic, assign) CFTimeInterval lastFrameTime;
@property (nonatomic, assign) NSTimeInterval uiAccum;
@end

@implementation HVFaceTimeAppViewController
- (void)buildContent {
    _controlButtons = [NSMutableArray array];
    _lastFrameTime = CACurrentMediaTime();
    _remoteTile = [[UIView alloc] init];
    _remoteTile.clipsToBounds = YES;
    _remoteTile.layer.cornerRadius = 28.0;
    _remoteTile.layer.cornerCurve = kCACornerCurveContinuous;
    _remoteGradient = HVNativeGradient(@[HVHex(0x3A4E86, 1), HVHex(0x9B6B8E, 1), HVHex(0xD9A47C, 1)], CGPointMake(0, 0), CGPointMake(1, 1));
    [_remoteTile.layer addSublayer:_remoteGradient];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(remoteTapped)];
    [_remoteTile addGestureRecognizer:tap];
    [self.contentView addSubview:_remoteTile];

    _initialsLabel = HVNativeLabel(@"MC", 72, UIFontWeightLight, [UIColor colorWithWhite:1 alpha:0.92]);
    _initialsLabel.textAlignment = NSTextAlignmentCenter;
    [_remoteTile addSubview:_initialsLabel];
    _nameLabel = HVNativeLabel(@"Maya Chen", 20, UIFontWeightBold, [UIColor whiteColor]);
    _nameLabel.layer.shadowOpacity = 0.5; _nameLabel.layer.shadowRadius = 6; _nameLabel.layer.shadowOffset = CGSizeMake(0, 2);
    [_remoteTile addSubview:_nameLabel];
    _statusLabel = HVNativeLabel(@"FaceTime • Center Stage", 12.5, UIFontWeightSemibold, [UIColor colorWithWhite:1 alpha:0.82]);
    [_remoteTile addSubview:_statusLabel];
    _timerLabel = HVNativeLabel(@"00:00", 13, UIFontWeightSemibold, [UIColor whiteColor]);
    _timerLabel.textAlignment = NSTextAlignmentRight;
    _timerLabel.font = [UIFont monospacedDigitSystemFontOfSize:13 weight:UIFontWeightSemibold];
    [_remoteTile addSubview:_timerLabel];
    _reactionLabel = HVNativeLabel(@"", 54, UIFontWeightRegular, [UIColor whiteColor]);
    _reactionLabel.alpha = 0; _reactionLabel.textAlignment = NSTextAlignmentCenter;
    [_remoteTile addSubview:_reactionLabel];

    _pipTile = [[UIView alloc] init];
    _pipTile.clipsToBounds = YES;
    _pipTile.layer.cornerRadius = 18.0; _pipTile.layer.cornerCurve = kCACornerCurveContinuous;
    _pipTile.layer.borderWidth = 1.5; _pipTile.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.45].CGColor;
    _pipGradient = HVNativeGradient(@[HVHex(0x334455, 1), HVHex(0x6B7A8F, 1)], CGPointMake(0, 0), CGPointMake(1, 1));
    [_pipTile.layer addSublayer:_pipGradient];
    UILabel *pipLabel = HVNativeLabel(@"You", 13, UIFontWeightSemibold, [UIColor whiteColor]);
    pipLabel.textAlignment = NSTextAlignmentCenter; pipLabel.tag = 811;
    [_pipTile addSubview:pipLabel];
    [self.contentView addSubview:_pipTile];

    NSArray *symbols = @[@"mic.fill", @"video.fill", @"person.crop.rectangle", @"sparkles"];
    for (NSInteger i = 0; i < 4; i++) {
        UIButton *b = HVNativeIconButton(symbols[i], 17, [UIColor whiteColor], self, @selector(controlTapped:));
        b.tag = i; b.layer.cornerRadius = 25.0;
        [self.contentView addSubview:b]; [_controlButtons addObject:b];
    }
    _endButton = HVNativeIconButton(@"phone.down.fill", 19, [UIColor whiteColor], self, @selector(endTapped));
    _endButton.backgroundColor = [UIColor systemRedColor];
    _endButton.layer.cornerRadius = 25.0;
    [self.contentView addSubview:_endButton];
    [self refreshUI];
}

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 12;
    self.remoteTile.frame = CGRectMake(pad, 2, w - pad * 2, h - 96);
    self.remoteGradient.frame = self.remoteTile.bounds;
    self.initialsLabel.frame = CGRectMake(0, self.remoteTile.bounds.size.height * 0.24, w - pad * 2, 86);
    self.nameLabel.frame = CGRectMake(20, self.remoteTile.bounds.size.height - 64, w - 120, 26);
    self.statusLabel.frame = CGRectMake(20, self.remoteTile.bounds.size.height - 36, w - 120, 18);
    self.timerLabel.frame = CGRectMake(w - pad * 2 - 86, 16, 70, 18);
    self.reactionLabel.frame = CGRectMake(0, 0, w - pad * 2, self.remoteTile.bounds.size.height);
    self.pipTile.frame = CGRectMake(w - pad - 90, 16, 78, 104);
    self.pipGradient.frame = self.pipTile.bounds;
    [self.pipTile viewWithTag:811].frame = CGRectMake(0, 40, 78, 20);
    CGFloat btnSz = 44, gap = 12;
    CGFloat total = 5 * btnSz + 4 * gap;
    CGFloat startX = (w - total) * 0.5, y = h - 74;
    for (NSInteger i = 0; i < 4; i++) {
        self.controlButtons[i].frame = CGRectMake(startX + i * (btnSz + gap), y, btnSz, btnSz);
        self.controlButtons[i].layer.cornerRadius = btnSz * 0.5;
    }
    self.endButton.frame = CGRectMake(startX + 4 * (btnSz + gap), y, btnSz, btnSz);
    self.endButton.layer.cornerRadius = btnSz * 0.5;
}

- (void)controlTapped:(UIButton *)b {
    HVExtrasStore *s = [HVExtrasStore shared];
    if (b.tag == 0) s.faceTimeMuted = !s.faceTimeMuted;
    else if (b.tag == 1) s.faceTimeVideoOn = !s.faceTimeVideoOn;
    else if (b.tag == 2) s.faceTimeCenterStage = !s.faceTimeCenterStage;
    else if (b.tag == 3) [self sendReaction];
    [self refreshUI];
}

- (void)sendReaction {
    NSArray *emojis = @[@"❤️", @"👍", @"🎉", @"😂", @"👏"];
    static NSInteger idx = 0;
    self.reactionLabel.text = emojis[idx++ % emojis.count];
    self.reactionLabel.alpha = 1.0;
    self.reactionLabel.transform = CGAffineTransformMakeScale(0.4, 0.4);
    [UIView animateWithDuration:0.45 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0.8 options:0 animations:^{
        self.reactionLabel.transform = CGAffineTransformMakeScale(1.25, 1.25);
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:0.5 animations:^{ self.reactionLabel.alpha = 0.0; self.reactionLabel.transform = CGAffineTransformMakeTranslation(0, -50); }];
    }];
}

- (void)remoteTapped {
    HVExtrasStore *s = [HVExtrasStore shared];
    if (!s.faceTimeConnected) { s.faceTimeConnected = YES; s.faceTimeSeconds = 0; }
    else [self sendReaction];
    [self refreshUI];
}

- (void)endTapped {
    HVExtrasStore *s = [HVExtrasStore shared];
    s.faceTimeConnected = NO;
    s.faceTimeSeconds = 0;
    [self refreshUI];
}

- (void)refreshUI {
    HVExtrasStore *s = [HVExtrasStore shared];
    self.initialsLabel.text = s.faceTimeConnected ? @"MC" : @"📞";
    self.initialsLabel.font = [UIFont systemFontOfSize:(s.faceTimeConnected ? 72 : 54) weight:UIFontWeightLight];
    self.nameLabel.text = s.faceTimeConnected ? @"Maya Chen" : @"Call Ended";
    self.statusLabel.text = s.faceTimeConnected ? [NSString stringWithFormat:@"FaceTime • %@%@", s.faceTimeCenterStage ? @"Center Stage" : @"Standard", s.faceTimeMuted ? @" • Muted" : @""] : @"Tap to call Maya back";
    self.pipTile.hidden = !s.faceTimeConnected;
    self.remoteGradient.colors = s.faceTimeConnected
        ? @[(id)HVHex(0x3A4E86, 1).CGColor, (id)HVHex(0x9B6B8E, 1).CGColor, (id)HVHex(0xD9A47C, 1).CGColor]
        : @[(id)HVHex(0x1B1F2B, 1).CGColor, (id)HVHex(0x2B3244, 1).CGColor];
    NSArray *syms = s.faceTimeConnected
        ? @[s.faceTimeMuted ? @"mic.slash.fill" : @"mic.fill", s.faceTimeVideoOn ? @"video.fill" : @"video.slash.fill", @"person.crop.rectangle", @"sparkles"]
        : @[@"mic.fill", @"video.fill", @"person.crop.rectangle", @"sparkles"];
    for (NSInteger i = 0; i < 4; i++) {
        UIImageSymbolConfiguration *cfg = [UIImageSymbolConfiguration configurationWithPointSize:17 weight:UIImageSymbolWeightSemibold];
        [self.controlButtons[i] setImage:[UIImage systemImageNamed:syms[i] withConfiguration:cfg] forState:UIControlStateNormal];
        BOOL active = (i == 0 && s.faceTimeMuted) || (i == 1 && !s.faceTimeVideoOn) || (i == 2 && s.faceTimeCenterStage);
        self.controlButtons[i].backgroundColor = active ? [UIColor colorWithWhite:1 alpha:0.36] : [UIColor colorWithWhite:1 alpha:0.14];
        self.controlButtons[i].enabled = s.faceTimeConnected;
    }
    [self updateTimerText];
}

- (void)updateTimerText {
    NSInteger secs = (NSInteger)[HVExtrasStore shared].faceTimeSeconds;
    self.timerLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)(secs / 60), (long)(secs % 60)];
}

- (void)tickWithTime:(float)time {
    CFTimeInterval now = CACurrentMediaTime();
    NSTimeInterval dt = MIN(0.25, MAX(0.0, now - self.lastFrameTime));
    self.lastFrameTime = now;
    HVExtrasStore *s = [HVExtrasStore shared];
    if (s.faceTimeConnected) {
        s.faceTimeSeconds += dt;
        self.uiAccum += dt;
        if (self.uiAccum > 0.2) { self.uiAccum = 0; [self updateTimerText]; }
    }
    if (s.faceTimeConnected && s.faceTimeVideoOn) {
        self.pipGradient.colors = @[(id)HVHex(0x334455, 1).CGColor, (id)HVHex(0x7A8CA3, 1).CGColor];
    }
}
@end

#pragma mark - 4. Find My

@interface HVFindMyRadarView : UIView
@property (nonatomic, strong) NSArray<NSDictionary *> *items;
@property (nonatomic, assign) NSInteger selectedIndex;
@property (nonatomic, assign) float sweep;
@end

@implementation HVFindMyRadarView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.layer.cornerRadius = 26.0; self.layer.cornerCurve = kCACornerCurveContinuous; self.clipsToBounds = YES; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    NSArray *cols = @[(id)HVHex(0x102B34, 1).CGColor, (id)HVHex(0x0B1622, 1).CGColor];
    CGGradientRef grad = CGGradientCreateWithColors(cs, (__bridge CFArrayRef)cols, NULL);
    CGContextDrawLinearGradient(ctx, grad, CGPointMake(0, 0), CGPointMake(rect.size.width, rect.size.height), 0);
    CGGradientRelease(grad); CGColorSpaceRelease(cs);
    CGPoint c = CGPointMake(CGRectGetMidX(rect), CGRectGetMidY(rect));
    CGFloat maxR = MIN(rect.size.width, rect.size.height) * 0.46;
    for (int i = 1; i <= 3; i++) {
        CGFloat r = maxR * i / 3.0;
        CGContextSetStrokeColorWithColor(ctx, [UIColor colorWithWhite:1 alpha:0.14].CGColor);
        CGContextSetLineWidth(ctx, 1.0);
        CGContextStrokeEllipseInRect(ctx, CGRectMake(c.x - r, c.y - r, r * 2, r * 2));
    }
    // rotating sweep wedge
    CGContextSaveGState(ctx);
    CGContextBeginPath(ctx); CGContextMoveToPoint(ctx, c.x, c.y);
    CGContextAddArc(ctx, c.x, c.y, maxR, self.sweep, self.sweep + 0.55, NO); CGContextClosePath(ctx);
    CGContextClip(ctx);
    NSArray *scols = @[(id)[UIColor colorWithRed:0.25 green:0.85 blue:0.95 alpha:0.34].CGColor, (id)[UIColor colorWithRed:0.25 green:0.85 blue:0.95 alpha:0.0].CGColor];
    CGGradientRef sg = CGGradientCreateWithColors(cs, (__bridge CFArrayRef)scols, NULL);
    CGContextDrawLinearGradient(ctx, sg, c, CGPointMake(c.x + maxR, c.y), 0);
    CGGradientRelease(sg);
    CGContextRestoreGState(ctx);
    // rings for items
    for (NSInteger i = 0; i < (NSInteger)self.items.count; i++) {
        NSDictionary *it = self.items[i];
        CGPoint p = CGPointMake(rect.size.width * [it[@"x"] doubleValue], rect.size.height * [it[@"y"] doubleValue]);
        UIColor *col = it[@"color"];
        BOOL sel = (i == self.selectedIndex);
        CGFloat rad = sel ? 16.0 : 11.0;
        CGContextSetFillColorWithColor(ctx, [col colorWithAlphaComponent:(sel ? 0.30 : 0.16)].CGColor);
        CGContextFillEllipseInRect(ctx, CGRectMake(p.x - rad, p.y - rad, rad * 2, rad * 2));
        CGContextSetFillColorWithColor(ctx, col.CGColor);
        CGContextFillEllipseInRect(ctx, CGRectMake(p.x - 5, p.y - 5, 10, 10));
        if (sel) {
            CGContextSetStrokeColorWithColor(ctx, [UIColor whiteColor].CGColor);
            CGContextSetLineWidth(ctx, 1.5);
            CGContextStrokeEllipseInRect(ctx, CGRectMake(p.x - rad, p.y - rad, rad * 2, rad * 2));
        }
    }
    CGContextSetFillColorWithColor(ctx, [UIColor colorWithWhite:1 alpha:0.9].CGColor);
    CGContextFillEllipseInRect(ctx, CGRectMake(c.x - 4, c.y - 4, 8, 8));
}
@end

@interface HVFindMyAppViewController : HVNativeAppViewController
@property (nonatomic, strong) HVFindMyRadarView *radar;
@property (nonatomic, strong) NSMutableArray<UIButton *> *itemButtons;
@property (nonatomic, strong) UILabel *detailTitle;
@property (nonatomic, strong) UILabel *detailSub;
@property (nonatomic, strong) UILabel *detailDistance;
@property (nonatomic, strong) UIButton *soundButton;
@property (nonatomic, assign) BOOL playingSound;
@end

@implementation HVFindMyAppViewController
- (void)buildContent {
    _itemButtons = [NSMutableArray array];
    _radar = [[HVFindMyRadarView alloc] init];
    _radar.items = [HVExtrasStore shared].findMyItems;
    _radar.selectedIndex = [HVExtrasStore shared].findMySelectedIndex;
    [self.contentView addSubview:_radar];
    for (NSInteger i = 0; i < (NSInteger)[HVExtrasStore shared].findMyItems.count; i++) {
        NSDictionary *it = [HVExtrasStore shared].findMyItems[i];
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.tag = i;
        b.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        b.titleLabel.font = [UIFont systemFontOfSize:13.5 weight:UIFontWeightSemibold];
        [b setTitle:[NSString stringWithFormat:@"  %@   %@", it[@"name"], it[@"distance"]] forState:UIControlStateNormal];
        [b setImage:[UIImage systemImageNamed:it[@"symbol"] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:14 weight:UIImageSymbolWeightSemibold]] forState:UIControlStateNormal];
        b.tintColor = it[@"color"];
        [HVDesignTokens applySquircleRadius:15.0 toLayer:b.layer];
        [b addTarget:self action:@selector(itemTapped:) forControlEvents:UIControlEventTouchUpInside];
        [self.contentView addSubview:b]; [_itemButtons addObject:b];
    }
    _detailTitle = HVNativeLabel(@"", 18, UIFontWeightBold, [UIColor whiteColor]);
    _detailSub = HVNativeLabel(@"", 12.5, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.65]);
    _detailDistance = HVNativeLabel(@"", 22, UIFontWeightSemibold, [UIColor systemTealColor]);
    _soundButton = HVNativeTextButton(@"Play Sound", UIFontWeightBold, [UIColor colorWithWhite:1 alpha:0.16], [UIColor whiteColor], self, @selector(soundTapped));
    _detailTitle.tag = 821; _detailSub.tag = 822; _detailDistance.tag = 823; _soundButton.tag = 824;
    [self.contentView addSubview:_detailTitle]; [self.contentView addSubview:_detailSub];
    [self.contentView addSubview:_detailDistance]; [self.contentView addSubview:_soundButton];
    [self refreshUI];
}

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 16;
    CGFloat radarW = MIN(252, w * 0.49);
    self.radar.frame = CGRectMake(pad, pad, radarW, h - pad - 34);
    CGFloat x = pad + radarW + 12, rw = w - x - pad;
    for (NSInteger i = 0; i < (NSInteger)self.itemButtons.count; i++) {
        self.itemButtons[i].frame = CGRectMake(x, pad + i * 42, rw, 36);
    }
    CGFloat dy = pad + self.itemButtons.count * 42 + 14;
    [self.contentView viewWithTag:821].frame = CGRectMake(x + 2, dy, rw - 4, 24);
    [self.contentView viewWithTag:822].frame = CGRectMake(x + 2, dy + 26, rw - 4, 18);
    [self.contentView viewWithTag:823].frame = CGRectMake(x + 2, dy + 50, rw - 4, 30);
    [self.contentView viewWithTag:824].frame = CGRectMake(x, h - pad - 52, rw, 38);
    self.soundButton.layer.cornerRadius = 19.0;
}

- (void)itemTapped:(UIButton *)b {
    [HVExtrasStore shared].findMySelectedIndex = b.tag;
    self.radar.selectedIndex = b.tag;
    self.playingSound = NO;
    [self.radar setNeedsDisplay];
    [self refreshUI];
}

- (void)soundTapped {
    self.playingSound = !self.playingSound;
    [self refreshUI];
}

- (void)refreshUI {
    HVExtrasStore *s = [HVExtrasStore shared];
    for (NSInteger i = 0; i < (NSInteger)self.itemButtons.count; i++) {
        BOOL sel = (i == s.findMySelectedIndex);
        self.itemButtons[i].backgroundColor = sel ? [UIColor colorWithWhite:1 alpha:0.20] : [UIColor colorWithWhite:1 alpha:0.07];
        self.itemButtons[i].layer.borderWidth = sel ? 1.0 : 0.0;
        self.itemButtons[i].layer.borderColor = [UIColor colorWithWhite:1 alpha:0.30].CGColor;
        [self.itemButtons[i] setTitleColor:(sel ? [UIColor whiteColor] : [UIColor colorWithWhite:1 alpha:0.72]) forState:UIControlStateNormal];
    }
    NSDictionary *it = s.findMyItems[MAX(0, MIN(s.findMySelectedIndex, (NSInteger)s.findMyItems.count - 1))];
    self.detailTitle.text = it[@"name"];
    self.detailSub.text = it[@"detail"];
    self.detailDistance.text = it[@"distance"];
    [self.soundButton setTitle:(self.playingSound ? @"Playing Sound…" : @"Play Sound") forState:UIControlStateNormal];
    self.soundButton.backgroundColor = self.playingSound ? [UIColor systemGreenColor] : [UIColor colorWithWhite:1 alpha:0.16];
}

- (void)tickWithTime:(float)time {
    self.radar.sweep = time * 0.9;
    [self.radar setNeedsDisplay];
}
@end

#pragma mark - 5. Messages

@interface HVMessagesAppViewController : HVNativeAppViewController <UITextFieldDelegate>
@property (nonatomic, strong) NSMutableArray<UIButton *> *threadButtons;
@property (nonatomic, strong) UILabel *chatTitle;
@property (nonatomic, strong) UIScrollView *chatScroll;
@property (nonatomic, strong) UITextField *input;
@property (nonatomic, strong) UIButton *sendButton;
@property (nonatomic, assign) NSInteger threadIndex;
@end

@implementation HVMessagesAppViewController
- (void)buildContent {
    _threadButtons = [NSMutableArray array];
    for (NSInteger i = 0; i < (NSInteger)[HVExtrasStore shared].threads.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.tag = i; b.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        NSDictionary *t = [HVExtrasStore shared].threads[i];
        [b setTitle:[NSString stringWithFormat:@"  %@", t[@"name"]] forState:UIControlStateNormal];
        b.titleLabel.font = [UIFont systemFontOfSize:13.5 weight:UIFontWeightSemibold];
        [HVDesignTokens applySquircleRadius:14.0 toLayer:b.layer];
        [b addTarget:self action:@selector(threadTapped:) forControlEvents:UIControlEventTouchUpInside];
        [self.contentView addSubview:b]; [_threadButtons addObject:b];
    }
    _chatTitle = HVNativeLabel(@"", 16, UIFontWeightBold, [UIColor whiteColor]);
    _chatScroll = [[UIScrollView alloc] init];
    _chatScroll.showsVerticalScrollIndicator = NO;
    _chatScroll.backgroundColor = [UIColor colorWithWhite:1 alpha:0.04];
    [HVDesignTokens applySquircleRadius:18.0 toLayer:_chatScroll.layer];
    [self.contentView addSubview:_chatScroll];
    [self.contentView addSubview:_chatTitle];
    _input = HVNativeTextField(@"iMessage");
    _input.delegate = self; _input.returnKeyType = UIReturnKeySend;
    [self.contentView addSubview:_input];
    _sendButton = HVNativeIconButton(@"arrow.up", 15, [UIColor whiteColor], self, @selector(sendTapped));
    _sendButton.backgroundColor = [UIColor systemBlueColor];
    [self.contentView addSubview:_sendButton];
    [self reloadAll];
}

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 16;
    CGFloat leftW = 122;
    for (NSInteger i = 0; i < (NSInteger)self.threadButtons.count; i++) {
        self.threadButtons[i].frame = CGRectMake(pad, pad + i * 44, leftW, 38);
    }
    CGFloat rx = pad + leftW + 10, rw = w - rx - pad;
    self.chatTitle.frame = CGRectMake(rx + 2, pad, rw - 4, 22);
    CGFloat inputY = h - pad - 46;
    self.chatScroll.frame = CGRectMake(rx, pad + 26, rw, inputY - (pad + 26) - 8);
    self.input.frame = CGRectMake(rx, inputY, rw - 46, 38);
    self.sendButton.frame = CGRectMake(rx + rw - 38, inputY, 38, 38);
    self.sendButton.layer.cornerRadius = 19.0;
    [self reloadChat];
}

- (void)threadTapped:(UIButton *)b {
    self.threadIndex = b.tag;
    [self reloadAll];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField { [self sendTapped]; return YES; }

- (void)sendTapped {
    NSString *txt = [self.input.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (!txt.length) return;
    NSMutableDictionary *thread = [HVExtrasStore shared].threads[self.threadIndex];
    NSMutableArray *msgs = thread[@"messages"];
    NSDateFormatter *df = [NSDateFormatter new]; df.dateFormat = @"h:mm a";
    [msgs addObject:[@{@"text": txt, @"fromMe": @YES, @"time": [df stringFromDate:[NSDate date]]} mutableCopy]];
    self.input.text = @"";
    [self reloadChat];
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        HVMessagesAppViewController *sself = weakSelf;
        if (!sself || sself.threadIndex >= (NSInteger)[HVExtrasStore shared].threads.count) return;
        NSMutableDictionary *th = [HVExtrasStore shared].threads[sself.threadIndex];
        NSArray *replies = @[@"Got it! 👍", @"Sounds good — see you soon!", @"Okay! I’ll check the HomeView display.", @"Love that."];
        [(NSMutableArray *)th[@"messages"] addObject:[@{@"text": replies[rand() % replies.count], @"fromMe": @NO, @"time": [df stringFromDate:[NSDate date]]} mutableCopy]];
        [sself reloadChat];
    });
}

- (void)reloadAll {
    NSArray *threads = [HVExtrasStore shared].threads;
    for (NSInteger i = 0; i < (NSInteger)self.threadButtons.count; i++) {
        BOOL sel = (i == self.threadIndex);
        self.threadButtons[i].backgroundColor = sel ? [UIColor colorWithWhite:1 alpha:0.20] : [UIColor colorWithWhite:1 alpha:0.06];
        [self.threadButtons[i] setTitleColor:(sel ? [UIColor whiteColor] : [UIColor colorWithWhite:1 alpha:0.72]) forState:UIControlStateNormal];
    }
    NSDictionary *cur = threads[self.threadIndex];
    self.chatTitle.text = [NSString stringWithFormat:@"%@   ·   %@", cur[@"name"], cur[@"initials"]];
    self.chatTitle.textColor = cur[@"color"];
    [self reloadChat];
}

- (void)reloadChat {
    for (UIView *v in self.chatScroll.subviews) [v removeFromSuperview];
    if (self.threadIndex >= (NSInteger)[HVExtrasStore shared].threads.count) return;
    NSDictionary *thread = [HVExtrasStore shared].threads[self.threadIndex];
    NSArray *msgs = thread[@"messages"];
    CGFloat w = self.chatScroll.bounds.size.width;
    if (w < 20) return;
    CGFloat y = 10;
    for (NSDictionary *m in msgs) {
        BOOL me = [m[@"fromMe"] boolValue];
        NSString *text = m[@"text"];
        CGSize maxSz = CGSizeMake(w * 0.74, 200);
        UIFont *font = [UIFont systemFontOfSize:13.5 weight:UIFontWeightMedium];
        NSDictionary *attrs = @{NSFontAttributeName: font};
        CGRect tr = [text boundingRectWithSize:maxSz options:NSStringDrawingUsesLineFragmentOrigin attributes:attrs context:nil];
        CGFloat bw = ceil(tr.size.width) + 20, bh = ceil(tr.size.height) + 12;
        CGFloat x = me ? w - bw - 8 : 8;
        UILabel *bubble = [[UILabel alloc] initWithFrame:CGRectMake(x, y, bw, bh)];
        bubble.text = text; bubble.font = font; bubble.numberOfLines = 0;
        bubble.textColor = [UIColor whiteColor];
        bubble.backgroundColor = me ? [UIColor systemBlueColor] : [UIColor colorWithWhite:1 alpha:0.14];
        bubble.layer.cornerRadius = 14.0; bubble.layer.cornerCurve = kCACornerCurveContinuous;
        bubble.clipsToBounds = YES;
        bubble.textAlignment = NSTextAlignmentCenter;
        [self.chatScroll addSubview:bubble];
        y += bh + 6;
    }
    self.chatScroll.contentSize = CGSizeMake(w, y + 8);
    if (y > self.chatScroll.bounds.size.height) {
        [self.chatScroll setContentOffset:CGPointMake(0, y - self.chatScroll.bounds.size.height) animated:NO];
    }
}
@end

#pragma mark - 6. Photos

@interface HVPhotosAppViewController : HVNativeAppViewController
@property (nonatomic, strong) UISegmentedControl *collectionControl;
@property (nonatomic, strong) NSMutableArray<UIView *> *tiles;
@property (nonatomic, strong) UIView *viewer;
@property (nonatomic, strong) CAGradientLayer *viewerGradient;
@property (nonatomic, strong) UIImageView *viewerSymbol;
@property (nonatomic, strong) UILabel *viewerCaption;
@property (nonatomic, strong) UIButton *viewerClose;
@end

@implementation HVPhotosAppViewController {
    NSArray<NSArray<NSDictionary *> *> *_collections;
}
- (void)buildContent {
    _collections = @[
        @[@{@"cap": @"Morning Light", @"sym": @"sun.max.fill", @"c": @[@0xF6B26B, @0xD96C4A]},
          @{@"cap": @"Coastal Drive", @"sym": @"water.waves", @"c": @[@0x4A90C2, @0x1E5A8A]},
          @{@"cap": @"Garden Path", @"sym": @"leaf.fill", @"c": @[@0x5FA86B, @0x235A3A]},
          @{@"cap": @"City Dusk", @"sym": @"building.2.fill", @"c": @[@0x5B4B8A, @0x1D1B3A]},
          @{@"cap": @"Sunday Brunch", @"sym": @"cup.and.saucer.fill", @"c": @[@0xD98A6C, @0x7A3E32]},
          @{@"cap": @"Mountain Air", @"sym": @"mountain.2.fill", @"c": @[@0x6C8EA4, @0x243B53]},
          @{@"cap": @"Golden Hour", @"sym": @"camera.macro", @"c": @[@0xF2C94C, @0xB05C2A]},
          @{@"cap": @"Rainy Window", @"sym": @"cloud.rain.fill", @"c": @[@0x52657A, @0x1F2A36]},
          @{@"cap": @"Night Sky", @"sym": @"moon.stars.fill", @"c": @[@0x28315E, @0x0B1026]}],
        @[@{@"cap": @"Maya & Me", @"sym": @"person.2.fill", @"c": @[@0xD8739A, @0x7A3E86]},
          @{@"cap": @"Front Door", @"sym": @"house.fill", @"c": @[@0x4A7C9B, @0x1E3A52]},
          @{@"cap": @"Woodstock", @"sym": @"bird.fill", @"c": @[@0xF2C94C, @0x7A8A2E]},
          @{@"cap": @"Snoopy", @"sym": @"pawprint.fill", @"c": @[@0xE8E4DA, @0x8A857C]},
          @{@"cap": @"Beach Day", @"sym": @"beach.umbrella.fill", @"c": @[@0x39A6A3, @0x1B5A78]},
          @{@"cap": @"Camping", @"sym": @"tent.fill", @"c": @[@0x5C8F5A, @0x1F3A2A]},
          @{@"cap": @"Birthday", @"sym": @"birthday.cake.fill", @"c": @[@0xE88AA0, @0x9B3E6B]},
          @{@"cap": @"Road Trip", @"sym": @"car.fill", @"c": @[@0xF08C42, @0x7A3B2A]},
          @{@"cap": @"Winter", @"sym": @"snowflake", @"c": @[@0x9EC5E8, @0x3E5F86]}],
        @[@{@"cap": @"Kitchen Notes", @"sym": @"fork.knife", @"c": @[@0xC97B4A, @0x4A2A1E]},
          @{@"cap": @"Wall Display", @"sym": @"rectangle.on.rectangle", @"c": @[@0x3A4A6B, @0x12192A]},
          @{@"cap": @"Liquid Glass", @"sym": @"drop.fill", @"c": @[@0x62B6E8, @0x2A4A8A]},
          @{@"cap": @"Sunset", @"sym": @"sunset.fill", @"c": @[@0xE8785A, @0x5A2A5E]},
          @{@"cap": @"Bookshelf", @"sym": @"books.vertical.fill", @"c": @[@0x8A6A4A, @0x3A2A20]},
          @{@"cap": @"Espresso", @"sym": @"cup.and.saucer.fill", @"c": @[@0x7A523A, @0x2A1810]},
          @{@"cap": @"Houseplants", @"sym": @"leaf.fill", @"c": @[@0x4E9A6A, @0x1A3A2A]},
          @{@"cap": @"Record Player", @"sym": @"record.circle", @"c": @[@0x6A5A8A, @0x221A3A]},
          @{@"cap": @"Balcony", @"sym": @"sun.horizon.fill", @"c": @[@0xE8A25A, @0x5A3A6A]}]
    ];

    _tiles = [NSMutableArray array];
    _collectionControl = [[UISegmentedControl alloc] initWithItems:@[@"Memories", @"Favorites", @"Recents"]];
    _collectionControl.selectedSegmentIndex = [HVExtrasStore shared].photoCollectionIndex;
    [_collectionControl addTarget:self action:@selector(collectionChanged) forControlEvents:UIControlEventValueChanged];
    [self.contentView addSubview:_collectionControl];
    for (NSInteger i = 0; i < 9; i++) {
        UIView *tile = [self makeTileView];
        tile.tag = i;
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tileTapped:)];
        [tile addGestureRecognizer:tap];
        [self.contentView addSubview:tile]; [_tiles addObject:tile];
    }
    [self refreshTiles];

    _viewer = [[UIView alloc] init]; _viewer.hidden = YES; _viewer.clipsToBounds = YES;
    _viewer.layer.cornerRadius = 26.0; _viewer.layer.cornerCurve = kCACornerCurveContinuous;
    _viewerGradient = [CAGradientLayer layer]; [_viewer.layer addSublayer:_viewerGradient];
    _viewerSymbol = [[UIImageView alloc] init]; _viewerSymbol.contentMode = UIViewContentModeScaleAspectFit;
    _viewerSymbol.tintColor = [UIColor colorWithWhite:1 alpha:0.82];
    _viewerCaption = HVNativeLabel(@"", 22, UIFontWeightBold, [UIColor whiteColor]);
    _viewerCaption.textAlignment = NSTextAlignmentCenter;
    _viewerCaption.layer.shadowOpacity = 0.5; _viewerCaption.layer.shadowRadius = 6;
    _viewerClose = HVNativeIconButton(@"xmark", 15, [UIColor whiteColor], self, @selector(closeViewer));
    _viewerClose.layer.cornerRadius = 18.0; _viewerClose.backgroundColor = [UIColor colorWithWhite:0 alpha:0.40];
    [_viewer.layer addSublayer:_viewerGradient]; [_viewer addSubview:_viewerSymbol]; [_viewer addSubview:_viewerCaption]; [_viewer addSubview:_viewerClose];
    [self.contentView addSubview:_viewer];
}

- (UIView *)makeTileView {
    UIView *v = [[UIView alloc] init];
    v.clipsToBounds = YES; v.layer.cornerRadius = 18.0; v.layer.cornerCurve = kCACornerCurveContinuous;
    CAGradientLayer *g = HVNativeGradient(@[[UIColor grayColor], [UIColor darkGrayColor]], CGPointMake(0, 0), CGPointMake(1, 1));
    g.frame = CGRectMake(0, 0, 200, 200); g.name = @"grad";
    [v.layer addSublayer:g];
    UIImageView *iv = [[UIImageView alloc] init]; iv.tag = 831; iv.contentMode = UIViewContentModeScaleAspectFit; iv.tintColor = [UIColor colorWithWhite:1 alpha:0.86];
    [v addSubview:iv];
    UILabel *cap = HVNativeLabel(@"", 11.5, UIFontWeightSemibold, [UIColor whiteColor]); cap.tag = 832;
    cap.layer.shadowOpacity = 0.5; cap.layer.shadowRadius = 3; cap.layer.shadowOffset = CGSizeMake(0, 1);
    [v addSubview:cap];
    return v;
}

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 40;
    self.collectionControl.frame = CGRectMake(pad, 2, w - pad * 2, 30);
    CGFloat top = 40, gap = 8;
    CGFloat cw = (w - pad * 2 - gap * 2) / 3.0;
    CGFloat ch = (h - top - 34 - gap * 2) / 3.0;
    for (NSInteger i = 0; i < (NSInteger)self.tiles.count; i++) {
        UIView *t = self.tiles[i];
        t.frame = CGRectMake(pad + (i % 3) * (cw + gap), top + (i / 3) * (ch + gap), cw, ch);
        CALayer *g = [t.layer.sublayers firstObject];
        g.frame = t.bounds;
        [t viewWithTag:831].frame = CGRectMake(cw * 0.5 - 22, ch * 0.5 - 30, 44, 44);
        [t viewWithTag:832].frame = CGRectMake(8, ch - 24, cw - 16, 16);
    }
    self.viewer.frame = CGRectMake(pad, 2, w - pad * 2, h - 68);
    self.viewerGradient.frame = self.viewer.bounds;
    self.viewerSymbol.frame = CGRectMake(self.viewer.bounds.size.width * 0.5 - 70, self.viewer.bounds.size.height * 0.5 - 100, 140, 140);
    self.viewerCaption.frame = CGRectMake(20, self.viewer.bounds.size.height - 74, self.viewer.bounds.size.width - 40, 32);
    self.viewerClose.frame = CGRectMake(self.viewer.bounds.size.width - 52, 12, 36, 36);
}

- (void)collectionChanged {
    [HVExtrasStore shared].photoCollectionIndex = self.collectionControl.selectedSegmentIndex;
    [self refreshTiles];
}

- (void)refreshTiles {
    NSInteger ci = self.collectionControl.selectedSegmentIndex;
    NSArray *items = _collections[MAX(0, MIN(ci, (NSInteger)_collections.count - 1))];
    for (NSInteger i = 0; i < (NSInteger)self.tiles.count; i++) {
        NSDictionary *d = items[i % items.count];
        NSArray *cols = d[@"c"];
        CAGradientLayer *g = (CAGradientLayer *)[self.tiles[i].layer.sublayers firstObject];
        g.colors = @[(id)HVHex([cols[0] unsignedIntValue], 1).CGColor, (id)HVHex([cols[1] unsignedIntValue], 1).CGColor];
        UIImageView *iv = [self.tiles[i] viewWithTag:831];
        iv.image = [UIImage systemImageNamed:d[@"sym"] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:30 weight:UIImageSymbolWeightMedium]];
        UILabel *cap = (UILabel *)[self.tiles[i] viewWithTag:832]; cap.text = d[@"cap"];
    }
}

- (void)tileTapped:(UITapGestureRecognizer *)gr {
    NSInteger idx = gr.view.tag;
    NSArray *items = _collections[MAX(0, MIN(self.collectionControl.selectedSegmentIndex, (NSInteger)_collections.count - 1))];
    NSDictionary *d = items[idx % items.count];
    NSArray *cols = d[@"c"];
    self.viewerGradient.colors = @[(id)HVHex([cols[0] unsignedIntValue], 1).CGColor, (id)HVHex([cols[1] unsignedIntValue], 1).CGColor];
    self.viewerSymbol.image = [UIImage systemImageNamed:d[@"sym"] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:90 weight:UIImageSymbolWeightLight]];
    self.viewerCaption.text = d[@"cap"];
    self.viewer.hidden = NO;
    self.viewer.alpha = 0.0;
    self.viewer.transform = CGAffineTransformMakeScale(0.9, 0.9);
    [HVDesignTokens animateWithSpring:[HVDesignTokens drawerPresentSpring] animations:^{
        self.viewer.alpha = 1.0; self.viewer.transform = CGAffineTransformIdentity;
    } completion:nil];
}
- (void)closeViewer { self.viewer.hidden = YES; }
@end

#pragma mark - 7. Home Cameras

@interface HVCamerasAppViewController : HVNativeAppViewController
@property (nonatomic, strong) NSMutableArray<HVCameraFeedView *> *feeds;
@property (nonatomic, assign) NSInteger zoomedIndex;
@end

@implementation HVCamerasAppViewController
- (void)buildContent {
    _feeds = [NSMutableArray array];
    _zoomedIndex = -1;
    NSArray *cams = [HVDataEngine shared].cameras;
    for (NSInteger i = 0; i < MIN(4, (NSInteger)cams.count); i++) {
        HVCameraFeedView *cv = [[HVCameraFeedView alloc] initWithCamera:cams[i]];
        cv.tag = i;
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(feedTapped:)];
        [cv addGestureRecognizer:tap];
        [self.contentView addSubview:cv]; [_feeds addObject:cv];
    }
}
- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 40, gap = 10;
    if (self.zoomedIndex >= 0 && self.zoomedIndex < (NSInteger)self.feeds.count) {
        for (NSInteger i = 0; i < (NSInteger)self.feeds.count; i++) {
            self.feeds[i].alpha = (i == self.zoomedIndex) ? 1.0 : 0.0;
            self.feeds[i].frame = CGRectMake(pad, 2, w - pad * 2, h - 44);
        }
        return;
    }
    CGFloat cw = (w - pad * 2 - gap) * 0.5, ch = (h - 44 - gap) * 0.5;
    for (NSInteger i = 0; i < (NSInteger)self.feeds.count; i++) {
        self.feeds[i].alpha = 1.0;
        self.feeds[i].frame = CGRectMake(pad + (i % 2) * (cw + gap), 2 + (i / 2) * (ch + gap), cw, ch);
    }
}
- (void)feedTapped:(UITapGestureRecognizer *)gr {
    NSInteger idx = gr.view.tag;
    self.zoomedIndex = (self.zoomedIndex == idx) ? -1 : idx;
    [HVDesignTokens animateWithSpring:[HVDesignTokens rushmoreZoomOutSpring] animations:^{ [self layoutContentInBounds:self.contentView.bounds]; } completion:nil];
}
- (void)tickWithTime:(float)time { for (HVCameraFeedView *f in self.feeds) [f tickAnimationWithTime:time]; }
@end

#pragma mark - 8. Sing

@interface HVSingAppViewController : HVNativeAppViewController
@property (nonatomic, strong) NSArray<NSDictionary *> *tracks;
@property (nonatomic, strong) UIView *artwork;
@property (nonatomic, strong) CAGradientLayer *artGradient;
@property (nonatomic, strong) UIImageView *artSymbol;
@property (nonatomic, strong) UILabel *songTitleLabel;
@property (nonatomic, strong) UILabel *artistLabel;
@property (nonatomic, strong) NSMutableArray<UILabel *> *lyricLabels;
@property (nonatomic, strong) UIProgressView *progress;
@property (nonatomic, strong) UILabel *timeLabel;
@property (nonatomic, strong) NSMutableArray<UIButton *> *transport;
@property (nonatomic, assign) CFTimeInterval lastTime;
@property (nonatomic, assign) NSInteger lastLyricSlot;
@end

@implementation HVSingAppViewController
- (void)buildContent {
    _lastTime = CACurrentMediaTime();
    _lastLyricSlot = -1;
    _tracks = @[
        @{@"title": @"Here Comes the Sun", @"artist": @"The Beatles", @"dur": @185.0, @"c": @[@0xF2C94C, @0xE67E22], @"sym": @"sun.max.fill",
          @"lyrics": @[@"Here comes the sun", @"Here comes the sun, and I say", @"It's all right", @"Little darling, it's been a long cold lonely winter", @"Little darling, it feels like years since it's been here", @"Here comes the sun…"]},
        @{@"title": @"Yellow", @"artist": @"Coldplay", @"dur": @266.0, @"c": @[@0xE8C84A, @0x8A7A1A], @"sym": @"star.fill",
          @"lyrics": @[@"Look at the stars", @"Look how they shine for you", @"And everything you do", @"Yeah, they were all yellow", @"I came along, I wrote a song for you", @"And all the things you do"]},
        @{@"title": @"Dreams", @"artist": @"Fleetwood Mac", @"dur": @257.0, @"c": @[@0x4A6A8A, @0x8A5A7A], @"sym": @"moon.stars.fill",
          @"lyrics": @[@"Now here you go again, you say you want your freedom", @"Well, who am I to keep you down?", @"It's only right that you should play the way you feel it", @"But listen carefully to the sound of your loneliness", @"Like a heartbeat drives you mad", @"Thunder only happens when it's raining"]}
    ];
    _lyricLabels = [NSMutableArray array];
    _transport = [NSMutableArray array];
    _artwork = [[UIView alloc] init]; _artwork.clipsToBounds = YES; _artwork.layer.cornerRadius = 24.0; _artwork.layer.cornerCurve = kCACornerCurveContinuous;
    _artGradient = HVNativeGradient(@[[UIColor orangeColor], [UIColor redColor]], CGPointMake(0, 0), CGPointMake(1, 1));
    [_artwork.layer addSublayer:_artGradient];
    _artSymbol = [[UIImageView alloc] init]; _artSymbol.contentMode = UIViewContentModeScaleAspectFit; _artSymbol.tintColor = [UIColor colorWithWhite:1 alpha:0.88];
    [_artwork addSubview:_artSymbol]; [self.contentView addSubview:_artwork];
    _songTitleLabel = HVNativeLabel(@"", 21, UIFontWeightBold, [UIColor whiteColor]); _songTitleLabel.textAlignment = NSTextAlignmentCenter; [self.contentView addSubview:_songTitleLabel];
    _artistLabel = HVNativeLabel(@"", 13, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.65]); _artistLabel.textAlignment = NSTextAlignmentCenter; [self.contentView addSubview:_artistLabel];
    for (NSInteger i = 0; i < 5; i++) {
        UILabel *l = HVNativeLabel(@"", 16, UIFontWeightSemibold, [UIColor colorWithWhite:1 alpha:0.38]);
        l.textAlignment = NSTextAlignmentCenter; l.numberOfLines = 2; l.adjustsFontSizeToFitWidth = YES;
        [self.contentView addSubview:l]; [_lyricLabels addObject:l];
    }
    _progress = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
    _progress.trackTintColor = [UIColor colorWithWhite:1 alpha:0.18]; _progress.progressTintColor = [UIColor whiteColor];
    [self.contentView addSubview:_progress];
    _timeLabel = HVNativeLabel(@"0:00 / 0:00", 11.5, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.60]);
    _timeLabel.font = [UIFont monospacedDigitSystemFontOfSize:11.5 weight:UIFontWeightMedium];
    _timeLabel.textAlignment = NSTextAlignmentRight; [self.contentView addSubview:_timeLabel];
    NSArray *syms = @[@"backward.fill", @"play.fill", @"forward.fill"];
    for (NSInteger i = 0; i < 3; i++) {
        UIButton *b = HVNativeIconButton(syms[i], i == 1 ? 22 : 17, [UIColor whiteColor], self, i == 0 ? @selector(prevTapped) : (i == 1 ? @selector(playTapped) : @selector(nextTapped)));
        b.layer.cornerRadius = i == 1 ? 28.0 : 22.0;
        if (i == 1) b.backgroundColor = [UIColor systemPinkColor];
        [self.contentView addSubview:b]; [_transport addObject:b];
    }
    [self refreshTrackUI];
}

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width;
    self.artwork.frame = CGRectMake((w - 122) * 0.5, 4, 122, 122);
    self.artGradient.frame = self.artwork.bounds;
    self.artSymbol.frame = CGRectMake(33, 33, 56, 56);
    self.songTitleLabel.frame = CGRectMake(16, 132, w - 32, 26);
    self.artistLabel.frame = CGRectMake(16, 160, w - 32, 18);
    for (NSInteger i = 0; i < 5; i++) {
        self.lyricLabels[i].frame = CGRectMake(28, 190 + i * 36, w - 56, i == 2 ? 36 : 28);
    }
    self.progress.frame = CGRectMake(44, 388, w - 160, 6);
    self.timeLabel.frame = CGRectMake(w - 122, 381, 80, 18);
    self.transport[1].frame = CGRectMake((w - 58) * 0.5, 408, 58, 58);
    self.transport[0].frame = CGRectMake((w - 58) * 0.5 - 68, 415, 44, 44); self.transport[0].layer.cornerRadius = 22;
    self.transport[2].frame = CGRectMake((w - 58) * 0.5 + 68, 415, 44, 44); self.transport[2].layer.cornerRadius = 22;
}

- (NSDictionary *)track { return self.tracks[MAX(0, MIN([HVExtrasStore shared].singTrackIndex, (NSInteger)self.tracks.count - 1))]; }

- (void)refreshTrackUI {
    HVExtrasStore *s = [HVExtrasStore shared];
    NSDictionary *t = [self track];
    NSArray *c = t[@"c"];
    self.artGradient.colors = @[(id)HVHex([c[0] unsignedIntValue], 1).CGColor, (id)HVHex([c[1] unsignedIntValue], 1).CGColor];
    self.artSymbol.image = [UIImage systemImageNamed:t[@"sym"] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:44 weight:UIImageSymbolWeightMedium]];
    self.songTitleLabel.text = t[@"title"]; self.artistLabel.text = t[@"artist"];
    UIImageSymbolConfiguration *cfg = [UIImageSymbolConfiguration configurationWithPointSize:22 weight:UIImageSymbolWeightBold];
    [self.transport[1] setImage:[UIImage systemImageNamed:(s.singPlaying ? @"pause.fill" : @"play.fill") withConfiguration:cfg] forState:UIControlStateNormal];
    self.lastLyricSlot = -1;
    [self updateLyrics];
}

- (void)prevTapped { HVExtrasStore *s = [HVExtrasStore shared]; s.singTrackIndex = (s.singTrackIndex - 1 + (NSInteger)self.tracks.count) % (NSInteger)self.tracks.count; s.singElapsed = 0; [self refreshTrackUI]; }
- (void)nextTapped { HVExtrasStore *s = [HVExtrasStore shared]; s.singTrackIndex = (s.singTrackIndex + 1) % (NSInteger)self.tracks.count; s.singElapsed = 0; [self refreshTrackUI]; }
- (void)playTapped { HVExtrasStore *s = [HVExtrasStore shared]; s.singPlaying = !s.singPlaying; [self refreshTrackUI]; }

- (void)updateLyrics {
    HVExtrasStore *s = [HVExtrasStore shared];
    NSDictionary *t = [self track];
    NSArray<NSString *> *lyrics = t[@"lyrics"];
    double dur = [t[@"dur"] doubleValue];
    NSInteger slot = (NSInteger)((s.singElapsed / MAX(1.0, dur)) * lyrics.count) % (NSInteger)lyrics.count;
    if (slot != self.lastLyricSlot) {
        self.lastLyricSlot = slot;
        for (NSInteger i = 0; i < 5; i++) {
            NSInteger li = (slot - 2 + i + (NSInteger)lyrics.count * 4) % (NSInteger)lyrics.count;
            self.lyricLabels[i].text = lyrics[li];
            BOOL cur = (i == 2);
            self.lyricLabels[i].font = [UIFont systemFontOfSize:(cur ? 18 : 14) weight:(cur ? UIFontWeightBold : UIFontWeightSemibold)];
            self.lyricLabels[i].textColor = cur ? [UIColor whiteColor] : [UIColor colorWithWhite:1 alpha:(i == 1 || i == 3 ? 0.45 : 0.24)];
        }
    }
    self.progress.progress = (float)(s.singElapsed / MAX(1.0, dur));
    NSInteger cur = (NSInteger)s.singElapsed, tot = (NSInteger)dur;
    self.timeLabel.text = [NSString stringWithFormat:@"%ld:%02ld / %ld:%02ld", (long)(cur / 60), (long)(cur % 60), (long)(tot / 60), (long)(tot % 60)];
}

- (void)tickWithTime:(float)time {
    CFTimeInterval now = CACurrentMediaTime();
    NSTimeInterval dt = MIN(0.2, MAX(0.0, now - self.lastTime)); self.lastTime = now;
    HVExtrasStore *s = [HVExtrasStore shared];
    if (s.singPlaying) {
        s.singElapsed += dt;
        double dur = [[self track][@"dur"] doubleValue];
        if (s.singElapsed >= dur) s.singElapsed = 0;
        [self updateLyrics];
    }
}
@end

#pragma mark - 9. TV Remote

@interface HVTVAppViewController : HVNativeAppViewController
@property (nonatomic, strong) UIView *screen;
@property (nonatomic, strong) CAGradientLayer *screenGradient;
@property (nonatomic, strong) UILabel *screenTitle;
@property (nonatomic, strong) UILabel *screenSub;
@property (nonatomic, strong) UISegmentedControl *inputControl;
@property (nonatomic, strong) NSMutableArray<UIButton *> *buttons;
@property (nonatomic, strong) UILabel *volumeLabel;
@end

@implementation HVTVAppViewController
- (void)buildContent {
    _buttons = [NSMutableArray array];
    _screen = [[UIView alloc] init]; _screen.clipsToBounds = YES; _screen.layer.cornerRadius = 20.0; _screen.layer.cornerCurve = kCACornerCurveContinuous;
    _screenGradient = HVNativeGradient(@[HVHex(0x2A3A5A, 1), HVHex(0x121826, 1)], CGPointMake(0, 0), CGPointMake(1, 1));
    [_screen.layer addSublayer:_screenGradient];
    _screenTitle = HVNativeLabel(@"Apple TV", 26, UIFontWeightBold, [UIColor whiteColor]);
    _screenSub = HVNativeLabel(@"", 13, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.68]);
    [_screen addSubview:_screenTitle]; [_screen addSubview:_screenSub]; [self.contentView addSubview:_screen];

    _inputControl = [[UISegmentedControl alloc] initWithItems:@[@"Home", @"Music", @"TV", @"Photos"]];
    _inputControl.selectedSegmentIndex = [HVExtrasStore shared].tvInputIndex;
    [_inputControl addTarget:self action:@selector(inputChanged) forControlEvents:UIControlEventValueChanged];
    [self.contentView addSubview:_inputControl];

    NSArray *syms = @[@"power", @"chevron.up", @"chevron.left", @"circle.fill", @"chevron.right", @"chevron.down", @"playpause.fill", @"speaker.minus.fill", @"speaker.plus.fill"];
    NSArray *sels = @[@"powerTapped", @"dpadTapped:", @"dpadTapped:", @"dpadTapped:", @"dpadTapped:", @"dpadTapped:", @"playTapped", @"volDown", @"volUp"];
    for (NSInteger i = 0; i < (NSInteger)syms.count; i++) {
        UIButton *b = HVNativeIconButton(syms[i], 16, [UIColor whiteColor], self, NSSelectorFromString(sels[i]));
        b.tag = i; b.layer.cornerRadius = 22.0;
        if (i == 0) { b.backgroundColor = [UIColor systemRedColor]; }
        [self.contentView addSubview:b]; [_buttons addObject:b];
    }
    _volumeLabel = HVNativeLabel(@"", 13, UIFontWeightSemibold, [UIColor colorWithWhite:1 alpha:0.8]);
    _volumeLabel.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:_volumeLabel];
    [self refreshUI];
}

- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, pad = 18;
    self.screen.frame = CGRectMake(pad, 6, w - pad * 2, 122);
    self.screenGradient.frame = self.screen.bounds;
    self.screenTitle.frame = CGRectMake(20, 34, w - pad * 2 - 40, 34);
    self.screenSub.frame = CGRectMake(20, 72, w - pad * 2 - 40, 20);
    self.inputControl.frame = CGRectMake(pad, 138, w - pad * 2, 30);
    // D-pad center
    CGFloat cx = w * 0.5, cy = 296;
    NSArray *offsets = @[@[@0, @-62], @[@-62, @0], @[@0, @0], @[ @62, @0], @[@0, @62]];
    for (NSInteger i = 0; i < 5; i++) {
        UIButton *b = self.buttons[1 + i];
        b.frame = CGRectMake(cx + [offsets[i][0] doubleValue] - 22, cy + [offsets[i][1] doubleValue] - 22, 44, 44);
    }
    self.buttons[0].frame = CGRectMake(pad, 206, 46, 46); self.buttons[0].layer.cornerRadius = 23;
    self.buttons[6].frame = CGRectMake(pad, 268, 46, 46); self.buttons[6].layer.cornerRadius = 23;
    self.buttons[7].frame = CGRectMake(w - pad - 46, 206, 46, 46); self.buttons[7].layer.cornerRadius = 23;
    self.buttons[8].frame = CGRectMake(w - pad - 46, 268, 46, 46); self.buttons[8].layer.cornerRadius = 23;
    self.volumeLabel.frame = CGRectMake(pad, 390, w - pad * 2, 20);
}

- (void)inputChanged { [HVExtrasStore shared].tvInputIndex = self.inputControl.selectedSegmentIndex; [self refreshUI]; }
- (void)powerTapped { [HVExtrasStore shared].tvPowered = ![HVExtrasStore shared].tvPowered; [self refreshUI]; }
- (void)playTapped { [HVExtrasStore shared].tvPlaying = ![HVExtrasStore shared].tvPlaying; [self refreshUI]; }
- (void)volDown { HVExtrasStore *s = [HVExtrasStore shared]; s.tvVolume = MAX(0, s.tvVolume - 8); [self refreshUI]; }
- (void)volUp { HVExtrasStore *s = [HVExtrasStore shared]; s.tvVolume = MIN(100, s.tvVolume + 8); [self refreshUI]; }
- (void)dpadTapped:(UIButton *)b {
    if (![HVExtrasStore shared].tvPowered) return;
    [UIView animateWithDuration:0.12 animations:^{ b.transform = CGAffineTransformMakeScale(0.86, 0.86); } completion:^(BOOL f) {
        [UIView animateWithDuration:0.2 animations:^{ b.transform = CGAffineTransformIdentity; }];
    }];
    UIImpactFeedbackGenerator *h = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight]; [h impactOccurred];
}

- (void)refreshUI {
    HVExtrasStore *s = [HVExtrasStore shared];
    NSArray *inputs = @[@"Home Screen", @"Music • Fever Dream", @"TV • Continue Watching", @"Photos • Memories"];
    self.screenTitle.text = s.tvPowered ? @"Apple TV" : @"TV Off";
    self.screenSub.text = s.tvPowered ? [NSString stringWithFormat:@"%@%@", inputs[MAX(0, MIN(s.tvInputIndex, 3))], s.tvPlaying ? @"  ▶︎ Playing" : @""] : @"Press power to turn on";
    self.screen.alpha = s.tvPowered ? 1.0 : 0.42;
    self.volumeLabel.text = [NSString stringWithFormat:@"Volume  %ld%%%@", (long)s.tvVolume, s.tvVolume == 0 ? @"  (Muted)" : @""];
    [self.buttons[6] setImage:[UIImage systemImageNamed:(s.tvPlaying ? @"pause.fill" : @"playpause.fill") withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:16 weight:UIImageSymbolWeightSemibold]] forState:UIControlStateNormal];
}
@end

#pragma mark - 10. Mirror / Center Stage

@interface HVMirrorAppViewController : HVNativeAppViewController
@property (nonatomic, strong) UIView *preview;
@property (nonatomic, strong) CAGradientLayer *previewGradient;
@property (nonatomic, strong) UIImageView *personView;
@property (nonatomic, strong) UILabel *filterLabel;
@property (nonatomic, strong) UISegmentedControl *filterControl;
@property (nonatomic, strong) UIButton *stageButton;
@property (nonatomic, strong) UILabel *statusLabel;
@end

@implementation HVMirrorAppViewController
- (void)buildContent {
    _preview = [[UIView alloc] init]; _preview.clipsToBounds = YES; _preview.layer.cornerRadius = 26.0; _preview.layer.cornerCurve = kCACornerCurveContinuous;
    _previewGradient = HVNativeGradient(@[HVHex(0x6A8AA8, 1), HVHex(0x2A3A52, 1)], CGPointMake(0, 0), CGPointMake(1, 1));
    [_preview.layer addSublayer:_previewGradient];
    _personView = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"person.crop.circle.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:120 weight:UIImageSymbolWeightUltraLight]]];
    _personView.tintColor = [UIColor colorWithWhite:1 alpha:0.5]; _personView.contentMode = UIViewContentModeScaleAspectFit;
    [_preview addSubview:_personView]; [self.contentView addSubview:_preview];
    _filterLabel = HVNativeLabel(@"", 14, UIFontWeightBold, [UIColor whiteColor]); _filterLabel.textAlignment = NSTextAlignmentCenter;
    _filterLabel.layer.shadowOpacity = 0.5; _filterLabel.layer.shadowRadius = 4; _filterLabel.tag = 841;
    [self.contentView addSubview:_filterLabel];
    _filterControl = [[UISegmentedControl alloc] initWithItems:@[@"Natural", @"Studio", @"Warm", @"B&W", @"Night"]];
    _filterControl.selectedSegmentIndex = [HVExtrasStore shared].mirrorFilterIndex;
    [_filterControl addTarget:self action:@selector(filterChanged) forControlEvents:UIControlEventValueChanged];
    [self.contentView addSubview:_filterControl];
    _stageButton = HVNativeTextButton(@"", UIFontWeightBold, [UIColor colorWithWhite:1 alpha:0.16], [UIColor whiteColor], self, @selector(stageTapped));
    [self.contentView addSubview:_stageButton];
    _statusLabel = HVNativeLabel(@"Your reflection stays private on this device.", 12, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.58]);
    _statusLabel.textAlignment = NSTextAlignmentCenter; [self.contentView addSubview:_statusLabel];
    [self refreshUI];
}
- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 18;
    self.preview.frame = CGRectMake(pad, 4, w - pad * 2, h - 160);
    self.previewGradient.frame = self.preview.bounds;
    self.personView.frame = CGRectMake(self.preview.bounds.size.width * 0.5 - 90, self.preview.bounds.size.height * 0.5 - 96, 180, 180);
    [self.contentView viewWithTag:841].frame = CGRectMake(pad, self.preview.frame.origin.y + self.preview.bounds.size.height - 34, w - pad * 2, 22);
    self.filterControl.frame = CGRectMake(pad, h - 138, w - pad * 2, 32);
    self.stageButton.frame = CGRectMake((w - 200) * 0.5, h - 92, 200, 40);
    self.statusLabel.frame = CGRectMake(pad, h - 40, w - pad * 2, 18);
}
- (void)filterChanged { [HVExtrasStore shared].mirrorFilterIndex = self.filterControl.selectedSegmentIndex; [self refreshUI]; }
- (void)stageTapped { [HVExtrasStore shared].mirrorCenterStage = ![HVExtrasStore shared].mirrorCenterStage; [self refreshUI]; }
- (void)refreshUI {
    HVExtrasStore *s = [HVExtrasStore shared];
    NSArray *names = @[@"Natural", @"Studio Lighting", @"Warm", @"Black & White", @"Night Mode"];
    NSArray *palettes = @[
        @[@0x6A8AA8, @0x2A3A52], @[@0x9AA8B8, @0x2A3040], @[@0xC8926A, @0x5A3A2A],
        @[@0x8A8A8A, @0x1E1E1E], @[@0x1E2A5A, @0x080B18]
    ];
    NSInteger fi = MAX(0, MIN(s.mirrorFilterIndex, 4));
    NSArray *p = palettes[fi];
    self.previewGradient.colors = @[(id)HVHex([p[0] unsignedIntValue], 1).CGColor, (id)HVHex([p[1] unsignedIntValue], 1).CGColor];
    self.filterLabel.text = names[fi];
    self.personView.alpha = (fi == 4) ? 0.75 : 0.5;
    [self.stageButton setTitle:(s.mirrorCenterStage ? @"Center Stage: ON" : @"Center Stage: OFF") forState:UIControlStateNormal];
    self.stageButton.backgroundColor = s.mirrorCenterStage ? [UIColor systemGreenColor] : [UIColor colorWithWhite:1 alpha:0.16];
    self.stageButton.layer.cornerRadius = 20;
}
@end

#pragma mark - 11. Safari Lite

@interface HVSafariLiteAppViewController : HVNativeAppViewController
@property (nonatomic, strong) UIView *addressBar;
@property (nonatomic, strong) UILabel *addressLabel;
@property (nonatomic, strong) NSMutableArray<UIButton *> *favButtons;
@property (nonatomic, strong) UIView *pageCard;
@property (nonatomic, strong) CAGradientLayer *pageGradient;
@property (nonatomic, strong) UILabel *pageTitle;
@property (nonatomic, strong) UILabel *pageBody;
@end

@implementation HVSafariLiteAppViewController {
    NSArray<NSDictionary *> *_pages;
}
- (void)buildContent {
    _pages = @[
        @{@"title": @"HomeView Guide", @"url": @"homeview.apple/guide", @"body": @"Welcome to HomeView.\n\nSwipe up for apps and widgets. Swipe down for Control Center. Touch and hold the display to switch or customize faces.\n\nSay “Hey Siri” or double-tap the home affordance for Apple Intelligence.", @"c": @[@0x2A4A8A, @0x101A32]},
        @{@"title": @"Apple", @"url": @"apple.com", @"body": @"Apple HomeView\n\nA magical way to stay connected to your home, your people, and your favorite moments — all on a beautiful wall-mounted display.", @"c": @[@0x3A3A44, @0x121218]},
        @{@"title": @"iCloud", @"url": @"icloud.com", @"body": @"iCloud Photos, Calendar, Reminders and Home data stay in sync across your devices. Changes appear on HomeView within seconds.", @"c": @[@0x2A6AA8, @0x10243A]},
        @{@"title": @"Local Weather", @"url": @"weather.apple/cupertino", @"body": @"Cupertino · Partly Cloudy\n\nLive conditions, hourly forecasts, sunrise and sunset, air quality, and next-hour precipitation are available on the Weather face and widget.", @"c": @[@0x2A7A9A, @0x12324A]}
    ];
    _favButtons = [NSMutableArray array];
    _addressBar = [[UIView alloc] init]; _addressBar.backgroundColor = [UIColor colorWithWhite:1 alpha:0.12]; _addressBar.layer.cornerRadius = 18.0; _addressBar.layer.cornerCurve = kCACornerCurveContinuous;
    [self.contentView addSubview:_addressBar];
    _addressLabel = HVNativeLabel(@"", 13, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.86]); _addressLabel.textAlignment = NSTextAlignmentCenter;
    [_addressBar addSubview:_addressLabel];
    UIImageView *lock = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"lock.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:10 weight:UIImageSymbolWeightBold]]];
    lock.tintColor = [UIColor colorWithWhite:1 alpha:0.55]; lock.tag = 851; [_addressBar addSubview:lock];
    for (NSInteger i = 0; i < 4; i++) {
        UIButton *b = HVNativeTextButton(_pages[i][@"title"], UIFontWeightSemibold, [UIColor colorWithWhite:1 alpha:0.10], [UIColor whiteColor], self, @selector(favTapped:));
        b.tag = i; b.titleLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightSemibold];
        [self.contentView addSubview:b]; [_favButtons addObject:b];
    }
    _pageCard = [[UIView alloc] init]; _pageCard.clipsToBounds = YES; _pageCard.layer.cornerRadius = 22.0; _pageCard.layer.cornerCurve = kCACornerCurveContinuous;
    _pageGradient = [CAGradientLayer layer]; [_pageCard.layer addSublayer:_pageGradient];
    _pageTitle = HVNativeLabel(@"", 26, UIFontWeightBold, [UIColor whiteColor]); _pageBody = HVNativeLabel(@"", 14, UIFontWeightMedium, [UIColor colorWithWhite:1 alpha:0.86]);
    _pageBody.numberOfLines = 0;
    [_pageCard addSubview:_pageTitle]; [_pageCard addSubview:_pageBody]; [self.contentView addSubview:_pageCard];
    [self refreshUI];
}
- (void)layoutContentInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height, pad = 14;
    self.addressBar.frame = CGRectMake(pad, 4, w - pad * 2, 34);
    self.addressLabel.frame = CGRectMake(24, 0, w - pad * 2 - 48, 34);
    [self.addressBar viewWithTag:851].frame = CGRectMake(w - 84, 11, 12, 12);
    CGFloat bw = (w - pad * 2 - 18) / 4.0;
    for (NSInteger i = 0; i < 4; i++) self.favButtons[i].frame = CGRectMake(pad + i * (bw + 6), 46, bw, 32);
    self.pageCard.frame = CGRectMake(pad, 88, w - pad * 2, h - 100);
    self.pageGradient.frame = self.pageCard.bounds;
    self.pageTitle.frame = CGRectMake(20, 20, w - pad * 2 - 40, 34);
    self.pageBody.frame = CGRectMake(20, 64, w - pad * 2 - 40, self.pageCard.bounds.size.height - 80);
}
- (void)favTapped:(UIButton *)b { [HVExtrasStore shared].safariPageIndex = b.tag; [self refreshUI]; }
- (void)refreshUI {
    NSInteger idx = MAX(0, MIN([HVExtrasStore shared].safariPageIndex, (NSInteger)_pages.count - 1));
    NSDictionary *p = _pages[idx];
    self.addressLabel.text = p[@"url"];
    self.pageTitle.text = p[@"title"];
    NSMutableParagraphStyle *ps = [[NSMutableParagraphStyle alloc] init]; ps.lineSpacing = 5.0;
    self.pageBody.attributedText = [[NSAttributedString alloc] initWithString:p[@"body"] attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:14 weight:UIFontWeightMedium], NSForegroundColorAttributeName: [UIColor colorWithWhite:1 alpha:0.86], NSParagraphStyleAttributeName: ps}];
    NSArray *c = p[@"c"];
    self.pageGradient.colors = @[(id)HVHex([c[0] unsignedIntValue], 1).CGColor, (id)HVHex([c[1] unsignedIntValue], 1).CGColor];
    for (NSInteger i = 0; i < (NSInteger)self.favButtons.count; i++) self.favButtons[i].backgroundColor = (i == idx) ? [UIColor systemBlueColor] : [UIColor colorWithWhite:1 alpha:0.10];
}
@end

#pragma mark - Factory

@implementation HVNativeAppFactory

+ (BOOL)supportsAppIdentifier:(NSString *)appID {
    static NSSet *ids;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        ids = [NSSet setWithArray:@[@"intercom", @"checkin", @"facetime", @"findmy", @"messages", @"photos", @"cameras", @"sing", @"tv", @"mirror", @"safari"]];
    });
    return [ids containsObject:appID];
}

+ (nullable HVNativeAppViewController *)nativeAppForIdentifier:(NSString *)appID {
    NSDictionary *titles = @{
        @"intercom": @"Intercom", @"checkin": @"Check In", @"facetime": @"FaceTime", @"findmy": @"Find My",
        @"messages": @"Messages", @"photos": @"Photos", @"cameras": @"Home Cameras", @"sing": @"Sing",
        @"tv": @"Apple TV", @"mirror": @"Mirror", @"safari": @"Safari"
    };
    NSString *title = titles[appID];
    if (!title) return nil;
    HVNativeAppViewController *vc = nil;
    if ([appID isEqualToString:@"intercom"]) vc = [[HVIntercomAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"checkin"]) vc = [[HVCheckInAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"facetime"]) vc = [[HVFaceTimeAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"findmy"]) vc = [[HVFindMyAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"messages"]) vc = [[HVMessagesAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"photos"]) vc = [[HVPhotosAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"cameras"]) vc = [[HVCamerasAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"sing"]) vc = [[HVSingAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"tv"]) vc = [[HVTVAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"mirror"]) vc = [[HVMirrorAppViewController alloc] initWithAppIdentifier:appID title:title];
    else if ([appID isEqualToString:@"safari"]) vc = [[HVSafariLiteAppViewController alloc] initWithAppIdentifier:appID title:title];
    return vc;
}

@end
