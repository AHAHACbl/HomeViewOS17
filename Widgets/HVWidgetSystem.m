#import "HVWidgetSystem.h"
#import "HVLiquidGlassView.h"

#pragma mark - Analog Clock & Circular Timer & Sparkline Custom Canvas Views

@interface HVWidgetAnalogCanvas : UIView
@property (nonatomic, strong) UIColor *fgColor;
@property (nonatomic, strong) UIColor *accentColor;
@property (nonatomic, strong, nullable) NSTimeZone *timeZone;
@property (nonatomic, assign) BOOL showNumerals;
/// Draws the original HomeFace.appex face-black-numerals@2x clock face mask instead of procedural ticks/numbers.
@property (nonatomic, assign) BOOL useHomeFaceClockArt;
@property (nonatomic, assign) BOOL homeMinimalClockStyle;
@end

@implementation HVWidgetAnalogCanvas
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; _fgColor = [UIColor labelColor]; _accentColor = [UIColor systemOrangeColor]; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    CGPoint c = CGPointMake(CGRectGetMidX(rect), CGRectGetMidY(rect));
    CGFloat r = MIN(rect.size.width, rect.size.height) * 0.46;

    if (self.homeMinimalClockStyle) {
        // Home Modular 6-tile clock: 12 rounded white hour ticks, white hands, no numerals.
        for (int i = 0; i < 12; i++) {
            CGFloat ang = (CGFloat)i * (M_PI * 2.0 / 12.0) - M_PI_2;
            CGFloat rIn = r * 0.80, rOut = r * 0.93;
            CGContextSetStrokeColorWithColor(ctx, [self.fgColor colorWithAlphaComponent:0.95].CGColor);
            CGContextSetLineWidth(ctx, MAX(3.2, r * 0.060));
            CGContextSetLineCap(ctx, kCGLineCapRound);
            CGContextMoveToPoint(ctx, c.x + cos(ang) * rIn, c.y + sin(ang) * rIn);
            CGContextAddLineToPoint(ctx, c.x + cos(ang) * rOut, c.y + sin(ang) * rOut);
            CGContextStrokePath(ctx);
        }
        NSDateComponents *dc2 = [[NSCalendar currentCalendar] components:(NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond) fromDate:[NSDate date]];
        CGFloat sec2 = dc2.second, min2 = dc2.minute + sec2 / 60.0, hr2 = (dc2.hour % 12) + min2 / 60.0;
        CGFloat hrA = hr2 * (M_PI * 2.0 / 12.0) - M_PI_2;
        CGFloat minA = min2 * (M_PI * 2.0 / 60.0) - M_PI_2;
        CGFloat secA = sec2 * (M_PI * 2.0 / 60.0) - M_PI_2;
        CGContextSetStrokeColorWithColor(ctx, self.fgColor.CGColor);
        CGContextSetLineCap(ctx, kCGLineCapRound);
        // hour
        CGContextSetLineWidth(ctx, MAX(5.0, r * 0.085));
        CGContextMoveToPoint(ctx, c.x - cos(hrA) * r * 0.12, c.y - sin(hrA) * r * 0.12);
        CGContextAddLineToPoint(ctx, c.x + cos(hrA) * r * 0.46, c.y + sin(hrA) * r * 0.46);
        CGContextStrokePath(ctx);
        // minute
        CGContextSetLineWidth(ctx, MAX(3.6, r * 0.062));
        CGContextMoveToPoint(ctx, c.x - cos(minA) * r * 0.14, c.y - sin(minA) * r * 0.14);
        CGContextAddLineToPoint(ctx, c.x + cos(minA) * r * 0.70, c.y + sin(minA) * r * 0.70);
        CGContextStrokePath(ctx);
        // second
        CGContextSetLineWidth(ctx, MAX(1.4, r * 0.024));
        CGContextSetStrokeColorWithColor(ctx, [self.fgColor colorWithAlphaComponent:0.92].CGColor);
        CGContextMoveToPoint(ctx, c.x - cos(secA) * r * 0.20, c.y - sin(secA) * r * 0.20);
        CGContextAddLineToPoint(ctx, c.x + cos(secA) * r * 0.80, c.y + sin(secA) * r * 0.80);
        CGContextStrokePath(ctx);
        // hub
        CGContextSetFillColorWithColor(ctx, self.fgColor.CGColor);
        CGContextFillEllipseInRect(ctx, CGRectMake(c.x - 4.5, c.y - 4.5, 9.0, 9.0));
        return;
    }

    if (self.useHomeFaceClockArt) {
        // Original HomeFace.appex Assets.car "face-black-numerals@2x" alpha mask (572x572), tinted with foreground color.
        static UIImage *sClockMask;
        static dispatch_once_t once;
        dispatch_once(&once, ^{
            NSString *path = [[NSBundle mainBundle] pathForResource:@"HomeFace/FaceArt/face-black-numerals@2x" ofType:@"png"];
            if (path) sClockMask = [UIImage imageWithContentsOfFile:path];
        });
        if (sClockMask.CGImage) {
            CGFloat side = MIN(rect.size.width, rect.size.height) * 0.96;
            CGRect box = CGRectMake(c.x - side * 0.5, c.y - side * 0.5, side, side);
            CGContextSaveGState(ctx);
            CGContextTranslateCTM(ctx, box.origin.x, box.origin.y + box.size.height);
            CGContextScaleCTM(ctx, 1.0, -1.0);
            CGContextClipToMask(ctx, CGRectMake(0, 0, side, side), sClockMask.CGImage);
            CGContextSetFillColorWithColor(ctx, self.fgColor.CGColor);
            CGContextFillRect(ctx, CGRectMake(0, 0, side, side));
            CGContextRestoreGState(ctx);
        }
    }

    // 60 precision dial ticks
    if (!self.useHomeFaceClockArt) for (int i = 0; i < 60; i++) {
        BOOL major = (i % 5 == 0);
        CGFloat ang = (CGFloat)i * (M_PI * 2.0 / 60.0) - M_PI_2;
        CGFloat rOut = r;
        CGFloat rIn = r - (major ? r * 0.13 : r * 0.06);
        CGContextSetStrokeColorWithColor(ctx, [self.fgColor colorWithAlphaComponent:(major ? 0.85 : 0.30)].CGColor);
        CGContextSetLineWidth(ctx, major ? 1.8 : 1.0);
        CGContextSetLineCap(ctx, kCGLineCapRound);
        CGContextMoveToPoint(ctx, c.x + cos(ang) * rIn, c.y + sin(ang) * rIn);
        CGContextAddLineToPoint(ctx, c.x + cos(ang) * rOut, c.y + sin(ang) * rOut);
        CGContextStrokePath(ctx);
    }

    if (self.showNumerals && !self.useHomeFaceClockArt) {
        UIFont *nf = [UIFont systemFontOfSize:MAX(9.0, r * 0.23) weight:UIFontWeightSemibold];
        NSDictionary *attrs = @{NSFontAttributeName: nf, NSForegroundColorAttributeName: [self.fgColor colorWithAlphaComponent:0.88]};
        for (int h = 1; h <= 12; h++) {
            CGFloat ang = (CGFloat)h * (M_PI * 2.0 / 12.0) - M_PI_2;
            NSString *s = [NSString stringWithFormat:@"%d", h];
            CGSize sz = [s sizeWithAttributes:attrs];
            CGPoint p = CGPointMake(c.x + cos(ang) * (r * 0.72) - sz.width * 0.5,
                                    c.y + sin(ang) * (r * 0.72) - sz.height * 0.5);
            [s drawAtPoint:p withAttributes:attrs];
        }
    }

    NSCalendar *cal = [NSCalendar currentCalendar];
    if (self.timeZone) cal.timeZone = self.timeZone;
    NSDateComponents *dc = [cal components:(NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond | NSCalendarUnitNanosecond)
                                  fromDate:[NSDate date]];
    CGFloat sec = dc.second + dc.nanosecond / 1e9;
    CGFloat min = dc.minute + sec / 60.0;
    CGFloat hr  = (dc.hour % 12) + min / 60.0;

    CGFloat hrAng  = hr  * (M_PI * 2.0 / 12.0) - M_PI_2;
    CGFloat minAng = min * (M_PI * 2.0 / 60.0) - M_PI_2;
    CGFloat secAng = sec * (M_PI * 2.0 / 60.0) - M_PI_2;

    // Hour hand
    CGContextSetStrokeColorWithColor(ctx, self.fgColor.CGColor);
    CGContextSetLineWidth(ctx, MAX(2.8, r * 0.085));
    CGContextSetLineCap(ctx, kCGLineCapRound);
    CGContextMoveToPoint(ctx, c.x, c.y);
    CGContextAddLineToPoint(ctx, c.x + cos(hrAng) * (r * 0.48), c.y + sin(hrAng) * (r * 0.48));
    CGContextStrokePath(ctx);

    // Minute hand
    CGContextSetLineWidth(ctx, MAX(2.0, r * 0.055));
    CGContextMoveToPoint(ctx, c.x, c.y);
    CGContextAddLineToPoint(ctx, c.x + cos(minAng) * (r * 0.76), c.y + sin(minAng) * (r * 0.76));
    CGContextStrokePath(ctx);

    // Second hand
    CGContextSetStrokeColorWithColor(ctx, self.accentColor.CGColor);
    CGContextSetLineWidth(ctx, 1.3);
    CGContextMoveToPoint(ctx, c.x - cos(secAng) * (r * 0.14), c.y - sin(secAng) * (r * 0.14));
    CGContextAddLineToPoint(ctx, c.x + cos(secAng) * (r * 0.84), c.y + sin(secAng) * (r * 0.84));
    CGContextStrokePath(ctx);

    // Center hub
    CGContextSetFillColorWithColor(ctx, self.accentColor.CGColor);
    CGContextFillEllipseInRect(ctx, CGRectMake(c.x - 3.5, c.y - 3.5, 7.0, 7.0));
}
@end

