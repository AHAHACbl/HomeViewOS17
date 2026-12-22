#import "HVShellOverlays.h"
#import "HVControlGlyphs.h"
#import "HVFirmwareSound.h"
#import <QuartzCore/QuartzCore.h>

#pragma mark - Shared helpers

static UIImage *HVRefImage(NSString *name) {
    NSString *p = [[NSBundle mainBundle] pathForResource:[@"RefAssets/" stringByAppendingString:name] ofType:@"png"];
    if (!p) p = [[NSBundle mainBundle] pathForResource:name ofType:@"png" inDirectory:@"RefAssets"];
    return p ? [UIImage imageWithContentsOfFile:p] : nil;
}

static UIFont *HVRoundedFont(CGFloat size, UIFontWeight weight) {
    UIFontDescriptor *base = [UIFont systemFontOfSize:size weight:weight].fontDescriptor;
    UIFontDescriptor *d = [base fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    return d ? [UIFont fontWithDescriptor:d size:size] : [UIFont systemFontOfSize:size weight:weight];
}

static void HVApplySquircle(UIView *v, CGFloat r) {
    [HVDesignTokens applySquircleRadius:r toLayer:v.layer];
    v.layer.cornerCurve = kCACornerCurveContinuous;
}

#pragma mark - HVRushmoreViewController (ug_06 Face Switcher + ug_07 Add a New Face)

@interface HVRushmoreViewController ()
@property (nonatomic, strong) UIView *switcherView;
@property (nonatomic, strong) UIView *galleryView;
@property (nonatomic, strong) UIView *styleEditView;
@end

@implementation HVRushmoreViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.view.clipsToBounds = YES;
    [self buildSwitcher];
    [self buildGallery];
    [self buildStyleEditor];
    _styleEditView.hidden = YES;
    _galleryView.hidden = YES;
    self.view.userInteractionEnabled = YES;
}

- (void)buildSwitcher {
    _switcherView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    _switcherView.backgroundColor = [UIColor blackColor];
    [self.view addSubview:_switcherView];

    UILabel *title = [UILabel new];
    title.text = @"ANALOG";
    title.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    title.textColor = [UIColor whiteColor];
    title.textAlignment = NSTextAlignmentCenter;
    title.frame = CGRectMake(150, 46, 244, 28);
    [_switcherView addSubview:title];

    // Carousel cards (exact reference frames): left 0..74, active 97..449, right 471..544, y 96..448
    UIImageView *left = [[UIImageView alloc] initWithImage:HVRefImage(@"rushmore_left")];
    left.frame = CGRectMake(0, 96, 74, 352);
    left.contentMode = UIViewContentModeScaleToFill;
    [_switcherView addSubview:left];

    UIImageView *active = [[UIImageView alloc] initWithImage:HVRefImage(@"rushmore_analog")];
    active.frame = CGRectMake(97, 96, 352, 352);
    active.contentMode = UIViewContentModeScaleToFill;
    active.clipsToBounds = YES;
    HVApplySquircle(active, 76.0);
    [_switcherView addSubview:active];

    UIImageView *right = [[UIImageView alloc] initWithImage:HVRefImage(@"rushmore_right")];
    right.frame = CGRectMake(471, 96, 73, 352);
    right.contentMode = UIViewContentModeScaleToFill;
    [_switcherView addSubview:right];

    // Customize glass pill: (180,462,185,55)
    UIView *customize = [[UIView alloc] initWithFrame:CGRectMake(180, 462, 185, 55)];
    HVApplySquircle(customize, 27.5);
    CAGradientLayer *cg = [CAGradientLayer layer];
    cg.frame = customize.bounds;
    cg.colors = @[(id)[UIColor colorWithRed:0.27 green:0.31 blue:0.29 alpha:0.92].CGColor,
                  (id)[UIColor colorWithRed:0.07 green:0.08 blue:0.08 alpha:0.92].CGColor,
                  (id)[UIColor colorWithRed:0.03 green:0.03 blue:0.03 alpha:0.92].CGColor];
    cg.locations = @[@0.0, @0.55, @1.0];
    cg.startPoint = CGPointMake(0.1, 0.0); cg.endPoint = CGPointMake(0.6, 1.0);
    customize.layer.masksToBounds = YES;
    [customize.layer insertSublayer:cg atIndex:0];
    customize.layer.borderWidth = 1.0;
    customize.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.16].CGColor;
    UILabel *cl = [UILabel new];
    cl.text = @"Customize";
    cl.font = [UIFont systemFontOfSize:17.5 weight:UIFontWeightSemibold];
    cl.textColor = [UIColor whiteColor];
    cl.textAlignment = NSTextAlignmentCenter;
    cl.frame = CGRectMake(0, 14, 185, 28);
    [customize addSubview:cl];
    [_switcherView addSubview:customize];
    customize.userInteractionEnabled = YES;
    [customize addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(customizeTapped)]];

    // Add-face round button: (462,462,54,54)
    UIView *plus = [[UIView alloc] initWithFrame:CGRectMake(462, 462, 54, 54)];
    plus.backgroundColor = [UIColor colorWithRed:0.105 green:0.105 blue:0.115 alpha:0.96];
    plus.layer.cornerRadius = 27;
    plus.layer.borderWidth = 1.0;
    plus.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.14].CGColor;
    [_switcherView addSubview:plus];
    UIView *pb1 = [[UIView alloc] initWithFrame:CGRectMake(15.5, 25.3, 23, 3.4)];
    pb1.backgroundColor = [UIColor whiteColor]; pb1.layer.cornerRadius = 1.7; [plus addSubview:pb1];
    UIView *pb2 = [[UIView alloc] initWithFrame:CGRectMake(25.3, 15.5, 3.4, 23)];
    pb2.backgroundColor = [UIColor whiteColor]; pb2.layer.cornerRadius = 1.7; [plus addSubview:pb2];
    plus.userInteractionEnabled = YES;
    [plus addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(openAddGallery)]];
}

- (void)customizeTapped { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f]; [self openStyleEditorScreen]; }

