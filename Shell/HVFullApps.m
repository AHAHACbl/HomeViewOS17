#import "HVFullApps.h"
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVFirmwareSound.h"
#import <QuartzCore/QuartzCore.h>
#import <CoreImage/CoreImage.h>

#pragma mark - Base

@interface HVFullAppViewController ()
@property (nonatomic, strong, readwrite) NSString *appIdentifier;
@property (nonatomic, strong) UIView *stageView;
@end

@implementation HVFullAppViewController

- (instancetype)initWithAppIdentifier:(NSString *)appIdentifier {
    self = [super initWithNibName:nil bundle:nil];
    if (self) _appIdentifier = [appIdentifier copy];
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.view.clipsToBounds = YES;
    _stageView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    _stageView.clipsToBounds = YES;
    [self.view addSubview:_stageView];
    [self buildStage];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(refresh) name:HVDataEngineDidUpdateNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(refresh) name:HVDataEngineTimerTickNotification object:nil];
    [self refresh];
}

- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; }

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect b = self.view.bounds;
    CGFloat s = MIN(b.size.width, b.size.height);
    CGFloat k = MAX(s, 1.0) / 544.0;
    self.stageView.transform = CGAffineTransformIdentity;
    self.stageView.bounds = CGRectMake(0, 0, 544, 544);
    self.stageView.center = CGPointMake(CGRectGetMidX(b), CGRectGetMidY(b));
    self.stageView.transform = CGAffineTransformMakeScale(k, k);
}

- (void)buildStage {}
- (void)refresh {}
- (void)tickWithTime:(float)time {}

- (UILabel *)label:(NSString *)text font:(UIFont *)font color:(UIColor *)color {
    UILabel *l = [UILabel new];
    l.text = text; l.font = font; l.textColor = color;
    return l;
}

- (UIButton *)buttonWithSymbol:(NSString *)sym size:(CGFloat)size weight:(UIImageSymbolWeight)weight tint:(UIColor *)tint action:(SEL)sel {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    [b setImage:[UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:size weight:weight]] forState:UIControlStateNormal];
    b.tintColor = tint;
    [b addTarget:self action:sel forControlEvents:UIControlEventTouchUpInside];
    return b;
}

- (nullable UIImage *)refImage:(NSString *)name {
    NSString *path = [[NSBundle mainBundle] pathForResource:[@"RefAssets/" stringByAppendingString:name] ofType:@"png"];
    if (!path) {
        NSString *p2 = [[NSBundle mainBundle] pathForResource:name ofType:@"png" inDirectory:@"RefAssets"];
        if (p2) path = p2;
    }
    return path ? [UIImage imageWithContentsOfFile:path] : nil;
}

- (UIFont *)roundedFontOfSize:(CGFloat)size weight:(UIFontWeight)weight {
    UIFontDescriptor *base = [UIFont systemFontOfSize:size weight:weight].fontDescriptor;
    UIFontDescriptor *d = [base fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    return d ? [UIFont fontWithDescriptor:d size:size] : [UIFont systemFontOfSize:size weight:weight];
}

// Flat translucent circle button (used across HomeView screens)
- (UIButton *)circleButtonWithSymbol:(NSString *)sym size:(CGFloat)sz weight:(UIFontWeight)weight tint:(UIColor *)tint bg:(UIColor *)bg frame:(CGRect)frame action:(SEL)sel {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    b.frame = frame;
    [b setImage:[UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:sz weight:weight]] forState:UIControlStateNormal];
    b.tintColor = tint;
    b.backgroundColor = bg;
    b.layer.cornerRadius = frame.size.width * 0.5;
    b.layer.cornerCurve = kCACornerCurveContinuous;
    [b addTarget:self action:sel forControlEvents:UIControlEventTouchUpInside];
    return b;
}

@end

#pragma mark - Home app (ug_13: My Home dashboard)

typedef NS_ENUM(NSInteger, HVGlyphKindSmall) {
    HVGlyphForkKnife = 0,
    HVGlyphLamp,
    HVGlyphBlinds,
    HVGlyphFan
};

@interface HVGlyphView : UIView
@property (nonatomic, assign) HVGlyphKindSmall kind;
@property (nonatomic, strong) UIColor *tint;
- (instancetype)initWithFrame:(CGRect)frame kind:(HVGlyphKindSmall)kind;
@end
@implementation HVGlyphView
- (instancetype)initWithFrame:(CGRect)frame kind:(HVGlyphKindSmall)kind {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; _kind = kind; _tint = [UIColor whiteColor]; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    CGFloat W = rect.size.width, H = rect.size.height;
    if (self.kind == HVGlyphBlinds) {
        [_tint setFill];
        for (NSInteger i = 0; i < 5; i++) {
            UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(12, 13 + i * 4.6, 23, 2.6) cornerRadius:1.3];
            [p fill];
        }
        UIBezierPath *l = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(11, 11, 2.8, 24) cornerRadius:1.4];
        [l fill];
    } else if (self.kind == HVGlyphForkKnife) {
        CGContextSaveGState(ctx);
        CGFloat sc = H / 52.0;
        CGContextTranslateCTM(ctx, W * 0.5, H * 0.5);
        CGContextScaleCTM(ctx, sc, sc);
        CGContextTranslateCTM(ctx, -84.5, -50.0);
        [_tint setFill];
        // fork (source x 70..84, y 26.5..76)
        UIBezierPath *fork = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(74.9, 45.0, 4.3, 31.0) cornerRadius:2.1];
        [fork fill];
        UIBezierPath *head = [UIBezierPath bezierPath];
        [head moveToPoint:CGPointMake(70.0, 26.5)]; [head addLineToPoint:CGPointMake(73.2, 26.5)];
        [head addLineToPoint:CGPointMake(73.2, 37.0)]; [head addLineToPoint:CGPointMake(75.2, 37.0)];
        [head addLineToPoint:CGPointMake(75.2, 26.5)]; [head addLineToPoint:CGPointMake(78.6, 26.5)];
        [head addLineToPoint:CGPointMake(78.6, 37.0)]; [head addLineToPoint:CGPointMake(80.6, 37.0)];
        [head addLineToPoint:CGPointMake(80.6, 26.5)]; [head addLineToPoint:CGPointMake(84.0, 26.5)];
        [head addLineToPoint:CGPointMake(84.0, 42.0)];
        [head addCurveToPoint:CGPointMake(79.6, 48.5) controlPoint1:CGPointMake(84.0, 46.0) controlPoint2:CGPointMake(82.0, 48.2)];
        [head addLineToPoint:CGPointMake(79.2, 48.5)]; [head addLineToPoint:CGPointMake(79.2, 74.5)];
        [head addArcWithCenter:CGPointMake(77.0, 74.5) radius:2.2 startAngle:0 endAngle:M_PI clockwise:YES];
        [head addLineToPoint:CGPointMake(74.8, 48.5)]; [head addLineToPoint:CGPointMake(74.4, 48.5)];
        [head addCurveToPoint:CGPointMake(70.0, 42.0) controlPoint1:CGPointMake(72.0, 48.2) controlPoint2:CGPointMake(70.0, 46.0)];
        [head closePath]; [head fill];
        UIBezierPath *knife = [UIBezierPath bezierPath];
        [knife moveToPoint:CGPointMake(89.0, 24.0)];
        [knife addCurveToPoint:CGPointMake(98.2, 41.5) controlPoint1:CGPointMake(94.2, 26.5) controlPoint2:CGPointMake(97.6, 33.0)];
        [knife addCurveToPoint:CGPointMake(98.0, 48.0) controlPoint1:CGPointMake(98.6, 44.0) controlPoint2:CGPointMake(98.2, 46.0)];
        [knife addLineToPoint:CGPointMake(93.0, 48.5)]; [knife addLineToPoint:CGPointMake(93.0, 74.5)];
        [knife addArcWithCenter:CGPointMake(90.8, 74.5) radius:2.2 startAngle:0 endAngle:M_PI clockwise:YES];
        [knife addLineToPoint:CGPointMake(88.6, 41.0)];
        [knife addCurveToPoint:CGPointMake(89.0, 24.0) controlPoint1:CGPointMake(88.6, 35.0) controlPoint2:CGPointMake(88.6, 28.0)];
        [knife closePath]; [knife fill];
        CGContextRestoreGState(ctx);
    } else if (self.kind == HVGlyphLamp) {
        // Canonical pendant lamp geometry (source center x=83.5, y 26.5..78.5) scaled into WxH
        CGFloat sc = MIN(W / 43.0, H / 52.0) * 0.62;
        CGContextSaveGState(ctx);
        CGContextTranslateCTM(ctx, W * 0.5, H * 0.5);
        CGContextScaleCTM(ctx, sc, sc);
        CGContextTranslateCTM(ctx, -83.5, -52.5);
        [_tint setFill];
        CGFloat cx = 83.5;
        UIBezierPath *canopy = [UIBezierPath bezierPath];
        [canopy moveToPoint:CGPointMake(cx - 16.5, 33.5)];
        [canopy addCurveToPoint:CGPointMake(cx, 26.5) controlPoint1:CGPointMake(cx - 14.5, 28.5) controlPoint2:CGPointMake(cx - 7.5, 26.5)];
        [canopy addCurveToPoint:CGPointMake(cx + 16.5, 33.5) controlPoint1:CGPointMake(cx + 7.5, 26.5) controlPoint2:CGPointMake(cx + 14.5, 28.5)];
        [canopy addCurveToPoint:CGPointMake(cx, 39.5) controlPoint1:CGPointMake(cx + 9.0, 37.0) controlPoint2:CGPointMake(cx + 4.0, 39.5)];
        [canopy addCurveToPoint:CGPointMake(cx - 16.5, 33.5) controlPoint1:CGPointMake(cx - 4.0, 39.5) controlPoint2:CGPointMake(cx - 9.0, 37.0)];
        [canopy fill];
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(cx - 2.8, 37.0, 5.6, 18.0) cornerRadius:2.6] fill];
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
        [shade closePath]; [shade fill];
        CGContextRestoreGState(ctx);
        // inner rim cutout (clear) using transformed ellipse: compute approximate screen coords
        CGContextSaveGState(ctx);
        CGContextSetBlendMode(ctx, kCGBlendModeClear);
        CGPoint ctr = CGPointMake(W * 0.5, H * 0.5);
        CGFloat yRim = ctr.y + (72.0 - 52.5) * sc;
        [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(ctr.x - 11.5 * sc, yRim - 3.0 * sc, 23.0 * sc, 7.0 * sc)] fill];
        CGContextRestoreGState(ctx);
        [_tint setFill];
        [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(ctr.x - 5.4 * sc, yRim - 1.6 * sc + 0.3, 10.8 * sc, 5.2 * sc)] fill];
    } else if (self.kind == HVGlyphFan) {
        CGPoint c = CGPointMake(W * 0.5, H * 0.44);
        [_tint setStroke];
        UIBezierPath *ring = [UIBezierPath bezierPathWithArcCenter:c radius:W * 0.42 startAngle:0 endAngle:M_PI * 2 clockwise:YES];
        ring.lineWidth = W * 0.085; [ring stroke];
        [_tint setFill];
        for (NSInteger i = 0; i < 4; i++) {
            CGFloat a = M_PI * 0.25 + i * M_PI * 0.5;
            CGPoint pc = CGPointMake(c.x + cos(a) * W * 0.14, c.y + sin(a) * W * 0.14);
            CGContextSaveGState(ctx);
            CGContextTranslateCTM(ctx, pc.x, pc.y);
            CGContextRotateCTM(ctx, a + M_PI * 0.5);
            [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(-W * 0.14, -W * 0.135, W * 0.28, W * 0.30)] fill];
            CGContextRestoreGState(ctx);
        }
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(c.x - W * 0.055, c.y + W * 0.42, W * 0.11, MAX(1.0, H - (c.y + W * 0.42) - H * 0.06)) cornerRadius:W * 0.05] fill];
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(c.x - W * 0.30, H - H * 0.075, W * 0.60, H * 0.075) cornerRadius:H * 0.037] fill];
    }
}
@end

