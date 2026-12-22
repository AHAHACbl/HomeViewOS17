#import "HVPrimaryFaces.h"
#import "HVFirmwareAssets.h"
#import "HVFirmwareSound.h"

#pragma mark - 1. HVHomeModularFaceVC (HomeFace.appex)

// ---- Custom-drawn Home Modular dashboard glyphs (match ug_12) ----

@interface HVHomeChevronView : UIView
@property (nonatomic, assign) BOOL pointingUp;
@end
@implementation HVHomeChevronView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    CGFloat w = rect.size.width, h = rect.size.height;
    CGContextSetShadowWithColor(ctx, CGSizeMake(0, 1.5), 4.0, [UIColor colorWithWhite:0 alpha:0.28].CGColor);
    [[UIColor whiteColor] setStroke];
    UIBezierPath *p = [UIBezierPath bezierPath];
    p.lineWidth = 5.5; p.lineCapStyle = kCGLineCapRound; p.lineJoinStyle = kCGLineJoinRound;
    if (self.pointingUp) {
        [p moveToPoint:CGPointMake(3.0, h - 3.0)];
        [p addLineToPoint:CGPointMake(w * 0.5, 3.0)];
        [p addLineToPoint:CGPointMake(w - 3.0, h - 3.0)];
    } else {
        [p moveToPoint:CGPointMake(3.0, 3.0)];
        [p addLineToPoint:CGPointMake(w * 0.5, h - 3.0)];
        [p addLineToPoint:CGPointMake(w - 3.0, 3.0)];
    }
    p.stroke;
}
@end

// Analog clock (white numerals, 60 minute ticks, 10:09:30 hands) drawn over the circular glass tile.
@interface HVHomeFaceClockView : UIView
@end
@implementation HVHomeFaceClockView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    CGFloat side = MIN(rect.size.width, rect.size.height);
    CGPoint c = CGPointMake(rect.size.width * 0.5, rect.size.height * 0.5);
    CGFloat R = side * 0.5;

    // Outer ring
    [[UIColor colorWithWhite:1.0 alpha:0.92] setStroke];
    UIBezierPath *ring = [UIBezierPath bezierPathWithArcCenter:c radius:R - 2.2 startAngle:0 endAngle:M_PI * 2 clockwise:YES];
    ring.lineWidth = 2.6; [ring stroke];

    // 60 minute ticks
    for (NSInteger i = 0; i < 60; i++) {
        CGFloat ang = (CGFloat)i * (M_PI * 2.0 / 60.0);
        BOOL major = (i % 5 == 0);
        CGFloat rOuter = R - 6.5;
        CGFloat rInner = rOuter - (major ? 6.5 : 4.0);
        CGFloat alpha = major ? 0.80 : 0.50;
        [[UIColor colorWithWhite:1.0 alpha:alpha] setStroke];
        UIBezierPath *t = [UIBezierPath bezierPath];
        t.lineWidth = major ? 1.9 : 1.5; t.lineCapStyle = kCGLineCapRound;
        [t moveToPoint:CGPointMake(c.x + sin(ang) * rInner, c.y - cos(ang) * rInner)];
        [t addLineToPoint:CGPointMake(c.x + sin(ang) * rOuter, c.y - cos(ang) * rOuter)];
        [t stroke];
    }

    // Numerals 1..12 (SF Rounded Semibold)
    UIFontDescriptor *desc = [[UIFont systemFontOfSize:21.5 weight:UIFontWeightSemibold].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    UIFont *numFont = desc ? [UIFont fontWithDescriptor:desc size:21.5] : [UIFont systemFontOfSize:21.5 weight:UIFontWeightSemibold];
    NSDictionary *attrs = @{NSFontAttributeName: numFont, NSForegroundColorAttributeName: [UIColor colorWithWhite:1.0 alpha:0.94]};
    CGFloat numRadius = side * 0.348;
    for (NSInteger n = 1; n <= 12; n++) {
        CGFloat ang = (CGFloat)n * (M_PI * 2.0 / 12.0);
        CGPoint p = CGPointMake(c.x + sin(ang) * numRadius, c.y - cos(ang) * numRadius);
        NSString *str = [NSString stringWithFormat:@"%ld", (long)n];
        CGSize sz = [str sizeWithAttributes:attrs];
        CGContextSaveGState(ctx);
        CGContextSetShadowWithColor(ctx, CGSizeMake(0, 1), 2.0, [UIColor colorWithWhite:0 alpha:0.16].CGColor);
        [str drawAtPoint:CGPointMake(p.x - sz.width * 0.5, p.y - sz.height * 0.5) withAttributes:attrs];
        CGContextRestoreGState(ctx);
    }

    // Hands: 10:09:30
    CGFloat hourAngle = (10.0 + 9.0 / 60.0) * 30.0 * M_PI / 180.0;
    CGFloat minuteAngle = 9.0 * 6.0 * M_PI / 180.0;

    CGContextSaveGState(ctx);
    CGContextSetShadowWithColor(ctx, CGSizeMake(0, 1.5), 3.5, [UIColor colorWithWhite:0 alpha:0.22].CGColor);

    // Hour hand (width 11, length 46)
    [[UIColor whiteColor] setStroke];
    UIBezierPath *hh = [UIBezierPath bezierPath];
    hh.lineWidth = 11.0; hh.lineCapStyle = kCGLineCapRound;
    [hh moveToPoint:CGPointMake(c.x + sin(hourAngle) * 6.0, c.y - cos(hourAngle) * 6.0)];
    [hh addLineToPoint:CGPointMake(c.x + sin(hourAngle) * 45.0, c.y - cos(hourAngle) * 45.0)];
    [hh stroke];

    // Minute hand (width 9.5, length 68)
    UIBezierPath *mh = [UIBezierPath bezierPath];
    mh.lineWidth = 9.5; mh.lineCapStyle = kCGLineCapRound;
    [mh moveToPoint:CGPointMake(c.x + sin(minuteAngle) * 6.0, c.y - cos(minuteAngle) * 6.0)];
    [mh addLineToPoint:CGPointMake(c.x + sin(minuteAngle) * 67.0, c.y - cos(minuteAngle) * 67.0)];
    [mh stroke];
    CGContextRestoreGState(ctx);

    // Second hand (thin vertical down)
    CGContextSaveGState(ctx);
    CGContextSetShadowWithColor(ctx, CGSizeMake(0, 1), 2.0, [UIColor colorWithWhite:0 alpha:0.22].CGColor);
    [[UIColor colorWithWhite:1.0 alpha:0.92] setStroke];
    UIBezierPath *sh = [UIBezierPath bezierPath];
    sh.lineWidth = 1.8; sh.lineCapStyle = kCGLineCapRound;
    [sh moveToPoint:CGPointMake(c.x, c.y - 18.0)];
    [sh addLineToPoint:CGPointMake(c.x, c.y + 79.0)];
    [sh stroke];
    CGContextRestoreGState(ctx);

    // Center pivot
    [[UIColor colorWithWhite:0.3 alpha:0.45] setFill];
    [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c.x - 5.0, c.y - 5.0, 10.0, 10.0)] fill];
    [[UIColor whiteColor] setFill];
    [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c.x - 2.8, c.y - 2.8, 5.6, 5.6)] fill];
}
@end