- (void)buildGallery {
    _galleryView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    _galleryView.backgroundColor = [UIColor blackColor];
    [self.view addSubview:_galleryView];

    // Close button: 48 pt circle at (32,32)
    UIView *xCircle = [[UIView alloc] initWithFrame:CGRectMake(32, 32, 48, 48)];
    xCircle.backgroundColor = [UIColor colorWithRed:32/255.0 green:32/255.0 blue:32/255.0 alpha:1.0];
    xCircle.layer.cornerRadius = 24;
    xCircle.userInteractionEnabled = YES;
    [xCircle addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closeGallery)]];
    [_galleryView addSubview:xCircle];
    UIView *xl1 = [[UIView alloc] initWithFrame:CGRectMake(15, 22.5, 18, 3)];
    xl1.backgroundColor = [UIColor whiteColor]; xl1.layer.cornerRadius = 1.5; xl1.userInteractionEnabled = NO;
    xl1.transform = CGAffineTransformMakeRotation(M_PI / 4); [xCircle addSubview:xl1];
    UIView *xl2 = [[UIView alloc] initWithFrame:CGRectMake(15, 22.5, 18, 3)];
    xl2.backgroundColor = [UIColor whiteColor]; xl2.layer.cornerRadius = 1.5; xl2.userInteractionEnabled = NO;
    xl2.transform = CGAffineTransformMakeRotation(-M_PI / 4); [xCircle addSubview:xl2];

    UILabel *title = [UILabel new];
    title.text = @"Add a New Face";
    title.font = [UIFont systemFontOfSize:21.5 weight:UIFontWeightSemibold];
    title.textColor = [UIColor whiteColor];
    title.textAlignment = NSTextAlignmentCenter;
    title.frame = CGRectMake(120, 42, 304, 30);
    [_galleryView addSubview:title];

    UILabel *featured = [UILabel new];
    featured.text = @"Featured";
    featured.font = [UIFont systemFontOfSize:21.5 weight:UIFontWeightBold];
    featured.textColor = [UIColor whiteColor];
    featured.frame = CGRectMake(48, 108, 200, 32);
    [_galleryView addSubview:featured];

    NSArray<NSArray<NSString *> *> *labels = @[
        @[@"Home Camera", @"Home Modular", @"Weather"],
        @[@"Calendar", @"Photos", @"Memories"]
    ];
    NSArray<NSNumber *> *colX = @[@24, @194, @364];
    NSArray<NSNumber *> *rowY = @[@146, @345];
    NSInteger gi = 0;
    for (NSInteger r = 0; r < 2; r++) {
        for (NSInteger c = 0; c < 3; c++) {
            CGFloat ox = colX[c].doubleValue;
            CGFloat oy = rowY[r].doubleValue;
            // Outer ring frame
            UIView *ring = [[UIView alloc] initWithFrame:CGRectMake(ox, oy, 156, 156)];
            ring.backgroundColor = [UIColor clearColor];
            HVApplySquircle(ring, 34.0);
            ring.layer.borderWidth = 3.0;
            ring.layer.borderColor = [UIColor colorWithWhite:0.36 alpha:1.0].CGColor;
            [_galleryView addSubview:ring];
            // Preview image (139x139 at inset ~9)
            UIImageView *pv = [[UIImageView alloc] initWithImage:HVRefImage([NSString stringWithFormat:@"gallery_%ld", (long)gi])];
            pv.frame = CGRectMake(ox + 9, oy + 9, 139, 139);
            pv.contentMode = UIViewContentModeScaleToFill;
            pv.clipsToBounds = YES;
            HVApplySquircle(pv, 28.0);
            pv.userInteractionEnabled = YES;
            pv.tag = 700 + gi;
            [pv addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(galleryPreviewTapped:)]];
            [_galleryView addSubview:pv];
            // Label
            UILabel *lab = [UILabel new];
            lab.text = labels[r][c];
            lab.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
            lab.textColor = [UIColor whiteColor];
            lab.textAlignment = NSTextAlignmentCenter;
            lab.frame = CGRectMake(ox - 2, oy + 161, 160, 24);
            [_galleryView addSubview:lab];
            gi++;
        }
    }
}

- (void)closeGallery {
    _galleryView.hidden = YES;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f];
}

- (void)galleryPreviewTapped:(UITapGestureRecognizer *)gr {
    NSInteger idx = gr.view.tag - 700;
    static const NSInteger kinds[6] = {HVFaceKindHomeCameras, HVFaceKindHomeModular, HVFaceKindWeather, HVFaceKindCalendar, HVFaceKindPhotos, HVFaceKindPhotos};
    if (idx < 0 || idx > 5) return;
    if (self.onSelectFaceIndex) self.onSelectFaceIndex(kinds[idx]);
    if (self.onDismiss) self.onDismiss();
}

- (void)buildStyleEditor {
    _styleEditView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    _styleEditView.backgroundColor = [UIColor blackColor];
    UIImageView *img = [[UIImageView alloc] initWithImage:HVRefImage(@"sc_faceedit")];
    img.frame = CGRectMake(0, 0, 544, 544);
    img.contentMode = UIViewContentModeScaleToFill;
    [_styleEditView addSubview:img];
    NSArray<NSArray<NSNumber *> *> *hot = @[
        @[@30, @450, @72, @72, @0],    // X
        @[@458, @450, @72, @72, @0],   // blue check
        @[@300, @30, @230, @40, @1],   // tabs
        @[@420, @190, @80, @180, @1],  // layout thumbnails
        @[@32, @30, @80, @40, @1]
    ];
    for (NSArray<NSNumber *> *h in hot) {
        UIControl *c = [[UIControl alloc] initWithFrame:CGRectMake(h[0].doubleValue, h[1].doubleValue, h[2].doubleValue, h[3].doubleValue)];
        c.backgroundColor = [UIColor clearColor];
        if (h[4].integerValue == 0) [c addTarget:self action:@selector(closeStyleEditorScreen) forControlEvents:UIControlEventTouchUpInside];
        else [c addTarget:self action:@selector(styleEditTock) forControlEvents:UIControlEventTouchUpInside];
        [_styleEditView addSubview:c];
    }
    [self.view addSubview:_styleEditView];
}
- (void)styleEditTock { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.45f]; }
- (void)closeStyleEditorScreen {
    _styleEditView.hidden = YES;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f];
}
- (void)openStyleEditorScreen {
    _galleryView.hidden = YES;
    _styleEditView.hidden = NO;
    _styleEditView.alpha = 0.0;
    [UIView animateWithDuration:0.22 animations:^{ _styleEditView.alpha = 1.0; }];
}
- (void)openAddGallery {
    _galleryView.hidden = NO;
    _galleryView.alpha = 0.0;
    [UIView animateWithDuration:0.25 animations:^{ _galleryView.alpha = 1.0; }];
}

- (void)reloadCarouselAnimated:(BOOL)animated {
    _galleryView.hidden = YES;
    _styleEditView.hidden = YES;
    _switcherView.hidden = NO;
    [self.view setNeedsLayout];
}

@end

#pragma mark - HVAppDrawerViewController (ug_42 App Drawer + ug_43 Style Editor)

@interface HVGradientLabel : UIView
- (instancetype)initWithFrame:(CGRect)frame text:(NSString *)text font:(UIFont *)font colors:(NSArray<UIColor *> *)colors;
@end
@implementation HVGradientLabel {
    UILabel *_maskLabel;
    CAGradientLayer *_grad;
}
- (instancetype)initWithFrame:(CGRect)frame text:(NSString *)text font:(UIFont *)font colors:(NSArray<UIColor *> *)colors {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.userInteractionEnabled = NO;
        _grad = [CAGradientLayer layer];
        _grad.frame = self.bounds;
        NSMutableArray *cg = [NSMutableArray array];
        for (UIColor *c in colors) [cg addObject:(id)c.CGColor];
        _grad.colors = cg;
        _grad.startPoint = CGPointMake(0, 0.5); _grad.endPoint = CGPointMake(1, 0.5);
        [self.layer addSublayer:_grad];
        _maskLabel = [[UILabel alloc] initWithFrame:self.bounds];
        _maskLabel.text = text;
        _maskLabel.font = font;
        _maskLabel.textColor = [UIColor whiteColor];
        _maskLabel.backgroundColor = [UIColor clearColor];
        _maskLabel.textAlignment = NSTextAlignmentLeft;
        self.layer.mask = _maskLabel.layer;
    }
    return self;
}
@end