// CircularTicksView matching TimersWidgetExtension binary class name
@interface HVCircularTicksCanvas : UIView
@property (nonatomic, assign) CGFloat progress; // 0..1 remaining
@property (nonatomic, strong) UIColor *accentColor;
@property (nonatomic, strong) UIColor *trackColor;
@end

@implementation HVCircularTicksCanvas
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; _accentColor = [UIColor systemOrangeColor]; _trackColor = [UIColor colorWithWhite:1 alpha:0.2]; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    CGPoint c = CGPointMake(CGRectGetMidX(rect), CGRectGetMidY(rect));
    CGFloat r = MIN(rect.size.width, rect.size.height) * 0.45;
    int total = 48;
    int lit = (int)round(self.progress * total);
    for (int i = 0; i < total; i++) {
        CGFloat ang = (CGFloat)i * (M_PI * 2.0 / total) - M_PI_2;
        BOOL active = (i < lit);
        CGContextSetStrokeColorWithColor(ctx, (active ? self.accentColor : self.trackColor).CGColor);
        CGContextSetLineWidth(ctx, active ? 2.2 : 1.5);
        CGContextSetLineCap(ctx, kCGLineCapRound);
        CGContextMoveToPoint(ctx, c.x + cos(ang) * (r - 7.0), c.y + sin(ang) * (r - 7.0));
        CGContextAddLineToPoint(ctx, c.x + cos(ang) * r, c.y + sin(ang) * r);
        CGContextStrokePath(ctx);
    }
}
@end

@interface HVSparklineCanvas : UIView
@property (nonatomic, strong) NSArray<NSNumber *> *points;
@property (nonatomic, strong) UIColor *lineColor;
@end

@implementation HVSparklineCanvas
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; _lineColor = [UIColor systemGreenColor]; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    if (self.points.count < 2) return;
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    double mn = 1e9, mx = -1e9;
    for (NSNumber *n in self.points) {
        double v = n.doubleValue;
        if (v < mn) mn = v;
        if (v > mx) mx = v;
    }
    double span = MAX(mx - mn, 0.01);
    UIBezierPath *path = [UIBezierPath bezierPath];
    UIBezierPath *fill = [UIBezierPath bezierPath];
    for (NSUInteger i = 0; i < self.points.count; i++) {
        CGFloat x = rect.origin.x + ((CGFloat)i / (CGFloat)(self.points.count - 1)) * rect.size.width;
        CGFloat y = rect.origin.y + rect.size.height * (1.0 - (self.points[i].doubleValue - mn) / span) * 0.84 + rect.size.height * 0.08;
        if (i == 0) {
            [path moveToPoint:CGPointMake(x, y)];
            [fill moveToPoint:CGPointMake(x, rect.size.height)];
            [fill addLineToPoint:CGPointMake(x, y)];
        } else {
            [path addLineToPoint:CGPointMake(x, y)];
            [fill addLineToPoint:CGPointMake(x, y)];
        }
    }
    [fill addLineToPoint:CGPointMake(rect.size.width, rect.size.height)];
    [fill closePath];

    CGContextSaveGState(ctx);
    [fill addClip];
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    NSArray *cols = @[(id)[self.lineColor colorWithAlphaComponent:0.35].CGColor, (id)[self.lineColor colorWithAlphaComponent:0.0].CGColor];
    CGGradientRef grad = CGGradientCreateWithColors(cs, (__bridge CFArrayRef)cols, NULL);
    CGContextDrawLinearGradient(ctx, grad, CGPointMake(0, 0), CGPointMake(0, rect.size.height), 0);
    CGGradientRelease(grad);
    CGColorSpaceRelease(cs);
    CGContextRestoreGState(ctx);

    [self.lineColor setStroke];
    path.lineWidth = 2.2;
    path.lineJoinStyle = kCGLineJoinRound;
    path.lineCapStyle = kCGLineCapRound;
    [path stroke];
}
@end


// Next-hour precipitation bar chart (WeatherWidget "LargePrecipitationViewAttributesFactory").
@interface HVPrecipChartCanvas : UIView
@property (nonatomic, strong) NSArray<NSNumber *> *chances; // 0..1
@property (nonatomic, strong) UIColor *accentColor;
@end

@implementation HVPrecipChartCanvas
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; _accentColor = [UIColor systemBlueColor]; _chances = @[]; }
    return self;
}
- (void)setChances:(NSArray<NSNumber *> *)chances { _chances = chances; [self setNeedsDisplay]; }
- (void)drawRect:(CGRect)rect {
    NSArray<NSNumber *> *vals = self.chances.count ? self.chances : @[@0.15, @0.35, @0.6, @0.45, @0.25, @0.1];
    CGFloat n = (CGFloat)vals.count;
    CGFloat gap = 3.0;
    CGFloat bw = (rect.size.width - gap * (n - 1)) / n;
    for (NSUInteger i = 0; i < vals.count; i++) {
        CGFloat v = MAX(0.06, MIN(1.0, vals[i].doubleValue));
        CGFloat bh = MAX(4.0, rect.size.height * v);
        CGRect r = CGRectMake(i * (bw + gap), rect.size.height - bh, bw, bh);
        UIBezierPath *bp = [UIBezierPath bezierPathWithRoundedRect:r cornerRadius:MIN(bw, 5.0) * 0.5];
        [[self.accentColor colorWithAlphaComponent:(0.35 + 0.55 * v)] setFill];
        [bp fill];
    }
}
@end

#pragma mark - HVWidgetView