// Tile-local glyph views (tile coordinate 168x168) for fan, fork/knife, lock, pendant lamp.
typedef NS_ENUM(NSInteger, HVHomeGlyphKind) {
    HVHomeGlyphKindFan = 0,
    HVHomeGlyphKindForkKnife,
    HVHomeGlyphKindLock,
    HVHomeGlyphKindLamp
};

@interface HVHomeTileGlyphView : UIView
@property (nonatomic, assign) HVHomeGlyphKind kind;
@end
@implementation HVHomeTileGlyphView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    [[UIColor whiteColor] setFill];
    [[UIColor whiteColor] setStroke];
    switch (self.kind) {
        case HVHomeGlyphKindFan: {
            CGPoint c = CGPointMake(83.5, 52.0);
            // stadium base + stem
            UIBezierPath *base = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(c.x - 20.5, 76.5, 41.0, 5.2) cornerRadius:2.6];
            [base fill];
            UIBezierPath *stem = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(c.x - 2.5, 71.0, 5.0, 9.0) cornerRadius:1.2];
            [stem fill];
            // ring
            [[UIColor colorWithWhite:1.0 alpha:0.88] setStroke];
            UIBezierPath *ring = [UIBezierPath bezierPathWithArcCenter:c radius:23.8 startAngle:0 endAngle:M_PI * 2 clockwise:YES];
            ring.lineWidth = 4.6; [ring stroke];
            // 4 pinwheel petals
            [[UIColor colorWithWhite:1.0 alpha:0.96] setFill];
            for (NSInteger i = 0; i < 4; i++) {
                CGFloat a = (M_PI * 0.25) + i * (M_PI * 0.5);
                CGPoint pc = CGPointMake(c.x + cos(a) * 8.6, c.y + sin(a) * 8.6);
                // teardrop-ish petal: rotated ellipse
                CGContextSaveGState(ctx);
                CGContextTranslateCTM(ctx, pc.x, pc.y);
                CGContextRotateCTM(ctx, a + M_PI * 0.5);
                UIBezierPath *petal = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(-8.2, -8.0, 16.4, 17.5)];
                [petal fill];
                CGContextRestoreGState(ctx);
            }
            // small center hub (subtle ring)
            [[UIColor colorWithWhite:0.78 alpha:0.55] setFill];
            [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c.x - 3.4, c.y - 3.4, 6.8, 6.8)] fill];
            [[UIColor whiteColor] setFill];
            [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c.x - 1.8, c.y - 1.8, 3.6, 3.6)] fill];
            break;
        }
        case HVHomeGlyphKindForkKnife: {
            // Fork (left): local x 70..84, y 24..76
            UIBezierPath *fork = [UIBezierPath bezierPath];
            // handle (rounded, centered x=77)
            [fork appendPath:[UIBezierPath bezierPathWithRoundedRect:CGRectMake(74.9, 45.0, 4.3, 31.0) cornerRadius:2.1]];
            // head
            UIBezierPath *head = [UIBezierPath bezierPath];
            [head moveToPoint:CGPointMake(70.0, 26.5)];
            [head addLineToPoint:CGPointMake(73.2, 26.5)];
            [head addLineToPoint:CGPointMake(73.2, 37.0)];
            [head addLineToPoint:CGPointMake(75.2, 37.0)];
            [head addLineToPoint:CGPointMake(75.2, 26.5)];
            [head addLineToPoint:CGPointMake(78.6, 26.5)];
            [head addLineToPoint:CGPointMake(78.6, 37.0)];
            [head addLineToPoint:CGPointMake(80.6, 37.0)];
            [head addLineToPoint:CGPointMake(80.6, 26.5)];
            [head addLineToPoint:CGPointMake(84.0, 26.5)];
            [head addLineToPoint:CGPointMake(84.0, 42.0)];
            [head addCurveToPoint:CGPointMake(79.6, 48.5) controlPoint1:CGPointMake(84.0, 46.0) controlPoint2:CGPointMake(82.0, 48.2)];
            [head addLineToPoint:CGPointMake(79.2, 48.5)];
            [head addLineToPoint:CGPointMake(79.2, 74.5)];
            [head addArcWithCenter:CGPointMake(77.0, 74.5) radius:2.2 startAngle:0 endAngle:M_PI clockwise:YES];
            [head addLineToPoint:CGPointMake(74.8, 48.5)];
            [head addLineToPoint:CGPointMake(74.4, 48.5)];
            [head addCurveToPoint:CGPointMake(70.0, 42.0) controlPoint1:CGPointMake(72.0, 48.2) controlPoint2:CGPointMake(70.0, 46.0)];
            [head closePath];
            [head fill];
            [fork fill];

            // Knife (right): x 89..99, y 22..76
            UIBezierPath *knife = [UIBezierPath bezierPath];
            [knife moveToPoint:CGPointMake(89.0, 24.0)];
            [knife addCurveToPoint:CGPointMake(98.2, 41.5) controlPoint1:CGPointMake(94.2, 26.5) controlPoint2:CGPointMake(97.6, 33.0)];
            [knife addCurveToPoint:CGPointMake(98.0, 48.0) controlPoint1:CGPointMake(98.6, 44.0) controlPoint2:CGPointMake(98.2, 46.0)];
            [knife addLineToPoint:CGPointMake(93.0, 48.5)];
            [knife addLineToPoint:CGPointMake(93.0, 74.5)];
            [knife addArcWithCenter:CGPointMake(90.8, 74.5) radius:2.2 startAngle:0 endAngle:M_PI clockwise:YES];
            [knife addLineToPoint:CGPointMake(88.6, 41.0)];
            [knife addCurveToPoint:CGPointMake(89.0, 24.0) controlPoint1:CGPointMake(88.6, 35.0) controlPoint2:CGPointMake(88.6, 28.0)];
            [knife closePath];
            [knife fill];
            break;
        }
        case HVHomeGlyphKindLock: {
            // SF-symbol lock.fill geometry, tile2 local center x=84
            CGFloat cx = 84.0;
            // shackle
            [[UIColor whiteColor] setStroke];
            UIBezierPath *sh = [UIBezierPath bezierPath];
            sh.lineWidth = 5.6;
            [sh moveToPoint:CGPointMake(cx - 9.2, 41.0)];
            [sh addLineToPoint:CGPointMake(cx - 9.2, 36.5)];
            [sh addCurveToPoint:CGPointMake(cx, 27.6) controlPoint1:CGPointMake(cx - 9.2, 31.6) controlPoint2:CGPointMake(cx - 5.2, 27.6)];
            [sh addCurveToPoint:CGPointMake(cx + 9.2, 36.5) controlPoint1:CGPointMake(cx + 5.2, 27.6) controlPoint2:CGPointMake(cx + 9.2, 31.6)];
            [sh addLineToPoint:CGPointMake(cx + 9.2, 41.0)];
            [sh stroke];
            // body
            UIBezierPath *body = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(cx - 14.2, 40.0, 28.4, 34.0) cornerRadius:6.6];
            [body fill];
            break;
        }
        case HVHomeGlyphKindLamp: {
            CGFloat cx = 83.5;
            // ceiling canopy (half ellipse)
            UIBezierPath *canopy = [UIBezierPath bezierPath];
            [canopy moveToPoint:CGPointMake(cx - 16.5, 33.5)];
            [canopy addCurveToPoint:CGPointMake(cx, 26.5) controlPoint1:CGPointMake(cx - 14.5, 28.5) controlPoint2:CGPointMake(cx - 7.5, 26.5)];
            [canopy addCurveToPoint:CGPointMake(cx + 16.5, 33.5) controlPoint1:CGPointMake(cx + 7.5, 26.5) controlPoint2:CGPointMake(cx + 14.5, 28.5)];
            [canopy addCurveToPoint:CGPointMake(cx, 39.5) controlPoint1:CGPointMake(cx + 9.0, 37.0) controlPoint2:CGPointMake(cx + 4.0, 39.5)];
            [canopy addCurveToPoint:CGPointMake(cx - 16.5, 33.5) controlPoint1:CGPointMake(cx - 4.0, 39.5) controlPoint2:CGPointMake(cx - 9.0, 37.0)];
            [canopy fill];
            // stem
            UIBezierPath *stem = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(cx - 2.8, 37.0, 5.6, 18.0) cornerRadius:2.6];
            [stem fill];
            // shade (bell)
            UIBezierPath *shade = [UIBezierPath bezierPath];
            [shade moveToPoint:CGPointMake(cx, 47.5)];
            [shade addCurveToPoint:CGPointMake(cx + 16.0, 65.5) controlPoint1:CGPointMake(cx + 4.5, 51.0) controlPoint2:CGPointMake(cx + 11.0, 57.0)];
            [shade addLineToPoint:CGPointMake(cx + 20.0, 66.8)];
            [shade addCurveToPoint:CGPointMake(cx + 21.5, 71.0) controlPoint1:CGPointMake(cx + 21.8, 67.8) controlPoint2:CGPointMake(cx + 22.4, 69.2)];
            [shade addCurveToPoint:CGPointMake(cx, 78.5) controlPoint1:CGPointMake(cx + 16.0, 75.0) controlPoint2:CGPointMake(cx + 8.5, 78.5)];
            [shade addCurveToPoint:CGPointMake(cx - 21.5, 71.0) controlPoint1:CGPointMake(cx - 8.5, 78.5) controlPoint2:CGPointMake(cx - 16.0, 75.0)];
            [shade addCurveToPoint:CGPointMake(cx - 20.0, 66.8) controlPoint1:CGPointMake(cx - 22.4, 69.2) controlPoint2:CGPointMake(cx - 21.8, 67.8)];
            [shade addLineToPoint:CGPointMake(cx - 16.0, 65.5)];
            [shade addCurveToPoint:CGPointMake(cx, 47.5) controlPoint1:CGPointMake(cx - 11.0, 57.0) controlPoint2:CGPointMake(cx - 4.5, 51.0)];
            [shade closePath];
            [shade fill];
            // inner dark rim ellipse + bulb
            CGContextSaveGState(ctx);
            CGContextSetBlendMode(ctx, kCGBlendModeClear);
            [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(cx - 14.5, 67.4, 29.0, 9.2)] fill];
            CGContextRestoreGState(ctx);
            [[UIColor whiteColor] setFill];
            [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(cx - 4.6, 70.0, 9.2, 4.4)] fill];
            break;
        }
    }
}
@end