@interface HVHomeFullAppViewController : HVFullAppViewController
@property (nonatomic, strong) UIView *thermoOverlay;
@property (nonatomic, strong) UILabel *thermoBigLabel, *thermoSubLabel, *thermoHeatLabel;
@property (nonatomic, assign) CGFloat heatSetpoint;
@property (nonatomic, assign) BOOL movieSelected;
@end

@implementation HVHomeFullAppViewController

- (void)buildStage {
    UIColor *bg = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:247/255.0 alpha:1.0];
    self.stageView.backgroundColor = bg;

    UILabel *title = [self label:@"My Home" font:[UIFont systemFontOfSize:45 weight:UIFontWeightBold] color:[UIColor blackColor]];
    title.frame = CGRectMake(48, 35, 400, 58);
    [self.stageView addSubview:title];

    // Status chips row: x = 24 / 169 / 285 / 401, y = 124, h = 48, r = 24
    NSArray<NSNumber *> *chipX = @[@24, @169, @285, @401];
    NSArray<NSNumber *> *chipW = @[@137, @108, @108, @108];
    UIColor *blue = [UIColor colorWithRed:31/255.0 green:205/255.0 blue:254/255.0 alpha:1.0];
    UIColor *yellow = [UIColor colorWithRed:255/255.0 green:213/255.0 blue:0 alpha:1.0];
    UIColor *teal = [UIColor colorWithRed:0 green:218/255.0 blue:195/255.0 alpha:1.0];

    for (NSInteger i = 0; i < 4; i++) {
        CGFloat cx = chipX[i].doubleValue, cw = chipW[i].doubleValue;
        UIView *chip = [[UIView alloc] initWithFrame:CGRectMake(cx, 124, cw, 48)];
        chip.backgroundColor = [UIColor whiteColor];
        chip.layer.cornerRadius = 24;
        chip.layer.cornerCurve = kCACornerCurveContinuous;
        [self.stageView addSubview:chip];
    }

    // Chip 1: cyan fan/AC glyph + "73–78°"
    UIImageView *ac = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"fanblades.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:22 weight:UIImageSymbolWeightSemibold]]];
    ac.tintColor = blue;
    ac.contentMode = UIViewContentModeScaleAspectFit;
    ac.frame = CGRectMake(39, 135, 26, 26);
    [self.stageView addSubview:ac];
    UILabel *l1 = [self label:@"73–78°" font:[UIFont systemFontOfSize:21 weight:UIFontWeightSemibold] color:blue];
    l1.frame = CGRectMake(70, 133, 90, 30);
    [self.stageView addSubview:l1];

    // Chip 2: yellow bulb + "5"
    UIImageView *bulb = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"lightbulb.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:19 weight:UIImageSymbolWeightSemibold]]];
    bulb.tintColor = yellow;
    bulb.contentMode = UIViewContentModeScaleAspectFit;
    bulb.frame = CGRectMake(204, 136, 21, 26);
    [self.stageView addSubview:bulb];
    UILabel *l2 = [self label:@"5" font:[UIFont systemFontOfSize:21 weight:UIFontWeightSemibold] color:yellow];
    l2.frame = CGRectMake(229, 133, 40, 30);
    [self.stageView addSubview:l2];

    // Chip 3: teal lock + "1"
    UIImageView *lock = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"lock.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:20 weight:UIImageSymbolWeightSemibold]]];
    lock.tintColor = teal;
    lock.contentMode = UIViewContentModeScaleAspectFit;
    lock.frame = CGRectMake(322, 136, 20, 26);
    [self.stageView addSubview:lock];
    UILabel *l3 = [self label:@"1" font:[UIFont systemFontOfSize:21 weight:UIFontWeightSemibold] color:teal];
    l3.frame = CGRectMake(346, 133, 40, 30);
    [self.stageView addSubview:l3];

    // Chip 4: TV + camera composite (dark glyph) — "tv.and.mediabox" style; reference shows TV with small camera badge
    UIView *tvGlyph = [[UIView alloc] initWithFrame:CGRectMake(439, 136, 34, 28)];
    tvGlyph.backgroundColor = [UIColor clearColor];
    UIView *tvScreen = [[UIView alloc] initWithFrame:CGRectMake(0, 3, 27, 18)];
    tvScreen.backgroundColor = [UIColor colorWithRed:0.51 green:0.51 blue:0.54 alpha:1.0];
    tvScreen.layer.cornerRadius = 4;
    [tvGlyph addSubview:tvScreen];
    UIView *tvStand = [[UIView alloc] initWithFrame:CGRectMake(7.5, 21, 12, 3)];
    tvStand.backgroundColor = [UIColor colorWithRed:0.51 green:0.51 blue:0.54 alpha:1.0];
    tvStand.layer.cornerRadius = 1.5;
    [tvGlyph addSubview:tvStand];
    UIView *camBadge = [[UIView alloc] initWithFrame:CGRectMake(14, 8, 18, 18)];
    camBadge.backgroundColor = [UIColor blackColor];
    camBadge.layer.cornerRadius = 5.5;
    [tvGlyph addSubview:camBadge];
    UIImageView *camMini = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"video.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:8.5 weight:UIImageSymbolWeightBold]]];
    camMini.tintColor = [UIColor whiteColor];
    camMini.contentMode = UIViewContentModeScaleAspectFit;
    camMini.frame = CGRectMake(3.5, 5, 11, 8);
    [camBadge addSubview:camMini];
    [self.stageView addSubview:tvGlyph];

    // Section headers
    NSArray<NSArray *> *headers = @[@[@"Favorites", @195, @134], @[@"Scenes", @346, @118], @[@"Cameras", @478, @132]];
    for (NSArray *h in headers) {
        UILabel *hl = [self label:h[0] font:[UIFont systemFontOfSize:19 weight:UIFontWeightBold] color:[UIColor blackColor]];
        hl.frame = CGRectMake(48, [h[1] doubleValue], 200, 26);
        [self.stageView addSubview:hl];
        UIImageView *chev = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.right" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:14 weight:UIImageSymbolWeightBold]]];
        chev.tintColor = [UIColor colorWithWhite:0.62 alpha:1.0];
        chev.contentMode = UIViewContentModeScaleAspectFit;
        chev.frame = CGRectMake([h[2] doubleValue], [h[1] doubleValue] + 5, 17, 17);
        [self.stageView addSubview:chev];
    }

    // Favorites cards: x 24..265 / 278..520, y 233..321 (h 89), r 26
    NSArray<NSArray *> *favs = @[
        @[@"Bedroom", @"Shades", @"50% Open", @"shade.horizontal.fill", [UIColor colorWithRed:0 green:191/255.0 blue:232/255.0 alpha:1.0]],
        @[@"Kitchen", @"Lights", @"On", @"lamp.table.fill", [UIColor colorWithRed:1.0 green:203/255.0 blue:0 alpha:1.0]]
    ];
    NSArray<NSNumber *> *favX = @[@24, @278];
    for (NSInteger i = 0; i < 2; i++) {
        UIView *card = [[UIView alloc] initWithFrame:CGRectMake(favX[i].doubleValue, 233, i == 0 ? 242 : 243, 89)];
        card.backgroundColor = [UIColor whiteColor];
        [HVDesignTokens applySquircleRadius:26.0 toLayer:card.layer];
        [self.stageView addSubview:card];

        UIView *circle = [[UIView alloc] initWithFrame:CGRectMake(11, 20, 48, 48)];
        circle.backgroundColor = favs[i][4];
        circle.layer.cornerRadius = 24;
        [card addSubview:circle];
        HVGlyphView *ic = [[HVGlyphView alloc] initWithFrame:CGRectMake(0, 0, 48, 48) kind:(i == 0 ? HVGlyphBlinds : HVGlyphLamp)];
        ic.tint = [UIColor whiteColor];
        [circle addSubview:ic];

        UILabel *a = [self label:favs[i][0] font:[UIFont systemFontOfSize:18 weight:UIFontWeightRegular] color:[UIColor colorWithRed:142/255.0 green:142/255.0 blue:147/255.0 alpha:1.0]];
        a.frame = CGRectMake(72, 11, 160, 24);
        [card addSubview:a];
        UILabel *b = [self label:favs[i][1] font:[UIFont systemFontOfSize:18.5 weight:UIFontWeightSemibold] color:[UIColor blackColor]];
        b.frame = CGRectMake(72, 32, 160, 26);
        [card addSubview:b];
        UILabel *st = [self label:favs[i][2] font:[UIFont systemFontOfSize:18.5 weight:UIFontWeightRegular] color:[UIColor colorWithRed:142/255.0 green:142/255.0 blue:147/255.0 alpha:1.0]];
        st.frame = CGRectMake(72, 53, 160, 26);
        [card addSubview:st];
    }

    // Scenes cards: y 383..455 (h 72), x 24..265 & 278..520, r 24
    UIView *cookingCard = [[UIView alloc] initWithFrame:CGRectMake(24, 383, 242, 72)];
    cookingCard.backgroundColor = [UIColor whiteColor];
    [HVDesignTokens applySquircleRadius:24.0 toLayer:cookingCard.layer];
    [self.stageView addSubview:cookingCard];
    HVGlyphView *forkIcon = [[HVGlyphView alloc] initWithFrame:CGRectMake(29, 21, 22, 30) kind:HVGlyphForkKnife];
    forkIcon.tint = [UIColor colorWithRed:255/255.0 green:143/255.0 blue:20/255.0 alpha:1.0];
    [cookingCard addSubview:forkIcon];
    UILabel *cookL = [self label:@"Cooking" font:[UIFont systemFontOfSize:18 weight:UIFontWeightSemibold] color:[UIColor blackColor]];
    cookL.frame = CGRectMake(68, 19, 160, 34);
    [cookingCard addSubview:cookL];

    UIView *movieCard = [[UIView alloc] initWithFrame:CGRectMake(278, 383, 242, 72)];
    movieCard.backgroundColor = [UIColor colorWithRed:169/255.0 green:169/255.0 blue:173/255.0 alpha:1.0];
    [HVDesignTokens applySquircleRadius:24.0 toLayer:movieCard.layer];
    [self.stageView addSubview:movieCard];
    UIImageView *maskIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"theatermasks.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:23 weight:UIImageSymbolWeightSemibold]]];
    maskIcon.tintColor = [UIColor colorWithWhite:0.88 alpha:1.0];
    maskIcon.contentMode = UIViewContentModeScaleAspectFit;
    maskIcon.frame = CGRectMake(24, 17, 42, 38);
    [movieCard addSubview:maskIcon];
    UILabel *movieL = [self label:@"Movie" font:[UIFont systemFontOfSize:17.5 weight:UIFontWeightSemibold] color:[UIColor colorWithRed:248/255.0 green:248/255.0 blue:250/255.0 alpha:0.92]];
    movieL.frame = CGRectMake(69, 20, 150, 32);
    [movieCard addSubview:movieL];

    // Camera strip (bottom, partially visible) — exact reference crop
    UIImage *strip = [self refImage:@"home_cams_strip"];
    if (strip) {
        UIImageView *camStrip = [[UIImageView alloc] initWithImage:strip];
        camStrip.frame = CGRectMake(38, 504, 468, 40);
        camStrip.contentMode = UIViewContentModeScaleToFill;
        [self.stageView addSubview:camStrip];
    }

    // Tapping climate chip opens Thermostat overlay (ug_14)
    UIView *tapZone = [[UIView alloc] initWithFrame:CGRectMake(24, 124, 137, 48)];
    tapZone.backgroundColor = [UIColor clearColor];
    [tapZone addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(openThermostat)]];
    [self.stageView addSubview:tapZone];
}