// Draws the azimuth arc / horizon line / edge moon on top of the Sunrise widget gradient
@interface HVSunriseArcView : UIView
@end
@implementation HVSunriseArcView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    UIBezierPath *arc = [UIBezierPath bezierPath];
    [arc moveToPoint:CGPointMake(28, 128)];
    [arc addCurveToPoint:CGPointMake(182, 128) controlPoint1:CGPointMake(62, 86) controlPoint2:CGPointMake(148, 86)];
    arc.lineWidth = 3.0; arc.lineCapStyle = kCGLineCapRound;
    [[UIColor colorWithWhite:1.0 alpha:0.36] setStroke];
    [arc stroke];
    UIBezierPath *line = [UIBezierPath bezierPath];
    [line moveToPoint:CGPointMake(2, 128)]; [line addLineToPoint:CGPointMake(190, 128)];
    line.lineWidth = 1.6;
    [[UIColor colorWithWhite:1.0 alpha:0.55] setStroke];
    [line stroke];
    UIBezierPath *moon = [UIBezierPath bezierPathWithArcCenter:CGPointMake(1, 159) radius:8.5 startAngle:-M_PI*0.45 endAngle:M_PI*0.45 clockwise:NO];
    moon.lineWidth = 2.0;
    [[UIColor colorWithWhite:1.0 alpha:0.5] setStroke];
    [moon stroke];
}
@end

@interface HVSunriseWidgetView : UIView
@end
@implementation HVSunriseWidgetView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.clipsToBounds = YES;
        HVApplySquircle(self, 38.0);
        CAGradientLayer *g = [CAGradientLayer layer];
        g.frame = self.bounds;
        g.colors = @[(id)[UIColor colorWithRed:34/255.0 green:36/255.0 blue:58/255.0 alpha:0.94].CGColor,
                     (id)[UIColor colorWithRed:52/255.0 green:62/255.0 blue:91/255.0 alpha:0.94].CGColor];
        g.startPoint = CGPointMake(0.2, 0); g.endPoint = CGPointMake(0.6, 1);
        [self.layer addSublayer:g];
        self.layer.borderWidth = 1.0;
        self.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.13].CGColor;
        [self buildContent];
    }
    return self;
}
- (void)buildContent {
    HVSunriseArcView *arc = [[HVSunriseArcView alloc] initWithFrame:self.bounds];
    [self addSubview:arc];
    // sunrise glyph + SUNRISE
    UIImageView *sun = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@""]];
    sun = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"sunrise.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:17.5 weight:UIImageSymbolWeightSemibold]]];
    sun.tintColor = [UIColor whiteColor];
    sun.contentMode = UIViewContentModeScaleAspectFit;
    sun.frame = CGRectMake(20, 20, 32, 24);
    [self addSubview:sun];
    UILabel *cap = [UILabel new];
    cap.text = @"SUNRISE";
    cap.font = [UIFont systemFontOfSize:20 weight:UIFontWeightBold];
    cap.textColor = [UIColor whiteColor];
    cap.frame = CGRectMake(53, 18, 140, 28);
    [self addSubview:cap];

    // 7:09 AM
    NSMutableAttributedString *t = [[NSMutableAttributedString alloc] initWithString:@"7:09" attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:37 weight:UIFontWeightRegular], NSForegroundColorAttributeName: [UIColor whiteColor]}];
    [t appendAttributedString:[[NSAttributedString alloc] initWithString:@"AM" attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:27 weight:UIFontWeightBold], NSForegroundColorAttributeName: [UIColor whiteColor], NSKernAttributeName: @2.0}]];
    UILabel *big = [UILabel new];
    big.attributedText = t;
    big.frame = CGRectMake(22, 45, 190, 50);
    [self addSubview:big];

    // sunset caption
    UILabel *sunset = [UILabel new];
    sunset.text = @"Sunset: 6:40PM";
    sunset.font = [UIFont systemFontOfSize:17.5 weight:UIFontWeightSemibold];
    sunset.textColor = [UIColor whiteColor];
    sunset.frame = CGRectMake(22, 164, 180, 26);
    [self addSubview:sunset];
}
@end