@interface HVWidgetView ()
@property (nonatomic, strong, nullable) HVLiquidGlassView *glassCard;
@property (nonatomic, strong) UIView *innerContainer;
@property (nonatomic, strong, nullable) HVWidgetAnalogCanvas *analogCanvas;
@property (nonatomic, strong, nullable) HVCircularTicksCanvas *timerCanvas;
@property (nonatomic, strong, nullable) HVSparklineCanvas *sparklineCanvas;
@property (nonatomic, strong, nullable) UILabel *primaryLabel;
@property (nonatomic, strong, nullable) UILabel *secondaryLabel;
@property (nonatomic, strong, nullable) UILabel *tertiaryLabel;
@property (nonatomic, strong, nullable) UIImageView *iconView;
@property (nonatomic, strong, nullable) UIButton *actionButton;
@property (nonatomic, strong, nullable) UIView *monthGridHost;
@property (nonatomic, strong, nullable) HVPrecipChartCanvas *precipCanvas;
@property (nonatomic, strong, nullable) UIView *previewHost;
@property (nonatomic, strong, nullable) CAGradientLayer *previewGradient;
@property (nonatomic, strong, nullable) UIView *liveBadge;
@end

@implementation HVWidgetView
- (void)setUseHomeFaceClockArt:(BOOL)v {
    _useHomeFaceClockArt = v;
    if (self.analogCanvas) { self.analogCanvas.useHomeFaceClockArt = v; [self.analogCanvas setNeedsDisplay]; }
}
- (void)setHomeMinimalClockStyle:(BOOL)v {
    _homeMinimalClockStyle = v;
    if (self.analogCanvas) { self.analogCanvas.homeMinimalClockStyle = v; [self.analogCanvas setNeedsDisplay]; }
}

+ (NSString *)displayNameForKind:(HVWidgetKind)kind {
    switch (kind) {
        case HVWidgetKindCalendarDate:    return @"Calendar Date";
        case HVWidgetKindCalendarMonth:   return @"Calendar Month";
        case HVWidgetKindAnalogClock:     return @"Analog Clock";
        case HVWidgetKindDigitalClock:    return @"Digital Clock";
        case HVWidgetKindWorldClock:      return @"World Clock";
        case HVWidgetKindWeatherForecast: return @"Weather Forecast";
        case HVWidgetKindWeatherDetails:  return @"Weather Details";
        case HVWidgetKindWeatherSunMoon:  return @"Sunrise & Sunset";
        case HVWidgetKindHomeAccessory:   return @"Home Control";
        case HVWidgetKindTimers:          return @"Timers";
        case HVWidgetKindAlarms:          return @"Alarms";
        case HVWidgetKindMusicNowPlaying: return @"Music";
        case HVWidgetKindPodcasts:        return @"Podcasts";
        case HVWidgetKindSoundscapes:     return @"Soundscapes";
        case HVWidgetKindStocks:          return @"Stocks";
        case HVWidgetKindReminders:       return @"Reminders";
        case HVWidgetKindCheckIn:         return @"Check In";
        case HVWidgetKindIntercom:        return @"Intercom";
        case HVWidgetKindHomeScene:       return @"Home Scene";
        case HVWidgetKindWeatherPrecip:   return @"Precipitation";
        case HVWidgetKindCamera:          return @"Camera";
        default:                          return @"Widget";
    }
}

+ (NSString *)symbolForKind:(HVWidgetKind)kind {
    switch (kind) {
        case HVWidgetKindCalendarDate:    return @"calendar";
        case HVWidgetKindCalendarMonth:   return @"calendar.day.timeline.left";
        case HVWidgetKindAnalogClock:     return @"clock";
        case HVWidgetKindDigitalClock:    return @"clock.badge.checkmark";
        case HVWidgetKindWorldClock:      return @"globe";
        case HVWidgetKindWeatherForecast: return @"cloud.sun.fill";
        case HVWidgetKindWeatherDetails:  return @"aqi.medium";
        case HVWidgetKindWeatherSunMoon:  return @"sunrise.fill";
        case HVWidgetKindHomeAccessory:   return @"house.fill";
        case HVWidgetKindTimers:          return @"timer";
        case HVWidgetKindAlarms:          return @"alarm.fill";
        case HVWidgetKindMusicNowPlaying: return @"music.note";
        case HVWidgetKindPodcasts:        return @"podcasts";
        case HVWidgetKindSoundscapes:     return @"waveform";
        case HVWidgetKindStocks:          return @"chart.line.uptrend.xyaxis";
        case HVWidgetKindReminders:       return @"checklist";
        case HVWidgetKindCheckIn:         return @"checkmark.circle.fill";
        case HVWidgetKindIntercom:        return @"waveform.circle.fill";
        case HVWidgetKindHomeScene:       return @"sparkles";
        case HVWidgetKindWeatherPrecip:   return @"cloud.rain.fill";
        case HVWidgetKindCamera:          return @"video.fill";
        default:                          return @"square.grid.2x2";
    }
}

+ (NSString *)companionAppIDForKind:(HVWidgetKind)kind {
    switch (kind) {
        case HVWidgetKindCalendarDate:
        case HVWidgetKindCalendarMonth:   return @"calendar";
        case HVWidgetKindAnalogClock:
        case HVWidgetKindDigitalClock:
        case HVWidgetKindWorldClock:      return @"worldclock";
        case HVWidgetKindWeatherForecast:
        case HVWidgetKindWeatherDetails:
        case HVWidgetKindWeatherSunMoon:  return @"weather";
        case HVWidgetKindHomeAccessory:   return @"home";
        case HVWidgetKindTimers:          return @"timers";
        case HVWidgetKindAlarms:          return @"alarms";
        case HVWidgetKindMusicNowPlaying: return @"music";
        case HVWidgetKindPodcasts:        return @"podcasts";
        case HVWidgetKindSoundscapes:     return @"soundscapes";
        case HVWidgetKindStocks:          return @"stocks";
        case HVWidgetKindReminders:       return @"reminders";
        case HVWidgetKindCheckIn:         return @"checkin";
        case HVWidgetKindIntercom:        return @"intercom";
        case HVWidgetKindHomeScene:       return @"home";
        case HVWidgetKindWeatherPrecip:   return @"weather";
        case HVWidgetKindCamera:          return @"cameras";
        default:                          return @"home";
    }
}

- (instancetype)initWithKind:(HVWidgetKind)kind {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _kind = kind;
        _themeForegroundColor = [UIColor whiteColor];
        _themeAccentColor = [UIColor systemOrangeColor];
        _useDarkStyle = YES;
        _useGlassCard = NO;
        self.backgroundColor = [UIColor clearColor];

        _innerContainer = [[UIView alloc] initWithFrame:CGRectZero];
        _innerContainer.backgroundColor = [UIColor clearColor];
        [self addSubview:_innerContainer];

        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCardTap)];
        [self addGestureRecognizer:tap];

        [self buildWidgetHierarchy];
        [self refreshContent];

        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(refreshContent) name:HVDataEngineDidUpdateNotification object:nil];
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(onTick) name:HVDataEngineTimerTickNotification object:nil];
    }
    return self;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)setUseGlassCard:(BOOL)useGlassCard {
    _useGlassCard = useGlassCard;
    if (useGlassCard && !self.glassCard) {
        self.glassCard = [[HVLiquidGlassView alloc] initWithPreset:(self.useDarkStyle ? HVGlassPresetDark : HVGlassPresetRegular)
                                                      cornerRadius:28.0];
        [self insertSubview:self.glassCard atIndex:0];
        [self.innerContainer removeFromSuperview];
        [self.glassCard.contentView addSubview:self.innerContainer];
        self.innerContainer.frame = self.bounds;
        [self.innerContainer setNeedsLayout];
    } else if (!useGlassCard && self.glassCard) {
        [self.innerContainer removeFromSuperview];
        [self addSubview:self.innerContainer];
        [self.glassCard removeFromSuperview];
        self.glassCard = nil;
    }
    [self setNeedsLayout];
}