#pragma mark Thermostat accessory control (ug_14)

- (void)openThermostat {
    if (self.thermoOverlay) return;
    self.heatSetpoint = 72;
    UIView *ov = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    ov.backgroundColor = [UIColor colorWithRed:0.96 green:0.49 blue:0.0 alpha:1.0];
    [self.stageView addSubview:ov];
    self.thermoOverlay = ov;

    UIButton *back = [self circleButtonWithSymbol:@"chevron.left" size:24 weight:UIFontWeightSemibold tint:[UIColor whiteColor] bg:[UIColor colorWithWhite:1.0 alpha:0.16] frame:CGRectMake(32, 28, 56, 56) action:@selector(closeThermostat)];
    [ov addSubview:back];
    UILabel *title = [self label:@"Thermostat" font:[UIFont systemFontOfSize:20 weight:UIFontWeightSemibold] color:[UIColor whiteColor]];
    title.textAlignment = NSTextAlignmentCenter;
    title.frame = CGRectMake(172, 40, 200, 28);
    [ov addSubview:title];

    _thermoHeatLabel = [self label:@"Heating to" font:[UIFont systemFontOfSize:22 weight:UIFontWeightSemibold] color:[UIColor whiteColor]];
    _thermoHeatLabel.textAlignment = NSTextAlignmentCenter;
    _thermoHeatLabel.frame = CGRectMake(142, 120, 260, 30);
    [ov addSubview:_thermoHeatLabel];

    _thermoBigLabel = [self label:@"72" font:[self roundedFontOfSize:150 weight:UIFontWeightLight] color:[UIColor whiteColor]];
    _thermoBigLabel.textAlignment = NSTextAlignmentCenter;
    _thermoBigLabel.frame = CGRectMake(120, 140, 304, 170);
    [ov addSubview:_thermoBigLabel];

    UIButton *dn = [self buttonWithSymbol:@"chevron.down" size:28 weight:UIImageSymbolWeightSemibold tint:[UIColor whiteColor] action:@selector(thermoDown)];
    dn.frame = CGRectMake(64, 188, 64, 64);
    [ov addSubview:dn];
    UIButton *up = [self buttonWithSymbol:@"chevron.up" size:28 weight:UIImageSymbolWeightSemibold tint:[UIColor whiteColor] action:@selector(thermoUp)];
    up.frame = CGRectMake(416, 188, 64, 64);
    [ov addSubview:up];

    _thermoSubLabel = [self label:@"" font:[UIFont systemFontOfSize:21 weight:UIFontWeightSemibold] color:[UIColor whiteColor]];
    _thermoSubLabel.textAlignment = NSTextAlignmentCenter;
    _thermoSubLabel.frame = CGRectMake(100, 300, 344, 30);
    [ov addSubview:_thermoSubLabel];

    UIButton *therm = [self circleButtonWithSymbol:@"thermometer.medium" size:30 weight:UIFontWeightSemibold tint:[UIColor whiteColor] bg:[UIColor colorWithWhite:1.0 alpha:0.18] frame:CGRectMake(416, 438, 80, 80) action:@selector(thermoModeTapped)];
    [ov addSubview:therm];

    [self updateThermostatLabels];
    ov.alpha = 0.0;
    ov.transform = CGAffineTransformMakeScale(0.94, 0.94);
    [UIView animateWithDuration:0.35 animations:^{
        ov.alpha = 1.0; ov.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)updateThermostatLabels {
    self.thermoBigLabel.text = [NSString stringWithFormat:@"%.0f", self.heatSetpoint];
    NSMutableAttributedString *full = [[NSMutableAttributedString alloc] initWithString:@" 69°   47%" attributes:@{
        NSFontAttributeName: [UIFont systemFontOfSize:21 weight:UIFontWeightSemibold], NSForegroundColorAttributeName: [UIColor whiteColor]
    }];
    UIImage *th = [UIImage systemImageNamed:@"thermometer.medium" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:18 weight:UIImageSymbolWeightSemibold]];
    UIImage *hu = [UIImage systemImageNamed:@"humidity.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:18 weight:UIImageSymbolWeightSemibold]];
    NSTextAttachment *a1 = [NSTextAttachment new]; a1.image = [th imageWithTintColor:[UIColor whiteColor] renderingMode:UIImageRenderingModeAlwaysOriginal]; a1.bounds = CGRectMake(0, -3, 22, 22);
    NSTextAttachment *a2 = [NSTextAttachment new]; a2.image = [hu imageWithTintColor:[UIColor whiteColor] renderingMode:UIImageRenderingModeAlwaysOriginal]; a2.bounds = CGRectMake(0, -3, 22, 22);
    NSMutableAttributedString *att = [[NSMutableAttributedString alloc] initWithAttributedString:[NSAttributedString attributedStringWithAttachment:a1]];
    [att appendAttributedString:[[NSAttributedString alloc] initWithString:@" 69°  " attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:21 weight:UIFontWeightSemibold], NSForegroundColorAttributeName: [UIColor whiteColor]}]];
    [att appendAttributedString:[NSAttributedString attributedStringWithAttachment:a2]];
    [att appendAttributedString:[[NSAttributedString alloc] initWithString:@" 47%" attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:21 weight:UIFontWeightSemibold], NSForegroundColorAttributeName: [UIColor whiteColor]}]];
    (void)full;
    self.thermoSubLabel.attributedText = att;
    self.thermoHeatLabel.text = @"Heating to";
}