@interface HVHomeModularFaceVC ()
@property (nonatomic, strong) HVMetalWallpaperView *wallpaperView;
@property (nonatomic, strong) UIImageView *wallpaperImageView;
@property (nonatomic, strong) UIView *gridHost;
@property (nonatomic, strong) NSMutableArray<HVLiquidGlassView *> *glassTiles;
@property (nonatomic, strong, nullable) HVWidgetView *heroClockWidget;
@property (nonatomic, strong, nullable) HVCameraFeedView *heroCameraView;
@property (nonatomic, strong, nullable) UILabel *thermoBigLabel;
@property (nonatomic, strong, nullable) UILabel *thermoSubLabel;
@property (nonatomic, assign) NSInteger localHeatSetpoint;
@end

@implementation HVHomeModularFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    _glassTiles = [NSMutableArray array];
    _localHeatSetpoint = 71;

    _wallpaperView = [[HVMetalWallpaperView alloc] initWithFrame:self.view.bounds];
    _wallpaperView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_wallpaperView];

    // Original 1088x1088 HomeFace.appex/Assets.car wallpapers (light/dark variants).
    _wallpaperImageView = [[UIImageView alloc] initWithFrame:self.view.bounds];
    _wallpaperImageView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _wallpaperImageView.contentMode = UIViewContentModeScaleAspectFill;
    _wallpaperImageView.clipsToBounds = YES;
    [self.view addSubview:_wallpaperImageView];

    _gridHost = [[UIView alloc] initWithFrame:self.view.bounds];
    _gridHost.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_gridHost];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(rebuildGrid) name:HVDataEngineDidUpdateNotification object:nil];
    [self applyConfigAnimated:NO];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *names = [NSMutableArray array];
    for (NSString *raw in [HVFirmwareAssets shared].homeWallpaperNames) {
        NSMutableString *pretty = [NSMutableString string];
        NSString *word = [raw stringByTrimmingCharactersInSet:[NSCharacterSet decimalDigitCharacterSet]];
        NSString *num = [raw substringFromIndex:word.length];
        [pretty appendString:[word capitalizedString]];
        if (num.length) [pretty appendFormat:@" %@", num];
        [names addObject:pretty];
    }
    return names;
}

- (NSArray<NSString *> *)availableStyleNames {
    return @[@"4-Tile (2×2)", @"6-Tile (Hero)", @"9-Tile (3×3)"];
}

- (void)applyConfigAnimated:(BOOL)animated {
    [self applyOriginalWallpaper];
    [self rebuildGrid];
}