- (void)buildWidgetHierarchy {
    for (UIView *sub in self.innerContainer.subviews) [sub removeFromSuperview];
    self.analogCanvas = nil; self.timerCanvas = nil; self.sparklineCanvas = nil;
    self.primaryLabel = nil; self.secondaryLabel = nil; self.tertiaryLabel = nil;
    self.iconView = nil; self.actionButton = nil; self.monthGridHost = nil;
    self.precipCanvas = nil; self.previewHost = nil; self.previewGradient = nil; self.liveBadge = nil;

    self.iconView = [[UIImageView alloc] init];
    self.iconView.contentMode = UIViewContentModeScaleAspectFit;

    self.primaryLabel = [[UILabel alloc] init];
    self.secondaryLabel = [[UILabel alloc] init];
    self.tertiaryLabel = [[UILabel alloc] init];
    self.primaryLabel.adjustsFontSizeToFitWidth = YES;
    self.primaryLabel.minimumScaleFactor = 0.6;
    self.secondaryLabel.adjustsFontSizeToFitWidth = YES;
    self.secondaryLabel.minimumScaleFactor = 0.7;

    self.actionButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.actionButton addTarget:self action:@selector(handlePrimaryAction) forControlEvents:UIControlEventTouchUpInside];
    [HVDesignTokens applySquircleRadius:14.0 toLayer:self.actionButton.layer];

    switch (self.kind) {
        case HVWidgetKindAnalogClock:
        case HVWidgetKindWorldClock: {
            self.analogCanvas = [[HVWidgetAnalogCanvas alloc] init];
            self.analogCanvas.showNumerals = (self.kind == HVWidgetKindAnalogClock);
            self.analogCanvas.useHomeFaceClockArt = _useHomeFaceClockArt;
            self.analogCanvas.homeMinimalClockStyle = _homeMinimalClockStyle;
            [self.innerContainer addSubview:self.analogCanvas];
            if (self.kind == HVWidgetKindWorldClock) {
                [self.innerContainer addSubview:self.secondaryLabel];
            }
            break;
        }
        case HVWidgetKindCalendarMonth: {
            [self.innerContainer addSubview:self.secondaryLabel];
            self.monthGridHost = [[UIView alloc] init];
            [self.innerContainer addSubview:self.monthGridHost];
            break;
        }
        case HVWidgetKindTimers: {
            self.timerCanvas = [[HVCircularTicksCanvas alloc] init];
            [self.innerContainer addSubview:self.timerCanvas];
            [self.innerContainer addSubview:self.primaryLabel];
            [self.innerContainer addSubview:self.secondaryLabel];
            [self.innerContainer addSubview:self.actionButton];
            break;
        }
        case HVWidgetKindStocks: {
            [self.innerContainer addSubview:self.primaryLabel];
            [self.innerContainer addSubview:self.secondaryLabel];
            [self.innerContainer addSubview:self.tertiaryLabel];
            self.sparklineCanvas = [[HVSparklineCanvas alloc] init];
            [self.innerContainer addSubview:self.sparklineCanvas];
            break;
        }
        case HVWidgetKindWeatherPrecip: {
            self.precipCanvas = [[HVPrecipChartCanvas alloc] init];
            [self.innerContainer addSubview:self.iconView];
            [self.innerContainer addSubview:self.secondaryLabel];
            [self.innerContainer addSubview:self.primaryLabel];
            [self.innerContainer addSubview:self.tertiaryLabel];
            [self.innerContainer addSubview:self.precipCanvas];
            break;
        }
        case HVWidgetKindCamera: {
            self.previewHost = [[UIView alloc] init];
            self.previewHost.clipsToBounds = YES;
            self.previewHost.layer.cornerRadius = 22.0;
            self.previewHost.layer.cornerCurve = kCACornerCurveContinuous;
            self.previewGradient = [CAGradientLayer layer];
            self.previewGradient.startPoint = CGPointMake(0.0, 0.0);
            self.previewGradient.endPoint = CGPointMake(0.0, 1.0);
            [self.previewHost.layer addSublayer:self.previewGradient];
            self.liveBadge = [[UIView alloc] init];
            self.liveBadge.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
            self.liveBadge.layer.cornerRadius = 8.0;
            UILabel *live = [[UILabel alloc] init];
            live.text = @"● LIVE";
            live.font = [UIFont systemFontOfSize:8.5 weight:UIFontWeightBold];
            live.textColor = [UIColor colorWithWhite:1.0 alpha:0.94];
            live.textAlignment = NSTextAlignmentCenter;
            live.tag = 701;
            [self.liveBadge addSubview:live];
            [self.previewHost addSubview:self.liveBadge];
            [self.innerContainer addSubview:self.previewHost];
            [self.innerContainer addSubview:self.primaryLabel];
            [self.innerContainer addSubview:self.secondaryLabel];
            [self.innerContainer addSubview:self.tertiaryLabel];
            self.iconView.hidden = YES;
            self.actionButton.hidden = YES;
            break;
        }
        default: {
            [self.innerContainer addSubview:self.iconView];
            [self.innerContainer addSubview:self.primaryLabel];
            [self.innerContainer addSubview:self.secondaryLabel];
            [self.innerContainer addSubview:self.tertiaryLabel];
            [self.innerContainer addSubview:self.actionButton];
            break;
        }
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    if (self.glassCard) {
        self.glassCard.frame = self.bounds;
        // contentView mirrors the glass bounds; use bounds directly so the first
        // layout pass doesn't capture a stale contentView.bounds (zero).
        self.innerContainer.frame = self.bounds;
    } else {
        self.innerContainer.frame = self.bounds;
    }
    CGRect b = self.innerContainer.bounds;
    CGFloat w = b.size.width, h = b.size.height;
    CGFloat pad = MAX(10.0, w * 0.085);

    switch (self.kind) {
        case HVWidgetKindAnalogClock:
            self.analogCanvas.frame = CGRectInset(b, pad * 0.5, pad * 0.5);
            break;
        case HVWidgetKindWorldClock:
            self.secondaryLabel.frame = CGRectMake(pad, pad * 0.6, w - pad * 2, 18);
            self.analogCanvas.frame = CGRectMake(pad, pad * 0.6 + 20, w - pad * 2, h - pad * 1.4 - 20);
            break;
        case HVWidgetKindCalendarDate:
            self.secondaryLabel.frame = CGRectMake(pad, pad, w - pad * 2, 24);
            self.primaryLabel.frame = CGRectMake(pad, pad + 24, w - pad * 2, h - pad * 2 - 44);
            self.tertiaryLabel.frame = CGRectMake(pad, h - pad - 18, w - pad * 2, 18);
            self.iconView.hidden = YES;
            self.actionButton.hidden = YES;
            break;
        case HVWidgetKindCalendarMonth:
            self.secondaryLabel.frame = CGRectMake(pad, pad * 0.7, w - pad * 2, 20);
            self.monthGridHost.frame = CGRectMake(pad * 0.8, pad * 0.7 + 22, w - pad * 1.6, h - pad * 1.4 - 22);
            [self layoutMonthGrid];
            break;
        case HVWidgetKindDigitalClock:
            self.secondaryLabel.frame = CGRectMake(pad, pad, w - pad * 2, 22);
            self.primaryLabel.frame = CGRectMake(pad, h * 0.30, w - pad * 2, h * 0.44);
            self.tertiaryLabel.frame = CGRectMake(pad, h - pad - 20, w - pad * 2, 20);
            self.iconView.hidden = YES;
            self.actionButton.hidden = YES;
            break;
        case HVWidgetKindWeatherForecast:
        case HVWidgetKindWeatherDetails:
        case HVWidgetKindWeatherSunMoon:
            self.iconView.frame = CGRectMake(w - pad - 26, pad, 26, 26);
            self.secondaryLabel.frame = CGRectMake(pad, pad, w - pad * 2 - 30, 22);
            self.primaryLabel.frame = CGRectMake(pad, pad + 28, w - pad * 2, h * 0.40);
            self.tertiaryLabel.frame = CGRectMake(pad, h - pad - 34, w - pad * 2, 34);
            self.actionButton.hidden = YES;
            break;
        case HVWidgetKindTimers: {
            CGFloat sz = MIN(w, h) - pad * 1.2;
            self.timerCanvas.frame = CGRectMake((w - sz) * 0.5, (h - sz) * 0.5, sz, sz);
            self.secondaryLabel.frame = CGRectMake(pad, h * 0.25, w - pad * 2, 16);
            self.primaryLabel.frame = CGRectMake(pad, h * 0.36, w - pad * 2, 34);
            self.actionButton.frame = CGRectMake((w - 64) * 0.5, h * 0.64, 64, 28);
            break;
        }
        case HVWidgetKindStocks:
            self.primaryLabel.frame = CGRectMake(pad, pad, w * 0.55, 24);
            self.tertiaryLabel.frame = CGRectMake(w * 0.52, pad + 2, w * 0.48 - pad, 20);
            self.secondaryLabel.frame = CGRectMake(pad, pad + 24, w - pad * 2, 24);
            self.sparklineCanvas.frame = CGRectMake(pad, pad + 54, w - pad * 2, MAX(24, h - pad * 2 - 54));
            break;
        case HVWidgetKindWeatherPrecip:
            self.iconView.frame = CGRectMake(w - pad - 26, pad, 26, 26);
            self.secondaryLabel.frame = CGRectMake(pad, pad, w - pad * 2 - 30, 20);
            self.primaryLabel.frame = CGRectMake(pad, pad + 22, w - pad * 2, 34);
            self.precipCanvas.frame = CGRectMake(pad, pad + 62, w - pad * 2, MAX(22, h - pad * 2 - 96));
            self.tertiaryLabel.frame = CGRectMake(pad, h - pad - 20, w - pad * 2, 20);
            self.actionButton.hidden = YES;
            break;
        case HVWidgetKindCamera: {
            self.previewHost.frame = b;
            self.previewGradient.frame = self.previewHost.bounds;
            self.liveBadge.frame = CGRectMake(pad, pad, 48, 17);
            [self.liveBadge viewWithTag:701].frame = self.liveBadge.bounds;
            self.secondaryLabel.frame = CGRectMake(pad, pad, w - pad * 2, 16);
            self.tertiaryLabel.frame = CGRectMake(pad, h - pad - 18, w - pad * 2, 18);
            self.primaryLabel.frame = CGRectMake(pad, h - pad - 42, w - pad * 2, 24);
            break;
        }
        default: { // HomeAccessory, Alarms, Music, Podcasts, Soundscapes, Reminders, CheckIn, Intercom, HomeScene
            self.iconView.frame = CGRectMake(pad, pad, 34, 34);
            self.secondaryLabel.frame = CGRectMake(pad, pad + 42, w - pad * 2, 22);
            self.primaryLabel.frame = CGRectMake(pad, pad + 62, w - pad * 2, 26);
            self.tertiaryLabel.frame = CGRectMake(pad, pad + 88, w - pad * 2, 18);
            self.actionButton.frame = CGRectMake(pad, h - pad - 30, w - pad * 2, 30);
            break;
        }
    }
}