- (void)thermoDown { self.heatSetpoint = MAX(50, self.heatSetpoint - 1); [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f]; [self updateThermostatLabels]; }
- (void)thermoUp { self.heatSetpoint = MIN(85, self.heatSetpoint + 1); [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f]; [self updateThermostatLabels]; }
- (void)thermoModeTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f]; }
- (void)closeThermostat {
    UIView *ov = self.thermoOverlay; self.thermoOverlay = nil;
    [UIView animateWithDuration:0.25 animations:^{ ov.alpha = 0.0; ov.transform = CGAffineTransformMakeScale(0.94, 0.94); } completion:^(BOOL f){ [ov removeFromSuperview]; }];
}

@end

#pragma mark - Timers (ug_38: 30 MIN countdown, orange 60-tick ring)

@interface HVTimerRingView : UIView
@property (nonatomic, strong) UIColor *tickColor;
@end
@implementation HVTimerRingView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; _tickColor = [UIColor colorWithRed:1.0 green:146/255.0 blue:48/255.0 alpha:1.0]; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    // 60 radial capsule ticks centered at (272, 271.5), radius 190.2..217 (length 27, width 7)
    CGPoint c = CGPointMake(272.0 - rect.origin.x, 271.5 - rect.origin.y);
    [[UIColor colorWithRed:1.0 green:146/255.0 blue:48/255.0 alpha:1.0] setFill];
    for (NSInteger i = 0; i < 60; i++) {
        CGFloat a = (CGFloat)i * (M_PI * 2.0 / 60.0);
        CGContextSaveGState(ctx);
        CGContextTranslateCTM(ctx, c.x + sin(a) * 203.6, c.y - cos(a) * 203.6);
        CGContextRotateCTM(ctx, a);
        UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(-3.6, -13.5, 7.2, 27.0) cornerRadius:3.6];
        [p fill];
        CGContextRestoreGState(ctx);
    }
}
@end

@interface HVTimersFullAppViewController : HVFullAppViewController
@property (nonatomic, strong) UILabel *timeLabel, *minLabel;
@property (nonatomic, strong) UIButton *playBtn;
@property (nonatomic, assign) NSInteger remainingSeconds;
@property (nonatomic, assign) BOOL running;
@property (nonatomic, strong) UIView *pauseGlyph, *playGlyph;
@end

@implementation HVTimersFullAppViewController

- (void)buildStage {
    self.stageView.backgroundColor = [UIColor blackColor];
    _remainingSeconds = 29 * 60 + 52;
    _running = NO;

    HVTimerRingView *ring = [[HVTimerRingView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    [self.stageView addSubview:ring];

    _timeLabel = [self label:@"29:52" font:[self roundedFontOfSize:100 weight:UIFontWeightRegular] color:[UIColor whiteColor]];
    _timeLabel.textAlignment = NSTextAlignmentCenter;
    _timeLabel.frame = CGRectMake(100, 198, 344, 124);
    [self.stageView addSubview:_timeLabel];

    _minLabel = [self label:@"30 MIN" font:[UIFont systemFontOfSize:22 weight:UIFontWeightSemibold] color:[UIColor colorWithRed:1.0 green:146/255.0 blue:48/255.0 alpha:1.0]];
    _minLabel.textAlignment = NSTextAlignmentCenter;
    _minLabel.frame = CGRectMake(180, 318, 184, 26);
    [self.stageView addSubview:_minLabel];

    // Top-left minimize button (orange stopwatch glyph on dark translucent circle)
    UIButton *tl = [self circleButtonWithSymbol:@"timer" size:25 weight:UIFontWeightSemibold tint:[UIColor colorWithRed:1.0 green:146/255.0 blue:48/255.0 alpha:1.0] bg:[UIColor colorWithRed:0.122 green:0.122 blue:0.122 alpha:1.0] frame:CGRectMake(31, 31, 55, 55) action:@selector(minimizeTapped)];
    [self.stageView addSubview:tl];

    // Bottom-left X button (dark circle, light gray X)
    UIView *bl = [[UIView alloc] initWithFrame:CGRectMake(26, 442, 76, 76)];
    bl.backgroundColor = [UIColor colorWithRed:0.125 green:0.125 blue:0.125 alpha:1.0];
    bl.layer.cornerRadius = 38;
    [self.stageView addSubview:bl];
    UIButton *xBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    xBtn.frame = bl.bounds;
    [xBtn addTarget:self action:@selector(cancelTapped) forControlEvents:UIControlEventTouchUpInside];
    [bl addSubview:xBtn];
    UIView *xl1 = [[UIView alloc] initWithFrame:CGRectMake(23, 35.5, 30, 5)];
    xl1.backgroundColor = [UIColor colorWithRed:0.62 green:0.62 blue:0.65 alpha:1.0];
    xl1.layer.cornerRadius = 2.5; xl1.userInteractionEnabled = NO;
    xl1.transform = CGAffineTransformMakeRotation(M_PI / 4);
    [bl addSubview:xl1];
    UIView *xl2 = [[UIView alloc] initWithFrame:CGRectMake(23, 35.5, 30, 5)];
    xl2.backgroundColor = [UIColor colorWithRed:0.62 green:0.62 blue:0.65 alpha:1.0];
    xl2.layer.cornerRadius = 2.5; xl2.userInteractionEnabled = NO;
    xl2.transform = CGAffineTransformMakeRotation(-M_PI / 4);
    [bl addSubview:xl2];

    // Bottom-right pause/play button (orange circle)
    _playBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    _playBtn.frame = CGRectMake(441, 440, 80, 80);
    _playBtn.backgroundColor = [UIColor colorWithRed:1.0 green:146/255.0 blue:48/255.0 alpha:1.0];
    _playBtn.layer.cornerRadius = 40;
    [_playBtn addTarget:self action:@selector(playPauseTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:_playBtn];
    // Pause glyph: two dark rounded bars
    _pauseGlyph = [[UIView alloc] initWithFrame:CGRectMake(25, 21, 30, 38)];
    _pauseGlyph.userInteractionEnabled = NO;
    UIView *pb1 = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 38)];
    pb1.backgroundColor = [UIColor colorWithRed:0.10 green:0.10 blue:0.10 alpha:1.0]; pb1.layer.cornerRadius = 3;
    UIView *pb2 = [[UIView alloc] initWithFrame:CGRectMake(19.5, 0, 10, 38)];
    pb2.backgroundColor = [UIColor colorWithRed:0.10 green:0.10 blue:0.10 alpha:1.0]; pb2.layer.cornerRadius = 3;
    [_pauseGlyph addSubview:pb1]; [_pauseGlyph addSubview:pb2];
    [_playBtn addSubview:_pauseGlyph];
    _playGlyph = [[UIView alloc] initWithFrame:CGRectMake(27, 21, 32, 38)];
    _playGlyph.userInteractionEnabled = NO;
    CAShapeLayer *tri = [CAShapeLayer layer];
    UIBezierPath *tp = [UIBezierPath bezierPath];
    [tp moveToPoint:CGPointMake(4, 1)]; [tp addLineToPoint:CGPointMake(30, 19)]; [tp addLineToPoint:CGPointMake(4, 37)]; [tp closePath];
    tri.path = tp.CGPath; tri.fillColor = [UIColor colorWithRed:0.10 green:0.10 blue:0.10 alpha:1.0].CGColor;
    tri.lineJoin = kCALineJoinRound; tri.lineWidth = 4; tri.strokeColor = tri.fillColor;
    [_playGlyph.layer addSublayer:tri];
    _playGlyph.hidden = YES;
    [_playBtn addSubview:_playGlyph];
}

- (void)refresh {
    NSInteger m = self.remainingSeconds / 60, s = self.remainingSeconds % 60;
    self.timeLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)m, (long)s];
}
- (void)tickWithTime:(float)time {
    if (self.running && self.remainingSeconds > 0) {
        static float acc = 0; acc += 1.0f / 60.0f;
        if (acc >= 1.0f) { acc = 0; self.remainingSeconds--; [self refresh]; }
    }
}
- (void)playPauseTapped {
    self.running = !self.running;
    self.pauseGlyph.hidden = !self.running;
    self.playGlyph.hidden = self.running;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f];
}
- (void)minimizeTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f]; }
- (void)cancelTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f]; self.running = NO; self.pauseGlyph.hidden = NO; self.playGlyph.hidden = YES; }

@end

#pragma mark - Music (ug_36: Cruel World now playing)

@interface HVFullMusicAppViewController : HVFullAppViewController
@property (nonatomic, strong) UIImageView *artView;
@property (nonatomic, strong) UILabel *titleLabel, *artistLabel, *elapsedLabel, *remainLabel;
@property (nonatomic, strong) UIView *progressFill;
@property (nonatomic, assign) BOOL playing;
@end

@implementation HVFullMusicAppViewController