- (void)applyOriginalWallpaper {
    NSArray<NSString *> *names = [HVFirmwareAssets shared].homeWallpaperNames;
    NSString *name = names[(NSUInteger)MAX(0, self.config.lookIndex) % names.count];
    BOOL dark = (self.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark);
    UIImage *img = nil;
    if (self.config.styleIndex % 3 == 1 && !dark) {
        NSString *refPath = [[NSBundle mainBundle] pathForResource:@"RefAssets/home_face_bg" ofType:@"png"];
        if (refPath) img = [UIImage imageWithContentsOfFile:refPath];
    }
    if (!img) img = [[HVFirmwareAssets shared] homeWallpaperNamed:name dark:dark];
    if (!img) img = [[HVFirmwareAssets shared] homeWallpaperNamed:name dark:NO];
    self.wallpaperImageView.image = img;
    self.wallpaperView.hidden = (img != nil);
    if (img) {
        [[HVMetalEngine shared] uploadBackdropImage:img];
    } else {
        [[HVMetalEngine shared] useProceduralBackdrop];
    }
    self.wallpaperView.wallpaperStyle = self.config.lookIndex % 5;
    [HVMetalEngine shared].wallpaperStyle = self.wallpaperView.wallpaperStyle;
}

- (void)reuploadGlassBackdrop {
    if (self.wallpaperImageView.image) [[HVMetalEngine shared] uploadBackdropImage:self.wallpaperImageView.image];
}

- (void)traitCollectionDidChange:(UITraitCollection *)previousTraitCollection {
    [super traitCollectionDidChange:previousTraitCollection];
    if (previousTraitCollection.userInterfaceStyle != self.traitCollection.userInterfaceStyle) {
        [self applyOriginalWallpaper];
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self layoutTiles];
}

- (UILabel *)faceLabel:(NSString *)text size:(CGFloat)size weight:(UIFontWeight)weight {
    UILabel *l = [[UILabel alloc] init];
    l.text = text;
    l.font = [UIFont systemFontOfSize:size weight:weight];
    l.textColor = [UIColor whiteColor];
    l.textAlignment = NSTextAlignmentCenter;
    l.numberOfLines = 1;
    l.layer.shadowColor = [UIColor blackColor].CGColor;
    l.layer.shadowOpacity = 0.20;
    l.layer.shadowRadius = 3.5;
    l.layer.shadowOffset = CGSizeMake(0, 1);
    return l;
}

- (void)rebuildGrid {
    for (UIView *v in self.gridHost.subviews) [v removeFromSuperview];
    [self.glassTiles removeAllObjects];
    self.heroClockWidget = nil;
    self.heroCameraView = nil;
    self.thermoBigLabel = nil;
    self.thermoSubLabel = nil;

    HVDataEngine *data = [HVDataEngine shared];
    NSInteger style = self.config.styleIndex % 3; // 0=4-tile, 1=6-tile Hero, 2=9-tile

    if (style == 1) {
        // Reference ug_12 Home Modular dashboard:
        // 3x3 grid: 2x2 Thermostat hero + 1x1 circular clock + 1x1 Fan (Office),
        // bottom row Cooking Scene / Front Door Entrance / Lights Entrance.
        HVLiquidGlassView *hero = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetHomeTile cornerRadius:66.0];
        hero.backdropReferenceView = self.view;
        hero.homeFaceSoundStyle = @"Glass";
        hero.glassTintColor = [UIColor colorWithWhite:1.0 alpha:0.075];
        [self.gridHost addSubview:hero];
        [self.glassTiles addObject:hero];

        UIFontDescriptor *bigDesc = [[UIFont systemFontOfSize:152 weight:UIFontWeightSemibold].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
        UILabel *big = [self faceLabel:@"74" size:152 weight:UIFontWeightSemibold];
        big.font = bigDesc ? [UIFont fontWithDescriptor:bigDesc size:152] : [UIFont systemFontOfSize:152 weight:UIFontWeightSemibold];
        big.textAlignment = NSTextAlignmentCenter;
        big.transform = CGAffineTransformMakeScale(1.0, 0.965);
        big.tag = 501;
        [hero.contentView addSubview:big];
        self.thermoBigLabel = big;

        UILabel *t1 = [self faceLabel:@"Thermostat" size:17.2 weight:UIFontWeightSemibold];
        UIFontDescriptor *rd1 = [t1.font.fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
        if (rd1) t1.font = [UIFont fontWithDescriptor:rd1 size:17.2];
        t1.tag = 502;
        [hero.contentView addSubview:t1];
        UILabel *t2 = [self faceLabel:[NSString stringWithFormat:@"Family Room\u2009•\u2009%ld°", (long)self.localHeatSetpoint] size:17.2 weight:UIFontWeightSemibold];
        UIFontDescriptor *rd2 = [t2.font.fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
        if (rd2) t2.font = [UIFont fontWithDescriptor:rd2 size:17.2];
        t2.transform = CGAffineTransformMakeScale(0.93, 1.0);
        t2.tag = 503;
        [hero.contentView addSubview:t2];
        self.thermoSubLabel = t2;

        HVHomeChevronView *dn = [[HVHomeChevronView alloc] initWithFrame:CGRectMake(35.0, 287.0, 28.0, 16.0)];
        dn.pointingUp = NO; dn.tag = 504;
        [hero.contentView addSubview:dn];
        HVHomeChevronView *up = [[HVHomeChevronView alloc] initWithFrame:CGRectMake(281.0, 287.0, 28.0, 16.0)];
        up.pointingUp = YES; up.tag = 505;
        [hero.contentView addSubview:up];
        // generous chevron hit targets
        UIView *dnHit = [[UIView alloc] initWithFrame:CGRectMake(13.0, 265.0, 72.0, 60.0)];
        dnHit.tag = 506; dnHit.backgroundColor = [UIColor clearColor];
        [dnHit addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(thermoDown)]];
        [hero.contentView addSubview:dnHit];
        UIView *upHit = [[UIView alloc] initWithFrame:CGRectMake(259.0, 265.0, 72.0, 60.0)];
        upHit.tag = 507; upHit.backgroundColor = [UIColor clearColor];
        [upHit addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(thermoUp)]];
        [hero.contentView addSubview:upHit];

        // top-right circular analog clock
        HVLiquidGlassView *clkGlass = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetHomeTile cornerRadius:84.0];
        clkGlass.circularity = 1.0;
        clkGlass.backdropReferenceView = self.view;
        clkGlass.homeFaceSoundStyle = @"Glass";
        clkGlass.glassTintColor = [UIColor colorWithWhite:1.0 alpha:0.075];
        [self.gridHost addSubview:clkGlass];
        [self.glassTiles addObject:clkGlass];
        (void)clkGlass;

        // middle-right Fan tile
        HVLiquidGlassView *fan = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetHomeTile cornerRadius:32.0];
        fan.backdropReferenceView = self.view;
        fan.homeFaceSoundStyle = @"Glass";
        fan.glassTintColor = [UIColor colorWithWhite:1.0 alpha:0.075];
        [self.gridHost addSubview:fan];
        [self.glassTiles addObject:fan];
        UIFontDescriptor *rdf = [[UIFont systemFontOfSize:17.2 weight:UIFontWeightSemibold].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
        UIFont *faceF = rdf ? [UIFont fontWithDescriptor:rdf size:17.2] : [UIFont systemFontOfSize:17.2 weight:UIFontWeightSemibold];
        UILabel *fanT = [self faceLabel:@"Fan" size:17.2 weight:UIFontWeightSemibold];
        fanT.font = faceF;
        fanT.tag = 602; [fan.contentView addSubview:fanT];
        UILabel *fanS = [self faceLabel:@"Office" size:17.2 weight:UIFontWeightSemibold];
        fanS.font = faceF;
        fanS.tag = 603; [fan.contentView addSubview:fanS];

        // bottom row tiles
        NSArray<NSArray *> *bottom = @[
            @[@"Cooking", @"Scene", @(HVHomeGlyphKindForkKnife)],
            @[@"Front Door", @"Entrance", @(HVHomeGlyphKindLock)],
            @[@"Lights", @"Entrance", @(HVHomeGlyphKindLamp)]
        ];
        for (NSInteger i = 0; i < 3; i++) {
            HVLiquidGlassView *tile = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetHomeTile cornerRadius:32.0];
            tile.backdropReferenceView = self.view;
            tile.homeFaceSoundStyle = @"Glass";
            tile.glassTintColor = [UIColor colorWithWhite:1.0 alpha:0.075];
            tile.tag = 1000 + i;
            [tile addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTileTap:)]];
            [self.gridHost addSubview:tile];
            [self.glassTiles addObject:tile];
            UIFontDescriptor *rdb = [[UIFont systemFontOfSize:17.2 weight:UIFontWeightSemibold].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
            UIFont *faceB = rdb ? [UIFont fontWithDescriptor:rdb size:17.2] : [UIFont systemFontOfSize:17.2 weight:UIFontWeightSemibold];
            UILabel *title = [self faceLabel:bottom[i][0] size:17.2 weight:UIFontWeightSemibold];
            title.font = faceB;
            title.tag = 602; [tile.contentView addSubview:title];
            UILabel *sub = [self faceLabel:bottom[i][1] size:17.2 weight:UIFontWeightSemibold];
            sub.font = faceB;
            sub.tag = 603; [tile.contentView addSubview:sub];
        }
        (void)data;
    } else {
        NSInteger count = (style == 0) ? 4 : 9;
        for (NSInteger i = 0; i < count; i++) {
            HVHomeAccessory *acc = data.accessories[i % data.accessories.count];
            HVLiquidGlassView *tile = [self makeAccessoryTile:acc index:i];
            [self.gridHost addSubview:tile];
            [self.glassTiles addObject:tile];
        }
    }
    [self layoutTiles];
}