// Simple overlay container with transparent background (backdrop is baked into drawer_edit_bg)
@interface HVStyleOverlayView : UIView
@property (nonatomic, copy) void (^onTileTap)(NSInteger idx);
@property (nonatomic, copy) void (^onSchemeTap)(NSInteger idx);
@end
@implementation HVStyleOverlayView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        [self build];
    }
    return self;
}
- (void)build {
    NSArray<NSNumber *> *tileX = @[@57, @175, @292, @411];
    for (NSInteger i = 0; i < 4; i++) {
        UIImageView *iv = [[UIImageView alloc] initWithImage:HVRefImage([NSString stringWithFormat:@"style_tile%ld", (long)i])];
        iv.frame = CGRectMake(tileX[i].doubleValue, 187, 78, 79);
        iv.contentMode = UIViewContentModeScaleToFill;
        iv.clipsToBounds = YES;
        HVApplySquircle(iv, 22.0);
        iv.userInteractionEnabled = YES;
        iv.tag = 800 + i;
        [iv addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tileTapped:)]];
        [self addSubview:iv];
    }
    // Labels
    NSArray<NSString *> *titles = @[@"Default", @"Dark", @"Clear", @"Tinted"];
    NSArray<NSNumber *> *centers = @[@95, @212.5, @331, @449];
    // Tinted selected pill
    UIView *pill = [[UIView alloc] initWithFrame:CGRectMake(402, 271, 98, 35)];
    pill.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.16];
    pill.layer.cornerRadius = 17.5;
    pill.userInteractionEnabled = NO;
    [self addSubview:pill];
    for (NSInteger i = 0; i < 4; i++) {
        UILabel *l = [UILabel new];
        l.text = titles[i];
        l.font = [UIFont systemFontOfSize:16.5 weight:UIFontWeightRegular];
        l.textColor = [UIColor colorWithWhite:1.0 alpha:0.96];
        l.textAlignment = NSTextAlignmentCenter;
        l.frame = CGRectMake(centers[i].doubleValue - 50, 279, 100, 24);
        [self addSubview:l];
    }

    // Hue slider (49,329,446,36)
    UIView *hue = [[UIView alloc] initWithFrame:CGRectMake(49, 329, 446, 36)];
    hue.clipsToBounds = YES;
    hue.layer.cornerRadius = 18;
    CAGradientLayer *hg = [CAGradientLayer layer];
    hg.frame = hue.bounds;
    // Sampled gradient stops from reference hue slider (x 50..494 → 446 px)
    NSArray<NSNumber *> *xs = @[@1, @19, @39, @59, @79, @99, @119, @139, @159, @179, @199, @219, @239, @259, @279, @299, @319, @339, @359, @379, @399, @419, @439, @445];
    NSArray<NSArray<NSNumber *> *> *rgb = @[
        @[@255,@17,@14], @[@254,@25,@18], @[@253,@55,@25], @[@250,@139,@50], @[@246,@218,@74],
        @[@242,@242,@80], @[@208,@240,@83], @[@154,@236,@87], @[@115,@233,@90], @[@108,@233,@101],
        @[@108,@234,@146], @[@107,@234,@205], @[@107,@235,@239], @[@95,@221,@240], @[@58,@185,@237],
        @[@9,@135,@234], @[@9,@135,@234], @[@46,@127,@238], @[@119,@116,@240], @[@180,@105,@240],
        @[@196,@101,@235], @[@207,@86,@188], @[@222,@67,@123], @[@233,@52,@80]
    ];
    NSMutableArray *colors = [NSMutableArray array];
    NSMutableArray *locs = [NSMutableArray array];
    for (NSInteger i = 0; i < xs.count; i++) {
        CGFloat x = xs[i].doubleValue;
        [colors addObject:(id)[UIColor colorWithRed:rgb[i][0].doubleValue/255.0 green:rgb[i][1].doubleValue/255.0 blue:rgb[i][2].doubleValue/255.0 alpha:1.0].CGColor];
        [locs addObject:@(x / 446.0)];
    }
    hg.colors = colors; hg.locations = locs;
    hg.startPoint = CGPointMake(0, 0.5); hg.endPoint = CGPointMake(1, 0.5);
    [hue.layer addSublayer:hg];
    [self addSubview:hue];

    // Luminance slider (49,382,446,36)
    UIView *lum = [[UIView alloc] initWithFrame:CGRectMake(49, 382, 446, 36)];
    lum.clipsToBounds = YES;
    lum.layer.cornerRadius = 18;
    CAGradientLayer *lg = [CAGradientLayer layer];
    lg.frame = lum.bounds;
    lg.colors = @[
        (id)[UIColor colorWithRed:248/255.0 green:251/255.0 blue:255/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:223/255.0 green:240/255.0 blue:254/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:192/255.0 green:226/255.0 blue:252/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:161/255.0 green:212/255.0 blue:252/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:130/255.0 green:197/255.0 blue:250/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:99/255.0 green:183/255.0 blue:250/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:67/255.0 green:168/255.0 blue:248/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:36/255.0 green:154/255.0 blue:247/255.0 alpha:1].CGColor,
        (id)[UIColor colorWithRed:5/255.0 green:132/255.0 blue:234/255.0 alpha:1].CGColor
    ];
    lg.locations = @[@0.0, @0.15, @0.30, @0.45, @0.60, @0.75, @0.88, @0.96, @1.0];
    lg.startPoint = CGPointMake(0, 0.5); lg.endPoint = CGPointMake(1, 0.5);
    [lum.layer addSublayer:lg];
    [self addSubview:lum];

    // Knobs (white rings)
    UIView *hk = [[UIView alloc] initWithFrame:CGRectMake(337 - 19, 347 - 19, 38, 38)];
    hk.layer.cornerRadius = 19; hk.layer.borderWidth = 5.0; hk.layer.borderColor = [UIColor whiteColor].CGColor;
    hk.backgroundColor = [UIColor clearColor]; hk.userInteractionEnabled = NO;
    [self addSubview:hk];
    UIView *lk = [[UIView alloc] initWithFrame:CGRectMake(477 - 19, 400 - 19, 38, 38)];
    lk.layer.cornerRadius = 19; lk.layer.borderWidth = 5.0; lk.layer.borderColor = [UIColor whiteColor].CGColor;
    lk.backgroundColor = [UIColor clearColor]; lk.userInteractionEnabled = NO;
    [self addSubview:lk];

    // Scheme selector: Light pill (122,449,100,44), labels centered 172/272/372
    UIView *lightPill = [[UIView alloc] initWithFrame:CGRectMake(122, 449, 100, 44)];
    lightPill.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.17];
    lightPill.layer.cornerRadius = 22;
    [self addSubview:lightPill];
    NSArray<NSString *> *schemes = @[@"Light", @"Dark", @"Auto"];
    for (NSInteger i = 0; i < 3; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.tag = 820 + i;
        b.frame = CGRectMake(122 + i * 100, 449, 100, 44);
        [b setTitle:schemes[i] forState:UIControlStateNormal];
        [b setTitleColor:[UIColor colorWithWhite:1.0 alpha:0.95] forState:UIControlStateNormal];
        b.titleLabel.font = [UIFont systemFontOfSize:15.5 weight:UIFontWeightSemibold];
        [b addTarget:self action:@selector(schemeTapped:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:b];
    }
}
- (void)tileTapped:(UITapGestureRecognizer *)gr {
    NSInteger idx = gr.view.tag - 800;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.45f];
    if (self.onTileTap) self.onTileTap(idx);
}
- (void)schemeTapped:(UIButton *)b {
    NSInteger idx = b.tag - 820;
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.45f];
    if (self.onSchemeTap) self.onSchemeTap(idx);
}
@end

@interface HVAppDrawerViewController ()
@property (nonatomic, strong) UIImageView *bgImageView;
@property (nonatomic, strong) UIView *normalView;
@property (nonatomic, strong, nullable) HVStyleOverlayView *styleOverlay;
@property (nonatomic, assign) BOOL editMode;
@property (nonatomic, assign) NSInteger colorSchemePref;
@end

@implementation HVAppDrawerViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.view.clipsToBounds = YES;
    _colorSchemePref = 0;

    _bgImageView = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    _bgImageView.image = HVRefImage(@"drawer_bg");
    _bgImageView.contentMode = UIViewContentModeScaleToFill;
    [self.view addSubview:_bgImageView];

    [self buildNormalContent];
}