- (void)buildStage {
    self.stageView.backgroundColor = [UIColor colorWithRed:0.11 green:0.16 blue:0.20 alpha:1.0];
    UIImage *bgImg = [self refImage:@"music_bg"];
    if (bgImg) {
        UIImageView *bg = [[UIImageView alloc] initWithImage:bgImg];
        bg.frame = CGRectMake(0, 0, 544, 544);
        bg.contentMode = UIViewContentModeScaleToFill;
        [self.stageView addSubview:bg];
    }
    _playing = YES;

    // Album art 344x344 at (100,101)
    _artView = [[UIImageView alloc] initWithFrame:CGRectMake(100, 101, 344, 344)];
    _artView.image = [self refImage:@"music_art"];
    _artView.contentMode = UIViewContentModeScaleToFill;
    _artView.clipsToBounds = YES;
    [HVDesignTokens applySquircleRadius:36.0 toLayer:_artView.layer];
    [self.stageView addSubview:_artView];

    // Top-left circular music note button
    UIView *noteCircle = [[UIView alloc] initWithFrame:CGRectMake(26, 31, 56, 56)];
    noteCircle.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.14];
    noteCircle.layer.cornerRadius = 28;
    [self.stageView addSubview:noteCircle];
    UIImageView *note = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"music.note" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:25 weight:UIImageSymbolWeightSemibold]]];
    note.tintColor = [UIColor whiteColor];
    note.contentMode = UIViewContentModeScaleAspectFit;
    note.frame = CGRectMake(17, 15, 24, 26);
    [noteCircle addSubview:note];

    // Top-right output pill: AirPlay + volume
    UIView *pill = [[UIView alloc] initWithFrame:CGRectMake(411, 29, 103, 48)];
    pill.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.14];
    pill.layer.cornerRadius = 24;
    [self.stageView addSubview:pill];
    UIImageView *airplay = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"airplayaudio" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:21 weight:UIImageSymbolWeightSemibold]]];
    airplay.tintColor = [UIColor whiteColor];
    airplay.contentMode = UIViewContentModeScaleAspectFit;
    airplay.frame = CGRectMake(17, 12, 26, 24);
    [pill addSubview:airplay];
    UIImageView *vol = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"speaker.wave.2.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:21 weight:UIImageSymbolWeightSemibold]]];
    vol.tintColor = [UIColor whiteColor];
    vol.contentMode = UIViewContentModeScaleAspectFit;
    vol.frame = CGRectMake(58, 12, 28, 24);
    [pill addSubview:vol];

    // 3-dot more button
    UIView *more = [[UIView alloc] initWithFrame:CGRectMake(467, 333, 28, 28)];
    more.backgroundColor = [UIColor colorWithWhite:0.92 alpha:1.0];
    more.layer.cornerRadius = 14;
    [self.stageView addSubview:more];
    UIImageView *dots = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"ellipsis" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:16 weight:UIImageSymbolWeightBold]]];
    dots.tintColor = [UIColor colorWithWhite:0.25 alpha:1.0];
    dots.contentMode = UIViewContentModeScaleAspectFit;
    dots.frame = CGRectMake(2, 3, 24, 22);
    [more addSubview:dots];

    // Title + artist
    _titleLabel = [self label:@"Cruel World" font:[UIFont systemFontOfSize:30.5 weight:UIFontWeightBold] color:[UIColor whiteColor]];
    _titleLabel.frame = CGRectMake(48, 311, 320, 44);
    [self.stageView addSubview:_titleLabel];
    _artistLabel = [self label:@"Holly Humberstone" font:[UIFont systemFontOfSize:22 weight:UIFontWeightRegular] color:[UIColor colorWithWhite:1.0 alpha:0.84]];
    _artistLabel.frame = CGRectMake(48, 350, 360, 32);
    [self.stageView addSubview:_artistLabel];

    // Progress bar
    UIView *track = [[UIView alloc] initWithFrame:CGRectMake(50, 399, 445, 6)];
    track.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.34];
    track.layer.cornerRadius = 3;
    [self.stageView addSubview:track];
    _progressFill = [[UIView alloc] initWithFrame:CGRectMake(50, 399, 225, 6)];
    _progressFill.backgroundColor = [UIColor whiteColor];
    _progressFill.layer.cornerRadius = 3;
    [self.stageView addSubview:_progressFill];
    _elapsedLabel = [self label:@"1:44" font:[UIFont systemFontOfSize:17 weight:UIFontWeightMedium] color:[UIColor colorWithWhite:1.0 alpha:0.64]];
    _elapsedLabel.frame = CGRectMake(50, 416, 90, 22);
    [self.stageView addSubview:_elapsedLabel];
    _remainLabel = [self label:@"−1:43" font:[UIFont systemFontOfSize:17 weight:UIFontWeightMedium] color:[UIColor colorWithWhite:1.0 alpha:0.64]];
    _remainLabel.textAlignment = NSTextAlignmentRight;
    _remainLabel.frame = CGRectMake(405, 416, 90, 22);
    [self.stageView addSubview:_remainLabel];

    // Transport controls
    UIImageView *lyrics = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"quote.bubble" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:25 weight:UIImageSymbolWeightMedium]]];
    lyrics.tintColor = [UIColor colorWithWhite:1.0 alpha:0.62];
    lyrics.contentMode = UIViewContentModeScaleAspectFit;
    lyrics.frame = CGRectMake(49, 458, 30, 30);
    [self.stageView addSubview:lyrics];

    UIImageView *rewind = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"backward.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:34 weight:UIImageSymbolWeightMedium]]];
    rewind.tintColor = [UIColor whiteColor];
    rewind.contentMode = UIViewContentModeScaleAspectFit;
    rewind.frame = CGRectMake(131, 459, 49, 32);
    [self.stageView addSubview:rewind];

    UIButton *pauseBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    pauseBtn.frame = CGRectMake(244, 446, 56, 56);
    [pauseBtn addTarget:self action:@selector(togglePlay:) forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:pauseBtn];
    UIView *mbar1 = [[UIView alloc] initWithFrame:CGRectMake(257, 454, 12.5, 42)];
    mbar1.backgroundColor = [UIColor whiteColor]; mbar1.layer.cornerRadius = 4.5; mbar1.userInteractionEnabled = NO;
    [self.stageView addSubview:mbar1];
    UIView *mbar2 = [[UIView alloc] initWithFrame:CGRectMake(275.5, 454, 12.5, 42)];
    mbar2.backgroundColor = [UIColor whiteColor]; mbar2.layer.cornerRadius = 4.5; mbar2.userInteractionEnabled = NO;
    [self.stageView addSubview:mbar2];

    UIImageView *fwd = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"forward.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:34 weight:UIImageSymbolWeightMedium]]];
    fwd.tintColor = [UIColor whiteColor];
    fwd.contentMode = UIViewContentModeScaleAspectFit;
    fwd.frame = CGRectMake(363, 459, 49, 32);
    [self.stageView addSubview:fwd];

    UIImageView *queue = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"list.bullet" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:22 weight:UIImageSymbolWeightMedium]]];
    queue.tintColor = [UIColor colorWithWhite:1.0 alpha:0.62];
    queue.contentMode = UIViewContentModeScaleAspectFit;
    queue.frame = CGRectMake(465, 461, 29, 29);
    [self.stageView addSubview:queue];

    UIButton *artBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    artBtn.frame = _artView.frame;
    [artBtn addTarget:self action:@selector(togglePlay:) forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:artBtn];
}

- (void)togglePlay:(id)sender {
    self.playing = !self.playing;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f];
}
- (void)refresh {}
- (void)tickWithTime:(float)time {}

@end

#pragma mark - Soundscapes (ug_34: ambient bokeh list)

@interface HVFullSoundscapesAppViewController : HVFullAppViewController
@property (nonatomic, strong) NSMutableArray<UILabel *> *rows;
@property (nonatomic, assign) NSInteger activeRow;
@end

@implementation HVFullSoundscapesAppViewController

- (void)buildStage {
    self.stageView.backgroundColor = [UIColor colorWithRed:0.16 green:0.20 blue:0.30 alpha:1.0];
    UIImage *bgImg = [self refImage:@"soundscapes_bg"];
    if (bgImg) {
        UIImageView *bg = [[UIImageView alloc] initWithImage:bgImg];
        bg.frame = CGRectMake(0, 0, 544, 544);
        bg.contentMode = UIViewContentModeScaleAspectFill;
        bg.clipsToBounds = YES;
        [self.stageView addSubview:bg];
    }
    NSArray<NSString *> *names = @[@"Fireplace", @"Forest", @"Night", @"Ocean", @"Rain", @"Stream", @"Soft Noise"];
    NSArray<NSNumber *> *opacity = @[@0.47, @0.50, @0.78, @1.00, @0.98, @0.54, @0.40];
    _rows = [NSMutableArray array];
    _activeRow = 3;
    for (NSInteger i = 0; i < names.count; i++) {
        UILabel *l = [self label:names[i] font:[UIFont systemFontOfSize:69 weight:UIFontWeightRegular] color:[UIColor colorWithWhite:1.0 alpha:opacity[i].doubleValue]];
        CGFloat centerY = 72.2 + i * 66.7;
        l.frame = CGRectMake(46, centerY - 43, 480, 86);
        [self.stageView addSubview:l];
        [_rows addObject:l];
        l.userInteractionEnabled = YES;
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(rowTapped:)];
        [l addGestureRecognizer:tap];
        l.tag = 400 + i;
    }
}

- (void)rowTapped:(UITapGestureRecognizer *)gr {
    if (![gr.view isKindOfClass:[UILabel class]]) return;
    NSInteger idx = gr.view.tag - 400;
    if (idx < 0 || idx >= (NSInteger)self.rows.count) return;
    self.activeRow = idx;
    for (NSInteger i = 0; i < (NSInteger)self.rows.count; i++) {
        NSInteger d = labs(i - idx);
        CGFloat alpha = d == 0 ? 1.0 : (d == 1 ? 0.86 : (d == 2 ? 0.58 : 0.42));
        self.rows[i].textColor = [UIColor colorWithWhite:1.0 alpha:alpha];
        self.rows[i].transform = (i == idx) ? CGAffineTransformMakeScale(1.05, 1.05) : CGAffineTransformIdentity;
    }
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f];
}
- (void)refresh {}
- (void)tickWithTime:(float)time {}