- (void)layoutMonthGrid {
    for (UIView *v in self.monthGridHost.subviews) [v removeFromSuperview];
    CGRect gb = self.monthGridHost.bounds;
    if (gb.size.width < 20 || gb.size.height < 20) return;

    NSCalendar *cal = [NSCalendar currentCalendar];
    NSDate *now = [NSDate date];
    NSDateComponents *cur = [cal components:(NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay) fromDate:now];
    NSDateComponents *first = [cur copy]; first.day = 1;
    NSDate *firstDate = [cal dateFromComponents:first];
    NSInteger startWeekday = [cal component:NSCalendarUnitWeekday fromDate:firstDate] - 1;
    NSRange daysRange = [cal rangeOfUnit:NSCalendarUnitDay inUnit:NSCalendarUnitMonth forDate:now];

    CGFloat cw = gb.size.width / 7.0;
    CGFloat ch = gb.size.height / 7.0;
    NSArray *wk = @[@"S", @"M", @"T", @"W", @"T", @"F", @"S"];
    for (int i = 0; i < 7; i++) {
        UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(i * cw, 0, cw, ch)];
        l.text = wk[i];
        l.font = [UIFont systemFontOfSize:MAX(7.5, ch * 0.52) weight:UIFontWeightBold];
        l.textColor = [self.themeForegroundColor colorWithAlphaComponent:0.50];
        l.textAlignment = NSTextAlignmentCenter;
        [self.monthGridHost addSubview:l];
    }
    for (NSInteger d = 1; d <= (NSInteger)daysRange.length; d++) {
        NSInteger slot = startWeekday + (d - 1);
        NSInteger row = 1 + (slot / 7);
        NSInteger col = slot % 7;
        if (row >= 7) break;
        UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(col * cw, row * ch, cw, ch)];
        l.text = [NSString stringWithFormat:@"%ld", (long)d];
        l.font = [UIFont systemFontOfSize:MAX(8.0, ch * 0.56) weight:(d == cur.day ? UIFontWeightBold : UIFontWeightMedium)];
        l.textAlignment = NSTextAlignmentCenter;
        if (d == cur.day) {
            l.backgroundColor = self.themeAccentColor;
            l.textColor = [UIColor whiteColor];
            l.layer.cornerRadius = MIN(cw, ch) * 0.48;
            l.clipsToBounds = YES;
        } else {
            l.textColor = [self.themeForegroundColor colorWithAlphaComponent:0.88];
        }
        [self.monthGridHost addSubview:l];
    }
}

- (void)onTick {
    if (self.kind == HVWidgetKindTimers || self.kind == HVWidgetKindMusicNowPlaying ||
        self.kind == HVWidgetKindCheckIn || self.kind == HVWidgetKindCamera ||
        self.kind == HVWidgetKindWeatherPrecip) {
        [self refreshContent];
    }
}

- (void)tickClock {
    if (self.analogCanvas) {
        [self.analogCanvas setNeedsDisplay];
    }
    if (self.kind == HVWidgetKindDigitalClock || self.kind == HVWidgetKindCheckIn ||
        self.kind == HVWidgetKindCamera) {
        [self refreshContent];
    }
}