- (void)buildNormalContent {
    _normalView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    _normalView.backgroundColor = [UIColor clearColor];
    [self.view addSubview:_normalView];

    // Greeting
    UILabel *g1 = [UILabel new];
    g1.text = @"GOOD MORNING,";
    g1.font = [UIFont systemFontOfSize:17.5 weight:UIFontWeightBold];
    g1.textColor = [UIColor colorWithWhite:1.0 alpha:0.64];
    g1.frame = CGRectMake(58, 57, 260, 24);
    g1.layer.shadowColor = [UIColor blackColor].CGColor;
    g1.layer.shadowOpacity = 0.18; g1.layer.shadowRadius = 2; g1.layer.shadowOffset = CGSizeMake(0, 1);
    [_normalView addSubview:g1];
    UILabel *g2 = [UILabel new];
    g2.text = @"DANNY";
    g2.font = [UIFont systemFontOfSize:17.5 weight:UIFontWeightBold];
    g2.textColor = [UIColor colorWithWhite:1.0 alpha:0.84];
    g2.frame = CGRectMake(58, 81, 260, 24);
    g2.layer.shadowColor = [UIColor blackColor].CGColor;
    g2.layer.shadowOpacity = 0.18; g2.layer.shadowRadius = 2; g2.layer.shadowOffset = CGSizeMake(0, 1);
    [_normalView addSubview:g2];

    // Avatar (54 pt circle at 436,52)
    UIImageView *avatar = [[UIImageView alloc] initWithImage:HVRefImage(@"avatar_danny")];
    avatar.frame = CGRectMake(436, 52, 54, 54);
    avatar.contentMode = UIViewContentModeScaleAspectFill;
    avatar.layer.cornerRadius = 27;
    avatar.clipsToBounds = YES;
    [_normalView addSubview:avatar];

    // App icons (cropped from reference for exact artwork)
    NSArray<NSArray *> *icons = @[
        @[@"drawer_icon_messages", @55, @129, @80, @79, @"Messages", @95],
        @[@"drawer_icon_calendar", @172, @129, @80, @79, @"Calendar", @212],
        @[@"drawer_icon_reminders", @55, @257, @80, @79, @"Reminders", @95],
        @[@"drawer_icon_facetime", @173, @257, @80, @80, @"FaceTime", @213],
        @[@"drawer_icon_classical", @291, @385, @80, @79, @"Classical", @331],
        @[@"drawer_icon_audiobooks", @409, @385, @80, @79, @"Audiobooks", @449]
    ];
    for (NSArray *ic in icons) {
        UIImageView *iv = [[UIImageView alloc] initWithImage:HVRefImage(ic[0])];
        iv.frame = CGRectMake([ic[1] doubleValue], [ic[2] doubleValue], [ic[3] doubleValue], [ic[4] doubleValue]);
        iv.contentMode = UIViewContentModeScaleToFill;
        iv.clipsToBounds = YES;
        HVApplySquircle(iv, 27.0);
        iv.userInteractionEnabled = YES;
        iv.tag = 850 + [[_normalView subviews] count];
        [iv addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(iconTapped:)]];
        [_normalView addSubview:iv];
    }
    // Labels under icons
    NSArray<NSArray *> *labDefs = @[
        @[@"Messages", @95, @213], @[@"Calendar", @212, @213],
        @[@"Reminders", @95, @341], @[@"FaceTime", @213, @341],
        @[@"Classical", @331, @469], @[@"Audiobooks", @449, @469]
    ];
    for (NSArray *ld in labDefs) {
        UILabel *l = [UILabel new];
        l.text = ld[0];
        l.font = [UIFont systemFontOfSize:16.5 weight:UIFontWeightRegular];
        l.textColor = [UIColor colorWithWhite:1.0 alpha:0.97];
        l.textAlignment = NSTextAlignmentCenter;
        l.frame = CGRectMake([ld[1] doubleValue] - 60, [ld[2] doubleValue], 120, 22);
        l.layer.shadowColor = [UIColor blackColor].CGColor;
        l.layer.shadowOpacity = 0.35; l.layer.shadowRadius = 2.5; l.layer.shadowOffset = CGSizeMake(0, 1);
        [_normalView addSubview:l];
    }

    // Sunrise widget (284,128,209,207)
    HVSunriseWidgetView *sunrise = [[HVSunriseWidgetView alloc] initWithFrame:CGRectMake(284, 128, 209, 207)];
    [_normalView addSubview:sunrise];
    // page dots
    UIView *dot1 = [[UIView alloc] initWithFrame:CGRectMake(377.5, 348, 8, 8)];
    dot1.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.95]; dot1.layer.cornerRadius = 4;
    [_normalView addSubview:dot1];
    UIView *dot2 = [[UIView alloc] initWithFrame:CGRectMake(395.5, 348, 8, 8)];
    dot2.backgroundColor = [UIColor colorWithRed:30/255.0 green:48/255.0 blue:66/255.0 alpha:0.85]; dot2.layer.cornerRadius = 4;
    [_normalView addSubview:dot2];

    // Thursday prompt widget (48,386,210,210+, blue-glass panel)
    UIView *thu = [[UIView alloc] initWithFrame:CGRectMake(48, 386, 210, 220)];
    thu.backgroundColor = [UIColor colorWithRed:71/255.0 green:76/255.0 blue:104/255.0 alpha:0.93];
    HVApplySquircle(thu, 38.0);
    thu.layer.borderWidth = 1.0;
    thu.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.16].CGColor;
    thu.clipsToBounds = YES;
    [_normalView addSubview:thu];
    UILabel *th = [UILabel new];
    th.text = @"Thursday";
    th.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    th.textColor = [UIColor colorWithWhite:1.0 alpha:0.97];
    th.frame = CGRectMake(22, 16, 170, 26);
    [thu addSubview:th];
    NSArray<NSString *> *prompt = @[@"What’s", @"something", @"joyful you can", @"do this week?"];
    UIColor *pink = [UIColor colorWithRed:246/255.0 green:180/255.0 blue:246/255.0 alpha:1.0];
    UIColor *peri = [UIColor colorWithRed:184/255.0 green:186/255.0 blue:255/255.0 alpha:1.0];
    for (NSInteger i = 0; i < 4; i++) {
        HVGradientLabel *pl = [[HVGradientLabel alloc] initWithFrame:CGRectMake(23, 46 + i * 24, 200, 28) text:prompt[i] font:[UIFont systemFontOfSize:21.3 weight:UIFontWeightBold] colors:@[pink, peri]];
        [thu addSubview:pl];
    }

    // Bottom edge decorative cropped icons (next row peeking from bottom)
    UIView *botDark = [[UIView alloc] initWithFrame:CGRectMake(291, 513, 80, 80)];
    botDark.backgroundColor = [UIColor colorWithRed:35/255.0 green:35/255.0 blue:34/255.0 alpha:1.0];
    HVApplySquircle(botDark, 27.0);
    [_normalView addSubview:botDark];
    UIView *botWhite = [[UIView alloc] initWithFrame:CGRectMake(409, 513, 80, 80)];
    botWhite.backgroundColor = [UIColor colorWithRed:0.992 green:0.992 blue:0.995 alpha:1.0];
    HVApplySquircle(botWhite, 27.0);
    [_normalView addSubview:botWhite];
}

- (void)iconTapped:(UITapGestureRecognizer *)gr {
    [[HVFirmwareSound shared] playUISound:@"focus_change_small" volume:0.5f];
    NSArray<NSString *> *apps = @[@"messages", @"calendar", @"reminders", @"facetime", @"music", @"music"];
    NSInteger idx = gr.view.tag - 850;
    if (idx >= 0 && idx < (NSInteger)apps.count && self.onLaunchApp) {
        self.onLaunchApp(apps[idx]);
    }
}

- (void)refreshGreetingAndIcons { /* static reference face */ }
- (void)addPinnedWidget:(HVWidgetKind)kind { (void)kind; }
- (void)tickWidgets {}
- (void)dismissSelf { if (self.onDismiss) self.onDismiss(); }
- (void)openWidgetGallery { if (self.onOpenWidgetGallery) self.onOpenWidgetGallery(); }

#pragma mark - Style editor (ug_43)