- (void)thermoUp {
    self.localHeatSetpoint = MIN(85, self.localHeatSetpoint + 1);
    self.thermoSubLabel.text = [NSString stringWithFormat:@"Family Room\u2009•\u2009%ld°", (long)self.localHeatSetpoint];
    [[HVFirmwareSound shared] playBundledSoundFile:@"HomeFace/Glass/glass_arrow_up_release.wav" volume:0.7f];
}
- (void)thermoDown {
    self.localHeatSetpoint = MAX(50, self.localHeatSetpoint - 1);
    self.thermoSubLabel.text = [NSString stringWithFormat:@"Family Room\u2009•\u2009%ld°", (long)self.localHeatSetpoint];
    [[HVFirmwareSound shared] playBundledSoundFile:@"HomeFace/Glass/glass_arrow_down_release.wav" volume:0.7f];
}
- (void)openCamerasApp {
    [self.hostDelegate faceDidRequestOpenApp:@"home"];
}

- (HVLiquidGlassView *)makeAccessoryTile:(HVHomeAccessory *)acc index:(NSInteger)idx {
    HVLiquidGlassView *tile = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetHomeTile cornerRadius:32.0];
    tile.backdropReferenceView = self.view;
    tile.homeFaceSoundStyle = @"Glass";
    tile.tag = 1000 + idx;
    tile.glassTintColor = acc.isOn ? [UIColor colorWithWhite:1.0 alpha:0.075] : [UIColor colorWithWhite:0.10 alpha:0.10];

    UIImage *symImg = [UIImage systemImageNamed:acc.symbolName withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:30 weight:UIImageSymbolWeightMedium]];
    UIImageView *iv = [[UIImageView alloc] initWithImage:symImg];
    iv.contentMode = UIViewContentModeScaleAspectFit;
    iv.tintColor = [UIColor whiteColor];
    iv.tag = 601;
    [tile.contentView addSubview:iv];

    UILabel *title = [[UILabel alloc] init];
    title.text = acc.name;
    title.font = [UIFont systemFontOfSize:20 weight:UIFontWeightSemibold];
    title.textColor = [UIColor whiteColor];
    title.textAlignment = NSTextAlignmentCenter;
    title.tag = 602;
    [tile.contentView addSubview:title];

    UILabel *sub = [[UILabel alloc] init];
    sub.text = acc.room;
    sub.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    sub.textColor = [UIColor whiteColor];
    sub.textAlignment = NSTextAlignmentCenter;
    sub.tag = 603;
    [tile.contentView addSubview:sub];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTileTap:)];
    [tile addGestureRecognizer:tap];
    return tile;
}

- (void)handleTileTap:(UITapGestureRecognizer *)gr {
    NSInteger idx = gr.view.tag - 1000;
    HVDataEngine *data = [HVDataEngine shared];
    if (idx < 0) return;
    if (idx == 1) {
        [self openCamerasApp];
        return;
    }
    if (self.config.styleIndex == 1) {
        // visual reference dashboard; play tile sound + haptic
        [[HVFirmwareSound shared] playBundledSoundFile:@"HomeFace/Glass/glass_button_small_release_01.wav" volume:0.6f];
        UIImpactFeedbackGenerator *h = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
        [h impactOccurred];
        return;
    }
    if (idx < (NSInteger)data.accessories.count) [data toggleAccessory:data.accessories[idx]];
}