@end


#pragma mark - Alarms (ug_37)

@interface HVAlarmToggleView : UIView
@property (nonatomic, assign) BOOL on;
@property (nonatomic, copy) void (^onToggle)(BOOL on);
@end
@implementation HVAlarmToggleView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        _on = YES;
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapped)]];
    }
    return self;
}
- (void)tapped {
    self.on = !self.on;
    if (self.onToggle) self.onToggle(self.on);
}
- (void)setOn:(BOOL)on { _on = on; [self setNeedsDisplay]; }
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    CGRect track = CGRectMake(1, 1, 68, 32);
    UIColor *trackCol = self.on ? [UIColor colorWithRed:52/255.0 green:216/255.0 blue:92/255.0 alpha:1.0] : [UIColor colorWithRed:57/255.0 green:57/255.0 blue:61/255.0 alpha:1.0];
    [trackCol setFill];
    [[UIBezierPath bezierPathWithRoundedRect:track cornerRadius:16] fill];
    CGRect knob = CGRectMake(self.on ? 34 : 3, 5, 34, 24);
    [[UIColor whiteColor] setFill];
    [[UIBezierPath bezierPathWithRoundedRect:knob cornerRadius:12] fill];
}
@end

@interface HVFullAlarmsAppViewController : HVFullAppViewController
@property (nonatomic, strong) NSMutableArray<HVAlarmToggleView *> *toggles;
@end

@implementation HVFullAlarmsAppViewController

- (void)buildStage {
    self.stageView.backgroundColor = [UIColor blackColor];
    UIColor *orange = [UIColor colorWithRed:252/255.0 green:152/255.0 blue:49/255.0 alpha:1.0];
    UILabel *title = [self label:@"Alarms" font:[UIFont systemFontOfSize:44 weight:UIFontWeightBold] color:orange];
    title.frame = CGRectMake(46, 36, 300, 56);
    [self.stageView addSubview:title];

    NSArray<NSArray *> *defs = @[
        @[@"7:00", @"AM", @"Wake up ☀️, Every day", @YES],
        @[@"8:15", @"PM", @"Water plants 🪴, Every Tuesday", @YES]
    ];
    _toggles = [NSMutableArray array];
    for (NSInteger i = 0; i < 2; i++) {
        CGFloat cy = (i == 0) ? 124.0 : 229.0;
        UIView *card = [[UIView alloc] initWithFrame:CGRectMake(24, cy, 496, 97)];
        card.backgroundColor = [UIColor colorWithRed:25/255.0 green:25/255.0 blue:25/255.0 alpha:1.0];
        [HVDesignTokens applySquircleRadius:26.0 toLayer:card.layer];
        [self.stageView addSubview:card];

        UILabel *time = [self label:defs[i][0] font:[UIFont systemFontOfSize:39 weight:UIFontWeightRegular] color:[UIColor whiteColor]];
        time.frame = CGRectMake(24, 16, 120, 48);
        [card addSubview:time];
        CGSize ts = [defs[i][0] sizeWithAttributes:@{NSFontAttributeName: time.font}];
        UILabel *ampm = [self label:defs[i][1] font:[UIFont systemFontOfSize:18 weight:UIFontWeightBold] color:[UIColor whiteColor]];
        ampm.frame = CGRectMake(26 + ts.width + 2, 18, 44, 26);
        [card addSubview:ampm];
        UILabel *sub = [self label:defs[i][2] font:[UIFont systemFontOfSize:18.5 weight:UIFontWeightRegular] color:[UIColor colorWithRed:142/255.0 green:142/255.0 blue:147/255.0 alpha:1.0]];
        sub.frame = CGRectMake(24, 60, 380, 26);
        [card addSubview:sub];

        HVAlarmToggleView *tg = [[HVAlarmToggleView alloc] initWithFrame:CGRectMake(403, 32, 70, 34)];
        tg.on = [defs[i][3] boolValue];
        tg.tag = 900 + i;
        [card addSubview:tg];
        [_toggles addObject:tg];
    }

    // Bottom-right add button (70 pt circle #383838 with orange plus)
    UIButton *plus = [UIButton buttonWithType:UIButtonTypeCustom];
    plus.frame = CGRectMake(443, 442, 70, 70);
    plus.backgroundColor = [UIColor colorWithRed:44/255.0 green:44/255.0 blue:44/255.0 alpha:1.0];
    plus.layer.cornerRadius = 35;
    [plus setImage:[UIImage systemImageNamed:@"plus" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:28 weight:UIImageSymbolWeightMedium]] forState:UIControlStateNormal];
    plus.tintColor = orange;
    [plus addTarget:self action:@selector(addAlarm) forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:plus];
}

- (void)addAlarm { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f]; }
- (void)refresh {}
- (void)tickWithTime:(float)time {}

@end

#pragma mark - World Clock (ug_09)

@interface HVLocationArrowView : UIView
@property (nonatomic, strong) UIColor *tint;
@end
@implementation HVLocationArrowView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; _tint = [UIColor orangeColor]; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGFloat w = rect.size.width, h = rect.size.height;
    UIBezierPath *p = [UIBezierPath bezierPath];
    [p moveToPoint:CGPointMake(w * 0.97, h * 0.03)];
    [p addLineToPoint:CGPointMake(w * 0.03, h * 0.42)];
    [p addLineToPoint:CGPointMake(w * 0.43, h * 0.55)];
    [p addLineToPoint:CGPointMake(w * 0.64, h * 0.95)];
    [p closePath];
    [self.tint setFill];
    [p fill];
}
@end

@interface HVFullWorldClockAppViewController : HVFullAppViewController
@end

@implementation HVFullWorldClockAppViewController

- (void)buildStage {
    self.stageView.backgroundColor = [UIColor blackColor];
    UIColor *orange = [UIColor colorWithRed:252/255.0 green:152/255.0 blue:49/255.0 alpha:1.0];
    UILabel *title = [self label:@"World Clock" font:[UIFont systemFontOfSize:45 weight:UIFontWeightBold] color:orange];
    title.frame = CGRectMake(48, 36, 420, 56);
    [self.stageView addSubview:title];

    NSArray<NSArray<NSString *> *> *rows = @[
        @[@"Today", @"Cupertino", @"5:40", @"PM", @"1"],
        @[@"Today, +3HRS", @"New York", @"8:40", @"PM", @"0"],
        @[@"Tomorrow, +9HRS", @"Geneva", @"2:40", @"AM", @"0"],
        @[@"Tomorrow, +15HRS", @"Shanghai", @"8:40", @"AM", @"0"]
    ];
    for (NSInteger i = 0; i < rows.count; i++) {
        CGFloat cy = 124.0 + i * 88.0;
        UIView *card = [[UIView alloc] initWithFrame:CGRectMake(24, cy, 496, 80)];
        card.backgroundColor = [UIColor colorWithRed:25/255.0 green:25/255.0 blue:25/255.0 alpha:1.0];
        [HVDesignTokens applySquircleRadius:26.0 toLayer:card.layer];
        [self.stageView addSubview:card];

        UILabel *day = [self label:rows[i][0] font:[UIFont systemFontOfSize:18 weight:UIFontWeightRegular] color:[UIColor colorWithRed:142/255.0 green:142/255.0 blue:147/255.0 alpha:1.0]];
        day.frame = CGRectMake(24, 15, 260, 24);
        [card addSubview:day];

        UILabel *city = [self label:rows[i][1] font:[UIFont systemFontOfSize:21 weight:UIFontWeightSemibold] color:[UIColor whiteColor]];
        city.frame = CGRectMake(24, 37, 240, 28);
        [card addSubview:city];

        if ([rows[i][4] isEqualToString:@"1"]) {
            HVLocationArrowView *arrow = [[HVLocationArrowView alloc] initWithFrame:CGRectMake(128.5, 42.5, 17, 17)];
            arrow.tint = orange;
            [card addSubview:arrow];
        }

        NSMutableAttributedString *timeStr = [[NSMutableAttributedString alloc] initWithString:rows[i][2] attributes:@{
            NSFontAttributeName: [UIFont systemFontOfSize:38 weight:UIFontWeightRegular], NSForegroundColorAttributeName: [UIColor whiteColor]
        }];
        [timeStr appendAttributedString:[[NSAttributedString alloc] initWithString:rows[i][3] attributes:@{
            NSFontAttributeName: [UIFont systemFontOfSize:24 weight:UIFontWeightBold], NSForegroundColorAttributeName: [UIColor whiteColor]
        }]];
        UILabel *time = [[UILabel alloc] init];
        time.attributedText = timeStr;
        time.textAlignment = NSTextAlignmentRight;
        time.frame = CGRectMake(297, 15, 175, 48);
        [card addSubview:time];
    }

    UIButton *plus = [UIButton buttonWithType:UIButtonTypeCustom];
    plus.frame = CGRectMake(443, 442, 70, 70);
    plus.backgroundColor = [UIColor colorWithRed:48/255.0 green:48/255.0 blue:48/255.0 alpha:0.94];
    plus.layer.cornerRadius = 35;
    [plus setImage:[UIImage systemImageNamed:@"plus" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:28 weight:UIImageSymbolWeightMedium]] forState:UIControlStateNormal];
    plus.tintColor = orange;
    [plus addTarget:self action:@selector(addCity) forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:plus];
}