- (void)applyColorSchemePreference {
    UIWindow *win = self.view.window;
    if (self.colorSchemePref == 0) win.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    else if (self.colorSchemePref == 1) win.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    else win.overrideUserInterfaceStyle = UIUserInterfaceStyleUnspecified;
    [[HVDataEngine shared] notifySystemStateChanged];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.05 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [[NSNotificationCenter defaultCenter] postNotificationName:@"HVColorSchemePreferenceChanged" object:nil];
    });
}

- (void)toggleStyleEditor {
    if (self.editMode) { [self closeStyleEditor]; return; }
    [self openStyleEditor];
}

- (void)openStyleEditor {
    [self closeStyleEditor];
    self.editMode = YES;
    self.bgImageView.image = HVRefImage(@"drawer_edit_bg");
    self.normalView.hidden = YES;

    HVStyleOverlayView *ov = [[HVStyleOverlayView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    __weak typeof(self) weakSelf = self;
    ov.onTileTap = ^(NSInteger idx) { (void)idx; (void)weakSelf; };
    ov.onSchemeTap = ^(NSInteger idx) {
        weakSelf.colorSchemePref = idx;
        [weakSelf applyColorSchemePreference];
    };
    [self.view addSubview:ov];
    self.styleOverlay = ov;
    self.view.hidden = NO;
}

- (void)closeStyleEditor {
    if (self.styleOverlay) {
        [self.styleOverlay removeFromSuperview];
        self.styleOverlay = nil;
    }
    self.editMode = NO;
    self.bgImageView.image = HVRefImage(@"drawer_bg");
    self.normalView.hidden = NO;
}

@end

#pragma mark - HVCupBoardViewController (ug_47 Control Center)

@interface HVCCGlyphView : UIView
@property (nonatomic, assign) NSInteger kind;
@property (nonatomic, strong) UIColor *tint;
- (instancetype)initWithFrame:(CGRect)frame kind:(NSInteger)kind;
@end
@implementation HVCCGlyphView
- (instancetype)initWithFrame:(CGRect)frame kind:(NSInteger)kind {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; _kind = kind; _tint = [UIColor whiteColor]; }
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    CGFloat W = rect.size.width, H = rect.size.height;
    if (self.kind == 0) {
        // Canonical pendant lamp geometry scaled into WxH
        CGFloat sc = MIN(W / 43.0, H / 52.0) * 0.66;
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
        CGContextSaveGState(ctx);
        CGContextSetBlendMode(ctx, kCGBlendModeClear);
        CGPoint ctr = CGPointMake(W * 0.5, H * 0.5);
        CGFloat yRim = ctr.y + (72.0 - 52.5) * sc;
        [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(ctr.x - 11.5 * sc, yRim - 3.0 * sc, 23.0 * sc, 7.0 * sc)] fill];
        CGContextRestoreGState(ctx);
        [_tint setFill];
        [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(ctr.x - 5.4 * sc, yRim - 1.6 * sc + 0.2, 10.8 * sc, 5.2 * sc)] fill];
    } else if (self.kind == 1) {
        [_tint setFill];
        for (NSInteger i = 0; i < 5; i++) {
            [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(9, 10 + i * 5.0, 26, 3.2) cornerRadius:1.6] fill];
        }
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(8, 8, 3.6, 26) cornerRadius:1.8] fill];
    } else if (self.kind == 2) {
        // Lock (white) drawn manually in 44x44
        [[UIColor whiteColor] setStroke];
        [_tint setStroke];
        UIBezierPath *sh = [UIBezierPath bezierPath];
        sh.lineWidth = 5.0;
        [sh moveToPoint:CGPointMake(14.5, 20.0)];
        [sh addLineToPoint:CGPointMake(14.5, 15.0)];
        [sh addCurveToPoint:CGPointMake(22, 7.0) controlPoint1:CGPointMake(14.5, 10.7) controlPoint2:CGPointMake(18.0, 7.0)];
        [sh addCurveToPoint:CGPointMake(29.5, 15.0) controlPoint1:CGPointMake(26.0, 7.0) controlPoint2:CGPointMake(29.5, 10.7)];
        [sh addLineToPoint:CGPointMake(29.5, 20.0)];
        [sh stroke];
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(9.5, 19.0, 25.0, 24.0) cornerRadius:5.5] fill];
    } else {
        // Circular fan (blue), compact matching reference icon proportions
        CGPoint c = CGPointMake(W * 0.5, H * 0.42);
        CGFloat R = W * 0.32;
        [_tint setStroke];
        UIBezierPath *ring = [UIBezierPath bezierPathWithArcCenter:c radius:R startAngle:0 endAngle:M_PI * 2 clockwise:YES];
        ring.lineWidth = W * 0.075; [ring stroke];
        [_tint setFill];
        for (NSInteger i = 0; i < 4; i++) {
            CGFloat a = M_PI * 0.25 + i * M_PI * 0.5;
            CGPoint pc = CGPointMake(c.x + cos(a) * R * 0.36, c.y + sin(a) * R * 0.36);
            CGContextSaveGState(ctx);
            CGContextTranslateCTM(ctx, pc.x, pc.y);
            CGContextRotateCTM(ctx, a + M_PI * 0.5);
            [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(-R * 0.36, -R * 0.34, R * 0.72, R * 0.78)] fill];
            CGContextRestoreGState(ctx);
        }
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(c.x - 2.0, c.y + R + 1.0, 4.0, 4.5) cornerRadius:2.0] fill];
        UIBezierPath *base = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(c.x - W * 0.26, H - 7.5, W * 0.52, 4.0) cornerRadius:2.0];
        [base fill];
    }
}
@end

@implementation HVCupBoardViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.view.clipsToBounds = YES;
    [self buildControls];
}

- (UILabel *)lab:(NSString *)text font:(UIFont *)font color:(UIColor *)color frame:(CGRect)frame align:(NSTextAlignment)align {
    UILabel *l = [UILabel new];
    l.text = text; l.font = font; l.textColor = color; l.textAlignment = align;
    l.frame = frame;
    [self.view addSubview:l];
    return l;
}