- (void)layoutTiles {
    self.gridHost.frame = self.view.bounds;
    CGRect b = self.view.bounds;
    CGFloat w = b.size.width, h = b.size.height;
    if (w < 40 || h < 40) return;
    CGFloat oy = MAX(0.0, (h - w) * 0.5);
    NSInteger style = self.config.styleIndex % 3;

    if (style == 1 && self.glassTiles.count >= 6) {
        // Exact measured ug_12 grid: 3 columns (168 pt cells, 9 pt gaps) inset 11 pt.
        HVLiquidGlassView *hero = self.glassTiles[0];
        hero.frame = CGRectMake(11.0, 11.0 + oy, 345.0, 345.0);
        hero.glassCornerRadius = 66.0;
        [hero.contentView viewWithTag:501].frame = CGRectMake(12.5, 71.0, 323.0, 150.0);
        [hero.contentView viewWithTag:502].frame = CGRectMake(6.0, 271.0, 333.0, 26.0);
        [hero.contentView viewWithTag:503].frame = CGRectMake(6.0, 293.0, 333.0, 28.0);

        HVLiquidGlassView *clkGlass = self.glassTiles[1];
        clkGlass.frame = CGRectMake(365.0, 11.0 + oy, 168.0, 168.0);
        clkGlass.glassCornerRadius = 84.0;

        HVLiquidGlassView *fan = self.glassTiles[2];
        fan.frame = CGRectMake(365.0, 188.0 + oy, 168.0, 168.0);
        fan.glassCornerRadius = 32.0;
        [fan.contentView viewWithTag:602].frame = CGRectMake(0, 94.0, 168.0, 26.0);
        [fan.contentView viewWithTag:603].frame = CGRectMake(0, 116.0, 168.0, 28.0);

        for (NSInteger i = 0; i < 3; i++) {
            HVLiquidGlassView *tile = self.glassTiles[3 + i];
            tile.frame = CGRectMake(11.0 + i * 177.0, 365.0 + oy, 168.0, 168.0);
            tile.glassCornerRadius = 32.0;
            [tile.contentView viewWithTag:602].frame = CGRectMake(0, 94.0, 168.0, 26.0);
            [tile.contentView viewWithTag:603].frame = CGRectMake(0, 116.0, 168.0, 28.0);
        }
        return;
    }

    // Classic 4-tile / 9-tile layouts
    if (style == 0) {
        CGFloat cellSide = w * (50.0 / 108.0), step = w * (54.0 / 108.0), pad = w * (2.0 / 108.0);
        for (NSInteger i = 0; i < (NSInteger)self.glassTiles.count; i++) {
            HVLiquidGlassView *tile = self.glassTiles[i];
            tile.frame = CGRectMake(pad + (i % 2) * step, pad + oy + (i / 2) * step, cellSide, cellSide);
            tile.glassCornerRadius = 32.0;
            [self layoutAccessoryContentsInTile:tile];
        }
    } else {
        CGFloat cellSide = w * (32.0 / 108.0), step = w * (36.0 / 108.0), pad = w * (2.0 / 108.0);
        for (NSInteger i = 0; i < (NSInteger)self.glassTiles.count; i++) {
            HVLiquidGlassView *tile = self.glassTiles[i];
            tile.frame = CGRectMake(pad + (i % 3) * step, pad + oy + (i / 3) * step, cellSide, cellSide);
            tile.glassCornerRadius = 32.0;
            [self layoutAccessoryContentsInTile:tile];
        }
    }
}

- (void)layoutAccessoryContentsInTile:(HVLiquidGlassView *)tile {
    CGRect tb = tile.bounds;
    CGFloat w = tb.size.width, h = tb.size.height;
    [tile.contentView viewWithTag:601].frame = CGRectMake((w - 34) * 0.5, h * 0.31, 34, 34);
    [tile.contentView viewWithTag:602].frame = CGRectMake(8, h * 0.68, w - 16, 22);
    [tile.contentView viewWithTag:603].frame = CGRectMake(8, h * 0.82, w - 16, 18);
}

- (void)tickDisplayLinkWithTime:(float)time {
    if (self.wallpaperView.hidden) [self.wallpaperView renderFrameWithTime:time];
    [self.heroClockWidget tickClock];
    [self.heroCameraView tickAnimationWithTime:time];
}

- (void)applyLevelOfDetail:(HVLevelOfDetail)lod animated:(BOOL)animated {
    [super applyLevelOfDetail:lod animated:animated];
    [UIView animateWithDuration:(animated ? 0.35 : 0.0) animations:^{
        self.thermoBigLabel.transform = (lod == HVLevelOfDetailFar) ? CGAffineTransformMakeScale(1.14, 1.14) : CGAffineTransformIdentity;
    }];
}

@end

#pragma mark - 2. HVModularFaceVC (WidgetFaceExtension.appex)

@interface HVModularFaceVC () <HVWidgetInteractionDelegate>
@property (nonatomic, strong) NSMutableArray<HVWidgetStackView *> *stacks;
@end

@implementation HVModularFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    _stacks = [NSMutableArray array];

    // 4 interactive Smart Widget Stacks covering ALL 21 widgets!
    // WidgetFaceExtension default descriptor: fourUp layout with Calendar Date, World Clock datetime
    // (com.apple.mobiletimer.datetime), Calendar Month, and Weather (com.apple.weather.widget.location).
    NSArray<NSArray<NSNumber *> *> *defaultStacks = @[
        @[@(HVWidgetKindCalendarDate), @(HVWidgetKindAlarms), @(HVWidgetKindReminders), @(HVWidgetKindCheckIn)],
        @[@(HVWidgetKindDigitalClock), @(HVWidgetKindAnalogClock), @(HVWidgetKindWorldClock), @(HVWidgetKindTimers)],
        @[@(HVWidgetKindCalendarMonth), @(HVWidgetKindHomeAccessory), @(HVWidgetKindHomeScene), @(HVWidgetKindCamera)],
        @[@(HVWidgetKindWeatherForecast), @(HVWidgetKindWeatherDetails), @(HVWidgetKindWeatherSunMoon), @(HVWidgetKindWeatherPrecip), @(HVWidgetKindStocks), @(HVWidgetKindIntercom), @(HVWidgetKindMusicNowPlaying), @(HVWidgetKindPodcasts), @(HVWidgetKindSoundscapes)]
    ];

    for (NSArray<NSNumber *> *kinds in defaultStacks) {
        HVWidgetStackView *st = [[HVWidgetStackView alloc] initWithWidgetKinds:kinds];
        st.delegate = self;
        [self.view addSubview:st];
        [_stacks addObject:st];
    }
    UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleWidgetGalleryLongPress:)];
    lp.minimumPressDuration = 0.55;
    [self.view addGestureRecognizer:lp];
    [self applyConfigAnimated:NO];
}

- (void)handleWidgetGalleryLongPress:(UILongPressGestureRecognizer *)gr {
    if (gr.state == UIGestureRecognizerStateBegan) {
        UIImpactFeedbackGenerator *h = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
        [h impactOccurred];
        [self.hostDelegate faceDidRequestWidgetGallery];
    }
}