- (void)addCity { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f]; }
- (void)refresh {}
- (void)tickWithTime:(float)time {}

@end

#pragma mark - Intercom announce capture (ug_33)

@interface HVIntercomWaveView : UIView
@property (nonatomic, assign) BOOL animated;
@property (nonatomic, assign) float phase;
@end
@implementation HVIntercomWaveView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; _phase = 0; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    // 25 white capsule bars, exact reference heights/positions (center y ~272.5)
    static const CGFloat tops[25] = {195,215,210,207,221,217,215,230,173,173,173,197,205,207,228,234,231,241,234,229,234,227,223,234,225};
    static const CGFloat bots[25] = {348,329,334,336,323,327,328,314,371,371,371,346,339,336,315,309,313,302,309,315,309,317,320,309,318};
    [[UIColor whiteColor] setFill];
    for (NSInteger i = 0; i < 25; i++) {
        CGFloat cx = 55.5 + i * (433.0 / 24.0);
        CGFloat top = tops[i], bot = bots[i];
        if (self.animated) {
            CGFloat amp = 2.0 + 1.5 * sin(self.phase * 6.0 + i * 0.6);
            top -= amp; bot += amp;
        }
        CGRect r = CGRectMake(cx - 3.4, top, 6.8, bot - top);
        UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:r cornerRadius:3.4];
        [p fill];
    }
}
@end

@interface HVFullIntercomAppViewController : HVFullAppViewController
@property (nonatomic, strong) HVIntercomWaveView *wave;
@property (nonatomic, strong) UIButton *sendBtn;
@property (nonatomic, assign) BOOL sending;
@end

@implementation HVFullIntercomAppViewController

- (void)buildStage {
    self.stageView.backgroundColor = [UIColor colorWithRed:1.0 green:168/255.0 blue:0.0 alpha:1.0];

    UILabel *toLabel = [self label:@"To Everywhere" font:[UIFont systemFontOfSize:23 weight:UIFontWeightSemibold] color:[UIColor colorWithWhite:1.0 alpha:0.92]];
    toLabel.textAlignment = NSTextAlignmentCenter;
    toLabel.frame = CGRectMake(170, 42, 200, 30);
    [self.stageView addSubview:toLabel];
    UIImageView *chev = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.down" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:16 weight:UIImageSymbolWeightSemibold]]];
    chev.tintColor = [UIColor colorWithWhite:1.0 alpha:0.62];
    chev.contentMode = UIViewContentModeScaleAspectFit;
    chev.frame = CGRectMake(344, 49, 18, 16);
    [self.stageView addSubview:chev];

    // Privacy indicator ring top-right (9.5 pt ring, dark amber)
    UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(511.5, 26.5, 10, 10)];
    dot.layer.cornerRadius = 5;
    dot.layer.borderWidth = 1.6;
    dot.layer.borderColor = [UIColor colorWithRed:0.62 green:0.38 blue:0.02 alpha:0.9].CGColor;
    dot.backgroundColor = [UIColor clearColor];
    [self.stageView addSubview:dot];

    _wave = [[HVIntercomWaveView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    [self.stageView addSubview:_wave];

    // Undo button bottom-left: yellow circle 80 pt, black curved arrow
    UIButton *undo = [UIButton buttonWithType:UIButtonTypeCustom];
    undo.frame = CGRectMake(24, 440, 80, 80);
    undo.backgroundColor = [UIColor colorWithRed:255/255.0 green:192/255.0 blue:14/255.0 alpha:1.0];
    undo.layer.cornerRadius = 40;
    undo.layer.borderWidth = 2.0;
    undo.layer.borderColor = [UIColor colorWithRed:1.0 green:0.80 blue:0.22 alpha:0.85].CGColor;
    [undo setImage:[UIImage systemImageNamed:@"arrow.uturn.backward" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:30 weight:UIImageSymbolWeightBold]] forState:UIControlStateNormal];
    undo.tintColor = [UIColor colorWithRed:0.10 green:0.09 blue:0.07 alpha:1.0];
    [undo addTarget:self action:@selector(undoTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:undo];

    // Send button bottom-right: deep orange circle, white up arrow
    _sendBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    _sendBtn.frame = CGRectMake(442, 440, 80, 80);
    _sendBtn.backgroundColor = [UIColor colorWithRed:237/255.0 green:92/255.0 blue:0.0 alpha:1.0];
    _sendBtn.layer.cornerRadius = 40;
    _sendBtn.layer.borderWidth = 2.0;
    _sendBtn.layer.borderColor = [UIColor colorWithRed:1.0 green:0.47 blue:0.10 alpha:0.55].CGColor;
    [_sendBtn setImage:[UIImage systemImageNamed:@"arrow.up" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:30 weight:UIImageSymbolWeightBold]] forState:UIControlStateNormal];
    _sendBtn.tintColor = [UIColor whiteColor];
    [_sendBtn addTarget:self action:@selector(sendTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:_sendBtn];
}

- (void)undoTapped {
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f];
    if (self.onClose) self.onClose();
}

- (void)sendTapped {
    if (self.sending) return;
    self.sending = YES;
    self.wave.animated = YES;
    [[HVFirmwareSound shared] playBundledSoundFile:@"Intercom_mic_open-Announce.wav" volume:0.9f];
    [[HVDataEngine shared] sendIntercomAnnouncement:@"Hey everyone!" toRoomIndex:0];
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.9 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (weakSelf.wave) { weakSelf.wave.animated = NO; [weakSelf.wave setNeedsDisplay]; }
        if (weakSelf.onClose) weakSelf.onClose();
    });
}

- (void)tickWithTime:(float)time {
    if (self.wave.animated) { self.wave.phase = time; [self.wave setNeedsDisplay]; }
}

@end

#pragma mark - Weather app (ug_11: Mostly Sunny San Francisco 65°)

@interface HVFullWeatherAppViewController : HVFullAppViewController
@property (nonatomic, strong) UIScrollView *hourScroll;
@end

@implementation HVFullWeatherAppViewController

- (void)buildStage {
    self.stageView.backgroundColor = [UIColor colorWithRed:0.15 green:0.42 blue:0.72 alpha:1.0];
    UIImage *bgImg = [self refImage:@"weather_app_bg"];
    if (bgImg) {
        UIImageView *bg = [[UIImageView alloc] initWithImage:bgImg];
        bg.frame = CGRectMake(0, 0, 544, 544);
        bg.contentMode = UIViewContentModeScaleToFill;
        [self.stageView addSubview:bg];
    }

    // List button top-left: circle (33,32,46,46)
    UIButton *listBtn = [self circleButtonWithSymbol:@"list.bullet" size:21 weight:UIFontWeightSemibold tint:[UIColor whiteColor] bg:[UIColor colorWithWhite:1.0 alpha:0.20] frame:CGRectMake(32, 31, 47, 47) action:@selector(listTapped)];
    [self.stageView addSubview:listBtn];

    UILabel *time = [self label:@"10:09" font:[UIFont systemFontOfSize:21.5 weight:UIFontWeightSemibold] color:[UIColor whiteColor]];
    time.textAlignment = NSTextAlignmentRight;
    time.frame = CGRectMake(416, 40, 78, 32);
    [self.stageView addSubview:time];

    UILabel *city = [self label:@"San Francisco" font:[UIFont systemFontOfSize:37 weight:UIFontWeightBold] color:[UIColor whiteColor]];
    city.textAlignment = NSTextAlignmentCenter;
    city.frame = CGRectMake(82, 111, 380, 46);
    [self.stageView addSubview:city];

    UILabel *temp = [self label:@"65°" font:[UIFont systemFontOfSize:90 weight:UIFontWeightThin] color:[UIColor whiteColor]];
    temp.textAlignment = NSTextAlignmentCenter;
    temp.frame = CGRectMake(154.5, 150, 260, 110);
    temp.transform = CGAffineTransformMakeScale(0.951, 1.0);
    [self.stageView addSubview:temp];

    UILabel *cond = [self label:@"Mostly Sunny" font:[UIFont systemFontOfSize:21 weight:UIFontWeightSemibold] color:[UIColor whiteColor]];
    cond.textAlignment = NSTextAlignmentCenter;
    cond.frame = CGRectMake(150, 252, 244, 30);
    [self.stageView addSubview:cond];

    UILabel *hl = [self label:@"H:72° L:55°" font:[UIFont systemFontOfSize:19.5 weight:UIFontWeightSemibold] color:[UIColor whiteColor]];
    hl.textAlignment = NSTextAlignmentCenter;
    hl.frame = CGRectMake(150, 278, 244, 28);
    [self.stageView addSubview:hl];

    // Conditions glass panel: x 24..520, top y=354, rounded top corners r=42, gradient blue
    UIView *panel = [[UIView alloc] initWithFrame:CGRectMake(24, 354, 496, 220)];
    panel.clipsToBounds = YES;
    [HVDesignTokens applySquircleRadius:42.0 toLayer:panel.layer];
    CAGradientLayer *pg = [CAGradientLayer layer];
    pg.frame = panel.bounds;
    pg.colors = @[(id)[UIColor colorWithRed:60/255.0 green:129/255.0 blue:198/255.0 alpha:1.0].CGColor,
                  (id)[UIColor colorWithRed:84/255.0 green:150/255.0 blue:215/255.0 alpha:1.0].CGColor];
    pg.startPoint = CGPointZero; pg.endPoint = CGPointMake(0, 1);
    [panel.layer insertSublayer:pg atIndex:0];
    [self.stageView addSubview:panel];

    UILabel *ctitle = [self label:@"Conditions" font:[UIFont systemFontOfSize:26.5 weight:UIFontWeightBold] color:[UIColor whiteColor]];
    ctitle.frame = CGRectMake(24, 19, 260, 34);
    [panel addSubview:ctitle];
    UILabel *csub = [self label:@"Temperature (°F)" font:[UIFont systemFontOfSize:19.5 weight:UIFontWeightRegular] color:[UIColor colorWithWhite:1.0 alpha:0.94]];
    csub.font = [UIFont systemFontOfSize:18.5 weight:UIFontWeightRegular];
    csub.frame = CGRectMake(25, 51, 260, 26);
    [panel addSubview:csub];

    // Mode selector capsule
    UIView *modePill = [[UIView alloc] initWithFrame:CGRectMake(326, 26, 147, 45)];
    modePill.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.055];
    modePill.layer.cornerRadius = 22.5;
    [panel addSubview:modePill];
    UIView *sel = [[UIView alloc] initWithFrame:CGRectMake(2, -1, 46, 46)];
    sel.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.24];
    sel.layer.cornerRadius = 23;
    [modePill addSubview:sel];
    NSArray<NSString *> *msyms = @[@"cloud.sun.fill", @"drop.fill", @"wind"];
    for (NSInteger i = 0; i < 3; i++) {
        UIImageView *iv = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:msyms[i] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:21 weight:UIImageSymbolWeightSemibold]]];
        iv.tintColor = [UIColor whiteColor];
        iv.contentMode = UIViewContentModeScaleAspectFit;
        iv.frame = CGRectMake(9 + i * 48.5, 9, 27, 27);
        [modePill addSubview:iv];
    }

    // Hourly strip (scrollable horizontally): columns centered at 66.5 + i*76.2
    self.hourScroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 82, 496, 100)];
    self.hourScroll.showsHorizontalScrollIndicator = NO;
    [panel addSubview:self.hourScroll];
    NSArray<NSString *> *labels = @[@"Now", @"11AM", @"12PM", @"1PM", @"2PM", @"3PM", @"4PM", @"5PM"];
    CGFloat step = 76.2;
    for (NSInteger i = 0; i < labels.count; i++) {
        CGFloat cx = 66.5 + i * step; // global center
        UILabel *h = [self label:labels[i] font:[UIFont systemFontOfSize:17.5 weight:UIFontWeightBold] color:[UIColor whiteColor]];
        h.textAlignment = NSTextAlignmentCenter;
        h.frame = CGRectMake(cx - 40 - 24, 1, 80, 24);
        [self.hourScroll addSubview:h];
        UIImageView *sun = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"sun.max.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:25 weight:UIImageSymbolWeightBold]]];
        sun.tintColor = [UIColor colorWithRed:255/255.0 green:214/255.0 blue:0 alpha:1.0];
        sun.contentMode = UIViewContentModeScaleAspectFit;
        sun.frame = CGRectMake(cx - 17 - 24, 50, 34, 34);
        [self.hourScroll addSubview:sun];
    }
    self.hourScroll.contentSize = CGSizeMake(66.5 + labels.count * step, 90);
}