- (void)buildControls {
    UIImageView *bg = [[UIImageView alloc] initWithImage:HVRefImage(@"cc_bg")];
    bg.frame = CGRectMake(0, 0, 544, 544);
    bg.contentMode = UIViewContentModeScaleToFill;
    [self.view addSubview:bg];

    // Time + user pill
    [self lab:@"10:09 AM" font:[UIFont systemFontOfSize:18.5 weight:UIFontWeightSemibold] color:[UIColor whiteColor] frame:CGRectMake(62, 69, 180, 26) align:NSTextAlignmentLeft];

    UIView *pill = [[UIView alloc] initWithFrame:CGRectMake(386, 47, 114, 46)];
    pill.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.19];
    pill.layer.cornerRadius = 23;
    pill.layer.borderWidth = 1.0;
    pill.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.30].CGColor;
    [self.view addSubview:pill];
    UIImageView *avatar = [[UIImageView alloc] initWithImage:HVRefImage(@"avatar_danny")];
    avatar.frame = CGRectMake(5, 6, 34, 34);
    avatar.contentMode = UIViewContentModeScaleAspectFill;
    avatar.layer.cornerRadius = 17;
    avatar.clipsToBounds = YES;
    [pill addSubview:avatar];
    UILabel *name = [UILabel new];
    name.text = @"Danny";
    name.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    name.textColor = [UIColor whiteColor];
    name.frame = CGRectMake(45, 11, 68, 26);
    [pill addSubview:name];

    // Media tile (48,110,259,169)
    UIView *media = [[UIView alloc] initWithFrame:CGRectMake(48, 110, 261, 169)];
    media.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.20];
    HVApplySquircle(media, 36.0);
    media.layer.borderWidth = 1.0;
    media.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.24].CGColor;
    media.clipsToBounds = YES;
    [self.view addSubview:media];
    UIImageView *thumb = [[UIImageView alloc] initWithImage:HVRefImage(@"cc_news_thumb")];
    thumb.frame = CGRectMake(18, 17, 62, 62);
    thumb.contentMode = UIViewContentModeScaleAspectFill;
    thumb.clipsToBounds = YES;
    thumb.layer.cornerRadius = 14;
    [media addSubview:thumb];
    UILabel *mt1 = [UILabel new];
    mt1.text = @"Think Again: T";
    mt1.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    mt1.textColor = [UIColor whiteColor];
    mt1.frame = CGRectMake(82, 17, 100, 22);
    mt1.clipsToBounds = YES;
    mt1.lineBreakMode = NSLineBreakByClipping;
    [media addSubview:mt1];
    UILabel *mt2 = [UILabel new];
    mt2.text = @"Apple News Ir";
    mt2.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    mt2.textColor = [UIColor whiteColor];
    mt2.frame = CGRectMake(82, 41, 100, 22);
    mt2.clipsToBounds = YES;
    mt2.lineBreakMode = NSLineBreakByClipping;
    [media addSubview:mt2];
    // AirPlay circle (local 205,19,46,46)
    UIView *apCircle = [[UIView alloc] initWithFrame:CGRectMake(205, 19, 46, 46)];
    apCircle.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.22];
    apCircle.layer.cornerRadius = 23;
    [media addSubview:apCircle];
    UIImageView *apIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"airplayaudio" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:22 weight:UIImageSymbolWeightSemibold]]];
    apIcon.tintColor = [UIColor whiteColor]; apIcon.contentMode = UIViewContentModeScaleAspectFit;
    apIcon.frame = CGRectMake(10, 10, 26, 26);
    [apCircle addSubview:apIcon];
    // Progress bar (local 17,87,231,6), fill 120
    UIView *ptrack = [[UIView alloc] initWithFrame:CGRectMake(17, 87, 231, 6)];
    ptrack.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.36]; ptrack.layer.cornerRadius = 3;
    [media addSubview:ptrack];
    UIView *pfill = [[UIView alloc] initWithFrame:CGRectMake(17, 87, 120, 6)];
    pfill.backgroundColor = [UIColor whiteColor]; pfill.layer.cornerRadius = 3;
    [media addSubview:pfill];
    // Transport controls: gobackward.15, pause, goforward.30
    UIImageView *back15 = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"gobackward.15" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:27 weight:UIImageSymbolWeightSemibold]]];
    back15.tintColor = [UIColor whiteColor]; back15.contentMode = UIViewContentModeScaleAspectFit;
    back15.frame = CGRectMake(31, 107, 44, 44);
    [media addSubview:back15];
    UIView *pause = [[UIView alloc] initWithFrame:CGRectMake(126, 113, 22, 40)];
    UIView *p1 = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 8.5, 38)]; p1.backgroundColor = [UIColor whiteColor]; p1.layer.cornerRadius = 3; [pause addSubview:p1];
    UIView *p2 = [[UIView alloc] initWithFrame:CGRectMake(13.5, 0, 8.5, 38)]; p2.backgroundColor = [UIColor whiteColor]; p2.layer.cornerRadius = 3; [pause addSubview:p2];
    [media addSubview:pause];
    UIImageView *fwd30 = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"goforward.30" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:27 weight:UIImageSymbolWeightSemibold]]];
    fwd30.tintColor = [UIColor whiteColor]; fwd30.contentMode = UIViewContentModeScaleAspectFit;
    fwd30.frame = CGRectMake(193, 107, 44, 44);
    [media addSubview:fwd30];

    // Brightness slider (327,110,76,169), fill 47.5% → 80pt from bottom
    [self buildVerticalSliderFrame:CGRectMake(327, 110, 76, 169) fillHeight:80 icon:@"sun.max.fill" iconColor:[UIColor colorWithRed:255/255.0 green:214/255.0 blue:0 alpha:1.0]];
    // Volume slider (420,110,76,169), fill 36.5% → 61.5pt from bottom
    [self buildVerticalSliderFrame:CGRectMake(420, 110, 76, 169) fillHeight:61.5 icon:@"speaker.wave.2.fill" iconColor:[UIColor colorWithRed:10/255.0 green:132/255.0 blue:253/255.0 alpha:1.0]];

    // Module row: 5 circular 76 pt buttons centered y=334.5, centers x=85,178,271.5,365,458
    NSArray<NSNumber *> *cx = @[@85, @178.5, @272, @365.5, @459];
    for (NSInteger i = 0; i < 5; i++) {
        CGFloat x = cx[i].doubleValue;
        UIView *circle = [[UIView alloc] initWithFrame:CGRectMake(x - 38, 297, 76, 76)];
        if (i == 0) {
            circle.backgroundColor = [UIColor colorWithRed:0.955 green:0.955 blue:0.97 alpha:1.0];
        } else {
            circle.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.22];
            circle.layer.borderWidth = 1.0;
            circle.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.12].CGColor;
        }
        circle.layer.cornerRadius = 38;
        circle.tag = 910 + i;
        circle.userInteractionEnabled = YES;
        [circle addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(moduleTapped:)]];
        [self.view addSubview:circle];
    }
    // Wifi glyph (blue)
    UIImageView *wifi = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"wifi" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:27 weight:UIImageSymbolWeightBold]]];
    wifi.tintColor = [UIColor colorWithRed:0 green:122/255.0 blue:255/255.0 alpha:1.0];
    wifi.contentMode = UIViewContentModeScaleAspectFit;
    wifi.frame = CGRectMake(85 - 20, 334.5 - 18, 40, 34);
    [self.view addSubview:wifi];
    // Bell glyph
    UIImageView *bell = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"bell.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:31 weight:UIImageSymbolWeightSemibold]]];
    bell.tintColor = [UIColor whiteColor]; bell.contentMode = UIViewContentModeScaleAspectFit;
    bell.frame = CGRectMake(178.5 - 21, 334.5 - 20, 42, 40);
    [self.view addSubview:bell];
    // Waveform glyph: 7 vertical rounded bars
    UIView *wave = [[UIView alloc] initWithFrame:CGRectMake(272 - 17, 334.5 - 16, 34, 32)];
    NSArray<NSNumber *> *wh = @[@8, @16, @26, @32, @26, @16, @8];
    for (NSInteger i = 0; i < 7; i++) {
        CGFloat h = wh[i].doubleValue;
        UIView *bar = [[UIView alloc] initWithFrame:CGRectMake(i * 5.2, 16 - h * 0.5, 2.6, h)];
        bar.backgroundColor = [UIColor whiteColor]; bar.layer.cornerRadius = 1.3;
        [wave addSubview:bar];
    }
    [self.view addSubview:wave];
    // Accessibility glyph
    UIImageView *acc = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"accessibility" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:35 weight:UIImageSymbolWeightSemibold]]];
    acc.tintColor = [UIColor whiteColor]; acc.contentMode = UIViewContentModeScaleAspectFit;
    acc.frame = CGRectMake(365.5 - 21, 334.5 - 21, 42, 42);
    [self.view addSubview:acc];
    // Rotation lock glyph: rounded square outline + small arrow
    UIView *rot = [[UIView alloc] initWithFrame:CGRectMake(459 - 14, 334.5 - 14, 28, 28)];
    rot.backgroundColor = [UIColor clearColor];
    rot.layer.borderColor = [UIColor whiteColor].CGColor;
    rot.layer.borderWidth = 2.8;
    rot.layer.cornerRadius = 5.5;
    [self.view addSubview:rot];
    UIView *arrowLine = [[UIView alloc] initWithFrame:CGRectMake(4, 7, 9, 2.2)];
    arrowLine.backgroundColor = [UIColor whiteColor]; arrowLine.layer.cornerRadius = 1.1;
    arrowLine.transform = CGAffineTransformMakeRotation(-M_PI / 4);
    [rot addSubview:arrowLine];
    UIView *arrowHead = [[UIView alloc] initWithFrame:CGRectMake(4, 3, 6, 2.2)];
    arrowHead.backgroundColor = [UIColor whiteColor]; arrowHead.layer.cornerRadius = 1.1;
    [rot addSubview:arrowHead];
    UIView *arrowHead2 = [[UIView alloc] initWithFrame:CGRectMake(4, 3, 2.2, 6)];
    arrowHead2.backgroundColor = [UIColor whiteColor]; arrowHead2.layer.cornerRadius = 1.1;
    [rot addSubview:arrowHead2];
    // knock out inner corner to suggest arrow entering box
    UIView *maskCorner = [[UIView alloc] initWithFrame:CGRectMake(1.5, 1.5, 13, 13)];
    maskCorner.backgroundColor = [UIColor colorWithWhite:0.36 alpha:1.0];
    // Not added (subtle) — reference shows arrow inside top-left; keep simple.

    // Bottom control container (48,389,448,180)
    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(48, 389, 448, 190)];
    container.backgroundColor = [UIColor colorWithRed:120/255.0 green:123/255.0 blue:121/255.0 alpha:1.0];
    HVApplySquircle(container, 38.0);
    container.layer.borderWidth = 1.0;
    container.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.14].CGColor;
    container.clipsToBounds = YES;
    [self.view addSubview:container];

    // Tile 1: Lights (white)
    [self buildControlTileIn:container frame:CGRectMake(14, 15, 202, 74) title:@"Lights" sub:@"On" light:YES iconKind:0];
    // Tile 2: Shades (white)
    [self buildControlTileIn:container frame:CGRectMake(232, 15, 201, 75) title:@"Shades" sub:@"Open" light:YES iconKind:1];
    // Tile 3: Front Door (translucent gray)
    [self buildControlTileIn:container frame:CGRectMake(14, 104, 202, 75) title:@"Front Door" sub:@"Locked" light:NO iconKind:2];
    // Tile 4: Fan (white)
    [self buildControlTileIn:container frame:CGRectMake(232, 104, 202, 75) title:@"Fan" sub:@"On" light:YES iconKind:3];
}