- (void)refreshContent {
    HVDataEngine *data = [HVDataEngine shared];
    UIColor *fg = data.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.95 alpha:1.0] : self.themeForegroundColor;
    UIColor *subFg = [fg colorWithAlphaComponent:0.68];
    UIColor *acc = data.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.85 alpha:1.0] : self.themeAccentColor;

    self.primaryLabel.textColor = fg;
    self.secondaryLabel.textColor = subFg;
    self.tertiaryLabel.textColor = subFg;
    self.iconView.tintColor = acc;
    self.actionButton.backgroundColor = [acc colorWithAlphaComponent:0.24];
    [self.actionButton setTitleColor:fg forState:UIControlStateNormal];
    self.actionButton.titleLabel.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightSemibold];

    NSDate *now = [NSDate date];
    switch (self.kind) {
        case HVWidgetKindCalendarDate: {
            NSDateFormatter *df = [NSDateFormatter new];
            df.dateFormat = @"EEE MMM";
            self.secondaryLabel.text = [df stringFromDate:now];
            self.secondaryLabel.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
            self.secondaryLabel.textColor = acc;
            df.dateFormat = @"d";
            self.primaryLabel.text = [df stringFromDate:now];
            self.primaryLabel.font = [UIFont systemFontOfSize:82 weight:UIFontWeightBold];
            self.tertiaryLabel.text = data.calendarEvents.firstObject ? data.calendarEvents.firstObject.title : @"No Events";
            self.tertiaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
            break;
        }
        case HVWidgetKindCalendarMonth: {
            NSDateFormatter *df = [NSDateFormatter new];
            df.dateFormat = @"MMMM yyyy";
            self.secondaryLabel.text = [df stringFromDate:now];
            self.secondaryLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightBold];
            self.secondaryLabel.textColor = acc;
            [self layoutMonthGrid];
            break;
        }
        case HVWidgetKindAnalogClock:
            self.analogCanvas.fgColor = fg;
            self.analogCanvas.accentColor = acc;
            [self.analogCanvas setNeedsDisplay];
            break;
        case HVWidgetKindDigitalClock: {
            NSDateFormatter *df = [NSDateFormatter new];
            df.dateFormat = @"h:mm";
            self.primaryLabel.text = [df stringFromDate:now];
            self.primaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:52 weight:UIFontWeightBold];
            df.dateFormat = @"EEEE";
            self.secondaryLabel.text = [df stringFromDate:now];
            self.secondaryLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
            df.dateFormat = @"ss 'sec'";
            self.tertiaryLabel.text = [df stringFromDate:now];
            self.tertiaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:12 weight:UIFontWeightMedium];
            break;
        }
        case HVWidgetKindWorldClock: {
            NSDictionary *city = data.worldCities[self.itemIndex % data.worldCities.count];
            self.secondaryLabel.text = [NSString stringWithFormat:@"%@ • %@", city[@"abbr"], city[@"city"]];
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightBold];
            self.secondaryLabel.textAlignment = NSTextAlignmentCenter;
            self.analogCanvas.timeZone = [NSTimeZone timeZoneWithName:city[@"tz"]];
            self.analogCanvas.fgColor = fg;
            self.analogCanvas.accentColor = acc;
            [self.analogCanvas setNeedsDisplay];
            break;
        }
        case HVWidgetKindWeatherForecast: {
            HVWeatherSnapshot *w = data.weather;
            self.secondaryLabel.text = w.cityName;
            self.secondaryLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
            self.primaryLabel.text = [NSString stringWithFormat:@"%ld°", (long)w.currentTempF];
            self.primaryLabel.font = [UIFont systemFontOfSize:56 weight:UIFontWeightLight];
            self.tertiaryLabel.numberOfLines = 2;
            self.tertiaryLabel.text = [NSString stringWithFormat:@"%@\nH:%ld°  L:%ld°", w.conditionText, (long)w.highTempF, (long)w.lowTempF];
            self.tertiaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
            self.iconView.image = [UIImage systemImageNamed:w.symbolName];
            break;
        }
        case HVWidgetKindWeatherDetails: {
            HVWeatherSnapshot *w = data.weather;
            self.secondaryLabel.text = @"Air & Comfort";
            self.secondaryLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
            self.primaryLabel.text = [NSString stringWithFormat:@"AQI %ld", (long)w.aqi];
            self.primaryLabel.font = [UIFont systemFontOfSize:34 weight:UIFontWeightBold];
            self.tertiaryLabel.numberOfLines = 2;
            self.tertiaryLabel.text = [NSString stringWithFormat:@"Humidity %ld%%  •  UV %ld\nWind %ld mph", (long)w.humidityPercent, (long)w.uvIndex, (long)w.windMPH];
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            self.iconView.image = [UIImage systemImageNamed:@"wind"];
            break;
        }
        case HVWidgetKindWeatherSunMoon: {
            HVWeatherSnapshot *w = data.weather;
            self.secondaryLabel.text = @"Sunset & Moon";
            self.secondaryLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
            self.primaryLabel.text = w.sunsetText;
            self.primaryLabel.font = [UIFont systemFontOfSize:30 weight:UIFontWeightSemibold];
            self.tertiaryLabel.numberOfLines = 2;
            self.tertiaryLabel.text = [NSString stringWithFormat:@"Sunrise %@\n%@", w.sunriseText, w.moonPhase];
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            self.iconView.image = [UIImage systemImageNamed:@"sunset.fill"];
            break;
        }
        case HVWidgetKindHomeAccessory: {
            HVHomeAccessory *a = data.accessories[self.itemIndex % data.accessories.count];
            self.iconView.image = [UIImage systemImageNamed:a.symbolName];
            self.iconView.tintColor = a.isOn ? a.accentColor : subFg;
            self.secondaryLabel.text = a.room;
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
            self.primaryLabel.text = a.name;
            self.primaryLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
            self.tertiaryLabel.text = (a.kind == HVAccessoryKindThermostat) ? [NSString stringWithFormat:@"%.0f° Heating", a.value] : (a.isOn ? @"Active" : @"Off");
            self.tertiaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            self.tertiaryLabel.textColor = a.isOn ? a.accentColor : subFg;
            [self.actionButton setTitle:(a.isOn ? @"Turn Off" : @"Turn On") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindTimers: {
            HVTimerItem *t = data.timers.firstObject;
            NSInteger rem = (NSInteger)ceil(t.remaining);
            self.secondaryLabel.text = t.label;
            self.secondaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightSemibold];
            self.secondaryLabel.textAlignment = NSTextAlignmentCenter;
            self.primaryLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)(rem / 60), (long)(rem % 60)];
            self.primaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:26 weight:UIFontWeightBold];
            self.primaryLabel.textAlignment = NSTextAlignmentCenter;
            self.timerCanvas.progress = (t.totalDuration > 0) ? (t.remaining / t.totalDuration) : 0;
            self.timerCanvas.accentColor = acc;
            self.timerCanvas.trackColor = [fg colorWithAlphaComponent:0.18];
            [self.timerCanvas setNeedsDisplay];
            [self.actionButton setTitle:(t.isRunning ? @"Pause" : @"Start") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindAlarms: {
            HVAlarmItem *al = data.alarms.firstObject;
            self.iconView.image = [UIImage systemImageNamed:@"alarm.fill"];
            self.secondaryLabel.text = @"Next Alarm";
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
            self.primaryLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)al.hour, (long)al.minute];
            self.primaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:26 weight:UIFontWeightBold];
            self.tertiaryLabel.text = [NSString stringWithFormat:@"%@ • %@", al.label, al.enabled ? @"ON" : @"OFF"];
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            [self.actionButton setTitle:(al.enabled ? @"Disable" : @"Enable") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindMusicNowPlaying: {
            self.iconView.image = [UIImage systemImageNamed:@"music.note"];
            self.secondaryLabel.text = data.nowPlayingArtist;
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
            self.primaryLabel.text = data.nowPlayingTitle;
            self.primaryLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
            self.tertiaryLabel.text = data.isMusicPlaying ? @"Now Playing" : @"Recently Played";
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            [self.actionButton setTitle:(data.isMusicPlaying ? @"Pause" : @"Play") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindPodcasts: {
            NSDictionary *ep = data.podcastEpisodes[data.currentPodcastIndex % data.podcastEpisodes.count];
            self.iconView.image = [UIImage systemImageNamed:@"podcasts"];
            self.iconView.tintColor = ep[@"color"];
            self.secondaryLabel.text = ep[@"show"];
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            self.primaryLabel.text = ep[@"episode"];
            self.primaryLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightBold];
            self.tertiaryLabel.text = ep[@"remaining"];
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            [self.actionButton setTitle:(data.isPodcastPlaying ? @"Pause" : @"Play") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindSoundscapes: {
            NSDictionary *sc = data.soundscapes[data.activeSoundscapeIndex % data.soundscapes.count];
            self.iconView.image = [UIImage systemImageNamed:sc[@"symbol"]];
            self.iconView.tintColor = sc[@"color"];
            self.secondaryLabel.text = @"Soundscapes";
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
            self.primaryLabel.text = sc[@"title"];
            self.primaryLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
            self.tertiaryLabel.text = data.isSoundscapePlaying ? @"Ambient Audio Active" : @"Tap to Play";
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            [self.actionButton setTitle:(data.isSoundscapePlaying ? @"Pause" : @"Play") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindStocks: {
            HVStockQuote *q = data.stocks[self.itemIndex % data.stocks.count];
            BOOL up = (q.changePercent >= 0);
            UIColor *deltaCol = data.redNightMode ? acc : (up ? [UIColor systemGreenColor] : [UIColor systemRedColor]);
            self.primaryLabel.text = q.symbol;
            self.primaryLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
            self.tertiaryLabel.text = [NSString stringWithFormat:@"%+.2f%%", q.changePercent];
            self.tertiaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:13 weight:UIFontWeightBold];
            self.tertiaryLabel.textColor = deltaCol;
            self.tertiaryLabel.textAlignment = NSTextAlignmentRight;
            self.secondaryLabel.text = [NSString stringWithFormat:@"$%.2f", q.price];
            self.secondaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:16 weight:UIFontWeightSemibold];
            self.secondaryLabel.textColor = fg;
            self.sparklineCanvas.points = q.sparkline;
            self.sparklineCanvas.lineColor = deltaCol;
            [self.sparklineCanvas setNeedsDisplay];
            break;
        }
        case HVWidgetKindReminders: {
            HVReminderItem *r = data.reminders.firstObject;
            self.iconView.image = [UIImage systemImageNamed:(r.completed ? @"checkmark.circle.fill" : @"circle")];
            self.secondaryLabel.text = @"Reminders";
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            self.primaryLabel.text = r.title;
            self.primaryLabel.font = [UIFont systemFontOfSize:14.5 weight:UIFontWeightBold];
            self.tertiaryLabel.text = r.dueText;
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            [self.actionButton setTitle:(r.completed ? @"Undo" : @"Complete") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindCheckIn: {
            BOOL active = data.checkInActive && data.checkInArrivalDate;
            self.iconView.image = [UIImage systemImageNamed:(active ? @"figure.walk.motion" : @"checkmark.circle.fill")];
            self.secondaryLabel.text = @"Check In";
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            if (active) {
                NSInteger secs = MAX(0, (NSInteger)ceil([data.checkInArrivalDate timeIntervalSinceNow]));
                NSInteger mins = secs / 60, rem = secs % 60;
                self.primaryLabel.text = [NSString stringWithFormat:@"%ld min", (long)MAX(1, (NSInteger)ceil(secs / 60.0))];
                self.primaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:22 weight:UIFontWeightBold];
                self.tertiaryLabel.text = [NSString stringWithFormat:@"Arriving %@ in %02ld:%02ld", data.checkInDestination, (long)mins, (long)rem];
                [self.actionButton setTitle:@"Cancel Check In" forState:UIControlStateNormal];
            } else {
                self.primaryLabel.text = [NSString stringWithFormat:@"To %@", data.checkInDestination];
                self.primaryLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
                self.tertiaryLabel.text = [NSString stringWithFormat:@"Let %@ know you arrived safely", data.checkInContactName];
                [self.actionButton setTitle:@"Start Check In" forState:UIControlStateNormal];
            }
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            break;
        }
        case HVWidgetKindIntercom: {
            NSDictionary *room = data.intercomRooms[MAX(0, MIN(data.intercomRoomIndex, (NSInteger)data.intercomRooms.count - 1))];
            self.iconView.image = [UIImage systemImageNamed:(data.intercomTalking ? @"waveform" : @"waveform.circle.fill")];
            self.secondaryLabel.text = [NSString stringWithFormat:@"Intercom • %@", room[@"name"]];
            self.secondaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightSemibold];
            self.primaryLabel.text = @"Announce";
            self.primaryLabel.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
            NSDictionary *last = data.intercomAnnouncements.firstObject;
            self.tertiaryLabel.text = last ? [NSString stringWithFormat:@"“%@”", last[@"text"]] : @"Tap to broadcast";
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
            [self.actionButton setTitle:(data.intercomTalking ? @"Broadcasting…" : @"Hold to Talk") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindHomeScene: {
            NSMutableArray<HVHomeAccessory *> *scenes = [NSMutableArray array];
            for (HVHomeAccessory *a in data.accessories) if (a.kind == HVAccessoryKindScene) [scenes addObject:a];
            if (scenes.count == 0) { self.primaryLabel.text = @"No Scenes"; break; }
            HVHomeAccessory *sc = scenes[(NSUInteger)self.itemIndex % scenes.count];
            self.iconView.image = [UIImage systemImageNamed:sc.symbolName];
            self.iconView.tintColor = sc.isOn ? sc.accentColor : subFg;
            self.secondaryLabel.text = @"Scene";
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            self.primaryLabel.text = sc.name;
            self.primaryLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
            self.tertiaryLabel.text = (sc.isOn ? @"Active" : @"Tap to Run");
            self.tertiaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            self.tertiaryLabel.textColor = sc.isOn ? sc.accentColor : subFg;
            [self.actionButton setTitle:(sc.isOn ? @"Turn Scene Off" : @"Run Scene") forState:UIControlStateNormal];
            break;
        }
        case HVWidgetKindWeatherPrecip: {
            HVWeatherSnapshot *w = data.weather;
            self.iconView.image = [UIImage systemImageNamed:@"cloud.rain.fill"];
            self.secondaryLabel.text = @"Next Hour";
            self.secondaryLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            NSMutableArray<NSNumber *> *chances = [NSMutableArray array];
            NSArray *hourly = w.hourly.count ? w.hourly : nil;
            for (NSUInteger i = 0; i < 6; i++) {
                NSDictionary *h = hourly ? hourly[i % hourly.count] : nil;
                NSString *sym = h[@"sym"] ?: @"cloud.sun.fill";
                double chance = 0.08;
                if ([sym containsString:@"rain"]) chance = 0.72 + 0.06 * (i % 3);
                else if ([sym containsString:@"snow"]) chance = 0.64;
                else if ([sym containsString:@"cloud"]) chance = 0.22 + 0.05 * (i % 2);
                else if ([sym containsString:@"sun"]) chance = 0.05;
                [chances addObject:@(MIN(0.96, chance))];
            }
            double peak = [[chances valueForKeyPath:@"@max.self"] doubleValue];
            self.primaryLabel.text = [NSString stringWithFormat:@"%ld%% chance", (long)round(peak * 100.0)];
            self.primaryLabel.font = [UIFont systemFontOfSize:24 weight:UIFontWeightBold];
            self.tertiaryLabel.text = [NSString stringWithFormat:@"%@ • %@", w.conditionText, peak > 0.5 ? @"Carry an umbrella" : @"Mostly dry"];
            self.tertiaryLabel.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightMedium];
            self.precipCanvas.accentColor = acc;
            self.precipCanvas.chances = chances;
            break;
        }
        case HVWidgetKindCamera: {
            HVHomeCamera *cam = data.cameras[(NSUInteger)self.itemIndex % MAX(1, (NSUInteger)data.cameras.count)];
            self.previewGradient.colors = @[(id)cam.skyColor.CGColor, (id)cam.groundColor.CGColor];
            self.previewGradient.locations = @[@0.0, @0.68];
            self.secondaryLabel.text = cam.room;
            self.secondaryLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightSemibold];
            self.secondaryLabel.textColor = [UIColor colorWithWhite:1 alpha:0.86];
            self.primaryLabel.text = cam.name;
            self.primaryLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightBold];
            self.primaryLabel.textColor = [UIColor whiteColor];
            NSDateFormatter *tf = [NSDateFormatter new]; tf.dateFormat = @"h:mm:ss a";
            self.tertiaryLabel.text = [tf stringFromDate:[NSDate date]];
            self.tertiaryLabel.font = [UIFont monospacedDigitSystemFontOfSize:10 weight:UIFontWeightMedium];
            self.tertiaryLabel.textColor = [UIColor colorWithWhite:1 alpha:0.80];
            self.tertiaryLabel.textAlignment = NSTextAlignmentRight;
            break;
        }
        default: break;
    }
}

- (void)handlePrimaryAction {
    HVDataEngine *data = [HVDataEngine shared];
    switch (self.kind) {
        case HVWidgetKindHomeAccessory:
            [data toggleAccessory:data.accessories[self.itemIndex % data.accessories.count]];
            break;
        case HVWidgetKindTimers:
            if (data.timers.firstObject) [data toggleTimer:data.timers.firstObject];
            break;
        case HVWidgetKindAlarms:
            if (data.alarms.firstObject) { data.alarms.firstObject.enabled = !data.alarms.firstObject.enabled; [data notifyDataUpdated]; }
            break;
        case HVWidgetKindMusicNowPlaying:
            [data toggleMusicPlayback];
            break;
        case HVWidgetKindPodcasts:
            [data togglePodcastPlayback];
            break;
        case HVWidgetKindSoundscapes:
            [data toggleSoundscapeAtIndex:data.activeSoundscapeIndex];
            break;
        case HVWidgetKindReminders:
            if (data.reminders.firstObject) { data.reminders.firstObject.completed = !data.reminders.firstObject.completed; [data notifyDataUpdated]; }
            break;
        case HVWidgetKindCheckIn:
            if (data.checkInActive) [data cancelCheckIn];
            else [data startCheckInTo:data.checkInDestination contact:data.checkInContactName etaMinutes:data.checkInETAMinutes];
            break;
        case HVWidgetKindIntercom:
            data.intercomTalking = !data.intercomTalking;
            if (data.intercomTalking) {
                [data sendIntercomAnnouncement:@"Hello from HomeView!" toRoomIndex:data.intercomRoomIndex];
                data.intercomTalking = NO;
            }
            [data notifyDataUpdated];
            break;
        case HVWidgetKindHomeScene: {
            NSMutableArray<HVHomeAccessory *> *scenes = [NSMutableArray array];
            for (HVHomeAccessory *a in data.accessories) if (a.kind == HVAccessoryKindScene) [scenes addObject:a];
            if (scenes.count) [data toggleAccessory:scenes[(NSUInteger)self.itemIndex % scenes.count]];
            break;
        }
        default:
            [self handleCardTap];
            break;
    }
}

- (void)handleCardTap {
    if ([self.delegate respondsToSelector:@selector(widgetDidRequestOpenApp:)]) {
        [self.delegate widgetDidRequestOpenApp:[HVWidgetView companionAppIDForKind:self.kind]];
    }
}

@end

#pragma mark - HVWidgetStackView (Vertically Swipeable Smart Stack)

@interface HVWidgetStackView () <UIScrollViewDelegate>
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray<HVWidgetView *> *widgetViews;
@property (nonatomic, strong) UIStackView *dotsStack;
@end

@implementation HVWidgetStackView

- (instancetype)initWithWidgetKinds:(NSArray<NSNumber *> *)kinds {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _widgetKinds = [kinds mutableCopy];
        _widgetViews = [NSMutableArray array];
        _themeForegroundColor = [UIColor whiteColor];
        _themeAccentColor = [UIColor systemBlueColor];
        _useDarkStyle = YES;
        _useGlassCard = NO;

        _scrollView = [[UIScrollView alloc] initWithFrame:CGRectZero];
        _scrollView.pagingEnabled = YES;
        _scrollView.showsVerticalScrollIndicator = NO;
        _scrollView.showsHorizontalScrollIndicator = NO;
        _scrollView.delegate = self;
        _scrollView.clipsToBounds = YES;
        [HVDesignTokens applySquircleRadius:26.0 toLayer:_scrollView.layer];
        [self addSubview:_scrollView];

        _dotsStack = [[UIStackView alloc] init];
        _dotsStack.axis = UILayoutConstraintAxisVertical;
        _dotsStack.spacing = 4.0;
        _dotsStack.alignment = UIStackViewAlignmentCenter;
        _dotsStack.userInteractionEnabled = NO;
        [self addSubview:_dotsStack];

        [self reloadWidgets];
    }
    return self;
}