- (void)addWidgetKind:(HVWidgetKind)kind {
    if (!self.stacks.count) return;
    HVWidgetStackView *st = self.stacks.firstObject;
    [st.widgetKinds insertObject:@(kind) atIndex:0];
    st.currentIndex = 0;
    [st reloadWidgets];
    [st setNeedsLayout];
}

- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *names = [NSMutableArray array];
    for (NSDictionary *d in [HVDesignTokens modularThemes]) [names addObject:d[@"name"]];
    return names;
}

- (NSArray<NSString *> *)availableStyleNames {
    return @[@"Flat Curated", @"Liquid Glass Cards"];
}

- (void)applyConfigAnimated:(BOOL)animated {
    NSArray *themes = [HVDesignTokens modularThemes];
    NSDictionary *th = themes[self.config.lookIndex % themes.count];
    UIColor *bg = self.redNightMode ? [UIColor blackColor] : th[@"bg"];
    UIColor *fg = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.92 alpha:1] : th[@"fg"];
    UIColor *acc = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.85 alpha:1] : th[@"accent"];
    BOOL dark = [th[@"dark"] boolValue];
    BOOL glass = (self.config.styleIndex % 2 == 1);

    self.view.backgroundColor = bg;
    for (HVWidgetStackView *st in self.stacks) {
        st.themeForegroundColor = fg;
        st.themeAccentColor = acc;
        st.useDarkStyle = dark;
        st.useGlassCard = glass;
        st.backgroundColor = glass ? [UIColor clearColor] : [fg colorWithAlphaComponent:(dark ? 0.07 : 0.05)];
        [HVDesignTokens applySquircleRadius:28.0 toLayer:st.layer];
        [st reloadWidgets];
    }
}

- (void)applyRedNightMode:(BOOL)redMode {
    [super applyRedNightMode:redMode];
    [self applyConfigAnimated:YES];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat w = self.view.bounds.size.width, h = self.view.bounds.size.height;
    CGFloat pad = w * 0.045, gap = w * 0.026;
    CGFloat cw = (w - pad * 2 - gap) * 0.5;
    CGFloat ch = (h - pad * 2 - gap) * 0.5;
    for (NSInteger i = 0; i < (NSInteger)self.stacks.count; i++) {
        NSInteger r = i / 2, c = i % 2;
        self.stacks[i].frame = CGRectMake(pad + c * (cw + gap), pad + r * (ch + gap), cw, ch);
    }
}

- (void)tickDisplayLinkWithTime:(float)time {
    for (HVWidgetStackView *st in self.stacks) {
        [st tickClocks];
    }
}

- (void)widgetDidRequestOpenApp:(NSString *)appIdentifier {
    [self.hostDelegate faceDidRequestOpenApp:appIdentifier];
}

@end

#pragma mark - 3. HVHomeCamerasFaceVC (CameraFace.appex)

@interface HVHomeCamerasFaceVC ()
@property (nonatomic, strong) NSMutableArray<HVCameraFeedView *> *camViews;
@property (nonatomic, assign) NSInteger zoomedIndex;
@end

@implementation HVHomeCamerasFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    _camViews = [NSMutableArray array];
    _zoomedIndex = -1;
    [self applyConfigAnimated:NO];
}

- (NSArray<NSString *> *)availableLookNames { return @[@"All Cameras", @"Outdoor Only"]; }
- (NSArray<NSString *> *)availableStyleNames { return @[@"4-Up Grid", @"2-Up Split", @"1-Up Hero"]; }

- (void)applyConfigAnimated:(BOOL)animated {
    for (UIView *v in self.camViews) [v removeFromSuperview];
    [self.camViews removeAllObjects];

    NSArray<HVHomeCamera *> *cams = [HVDataEngine shared].cameras;
    NSInteger count = (self.config.styleIndex % 3 == 0) ? 4 : ((self.config.styleIndex % 3 == 1) ? 2 : 1);
    for (NSInteger i = 0; i < MIN(count, (NSInteger)cams.count); i++) {
        HVCameraFeedView *cv = [[HVCameraFeedView alloc] initWithCamera:cams[i]];
        cv.tag = i;
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(toggleZoom:)];
        [cv addGestureRecognizer:tap];
        [self.view addSubview:cv];
        [self.camViews addObject:cv];
    }
    [self viewDidLayoutSubviews];
}

- (void)toggleZoom:(UITapGestureRecognizer *)gr {
    NSInteger idx = gr.view.tag;
    self.zoomedIndex = (self.zoomedIndex == idx) ? -1 : idx;
    [HVDesignTokens animateWithSpring:[HVDesignTokens rushmoreZoomOutSpring] animations:^{
        [self viewDidLayoutSubviews];
    } completion:nil];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat w = self.view.bounds.size.width, h = self.view.bounds.size.height;
    CGFloat pad = MAX(38.0, w * 0.072), gap = MAX(10.0, w * 0.018);
    if (self.zoomedIndex >= 0 && self.zoomedIndex < (NSInteger)self.camViews.count) {
        for (NSInteger i = 0; i < (NSInteger)self.camViews.count; i++) {
            self.camViews[i].alpha = (i == self.zoomedIndex) ? 1.0 : 0.0;
            self.camViews[i].frame = CGRectInset(self.view.bounds, pad, pad);
        }
        return;
    }
    NSInteger n = self.camViews.count;
    for (NSInteger i = 0; i < n; i++) {
        self.camViews[i].alpha = 1.0;
        if (n == 1) {
            self.camViews[i].frame = CGRectInset(self.view.bounds, pad, pad);
        } else if (n == 2) {
            CGFloat ch = (h - pad * 2 - gap) * 0.5;
            self.camViews[i].frame = CGRectMake(pad, pad + i * (ch + gap), w - pad * 2, ch);
        } else {
            CGFloat cw = (w - pad * 2 - gap) * 0.5;
            CGFloat ch = (h - pad * 2 - gap) * 0.5;
            self.camViews[i].frame = CGRectMake(pad + (i % 2) * (cw + gap), pad + (i / 2) * (ch + gap), cw, ch);
        }
    }
}

- (void)tickDisplayLinkWithTime:(float)time {
    for (HVCameraFeedView *cv in self.camViews) {
        [cv tickAnimationWithTime:time];
    }
}

@end

#pragma mark - 4. HVCalendarFaceVC (CalendarPosterExtension.appex)

@interface HVCalendarFaceVC ()
@property (nonatomic, strong) UILabel *monthHeaderLabel;
@property (nonatomic, strong) UILabel *timeHeaderLabel;
@property (nonatomic, strong) UILabel *giantDayOverlay;
@property (nonatomic, strong) UIView *gridView;
@property (nonatomic, strong) UILabel *nextEventLabel;
@end