- (void)buildVerticalSliderFrame:(CGRect)frame fillHeight:(CGFloat)fillH icon:(NSString *)symbol iconColor:(UIColor *)iconColor {
    UIView *slider = [[UIView alloc] initWithFrame:frame];
    slider.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.19];
    slider.layer.cornerRadius = frame.size.width * 0.5;
    slider.layer.borderWidth = 1.0;
    slider.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.22].CGColor;
    slider.clipsToBounds = YES;
    [self.view addSubview:slider];
    UIView *fill = [[UIView alloc] initWithFrame:CGRectMake(0, frame.size.height - fillH, frame.size.width, fillH)];
    fill.backgroundColor = [UIColor colorWithRed:0.985 green:0.985 blue:0.985 alpha:1.0];
    [slider addSubview:fill];
    UIImageView *iv = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:symbol withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:29 weight:UIImageSymbolWeightBold]]];
    iv.tintColor = iconColor;
    iv.contentMode = UIViewContentModeScaleAspectFit;
    iv.frame = CGRectMake((frame.size.width - 38) * 0.5, frame.size.height - fillH + (fillH - 36) * 0.5, 38, 38);
    [slider addSubview:iv];
}

- (void)buildControlTileIn:(UIView *)container frame:(CGRect)frame title:(NSString *)title sub:(NSString *)sub light:(BOOL)light iconKind:(NSInteger)kind {
    UIView *tile = [[UIView alloc] initWithFrame:frame];
    tile.backgroundColor = light ? [UIColor colorWithRed:0.985 green:0.985 blue:0.985 alpha:1.0]
                                 : [UIColor colorWithWhite:1.0 alpha:0.17];
    HVApplySquircle(tile, 24.0);
    if (!light) {
        tile.layer.borderWidth = 1.0;
        tile.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.16].CGColor;
    }
    [container addSubview:tile];
    UIColor *iconCol = [UIColor whiteColor];
    if (kind == 0) iconCol = [UIColor colorWithRed:255/255.0 green:204/255.0 blue:0 alpha:1.0];
    else if (kind == 1) iconCol = [UIColor colorWithRed:10/255.0 green:160/255.0 blue:235/255.0 alpha:1.0];
    else if (kind == 3) iconCol = [UIColor colorWithRed:10/255.0 green:150/255.0 blue:235/255.0 alpha:1.0];
    HVCCGlyphView *glyph = [[HVCCGlyphView alloc] initWithFrame:CGRectMake(12, 14, 44, 44) kind:kind];
    glyph.tint = iconCol;
    [tile addSubview:glyph];
    UILabel *tl = [UILabel new];
    tl.text = title;
    tl.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    tl.textColor = light ? [UIColor blackColor] : [UIColor whiteColor];
    tl.frame = CGRectMake(64, 12, 132, 28);
    [tile addSubview:tl];
    UILabel *sl = [UILabel new];
    sl.text = sub;
    sl.font = [UIFont systemFontOfSize:17 weight:UIFontWeightRegular];
    sl.textColor = light ? [UIColor colorWithRed:142/255.0 green:142/255.0 blue:147/255.0 alpha:1.0] : [UIColor colorWithWhite:1.0 alpha:0.88];
    sl.frame = CGRectMake(65, 35, 120, 26);
    [tile addSubview:sl];
}

- (void)moduleTapped:(UITapGestureRecognizer *)gr { [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.4f]; }
- (void)refreshControls {}
- (void)tapBackground { if (self.onDismiss) self.onDismiss(); }

@end