- (void)listTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f]; }
- (void)refresh {}
- (void)tickWithTime:(float)time {}

@end

#pragma mark - Reference full-bleed screens (1:1 user-guide screens backed by firmware-derived reference art)

@interface HVRefScreenAppViewController : HVFullAppViewController
@property (nonatomic, copy) NSString *assetName;
@end

@implementation HVRefScreenAppViewController
- (void)buildStage {
    self.stageView.backgroundColor = [UIColor blackColor];
    UIImage *img = [self refImage:[@"sc_" stringByAppendingString:self.assetName ?: @""]];
    if (img) {
        UIImageView *iv = [[UIImageView alloc] initWithImage:img];
        iv.frame = CGRectMake(0, 0, 544, 544);
        iv.contentMode = UIViewContentModeScaleToFill;
        [self.stageView addSubview:iv];
    }
    [self addHotspots];
}
- (void)addButtonFrame:(CGRect)frame action:(SEL)sel {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeCustom];
    b.frame = frame; b.backgroundColor = [UIColor clearColor];
    [b addTarget:self action:sel forControlEvents:UIControlEventTouchUpInside];
    [self.stageView addSubview:b];
}
- (void)closeTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f]; if (self.onClose) self.onClose(); }
- (void)tockTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f]; }
- (void)playTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f]; }
- (void)addHotspots {
    NSString *a = self.appIdentifier;
    if ([@[@"calendar", @"messages", @"groceries", @"reminders", @"safari", @"recipe", @"cooking"] containsObject:a]) {
        [self addButtonFrame:CGRectMake(26, 26, 60, 60) action:@selector(closeTapped)];
    }
    if ([a isEqualToString:@"groceries"] || [a isEqualToString:@"reminders"]) {
        [self addButtonFrame:CGRectMake(426, 450, 78, 78) action:@selector(tockTapped)];
    }
    if ([a isEqualToString:@"findmy"]) {
        [self addButtonFrame:CGRectMake(234, 450, 180, 66) action:@selector(tockTapped)];
    }
    if ([a isEqualToString:@"airplay"]) {
        [self addButtonFrame:CGRectMake(28, 28, 62, 62) action:@selector(closeTapped)];
        [self addButtonFrame:CGRectMake(32, 80, 480, 300) action:@selector(tockTapped)];
    }
    if ([a isEqualToString:@"facetime"]) {
        [self addButtonFrame:CGRectMake(424, 448, 80, 80) action:@selector(closeTapped)];
        [self addButtonFrame:CGRectMake(34, 448, 80, 80) action:@selector(tockTapped)];
    }
    if ([a isEqualToString:@"settings"]) {
        [self addButtonFrame:CGRectMake(456, 22, 76, 76) action:@selector(closeTapped)];
    }
    if ([@[@"podcasts", @"news", @"forest"] containsObject:a]) {
        [self addButtonFrame:CGRectMake(232, 432, 80, 80) action:@selector(playTapped)];
        [self addButtonFrame:CGRectMake(24, 24, 64, 64) action:@selector(closeTapped)];
    }
    if ([a isEqualToString:@"books"]) {
        [self addButtonFrame:CGRectMake(236, 440, 72, 72) action:@selector(playTapped)];
        [self addButtonFrame:CGRectMake(244, 492, 60, 44) action:@selector(closeTapped)];
    }
    if ([@[@"tv", @"classical"] containsObject:a]) {
        [self addButtonFrame:CGRectMake(234, 494, 76, 44) action:@selector(closeTapped)];
    }
    if ([a isEqualToString:@"siriface"] || [a isEqualToString:@"siriai"]) {
        UITapGestureRecognizer *t = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closeTapped)];
        [self.stageView addGestureRecognizer:t];
    }
}
- (void)refresh {}
- (void)tickWithTime:(float)time {}
@end

#pragma mark - Factory

@implementation HVFullAppFactory

+ (nullable HVFullAppViewController *)appForIdentifier:(NSString *)appID {
    if (![appID isKindOfClass:[NSString class]]) return nil;
    if ([appID isEqualToString:@"home"]) return [[HVHomeFullAppViewController alloc] initWithAppIdentifier:appID];
    if ([appID isEqualToString:@"timers"]) return [[HVTimersFullAppViewController alloc] initWithAppIdentifier:appID];
    if ([appID isEqualToString:@"alarms"]) return [[HVFullAlarmsAppViewController alloc] initWithAppIdentifier:appID];
    if ([appID isEqualToString:@"weather"]) return [[HVFullWeatherAppViewController alloc] initWithAppIdentifier:appID];
    if ([appID isEqualToString:@"worldclock"]) return [[HVFullWorldClockAppViewController alloc] initWithAppIdentifier:appID];
    if ([appID isEqualToString:@"intercom"]) return [[HVFullIntercomAppViewController alloc] initWithAppIdentifier:appID];
    if ([appID isEqualToString:@"music"]) return [[HVFullMusicAppViewController alloc] initWithAppIdentifier:appID];
    if ([appID isEqualToString:@"soundscapes"]) return [[HVFullSoundscapesAppViewController alloc] initWithAppIdentifier:appID];
    NSDictionary<NSString *, NSString *> *refScreens = @{
        @"calendar": @"calendar", @"messages": @"messages", @"findmy": @"findmy",
        @"groceries": @"groceries", @"reminders": @"groceries", @"safari": @"safari",
        @"recipe": @"recipe", @"cooking": @"recipe", @"podcasts": @"podcasts",
        @"books": @"books", @"airplay": @"airplay", @"siriai": @"siriai",
        @"facetime": @"facetime", @"forest": @"forest", @"news": @"news",
        @"tv": @"tv", @"classical": @"classical", @"settings": @"settings",
        @"siriface": @"siriface", @"liveactivityface": @"liveactivityface"
    };
    NSString *asset = refScreens[appID];
    if (asset) {
        HVRefScreenAppViewController *vc = [[HVRefScreenAppViewController alloc] initWithAppIdentifier:appID];
        vc.assetName = asset;
        return vc;
    }
    return nil;
}

+ (BOOL)supportsAppIdentifier:(NSString *)appID {
    NSSet *ids = [NSSet setWithArray:@[@"home", @"timers", @"alarms", @"weather", @"worldclock", @"intercom", @"music", @"soundscapes",
        @"calendar", @"messages", @"findmy", @"groceries", @"reminders", @"safari", @"recipe", @"cooking", @"podcasts",
        @"books", @"airplay", @"siriai", @"facetime", @"forest", @"news", @"tv", @"classical", @"settings",
        @"siriface", @"liveactivityface"]];
    return [ids containsObject:appID];
}

@end