@implementation HVCalendarFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    _giantDayOverlay = [[UILabel alloc] init];
    _giantDayOverlay.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:_giantDayOverlay];

    _monthHeaderLabel = [[UILabel alloc] init];
    [self.view addSubview:_monthHeaderLabel];

    _timeHeaderLabel = [[UILabel alloc] init];
    _timeHeaderLabel.textAlignment = NSTextAlignmentRight;
    [self.view addSubview:_timeHeaderLabel];

    _gridView = [[UIView alloc] init];
    [self.view addSubview:_gridView];

    _nextEventLabel = [[UILabel alloc] init];
    _nextEventLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:_nextEventLabel];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(openCal)];
    [self.view addGestureRecognizer:tap];
    [self applyConfigAnimated:NO];
}

- (void)openCal { [self.hostDelegate faceDidRequestOpenApp:@"calendar"]; }
- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *a = [NSMutableArray array];
    for (NSDictionary *d in [HVDesignTokens calendarLooks]) [a addObject:d[@"name"]];
    return a;
}
- (NSArray<NSString *> *)availableStyleNames { return @[@"Month", @"Day"]; }

- (void)applyConfigAnimated:(BOOL)animated {
    // CalendarPosterExtension 12 look palettes; dark appearance follows the system color scheme.
    NSArray *looks = [HVDesignTokens calendarLooks];
    NSDictionary *lk = looks[(NSUInteger)MAX(0, self.config.lookIndex) % looks.count];
    BOOL dark = (self.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark) || self.redNightMode;
    UIColor *bg = self.redNightMode ? [UIColor blackColor] : (dark ? lk[@"darkBg"] : lk[@"bg"]);
    UIColor *fg = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.90 alpha:1] : (dark ? lk[@"darkNumerals"] : lk[@"numerals"]);
    UIColor *accent = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.85 alpha:1] : (dark ? lk[@"darkAccent"] : lk[@"accent"]);

    self.view.backgroundColor = bg;
    NSDate *now = [NSDate date];
    NSDateFormatter *df = [NSDateFormatter new];
    df.dateFormat = @"MMMM yyyy";
    self.monthHeaderLabel.text = [df stringFromDate:now];
    self.monthHeaderLabel.font = [UIFont systemFontOfSize:22 weight:UIFontWeightBold];
    self.monthHeaderLabel.textColor = accent;

    df.dateFormat = @"h:mm";
    self.timeHeaderLabel.text = [df stringFromDate:now];
    self.timeHeaderLabel.font = [UIFont monospacedDigitSystemFontOfSize:22 weight:UIFontWeightBold];
    self.timeHeaderLabel.textColor = accent;

    df.dateFormat = @"d";
    self.giantDayOverlay.text = [df stringFromDate:now];
    self.giantDayOverlay.font = [UIFont systemFontOfSize:340 weight:UIFontWeightBold];
    self.giantDayOverlay.textColor = [accent colorWithAlphaComponent:0.88];

    HVCalendarEvent *ev = [HVDataEngine shared].calendarEvents.firstObject;
    self.nextEventLabel.text = ev ? [NSString stringWithFormat:@"Next: %@ • %@", ev.title, ev.timeRange] : @"Clear schedule today";
    self.nextEventLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
    self.nextEventLabel.textColor = [fg colorWithAlphaComponent:0.75];

    [self rebuildMonthCellsWithFG:fg accent:accent];
}

- (void)rebuildMonthCellsWithFG:(UIColor *)fg accent:(UIColor *)accent {
    for (UIView *v in self.gridView.subviews) [v removeFromSuperview];
    CGRect gb = self.gridView.bounds;
    if (gb.size.width < 20) return;

    NSCalendar *cal = [NSCalendar currentCalendar];
    NSDate *now = [NSDate date];
    NSDateComponents *cur = [cal components:(NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay) fromDate:now];
    NSDateComponents *first = [cur copy]; first.day = 1;
    NSInteger startW = [cal component:NSCalendarUnitWeekday fromDate:[cal dateFromComponents:first]] - 1;
    NSRange days = [cal rangeOfUnit:NSCalendarUnitDay inUnit:NSCalendarUnitMonth forDate:now];

    CGFloat cw = gb.size.width / 7.0, ch = gb.size.height / 7.0;
    NSArray *wk = @[@"S", @"M", @"T", @"W", @"T", @"F", @"S"];
    for (int i = 0; i < 7; i++) {
        UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(i * cw, 0, cw, ch)];
        l.text = wk[i];
        l.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
        l.textColor = [fg colorWithAlphaComponent:0.75];
        l.textAlignment = NSTextAlignmentCenter;
        [self.gridView addSubview:l];
    }
    for (NSInteger d = 1; d <= (NSInteger)days.length; d++) {
        NSInteger slot = startW + (d - 1);
        NSInteger row = 1 + slot / 7, col = slot % 7;
        if (row >= 7) break;
        UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(col * cw, row * ch, cw, ch)];
        l.text = [NSString stringWithFormat:@"%ld", (long)d];
        l.font = [UIFont systemFontOfSize:20 weight:(d == cur.day ? UIFontWeightHeavy : UIFontWeightSemibold)];
        l.textAlignment = NSTextAlignmentCenter;
        if (d == cur.day) {
            l.backgroundColor = [UIColor colorWithRed:0.12 green:0.32 blue:0.72 alpha:0.95];
            l.textColor = [UIColor whiteColor];
            CGFloat sq = MIN(cw, ch) * 0.78;
            l.frame = CGRectMake(col * cw + (cw - sq) * 0.5, row * ch + (ch - sq) * 0.5, sq, sq);
            l.layer.cornerRadius = sq * 0.5;
            l.clipsToBounds = YES;
        } else {
            l.textColor = fg;
        }
        [self.gridView addSubview:l];
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat w = self.view.bounds.size.width, h = self.view.bounds.size.height;
    CGFloat pad = w * 0.06;
    self.monthHeaderLabel.frame = CGRectMake(pad, pad * 0.7, w * 0.6, 30);
    self.timeHeaderLabel.frame = CGRectMake(w * 0.65, pad * 0.7, w * 0.35 - pad, 30);
    self.giantDayOverlay.frame = CGRectMake(0, h * 0.14, w, h * 0.78);
    self.gridView.frame = CGRectMake(pad * 0.7, pad * 0.7 + 44, w - pad * 1.4, h - pad * 1.4 - 76);
    self.nextEventLabel.frame = CGRectMake(pad, h - 32, w - pad * 2, 20);
    [self applyConfigAnimated:NO];
}

- (void)applyRedNightMode:(BOOL)redMode {
    [super applyRedNightMode:redMode];
    [self applyConfigAnimated:YES];
}

@end