- (void)reloadWidgets {
    for (UIView *v in self.widgetViews) [v removeFromSuperview];
    [self.widgetViews removeAllObjects];
    for (UIView *d in self.dotsStack.arrangedSubviews) [d removeFromSuperview];

    for (NSUInteger i = 0; i < self.widgetKinds.count; i++) {
        HVWidgetKind k = (HVWidgetKind)self.widgetKinds[i].integerValue;
        HVWidgetView *wv = [[HVWidgetView alloc] initWithKind:k];
        wv.itemIndex = (NSInteger)i;
        wv.themeForegroundColor = self.themeForegroundColor;
        wv.themeAccentColor = self.themeAccentColor;
        wv.useDarkStyle = self.useDarkStyle;
        wv.useGlassCard = self.useGlassCard;
        wv.delegate = self.delegate;
        [wv refreshContent];
        [self.scrollView addSubview:wv];
        [self.widgetViews addObject:wv];

        UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 4, 4)];
        dot.layer.cornerRadius = 2.0;
        [dot.widthAnchor constraintEqualToConstant:4.0].active = YES;
        [dot.heightAnchor constraintEqualToConstant:4.0].active = YES;
        [self.dotsStack addArrangedSubview:dot];
    }
    self.dotsStack.hidden = (self.widgetKinds.count <= 1);
    [self updateDots];
    [self setNeedsLayout];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.scrollView.frame = self.bounds;
    CGFloat w = self.bounds.size.width, h = self.bounds.size.height;
    self.scrollView.contentSize = CGSizeMake(w, h * MAX(1, self.widgetViews.count));
    for (NSUInteger i = 0; i < self.widgetViews.count; i++) {
        self.widgetViews[i].frame = CGRectMake(0, h * (CGFloat)i, w, h);
    }
    CGFloat dotsH = self.widgetKinds.count * 8.0;
    self.dotsStack.frame = CGRectMake(w - 10.0, (h - dotsH) * 0.5, 6.0, dotsH);
    [self.scrollView setContentOffset:CGPointMake(0, self.currentIndex * h) animated:NO];
}

- (void)updateDots {
    for (NSUInteger i = 0; i < self.dotsStack.arrangedSubviews.count; i++) {
        UIView *d = self.dotsStack.arrangedSubviews[i];
        d.backgroundColor = [self.themeForegroundColor colorWithAlphaComponent:(i == (NSUInteger)self.currentIndex ? 0.90 : 0.25)];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    CGFloat h = MAX(self.bounds.size.height, 1.0);
    self.currentIndex = (NSInteger)round(scrollView.contentOffset.y / h);
    [self updateDots];
}

- (void)advanceToNextWidget {
    if (self.widgetKinds.count <= 1) return;
    self.currentIndex = (self.currentIndex + 1) % (NSInteger)self.widgetKinds.count;
    [self.scrollView setContentOffset:CGPointMake(0, self.currentIndex * self.bounds.size.height) animated:YES];
    [self updateDots];
}

- (void)tickClocks {
    for (HVWidgetView *w in self.widgetViews) {
        [w tickClock];
    }
}

@end
