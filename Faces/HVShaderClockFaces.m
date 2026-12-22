#import "HVShaderClockFaces.h"
#import <CoreText/CoreText.h>

#pragma mark - 5. HVDigitalFaceVC (SimpleDigitalPosterExtension.appex)

@interface HVDigitalFaceVC ()
@property (nonatomic, strong) UILabel *hourLabel;
@property (nonatomic, strong) UILabel *minuteLabel;
@property (nonatomic, strong) UILabel *inlineTimeLabel;
@property (nonatomic, strong) UILabel *complicationTop;
@property (nonatomic, strong) UILabel *complicationBottom;
@end

@implementation HVDigitalFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    _hourLabel = [UILabel new]; _hourLabel.textAlignment = NSTextAlignmentCenter;
    _minuteLabel = [UILabel new]; _minuteLabel.textAlignment = NSTextAlignmentCenter;
    _inlineTimeLabel = [UILabel new]; _inlineTimeLabel.textAlignment = NSTextAlignmentCenter;
    _complicationTop = [UILabel new]; _complicationTop.textAlignment = NSTextAlignmentCenter;
    _complicationBottom = [UILabel new]; _complicationBottom.textAlignment = NSTextAlignmentCenter;
    for (UILabel *l in @[_hourLabel, _minuteLabel, _inlineTimeLabel, _complicationTop, _complicationBottom]) {
        l.adjustsFontSizeToFitWidth = YES;
        l.minimumScaleFactor = 0.5;
        [self.view addSubview:l];
    }
    [self applyConfigAnimated:NO];
}

- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *a = [NSMutableArray array];
    for (NSDictionary *d in [HVDesignTokens digitalLooks]) [a addObject:d[@"name"]];
    return a;
}
- (NSArray<NSString *> *)availableStyleNames { return @[@"Stacked", @"Inline"]; }
- (BOOL)supportsFontCustomization { return YES; }

- (void)applyConfigAnimated:(BOOL)animated {
    NSArray *looks = [HVDesignTokens digitalLooks];
    NSDictionary *lk = looks[self.config.lookIndex % looks.count];
    UIColor *bg = self.redNightMode ? [UIColor blackColor] : lk[@"bg"];
    UIColor *fg = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.95 alpha:1] : lk[@"fg"];
    UIColor *acc = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.75 alpha:1] : lk[@"accent"];
    BOOL stacked = (self.config.styleIndex % 2 == 0);

    self.view.backgroundColor = bg;
    NSArray<UIFont *> *fontsBig = [HVDesignTokens clockFaceFontsOfSize:(stacked ? 215.0 : 148.0)];
    UIFont *f = fontsBig[self.config.fontIndex % fontsBig.count];

    self.hourLabel.hidden = !stacked;
    self.minuteLabel.hidden = !stacked;
    self.inlineTimeLabel.hidden = stacked;

    self.hourLabel.font = f; self.hourLabel.textColor = fg;
    self.minuteLabel.font = f; self.minuteLabel.textColor = [fg colorWithAlphaComponent:0.90];
    self.inlineTimeLabel.font = f; self.inlineTimeLabel.textColor = fg;

    self.complicationTop.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
    self.complicationTop.textColor = acc;
    self.complicationBottom.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    self.complicationBottom.textColor = [fg colorWithAlphaComponent:0.78];

    [self updateClockStrings];
}

- (void)updateClockStrings {
    NSDate *now = [NSDate date];
    static NSDateFormatter *hf, *mf, *inf, *df;
    if (!hf) {
        hf = [NSDateFormatter new]; hf.dateFormat = @"HH";
        mf = [NSDateFormatter new]; mf.dateFormat = @"mm";
        inf = [NSDateFormatter new]; inf.dateFormat = @"h:mm";
        df = [NSDateFormatter new]; df.dateFormat = @"EEEE, MMM d";
    }
    self.hourLabel.text = [hf stringFromDate:now];
    self.minuteLabel.text = [mf stringFromDate:now];
    self.inlineTimeLabel.text = [inf stringFromDate:now];
    HVWeatherSnapshot *w = [HVDataEngine shared].weather;
    self.complicationTop.text = [df stringFromDate:now].uppercaseString;
    self.complicationBottom.text = [NSString stringWithFormat:@"%@  %ld°  •  %@", w.cityName, (long)w.currentTempF, w.conditionText];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat w = self.view.bounds.size.width, h = self.view.bounds.size.height;
    self.complicationTop.frame = CGRectMake(24, h * 0.06, w - 48, 28);
    self.hourLabel.frame = CGRectMake(16, h * 0.11, w - 32, h * 0.40);
    self.minuteLabel.frame = CGRectMake(16, h * 0.46, w - 32, h * 0.40);
    self.inlineTimeLabel.frame = CGRectMake(18, h * 0.30, w - 36, h * 0.38);
    self.complicationBottom.frame = CGRectMake(24, h * 0.87, w - 48, 26);
}

- (void)tickDisplayLinkWithTime:(float)time {
    [self updateClockStrings];
}

- (void)applyRedNightMode:(BOOL)redMode {
    [super applyRedNightMode:redMode];
    [self applyConfigAnimated:NO];
}

- (void)applyLevelOfDetail:(HVLevelOfDetail)lod animated:(BOOL)animated {
    [super applyLevelOfDetail:lod animated:animated];
    [UIView animateWithDuration:(animated ? 0.35 : 0.0) animations:^{
        self.complicationBottom.alpha = (lod == HVLevelOfDetailFar) ? 0.0 : 1.0;
    }];
}

@end

#pragma mark - 6. HVAnalogFaceVC (SimpleClockPosterExtension.appex)

@interface HVModernAnalogView : UIView
@property (nonatomic, strong) UIColor *marksColor;
@property (nonatomic, strong) UIColor *handColor;
@property (nonatomic, strong) UIColor *accentColor;
@property (nonatomic, assign) NSInteger dialStyle; // 0=Overlapping 12/3/6/9, 1=Ticks, 2=Full 1..12
@property (nonatomic, assign) NSInteger fontIndex;
@end

@implementation HVModernAnalogView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) self.backgroundColor = [UIColor clearColor];
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    CGPoint c = CGPointMake(CGRectGetMidX(rect), CGRectGetMidY(rect));
    CGFloat r = MIN(rect.size.width, rect.size.height) * 0.44;

    if (self.dialStyle == 0) {
        // Iconic Apple HomeView overlapping giant 12 / 3 / 6 / 9 modernist numerals!
        NSArray<UIFont *> *fonts = [HVDesignTokens clockFaceFontsOfSize:r * 0.72];
        UIFont *f = fonts[self.fontIndex % fonts.count];
        NSDictionary *attrs = @{NSFontAttributeName: f, NSForegroundColorAttributeName: self.marksColor};
        NSArray *nums = @[@"12", @"3", @"6", @"9"];
        CGPoint offsets[4] = {
            CGPointMake(0, -r * 0.58),
            CGPointMake(r * 0.62, 0),
            CGPointMake(0, r * 0.58),
            CGPointMake(-r * 0.62, 0)
        };
        for (int i = 0; i < 4; i++) {
            NSString *s = nums[i];
            CGSize sz = [s sizeWithAttributes:attrs];
            [s drawAtPoint:CGPointMake(c.x + offsets[i].x - sz.width * 0.5, c.y + offsets[i].y - sz.height * 0.5) withAttributes:attrs];
        }
    } else if (self.dialStyle == 1) {
        for (int i = 0; i < 60; i++) {
            BOOL maj = (i % 5 == 0);
            CGFloat ang = i * (M_PI * 2.0 / 60.0) - M_PI_2;
            CGFloat rIn = r - (maj ? r * 0.16 : r * 0.07);
            CGContextSetStrokeColorWithColor(ctx, [self.marksColor colorWithAlphaComponent:(maj ? 0.95 : 0.40)].CGColor);
            CGContextSetLineWidth(ctx, maj ? 5.0 : 2.0);
            CGContextSetLineCap(ctx, kCGLineCapRound);
            CGContextMoveToPoint(ctx, c.x + cos(ang) * rIn, c.y + sin(ang) * rIn);
            CGContextAddLineToPoint(ctx, c.x + cos(ang) * r, c.y + sin(ang) * r);
            CGContextStrokePath(ctx);
        }
    } else {
        NSArray<UIFont *> *fonts = [HVDesignTokens clockFaceFontsOfSize:r * 0.24];
        UIFont *f = fonts[self.fontIndex % fonts.count];
        NSDictionary *attrs = @{NSFontAttributeName: f, NSForegroundColorAttributeName: self.marksColor};
        for (int h = 1; h <= 12; h++) {
            CGFloat ang = h * (M_PI * 2.0 / 12.0) - M_PI_2;
            NSString *s = [NSString stringWithFormat:@"%d", h];
            CGSize sz = [s sizeWithAttributes:attrs];
            [s drawAtPoint:CGPointMake(c.x + cos(ang) * r * 0.82 - sz.width * 0.5, c.y + sin(ang) * r * 0.82 - sz.height * 0.5) withAttributes:attrs];
        }
    }

    // Sweeping 60fps hands (CFPUIAnalogHandsView)
    NSCalendar *cal = [NSCalendar currentCalendar];
    NSDateComponents *dc = [cal components:(NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond | NSCalendarUnitNanosecond) fromDate:[NSDate date]];
    CGFloat sec = dc.second + dc.nanosecond / 1e9;
    CGFloat min = dc.minute + sec / 60.0;
    CGFloat hr  = (dc.hour % 12) + min / 60.0;
    CGFloat hA = hr * (M_PI * 2.0 / 12.0) - M_PI_2;
    CGFloat mA = min * (M_PI * 2.0 / 60.0) - M_PI_2;
    CGFloat sA = sec * (M_PI * 2.0 / 60.0) - M_PI_2;

    CGContextSaveGState(ctx);
    CGContextSetShadowWithColor(ctx, CGSizeMake(0, 4), 10, [UIColor colorWithWhite:0 alpha:0.25].CGColor);
    CGContextSetStrokeColorWithColor(ctx, self.handColor.CGColor);
    CGContextSetLineCap(ctx, kCGLineCapRound);
    CGContextSetLineWidth(ctx, 11.0);
    CGContextMoveToPoint(ctx, c.x, c.y);
    CGContextAddLineToPoint(ctx, c.x + cos(hA) * r * 0.54, c.y + sin(hA) * r * 0.54);
    CGContextStrokePath(ctx);

    CGContextSetLineWidth(ctx, 8.0);
    CGContextMoveToPoint(ctx, c.x, c.y);
    CGContextAddLineToPoint(ctx, c.x + cos(mA) * r * 0.84, c.y + sin(mA) * r * 0.84);
    CGContextStrokePath(ctx);
    CGContextRestoreGState(ctx);

    CGContextSetStrokeColorWithColor(ctx, self.accentColor.CGColor);
    CGContextSetLineWidth(ctx, 2.5);
    CGContextMoveToPoint(ctx, c.x - cos(sA) * r * 0.16, c.y - sin(sA) * r * 0.16);
    CGContextAddLineToPoint(ctx, c.x + cos(sA) * r * 0.90, c.y + sin(sA) * r * 0.90);
    CGContextStrokePath(ctx);

    CGContextSetFillColorWithColor(ctx, self.handColor.CGColor);
    CGContextFillEllipseInRect(ctx, CGRectMake(c.x - 8, c.y - 8, 16, 16));
    CGContextSetFillColorWithColor(ctx, self.accentColor.CGColor);
    CGContextFillEllipseInRect(ctx, CGRectMake(c.x - 4, c.y - 4, 8, 8));
}
@end

@interface HVAnalogFaceVC ()
@property (nonatomic, strong) HVModernAnalogView *dialView;
@property (nonatomic, strong) UILabel *cornerDateLabel;
@end

@implementation HVAnalogFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    _dialView = [[HVModernAnalogView alloc] initWithFrame:self.view.bounds];
    _dialView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_dialView];

    _cornerDateLabel = [[UILabel alloc] init];
    _cornerDateLabel.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    [self.view addSubview:_cornerDateLabel];
    [self applyConfigAnimated:NO];
}

- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *a = [NSMutableArray array];
    for (NSDictionary *d in [HVDesignTokens analogLooks]) [a addObject:d[@"name"]];
    return a;
}
- (NSArray<NSString *> *)availableStyleNames { return @[@"Modernist 12/3/6/9", @"Ticks", @"Full Dial"]; }
- (BOOL)supportsFontCustomization { return YES; }

- (void)applyConfigAnimated:(BOOL)animated {
    NSArray *looks = [HVDesignTokens analogLooks];
    NSDictionary *lk = looks[self.config.lookIndex % looks.count];
    self.view.backgroundColor = self.redNightMode ? [UIColor blackColor] : lk[@"bg"];
    self.dialView.marksColor = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.75 alpha:1] : lk[@"marks"];
    self.dialView.handColor = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.96 alpha:1] : lk[@"hand"];
    self.dialView.accentColor = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.82 alpha:1] : lk[@"accent"];
    self.dialView.dialStyle = self.config.styleIndex % 3;
    self.dialView.fontIndex = self.config.fontIndex;

    NSDateFormatter *df = [NSDateFormatter new];
    df.dateFormat = @"EEE d";
    self.cornerDateLabel.text = [df stringFromDate:[NSDate date]].uppercaseString;
    self.cornerDateLabel.textColor = self.dialView.marksColor;
    [self.dialView setNeedsDisplay];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.cornerDateLabel.frame = CGRectMake(54, self.view.bounds.size.height - 66, 140, 24);
}

- (void)tickDisplayLinkWithTime:(float)time {
    [self.dialView setNeedsDisplay];
}

- (void)applyRedNightMode:(BOOL)redMode {
    [super applyRedNightMode:redMode];
    [self applyConfigAnimated:NO];
}

@end

#pragma mark - 7. HVFadeFaceVC (DimensionalAnalogPosterExtension — Metal Heightfield + Variance Shadows)

@interface HVFadeFaceVC ()
@property (nonatomic, strong, nullable) CAMetalLayer *metalLayer;
@property (nonatomic, strong, nullable) id<MTLTexture> heightfieldTex;
@end

@implementation HVFadeFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    if ([HVMetalEngine shared].isReady) {
        _metalLayer = [CAMetalLayer layer];
        _metalLayer.device = [HVMetalEngine shared].device;
        _metalLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
        _metalLayer.framebufferOnly = YES;
        _metalLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
        [self.view.layer addSublayer:_metalLayer];
        [self buildDialHeightfieldTexture];
    }
    [self applyConfigAnimated:NO];
}

- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *a = [NSMutableArray array];
    for (NSDictionary *d in [HVDesignTokens fadeLooks]) [a addObject:d[@"name"]];
    return a;
}
- (NSArray<NSString *> *)availableStyleNames { return @[@"Sculpted Numerals", @"Minimalist Emboss"]; }

- (void)buildDialHeightfieldTexture {
    // Render blurred debossed perimeter numerals (12, 1, 2, 3, 4 ... 11) into a heightfield image for Metal normals & shadows
    CGSize sz = CGSizeMake(512, 512);
    UIGraphicsBeginImageContextWithOptions(sz, YES, 1.0);
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    [[UIColor blackColor] setFill];
    CGContextFillRect(ctx, CGRectMake(0, 0, sz.width, sz.height));

    CGPoint c = CGPointMake(256, 256);
    CGFloat rad = 194.0;
    UIFont *f = [UIFont systemFontOfSize:60 weight:UIFontWeightBold];
    NSDictionary *attrs = @{NSFontAttributeName: f, NSForegroundColorAttributeName: [UIColor whiteColor]};
    BOOL minimal = (self.config.styleIndex % 2 == 1);
    for (int h = 1; h <= 12; h++) {
        if (minimal && (h % 3 != 0)) continue;
        CGFloat ang = (CGFloat)h * (M_PI * 2.0 / 12.0) - M_PI_2;
        NSString *s = [NSString stringWithFormat:@"%d", h];
        CGSize ts = [s sizeWithAttributes:attrs];
        CGContextSaveGState(ctx);
        CGContextTranslateCTM(ctx, c.x + cos(ang) * rad, c.y + sin(ang) * rad);
        // Numerals stay upright (radial layout, not rotated)
        CGContextSetShadowWithColor(ctx, CGSizeZero, 7.0, [UIColor colorWithWhite:1.0 alpha:0.9].CGColor);
        [s drawAtPoint:CGPointMake(-ts.width * 0.5, -ts.height * 0.5) withAttributes:attrs];
        CGContextRestoreGState(ctx);
    }
    UIImage *img = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    self.heightfieldTex = [[HVMetalEngine shared] textureFromImage:img mipmapped:NO];
}

- (void)applyConfigAnimated:(BOOL)animated {
    NSArray *looks = [HVDesignTokens fadeLooks];
    NSDictionary *lk = looks[self.config.lookIndex % looks.count];
    self.view.backgroundColor = lk[@"bg"];
    [self buildDialHeightfieldTexture];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (self.metalLayer) {
        self.metalLayer.frame = self.view.bounds;
        CGFloat s = self.metalLayer.contentsScale;
        self.metalLayer.drawableSize = CGSizeMake(MAX(2, round(self.view.bounds.size.width * s)),
                                                  MAX(2, round(self.view.bounds.size.height * s)));
    }
}

static simd_float4 HVColorToFloat4(UIColor *c) {
    CGFloat r = 0, g = 0, b = 0, a = 1;
    [c getRed:&r green:&g blue:&b alpha:&a];
    return simd_make_float4((float)r, (float)g, (float)b, (float)a);
}

- (void)tickDisplayLinkWithTime:(float)time {
    HVMetalEngine *eng = [HVMetalEngine shared];
    if (!eng.isReady || !self.metalLayer || !self.heightfieldTex || !self.view.window) return;
    id<MTLRenderPipelineState> pso = [eng pipelineForFragment:@"hv_fade_heightfield_fragment"
                                                  pixelFormat:self.metalLayer.pixelFormat
                                                     blending:NO];
    id<CAMetalDrawable> drawable = [self.metalLayer nextDrawable];
    if (!pso || !drawable) return;

    NSCalendar *cal = [NSCalendar currentCalendar];
    NSDateComponents *dc = [cal components:(NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond | NSCalendarUnitNanosecond) fromDate:[NSDate date]];
    float sec = (float)(dc.second + dc.nanosecond / 1e9);
    float min = (float)(dc.minute + sec / 60.0);
    float hr  = (float)((dc.hour % 12) + min / 60.0);

    NSArray *looks = [HVDesignTokens fadeLooks];
    NSDictionary *lk = looks[self.config.lookIndex % looks.count];

    HVFadeUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)self.metalLayer.drawableSize.width, (float)self.metalLayer.drawableSize.height);
    u.time = time;
    u.hourAngle   = hr  * (float)(M_PI * 2.0 / 12.0);
    u.minuteAngle = min * (float)(M_PI * 2.0 / 60.0);
    u.secondAngle = sec * (float)(M_PI * 2.0 / 60.0);
    u.redNightMode = self.redNightMode ? 1.0f : 0.0f;
    u.bgColor     = HVColorToFloat4(lk[@"bg"]);
    u.handColor   = HVColorToFloat4(lk[@"hand"]);
    u.accentColor = HVColorToFloat4(lk[@"accent"]);
    u.lightDir    = eng.globalLightDirection;

    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = drawable.texture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;

    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentTexture:self.heightfieldTex atIndex:0];
    [enc setFragmentBytes:&u length:sizeof(u) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cmd presentDrawable:drawable];
    [cmd commit];
}

@end

#pragma mark - 8. HVFlowFaceVC (ResponsiveArtPosterExtension — 8-Pass GPU Navier-Stokes Fluid Sim)

@interface HVFlowFaceVC ()
@property (nonatomic, strong, nullable) CAMetalLayer *metalLayer;
@property (nonatomic, strong, nullable) id<MTLTexture> velA;
@property (nonatomic, strong, nullable) id<MTLTexture> velB;
@property (nonatomic, strong, nullable) id<MTLTexture> dyeA;
@property (nonatomic, strong, nullable) id<MTLTexture> dyeB;
@property (nonatomic, strong, nullable) id<MTLTexture> curlTex;
@property (nonatomic, strong, nullable) id<MTLTexture> divTex;
@property (nonatomic, strong, nullable) id<MTLTexture> presA;
@property (nonatomic, strong, nullable) id<MTLTexture> presB;
@property (nonatomic, assign) simd_float2 pendingSplatPos;
@property (nonatomic, assign) simd_float2 pendingSplatForce;
@property (nonatomic, assign) BOOL hasPendingSplat;
@property (nonatomic, assign) CGPoint lastPanPoint;
@property (nonatomic, strong) UILabel *bubbleHourLabel;
@property (nonatomic, strong) UILabel *bubbleMinLabel;
@end

@implementation HVFlowFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    if ([HVMetalEngine shared].isReady) {
        _metalLayer = [CAMetalLayer layer];
        _metalLayer.device = [HVMetalEngine shared].device;
        _metalLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
        _metalLayer.framebufferOnly = YES;
        _metalLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
        [self.view.layer addSublayer:_metalLayer];
        [self allocateFluidTextures];
    }

    // Organic translucent Liquid Glass bubble numerals overlaid on the Navier-Stokes fluid!
    _bubbleHourLabel = [[UILabel alloc] init];
    _bubbleMinLabel = [[UILabel alloc] init];
    UIFontDescriptor *rd = [[UIFont systemFontOfSize:210 weight:UIFontWeightBlack].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    UIFont *bf = rd ? [UIFont fontWithDescriptor:rd size:210] : [UIFont systemFontOfSize:210 weight:UIFontWeightBlack];
    for (UILabel *l in @[_bubbleHourLabel, _bubbleMinLabel]) {
        l.font = bf;
        l.textAlignment = NSTextAlignmentCenter;
        l.textColor = [UIColor colorWithWhite:1.0 alpha:0.34];
        l.layer.shadowColor = [UIColor whiteColor].CGColor;
        l.layer.shadowOpacity = 0.55;
        l.layer.shadowRadius = 14.0;
        l.layer.shadowOffset = CGSizeMake(-3, -4);
        [self.view addSubview:l];
    }

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handleFluidPan:)];
    [self.view addGestureRecognizer:pan];
    [self applyConfigAnimated:NO];
}

- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *a = [NSMutableArray array];
    for (NSDictionary *d in [HVDesignTokens flowLooks]) [a addObject:d[@"name"]];
    return a;
}
- (NSArray<NSString *> *)availableStyleNames { return @[@"Bubble Numerals", @"Pure Fluid Art"]; }

- (id<MTLTexture>)makeSimTex:(NSUInteger)sz {
    MTLTextureDescriptor *d = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA16Float width:sz height:sz mipmapped:NO];
    d.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    d.storageMode = MTLStorageModePrivate;
    return [[HVMetalEngine shared].device newTextureWithDescriptor:d];
}

- (void)allocateFluidTextures {
    NSUInteger sz = 128;
    self.velA = [self makeSimTex:sz]; self.velB = [self makeSimTex:sz];
    self.dyeA = [self makeSimTex:sz]; self.dyeB = [self makeSimTex:sz];
    self.curlTex = [self makeSimTex:sz]; self.divTex = [self makeSimTex:sz];
    self.presA = [self makeSimTex:sz]; self.presB = [self makeSimTex:sz];
    // Private RGBA16F textures start with undefined contents (often NaN on Apple GPUs).
    // Clear every ping-pong target to zero before the first splat/advection step.
    NSArray<id<MTLTexture>> *all = @[self.velA, self.velB, self.dyeA, self.dyeB, self.curlTex, self.divTex, self.presA, self.presB];
    id<MTLCommandBuffer> cmd = [[HVMetalEngine shared].commandQueue commandBuffer];
    for (id<MTLTexture> tex in all) {
        MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
        rp.colorAttachments[0].texture = tex;
        rp.colorAttachments[0].loadAction = MTLLoadActionClear;
        rp.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
        rp.colorAttachments[0].storeAction = MTLStoreActionStore;
        id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rp];
        [enc endEncoding];
    }
    [cmd commit];
    [cmd waitUntilCompleted];
}

- (void)handleFluidPan:(UIPanGestureRecognizer *)gr {
    CGPoint pt = [gr locationInView:self.view];
    CGSize sz = self.view.bounds.size;
    if (gr.state == UIGestureRecognizerStateBegan) {
        self.lastPanPoint = pt;
    } else if (gr.state == UIGestureRecognizerStateChanged) {
        simd_float2 pos = simd_make_float2((float)(pt.x / MAX(sz.width, 1)), (float)(pt.y / MAX(sz.height, 1)));
        simd_float2 vel = simd_make_float2((float)((pt.x - self.lastPanPoint.x) * 0.14), (float)((pt.y - self.lastPanPoint.y) * 0.14));
        self.pendingSplatPos = pos;
        self.pendingSplatForce = vel;
        self.hasPendingSplat = YES;
        self.lastPanPoint = pt;
    }
}

- (void)applyConfigAnimated:(BOOL)animated {
    BOOL showNums = (self.config.styleIndex % 2 == 0);
    self.bubbleHourLabel.hidden = !showNums;
    self.bubbleMinLabel.hidden = !showNums;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (self.metalLayer) {
        self.metalLayer.frame = self.view.bounds;
        CGFloat s = self.metalLayer.contentsScale;
        self.metalLayer.drawableSize = CGSizeMake(MAX(2, round(self.view.bounds.size.width * s)),
                                                  MAX(2, round(self.view.bounds.size.height * s)));
    }
    CGFloat w = self.view.bounds.size.width, h = self.view.bounds.size.height;
    self.bubbleHourLabel.frame = CGRectMake(0, h * 0.08, w, h * 0.44);
    self.bubbleMinLabel.frame = CGRectMake(0, h * 0.46, w, h * 0.44);
}

- (void)encodePass:(id<MTLCommandBuffer>)cmd
          fragment:(NSString *)frag
            target:(id<MTLTexture>)dst
              tex0:(id<MTLTexture>)t0
              tex1:(nullable id<MTLTexture>)t1
          uniforms:(const void *)u
              size:(size_t)uSize {
    id<MTLRenderPipelineState> pso = [[HVMetalEngine shared] pipelineForFragment:frag pixelFormat:dst.pixelFormat blending:NO];
    if (!pso) return;
    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = dst;
    rpd.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentTexture:t0 atIndex:0];
    if (t1) [enc setFragmentTexture:t1 atIndex:1];
    [enc setFragmentBytes:u length:uSize atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
}

- (void)tickDisplayLinkWithTime:(float)time {
    static NSDateFormatter *hf, *mf;
    if (!hf) { hf = [NSDateFormatter new]; hf.dateFormat = @"HH"; mf = [NSDateFormatter new]; mf.dateFormat = @"mm"; }
    NSDate *now = [NSDate date];
    self.bubbleHourLabel.text = [hf stringFromDate:now];
    self.bubbleMinLabel.text = [mf stringFromDate:now];

    HVMetalEngine *eng = [HVMetalEngine shared];
    if (!eng.isReady || !self.metalLayer || !self.velA || !self.view.window) return;
    id<CAMetalDrawable> drawable = [self.metalLayer nextDrawable];
    if (!drawable) return;

    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    HVFluidSimUniformsCPU su = {0};
    su.texelSize = simd_make_float2(1.0f / 128.0f, 1.0f / 128.0f);
    su.dt = 0.016f;
    su.dissipation = 0.992f;
    su.curlStrength = 14.0f;
    su.time = time;

    // 1. Autonomous breathing splat OR interactive touch splat
    if (self.hasPendingSplat) {
        su.splatPos = self.pendingSplatPos;
        su.splatForce = self.pendingSplatForce;
        su.splatRadius = 0.018f;
        su.splatDye = 0.65f;
        self.hasPendingSplat = NO;
    } else {
        su.splatPos = simd_make_float2(0.5f + 0.30f * cosf(time * 0.65f), 0.5f + 0.30f * sinf(time * 0.48f));
        su.splatForce = simd_make_float2(-sinf(time * 0.65f) * 1.4f, cosf(time * 0.48f) * 1.4f);
        su.splatRadius = 0.024f;
        su.splatDye = 0.06f;
    }
    [self encodePass:cmd fragment:@"hv_flow_splat" target:self.velB tex0:self.velA tex1:nil uniforms:&su size:sizeof(su)];
    id<MTLTexture> tmp = self.velA; self.velA = self.velB; self.velB = tmp;
    [self encodePass:cmd fragment:@"hv_flow_splat" target:self.dyeB tex0:self.dyeA tex1:nil uniforms:&su size:sizeof(su)];
    tmp = self.dyeA; self.dyeA = self.dyeB; self.dyeB = tmp;

    // 2. Vorticity & Vorticity Confinement
    [self encodePass:cmd fragment:@"hv_flow_vorticity" target:self.curlTex tex0:self.velA tex1:nil uniforms:&su size:sizeof(su)];
    [self encodePass:cmd fragment:@"hv_flow_vorticity_confinement" target:self.velB tex0:self.velA tex1:self.curlTex uniforms:&su size:sizeof(su)];
    tmp = self.velA; self.velA = self.velB; self.velB = tmp;

    // 3. Divergence & Jacobi Pressure Projection (6 iterations)
    [self encodePass:cmd fragment:@"hv_flow_divergence" target:self.divTex tex0:self.velA tex1:nil uniforms:&su size:sizeof(su)];
    for (int i = 0; i < 6; i++) {
        [self encodePass:cmd fragment:@"hv_flow_jacobi_pressure" target:self.presB tex0:self.presA tex1:self.divTex uniforms:&su size:sizeof(su)];
        tmp = self.presA; self.presA = self.presB; self.presB = tmp;
    }

    // 4. Gradient Subtraction (incompressible velocity field)
    [self encodePass:cmd fragment:@"hv_flow_gradient_subtract" target:self.velB tex0:self.presA tex1:self.velA uniforms:&su size:sizeof(su)];
    tmp = self.velA; self.velA = self.velB; self.velB = tmp;

    // 5. Advect Velocity & Dye
    [self encodePass:cmd fragment:@"hv_flow_advect" target:self.velB tex0:self.velA tex1:self.velA uniforms:&su size:sizeof(su)];
    tmp = self.velA; self.velA = self.velB; self.velB = tmp;
    su.dissipation = 0.994f;
    [self encodePass:cmd fragment:@"hv_flow_advect" target:self.dyeB tex0:self.velA tex1:self.dyeA uniforms:&su size:sizeof(su)];
    tmp = self.dyeA; self.dyeA = self.dyeB; self.dyeB = tmp;

    // 6. Final Hermite Color Ramp Render (face.json)
    NSArray *looks = [HVDesignTokens flowLooks];
    NSDictionary *lk = looks[self.config.lookIndex % looks.count];
    NSArray<UIColor *> *ramp = lk[@"ramp"];
    HVFlowRenderUniformsCPU ru = {0};
    for (int i = 0; i < 5; i++) ru.ramp[i] = HVColorToFloat4(ramp[i % ramp.count]);
    ru.time = time;
    ru.darkMode = [lk[@"dark"] boolValue] ? 1.0f : 0.0f;
    ru.redNightMode = self.redNightMode ? 1.0f : 0.0f;

    [self encodePass:cmd fragment:@"hv_flow_ramp_render" target:drawable.texture tex0:self.dyeA tex1:self.velA uniforms:&ru size:sizeof(ru)];
    [cmd presentDrawable:drawable];
    [cmd commit];
}

@end

#pragma mark - 9. HVWeatherFaceVC (WeatherFace.appex, reference ug_10)

@interface HVWeatherBigTempView : UIView
@end
@implementation HVWeatherBigTempView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { self.backgroundColor = [UIColor clearColor]; self.userInteractionEnabled = NO; }
    return self;
}
static void HVDrawGlyphInView(CGContextRef ctx, UIView *view, NSString *text, UIFont *font, UIColor *color, CGFloat inkLeft, CGFloat inkTop, CGFloat inkBottom, CGSize *outInk) {
    NSAttributedString *as = [[NSAttributedString alloc] initWithString:text attributes:@{NSFontAttributeName: font, NSForegroundColorAttributeName: color}];
    CTLineRef line = CTLineCreateWithAttributedString((__bridge CFAttributedStringRef)as);
    CGRect b = CTLineGetBoundsWithOptions(line, kCTLineBoundsUseGlyphPathBounds);
    CGFloat H = view.bounds.size.height;
    CGContextSaveGState(ctx);
    // Draw in UIKit top-left coords by positioning the core-text line manually (flip y).
    CGContextTranslateCTM(ctx, 0, H);
    CGContextScaleCTM(ctx, 1, -1);
    // desired ink top (UIKit) = inkTop → CT yTop = H - inkTop; CT baseline y = yBottom - b.origin.y
    CGFloat ctBottom = H - inkBottom;
    CGContextSetTextPosition(ctx, inkLeft - b.origin.x, ctBottom - b.origin.y);
    CGContextSetShadowWithColor(ctx, CGSizeMake(0, -2.0), 1.6, [UIColor colorWithRed:26/255.0 green:92/255.0 blue:164/255.0 alpha:0.55].CGColor);
    CTLineDraw(line, ctx);
    CGContextRestoreGState(ctx);
    if (outInk) { outInk->width = b.size.width; outInk->height = b.size.height; }
    CFRelease(line);
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext(); if (!ctx) return;
    UIFont *f = [UIFont systemFontOfSize:208 weight:UIFontWeightSemibold];
    UIFontDescriptor *d = [f.fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    UIFont *rf = d ? [UIFont fontWithDescriptor:d size:208] : f;
    UIColor *blue = [UIColor colorWithRed:124/255.0 green:192/255.0 blue:255/255.0 alpha:1.0];
    CGSize i7, i4;
    // 7: ink 46..~150, top 140, bottom 289.5
    HVDrawGlyphInView(ctx, self, @"7", rf, blue, 46.0, 140.0, 290.0, &i7);
    // 4: right edge 258; ink height ~150.9 → left = 258 - width
    HVDrawGlyphInView(ctx, self, @"4", rf, blue, 137.0, 139.5, 290.0, &i4);
    // degree: size 164 bold rounded; ink ~ 54x54 at left 258, top 138.5 bottom 192.5
    UIFont *fd0 = [UIFont systemFontOfSize:164 weight:UIFontWeightBold];
    UIFontDescriptor *dd = [fd0.fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    UIFont *rfd = dd ? [UIFont fontWithDescriptor:dd size:164] : fd0;
    HVDrawGlyphInView(ctx, self, @"°", rfd, blue, 258.5, 138.5, 192.5, NULL);
}
@end

@interface HVWeatherFaceVC ()
@end

@implementation HVWeatherFaceVC

- (UIFont *)rounded:(CGFloat)sz weight:(UIFontWeight)w {
    UIFontDescriptor *base = [UIFont systemFontOfSize:sz weight:w].fontDescriptor;
    UIFontDescriptor *d = [base fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    return d ? [UIFont fontWithDescriptor:d size:sz] : [UIFont systemFontOfSize:sz weight:w];
}

- (UILabel *)wLabel:(NSString *)text font:(UIFont *)font color:(UIColor *)color frame:(CGRect)frame align:(NSTextAlignment)align {
    UILabel *l = [UILabel new];
    l.text = text; l.font = font; l.textColor = color; l.textAlignment = align;
    l.frame = frame;
    [self.view addSubview:l];
    return l;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.clipsToBounds = YES;
    self.view.backgroundColor = [UIColor colorWithRed:0.12 green:0.42 blue:0.72 alpha:1.0];

    // Clean weather face backdrop (sun halo + blue sky gradient) derived from the reference face
    NSString *bgPath = [[NSBundle mainBundle] pathForResource:@"RefAssets/weather_face_bg" ofType:@"png"];
    if (bgPath) {
        UIImageView *bg = [[UIImageView alloc] initWithImage:[UIImage imageWithContentsOfFile:bgPath]];
        bg.frame = CGRectMake(0, 0, 544, 544);
        bg.contentMode = UIViewContentModeScaleToFill;
        [self.view addSubview:bg];
    }

    // Top-left alert block: warning triangle + "Heat Advisory" + "H:91° L:59°"
    UIImageView *tri = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"exclamationmark.triangle.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:22 weight:UIImageSymbolWeightSemibold]]];
    tri.tintColor = [UIColor whiteColor];
    tri.contentMode = UIViewContentModeScaleAspectFit;
    tri.frame = CGRectMake(43, 41, 32, 30);
    [self.view addSubview:tri];
    [self wLabel:@"Heat Advisory" font:[self rounded:25 weight:UIFontWeightSemibold] color:[UIColor whiteColor] frame:CGRectMake(80, 42, 240, 32) align:NSTextAlignmentLeft];
    [self wLabel:@"H:91° L:59°" font:[self rounded:25 weight:UIFontWeightSemibold] color:[UIColor whiteColor] frame:CGRectMake(43, 70, 260, 32) align:NSTextAlignmentLeft];

    // Top-right time
    [self wLabel:@"10:09" font:[self rounded:42 weight:UIFontWeightSemibold] color:[UIColor whiteColor] frame:CGRectMake(361, 37, 140, 54) align:NSTextAlignmentRight];

    // Giant temperature 74° (rounded semibold digits + raised smaller degree, light blue bevel)
    HVWeatherBigTempView *temp = [[HVWeatherBigTempView alloc] initWithFrame:CGRectMake(0, 0, 544, 544)];
    [self.view addSubview:temp];

    // Bottom metrics row (4 columns centered at 73 / 194 / 338 / 474)
    NSArray<NSNumber *> *centers = @[@73, @194, @338, @474];
    NSArray<NSString *> *syms = @[@"cloud.rain.fill", @"wind", @"humidity.fill", @""];
    NSArray<NSString *> *vals = @[@"In 4d", @"2 mph", @"53%", @"34"];
    NSArray<NSString *> *labs = @[@"Rain", @"Wind", @"Humidity", @"AQI"];
    for (NSInteger i = 0; i < 4; i++) {
        CGFloat cx = centers[i].doubleValue;
        if (i < 3) {
            UIImageView *iv = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:syms[i] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:(i == 0 ? 34 : 35) weight:UIImageSymbolWeightSemibold]]];
            iv.tintColor = [UIColor whiteColor];
            iv.contentMode = UIViewContentModeScaleAspectFit;
            iv.frame = CGRectMake(cx - 30, 380, 60, 56);
            [self.view addSubview:iv];
        } else {
            // AQI dot-matrix glyph
            UIView *dots = [[UIView alloc] initWithFrame:CGRectMake(cx - 24, 382, 48, 48)];
            dots.backgroundColor = [UIColor clearColor];
            NSArray<NSArray<NSNumber *> *> *rows = @[
                @[@-14, @-14, @4, @-14, @12, @-14],
                @[@-18, @-7, @-6, @-7, @6, @-7, @18, @-7],
                @[@-14, @0, @0, @0, @14, @0],
                @[@-18, @7, @-6, @7, @6, @7, @18, @7],
                @[@-14, @14, @-4, @14, @10, @14, @22, @14]
            ];
            for (NSArray<NSNumber *> *row in rows) {
                for (NSInteger k = 0; k < (NSInteger)row.count; k += 2) {
                    CGFloat dx = row[k].doubleValue, dy = row[k + 1].doubleValue;
                    UIView *d = [[UIView alloc] initWithFrame:CGRectMake(24 + dx - 2.1, 24 + dy - 2.1, 4.2, 4.2)];
                    d.backgroundColor = [UIColor whiteColor];
                    d.layer.cornerRadius = 2.1;
                    [dots addSubview:d];
                }
            }
            [self.view addSubview:dots];
        }
        [self wLabel:vals[i] font:[self rounded:26 weight:UIFontWeightMedium] color:[UIColor whiteColor] frame:CGRectMake(cx - 60, 440, 120, 34) align:NSTextAlignmentCenter];
        [self wLabel:labs[i] font:[self rounded:25.5 weight:UIFontWeightMedium] color:[UIColor whiteColor] frame:CGRectMake(cx - 65, 471, 130, 34) align:NSTextAlignmentCenter];
    }

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(openWeatherApp)];
    [self.view addGestureRecognizer:tap];
}

- (void)openWeatherApp { [self.hostDelegate faceDidRequestOpenApp:@"weather"]; }

- (NSArray<NSString *> *)availableLookNames { return @[@"Sunny", @"Mostly Sunny"]; }
- (NSArray<NSString *> *)availableStyleNames { return @[@"Daily Details", @"Hourly Forecast", @"4-Day Forecast"]; }

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    for (UIView *v in self.view.subviews) {
        if ([v isKindOfClass:[UIImageView class]] && v.tag == 0 && v.frame.size.width <= 2) continue;
    }
    // background image (first subview) fills bounds
    if (self.view.subviews.count > 0) {
        UIView *bg = self.view.subviews.firstObject;
        if ([bg isKindOfClass:[UIImageView class]]) bg.frame = self.view.bounds;
    }
}

- (void)applyConfigAnimated:(BOOL)animated { [self setNeedsStatusBarAppearanceUpdate]; }
- (void)refreshWeatherUI {}
- (void)tickDisplayLinkWithTime:(float)time {}

@end

#pragma mark - 10. HVPhotosFaceVC (PhotosClockPoster & PhotosMemoriesPoster)

@interface HVPhotosFaceVC ()
@property (nonatomic, strong) CAGradientLayer *backdropGrad;
@property (nonatomic, strong) UIImageView *photoBgView;
@property (nonatomic, strong, nullable) CAMetalLayer *glassTimeLayer;
@property (nonatomic, strong, nullable) id<MTLTexture> glyphMaskTex;
@property (nonatomic, strong, nullable) id<MTLTexture> photoTex;
@property (nonatomic, strong) CAShapeLayer *foregroundSilhouette;
@property (nonatomic, strong) UILabel *memoryTitleLabel;
@property (nonatomic, copy) NSString *lastRenderedTime;
@end

@implementation HVPhotosFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    _backdropGrad = [CAGradientLayer layer];
    [self.view.layer addSublayer:_backdropGrad];

    // Original IdleScreenUI photo assets (Photos/Photo Shuffle fallback photos, re-encoded from firmware JPEGs).
    _photoBgView = [[UIImageView alloc] initWithFrame:self.view.bounds];
    _photoBgView.contentMode = UIViewContentModeScaleAspectFill;
    _photoBgView.clipsToBounds = YES;
    [self.view addSubview:_photoBgView];

    if ([HVMetalEngine shared].isReady) {
        _glassTimeLayer = [CAMetalLayer layer];
        _glassTimeLayer.device = [HVMetalEngine shared].device;
        _glassTimeLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
        _glassTimeLayer.opaque = NO;
        _glassTimeLayer.backgroundColor = [UIColor clearColor].CGColor;
        _glassTimeLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
        [self.view.layer addSublayer:_glassTimeLayer];
    }

    // Foreground depth-effect architectural/botanical silhouette occluding lower numerals
    _foregroundSilhouette = [CAShapeLayer layer];
    [self.view.layer addSublayer:_foregroundSilhouette];

    _memoryTitleLabel = [[UILabel alloc] init];
    _memoryTitleLabel.font = [UIFont systemFontOfSize:44 weight:UIFontWeightBold];
    _memoryTitleLabel.textColor = [UIColor whiteColor];
    _memoryTitleLabel.layer.shadowOpacity = 0.5;
    _memoryTitleLabel.layer.shadowRadius = 8;
    [self.view addSubview:_memoryTitleLabel];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(cyclePhoto)];
    [self.view addGestureRecognizer:tap];
    [self applyConfigAnimated:NO];
}

- (void)cyclePhoto {
    self.config.lookIndex = (self.config.lookIndex + 1) % 4;
    [self applyConfigAnimated:YES];
}

- (NSArray<NSString *> *)availableLookNames { return @[@"Wildflowers 1", @"Wildflowers 2", @"Wildflowers 3", @"Wildflowers 4"]; }
- (NSArray<NSString *> *)availableStyleNames { return @[@"Depth Glass Clock", @"Daily Memories"]; }

- (void)applyConfigAnimated:(BOOL)animated {
    NSInteger look = self.config.lookIndex % 4;
    NSArray *palettes = @[
        @[[UIColor colorWithRed:0.93 green:0.54 blue:0.50 alpha:1], [UIColor colorWithRed:0.84 green:0.36 blue:0.34 alpha:1], [UIColor colorWithRed:0.28 green:0.14 blue:0.16 alpha:0.92], @"Summer 2026"],
        @[[UIColor colorWithRed:0.36 green:0.68 blue:0.92 alpha:1], [UIColor colorWithRed:0.68 green:0.84 blue:0.96 alpha:1], [UIColor colorWithRed:0.16 green:0.24 blue:0.30 alpha:0.92], @"Big Sur Coast"],
        @[[UIColor colorWithRed:0.88 green:0.68 blue:0.30 alpha:1], [UIColor colorWithRed:0.46 green:0.58 blue:0.26 alpha:1], [UIColor colorWithRed:0.18 green:0.24 blue:0.12 alpha:0.92], @"Golden Hour"],
        @[[UIColor colorWithRed:0.20 green:0.26 blue:0.48 alpha:1], [UIColor colorWithRed:0.78 green:0.42 blue:0.48 alpha:1], [UIColor colorWithRed:0.10 green:0.11 blue:0.18 alpha:0.94], @"Alpine Twilight"]
    ];
    NSArray *p = palettes[look];
    self.backdropGrad.colors = @[(id)[p[0] CGColor], (id)[p[1] CGColor]];
    self.foregroundSilhouette.fillColor = [p[2] CGColor];
    BOOL memories = (self.config.styleIndex % 2 == 1);
    self.glassTimeLayer.hidden = memories;
    self.memoryTitleLabel.hidden = !memories;
    self.memoryTitleLabel.text = p[3];

    // Real firmware photo (IdleScreenUI fallback photo) replaces the procedural plate when available.
    NSString *photoPath = [[NSBundle mainBundle] pathForResource:[NSString stringWithFormat:@"Photos/photo%ld", (long)look] ofType:@"jpg"];
    UIImage *realPhoto = photoPath ? [UIImage imageWithContentsOfFile:photoPath] : nil;
    self.photoBgView.image = realPhoto;
    self.photoBgView.hidden = (realPhoto == nil);
    self.backdropGrad.hidden = (realPhoto != nil);
    self.foregroundSilhouette.hidden = (realPhoto != nil);

    UIImage *texSource = realPhoto;
    if (!texSource) {
        // Fallback baked gradient texture for MaterialTimeKit refraction shader
        CGSize sz = CGSizeMake(256, 256);
        UIGraphicsBeginImageContextWithOptions(sz, YES, 1.0);
        CGContextRef ctx = UIGraphicsGetCurrentContext();
        CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
        CGGradientRef g = CGGradientCreateWithColors(cs, (__bridge CFArrayRef)@[(id)[p[0] CGColor], (id)[p[1] CGColor]], NULL);
        CGContextDrawLinearGradient(ctx, g, CGPointMake(0, 0), CGPointMake(256, 256), 0);
        CGGradientRelease(g); CGColorSpaceRelease(cs);
        [[UIColor colorWithWhite:1.0 alpha:0.22] setFill];
        CGContextFillEllipseInRect(ctx, CGRectMake(24, -20, 140, 220));
        texSource = UIGraphicsGetImageFromCurrentImageContext();
        UIGraphicsEndImageContext();
    }
    self.photoTex = [[HVMetalEngine shared] textureFromImage:texSource mipmapped:NO];
    self.lastRenderedTime = @"";
}

- (void)rebuildGlyphMask:(NSString *)timeStr {
    if ([timeStr isEqualToString:self.lastRenderedTime]) return;
    self.lastRenderedTime = timeStr;
    CGSize sz = CGSizeMake(512, 512);
    UIGraphicsBeginImageContextWithOptions(sz, NO, 1.0);
    UIFont *f = [UIFont systemFontOfSize:310 weight:UIFontWeightHeavy];
    NSDictionary *attrs = @{NSFontAttributeName: f, NSForegroundColorAttributeName: [UIColor whiteColor], NSKernAttributeName: @(-16.0)};
    CGSize ts = [timeStr sizeWithAttributes:attrs];
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    // Stretch vertically like Apple's Adaptive Photos Clock (10 09 full height)
    CGContextSaveGState(ctx);
    CGContextTranslateCTM(ctx, 256, 256);
    CGContextScaleCTM(ctx, 0.72, 1.38);
    [timeStr drawAtPoint:CGPointMake(-ts.width * 0.5, -ts.height * 0.5) withAttributes:attrs];
    CGContextRestoreGState(ctx);
    UIImage *img = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    self.glyphMaskTex = [[HVMetalEngine shared] textureFromImage:img mipmapped:NO];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect b = self.view.bounds;
    self.backdropGrad.frame = b;
    self.photoBgView.frame = b;
    if (self.glassTimeLayer) {
        self.glassTimeLayer.frame = b;
        CGFloat s = self.glassTimeLayer.contentsScale;
        self.glassTimeLayer.drawableSize = CGSizeMake(MAX(2, round(b.size.width * s)), MAX(2, round(b.size.height * s)));
    }
    // Depth foreground silhouette (central arch / hills framing the glass numerals)
    UIBezierPath *fp = [UIBezierPath bezierPath];
    [fp moveToPoint:CGPointMake(b.size.width * 0.24, b.size.height)];
    [fp addQuadCurveToPoint:CGPointMake(b.size.width * 0.76, b.size.height)
               controlPoint:CGPointMake(b.size.width * 0.50, b.size.height * 0.22)];
    [fp closePath];
    self.foregroundSilhouette.path = fp.CGPath;
    self.memoryTitleLabel.frame = CGRectMake(28, b.size.height - 90, b.size.width - 56, 56);
}

- (void)tickDisplayLinkWithTime:(float)time {
    if (self.glassTimeLayer.hidden || !self.view.window) return;
    static NSDateFormatter *tf;
    if (!tf) { tf = [NSDateFormatter new]; tf.dateFormat = @"HH mm"; }
    [self rebuildGlyphMask:[tf stringFromDate:[NSDate date]]];

    HVMetalEngine *eng = [HVMetalEngine shared];
    if (!eng.isReady || !self.glyphMaskTex || !self.photoTex) return;
    id<MTLRenderPipelineState> pso = [eng pipelineForFragment:@"hv_material_time_glass"
                                                  pixelFormat:self.glassTimeLayer.pixelFormat
                                                     blending:YES];
    id<CAMetalDrawable> drawable = [self.glassTimeLayer nextDrawable];
    if (!pso || !drawable) return;

    HVMaterialTimeUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)self.glassTimeLayer.drawableSize.width, (float)self.glassTimeLayer.drawableSize.height);
    u.time = time;
    u.embossStrength = 1.0f;
    u.sheenPhase = time * 0.14f;
    u.redNightMode = self.redNightMode ? 1.0f : 0.0f;
    u.lightDir = eng.globalLightDirection;
    u.tintColor = simd_make_float4(1.0f, 0.96f, 0.95f, 0.24f);

    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = drawable.texture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionClear;
    rpd.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentTexture:self.glyphMaskTex atIndex:0];
    [enc setFragmentTexture:self.photoTex atIndex:1];
    [enc setFragmentBytes:&u length:sizeof(u) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cmd presentDrawable:drawable];
    [cmd commit];
}

@end

#pragma mark - 11. HVSnoopyFaceVC (SnoopyPoster.appex — 14 Official Looks + Animated Peanuts Scene)

@interface HVSnoopyCanvas : UIView
@property (nonatomic, strong) UIColor *fgColor;
@property (nonatomic, strong) UIColor *accentColor;
@property (nonatomic, assign) CGFloat animTime;
@property (nonatomic, assign) NSInteger sceneAction; // 0=Walk/Smile, 1=Bubblegum, 2=Woodstock Balloon
@end

@implementation HVSnoopyCanvas
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) self.backgroundColor = [UIColor clearColor];
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    CGFloat w = rect.size.width, h = rect.size.height;
    CGFloat bob = sin(self.animTime * 2.8) * 6.0;

    // Ground ink line
    CGContextSetStrokeColorWithColor(ctx, self.fgColor.CGColor);
    CGContextSetLineWidth(ctx, 3.0);
    CGContextMoveToPoint(ctx, w * 0.22, h * 0.80);
    CGContextAddLineToPoint(ctx, w * 0.78, h * 0.80);
    CGContextStrokePath(ctx);

    // Stylized Snoopy sitting/leaning playfully beside the giant numeral
    CGFloat sx = w * 0.62, sy = h * 0.66 + bob * 0.35;
    // Body
    [[UIColor whiteColor] setFill];
    [self.fgColor setStroke];
    UIBezierPath *body = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(sx - 24, sy, 48, 62)];
    body.lineWidth = 3.2; [body fill]; [body stroke];
    // Head + snout
    UIBezierPath *head = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(sx - 38, sy - 44, 62, 42) cornerRadius:20];
    head.lineWidth = 3.2; [head fill]; [head stroke];
    // Black floppy ear
    [[UIColor colorWithWhite:0.08 alpha:1] setFill];
    UIBezierPath *ear = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(sx + 2, sy - 26, 20, 38)];
    [ear fill];
    // Nose & happy eye
    UIBezierPath *nose = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(sx - 44, sy - 34, 14, 12)];
    [nose fill];
    UIBezierPath *eye = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(sx - 12, sy - 30, 5, 7)];
    [eye fill];
    // Red collar
    [[UIColor colorWithRed:0.90 green:0.18 blue:0.18 alpha:1] setFill];
    CGContextFillRect(ctx, CGRectMake(sx - 16, sy - 2, 32, 6));

    // Woodstock fluttering on left side!
    CGFloat wx = w * 0.30, wy = h * 0.44 + sin(self.animTime * 4.2) * 10.0;
    [[UIColor colorWithRed:1.0 green:0.84 blue:0.16 alpha:1] setFill];
    UIBezierPath *wBody = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(wx - 12, wy, 24, 22)];
    wBody.lineWidth = 2.5; [wBody fill]; [wBody stroke];
    UIBezierPath *wHead = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(wx - 10, wy - 18, 22, 20)];
    wHead.lineWidth = 2.5; [wHead fill]; [wHead stroke];

    if (self.sceneAction == 1) {
        // Pink bubblegum bubble expanding & bouncing!
        CGFloat br = 22.0 + 10.0 * (0.5 + 0.5 * sin(self.animTime * 3.0));
        [[UIColor colorWithRed:1.0 green:0.42 blue:0.70 alpha:0.92] setFill];
        UIBezierPath *bub = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(sx - 44 - br, sy - 32 - br * 0.5, br * 2, br * 2)];
        bub.lineWidth = 2.5; [bub fill]; [bub stroke];
    } else if (self.sceneAction == 2) {
        // Floating party balloon above Woodstock
        [self.accentColor setFill];
        UIBezierPath *bal = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(wx - 18, wy - 76, 36, 44)];
        bal.lineWidth = 2.5; [bal fill]; [bal stroke];
        CGContextMoveToPoint(ctx, wx, wy - 32);
        CGContextAddLineToPoint(ctx, wx, wy - 12);
        CGContextStrokePath(ctx);
    }
}
@end

@interface HVSnoopyFaceVC ()
@property (nonatomic, strong) UILabel *weekdayLabel;
@property (nonatomic, strong) UILabel *dayNumberLabel;
@property (nonatomic, strong) UILabel *timeSubLabel;
@property (nonatomic, strong) HVSnoopyCanvas *snoopyCanvas;
@property (nonatomic, strong) UIImageView *dateMaskView;
@property (nonatomic, strong) UIImageView *frameView;
@property (nonatomic, copy) NSArray<NSArray<NSString *> *> *scenes; // 5 phases of frame paths
@property (nonatomic, copy) NSString *sceneBase;
@property (nonatomic, copy) NSArray<NSString *> *phaseOrder;
@property (nonatomic, assign) NSInteger phaseIndex;
@property (nonatomic, assign) NSInteger frameInPhase;
@property (nonatomic, assign) NSInteger loopCount;
@property (nonatomic, assign) double frameAccumulator;
@property (nonatomic, assign) BOOL usingOriginalFrames;
@end

@implementation HVSnoopyFaceVC

- (void)viewDidLoad {
    [super viewDidLoad];
    _weekdayLabel = [UILabel new]; _weekdayLabel.textAlignment = NSTextAlignmentCenter;
    _dayNumberLabel = [UILabel new]; _dayNumberLabel.textAlignment = NSTextAlignmentCenter;
    _timeSubLabel = [UILabel new]; _timeSubLabel.textAlignment = NSTextAlignmentCenter;
    _snoopyCanvas = [[HVSnoopyCanvas alloc] init];
    // Original SnoopyPoster.appex Assets.car date numeral mask (1088x1088 "images/dates/N"), tinted with look foreground.
    _dateMaskView = [[UIImageView alloc] init];
    _dateMaskView.contentMode = UIViewContentModeScaleAspectFit;
    _dateMaskView.hidden = YES;
    // Original NanoTimeKitAssets.bundle/suppertime frame animation (1088x1088 @2x frames).
    _frameView = [[UIImageView alloc] init];
    _frameView.contentMode = UIViewContentModeScaleAspectFit;
    _frameView.hidden = YES;
    [self.view addSubview:_dateMaskView];
    [self.view addSubview:_dayNumberLabel];
    [self.view addSubview:_weekdayLabel];
    [self.view addSubview:_snoopyCanvas];
    [self.view addSubview:_frameView];
    [self.view addSubview:_timeSubLabel];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(triggerNextSnoopyGag)];
    [self.view addGestureRecognizer:tap];
    [self applyConfigAnimated:NO];
}

- (void)triggerNextSnoopyGag {
    self.snoopyCanvas.sceneAction = (self.snoopyCanvas.sceneAction + 1) % 3;
    [self.snoopyCanvas setNeedsDisplay];
    // Restart the original suppertime scene timeline.
    [self loadSnoopySceneForStyle:self.config.styleIndex];
}

- (NSArray<NSString *> *)availableLookNames {
    NSMutableArray *a = [NSMutableArray array];
    for (NSDictionary *d in [HVDesignTokens snoopyLooks]) [a addObject:d[@"name"]];
    return a;
}
- (NSArray<NSString *> *)availableStyleNames { return @[@"Day & Snoopy", @"Bubblegum Gag", @"Balloon Party"]; }

- (void)loadSnoopySceneForStyle:(NSInteger)style {
    // Complete 1088x1088 frame sequences extracted from NanoTimeKitAssets.bundle/suppertime (see scene_sprites_index.json).
    NSArray<NSString *> *bases = (style % 2 == 0) ? @[@"suppertime_generic_10", @"suppertime_bedtime_01"] : @[@"suppertime_bedtime_01", @"suppertime_generic_10"];
    NSString *base = bases[(style / 2) % bases.count];
    self.sceneBase = base;
    NSArray<NSString *> *phases = @[@"intro", @"introloop", @"mainaction", @"outroloop", @"outro"];
    NSMutableArray<NSArray<NSString *> *> *scenes = [NSMutableArray array];
    NSString *dir = [NSString stringWithFormat:@"SnoopyPoster/frames/%@", base];
    NSArray<NSString *> *files = [[NSBundle mainBundle] pathsForResourcesOfType:@"png" inDirectory:dir];
    for (NSString *phase in phases) {
        NSString *needle = [NSString stringWithFormat:@"_%@_", phase];
        NSMutableArray<NSString *> *paths = [NSMutableArray array];
        for (NSString *p in files) if ([p.lastPathComponent containsString:needle]) [paths addObject:p];
        [paths sortUsingSelector:@selector(compare:)];
        [scenes addObject:paths];
    }
    self.scenes = scenes;
    self.phaseOrder = phases;
    BOOL ok = (scenes[2].count > 0);
    self.usingOriginalFrames = ok;
    self.frameView.hidden = !ok;
    self.snoopyCanvas.hidden = ok;
    [self restartSceneTimeline];
}

- (void)restartSceneTimeline {
    self.phaseIndex = 0;
    self.frameInPhase = 0;
    self.loopCount = 0;
    self.frameAccumulator = 0.0;
    [self showCurrentSnoopyFrame];
}

- (void)showCurrentSnoopyFrame {
    if (!self.usingOriginalFrames) return;
    NSArray<NSString *> *phase = self.scenes[self.phaseIndex];
    if (phase.count == 0) return;
    NSString *path = phase[self.frameInPhase % phase.count];
    self.frameView.image = [UIImage imageWithContentsOfFile:path];
}

- (void)advanceSnoopyFrame {
    if (!self.usingOriginalFrames) return;
    self.frameInPhase++;
    NSArray<NSString *> *phase = self.scenes[self.phaseIndex];
    if (self.frameInPhase >= (NSInteger)phase.count) {
        self.frameInPhase = 0;
        self.loopCount++;
        // suppertime scene state machine: intro -> introloop (loop) -> mainaction -> outroloop (loop) -> outro -> mainaction loop
        if (self.phaseIndex == 0) { self.phaseIndex = 1; self.loopCount = 0; }
        else if (self.phaseIndex == 1) { if (self.loopCount >= 2) { self.phaseIndex = 2; self.loopCount = 0; } }
        else if (self.phaseIndex == 2) { self.phaseIndex = 3; self.loopCount = 0; }
        else if (self.phaseIndex == 3) { if (self.loopCount >= 2) { self.phaseIndex = 4; self.loopCount = 0; } }
        else if (self.phaseIndex == 4) { self.phaseIndex = 2; self.loopCount = 0; }
    }
    [self showCurrentSnoopyFrame];
}

- (void)applyConfigAnimated:(BOOL)animated {
    NSArray *looks = [HVDesignTokens snoopyLooks];
    NSDictionary *lk = looks[self.config.lookIndex % looks.count];
    // "Sunday Surprise" (firmware default look) has no fixed palette in colors.json; cycle the 13 real palettes by day.
    if ([lk[@"name"] isEqualToString:@"Sunday Surprise"] && looks.count > 13) {
        NSInteger day = [[NSCalendar currentCalendar] component:NSCalendarUnitDay fromDate:[NSDate date]];
        lk = looks[day % 13];
    }
    UIColor *bgColor = self.redNightMode ? [UIColor blackColor] : lk[@"bg"];
    UIColor *fg = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.92 alpha:1] : lk[@"fg"];
    UIColor *acc = self.redNightMode ? [HVDesignTokens redNightColorWithLuminance:0.80 alpha:1] : lk[@"accent"];
    self.view.backgroundColor = bgColor;

    NSDate *now = [NSDate date];
    NSDateFormatter *df = [NSDateFormatter new];
    df.dateFormat = @"EEEE";
    self.weekdayLabel.text = [df stringFromDate:now].uppercaseString;
    self.weekdayLabel.font = [UIFont fontWithName:@"MarkerFelt-Wide" size:32] ?: [UIFont systemFontOfSize:30 weight:UIFontWeightHeavy];
    self.weekdayLabel.textColor = fg;

    df.dateFormat = @"d";
    NSInteger dayNum = [[df stringFromDate:now] integerValue];
    self.dayNumberLabel.text = [df stringFromDate:now];
    self.dayNumberLabel.font = [UIFont systemFontOfSize:260 weight:UIFontWeightHeavy];
    self.dayNumberLabel.textColor = fg;

    // Original date mask image (colored with the look's foreground via template rendering).
    NSString *datePath = [[NSBundle mainBundle] pathForResource:[NSString stringWithFormat:@"SnoopyPoster/Dates/day%ld", (long)MAX(1, MIN(31, dayNum))] ofType:@"png"];
    UIImage *dateImg = datePath ? [UIImage imageWithContentsOfFile:datePath] : nil;
    if (dateImg) {
        self.dateMaskView.image = [dateImg imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
        self.dateMaskView.tintColor = [fg colorWithAlphaComponent:0.92];
        self.dateMaskView.hidden = NO;
        self.dayNumberLabel.hidden = YES;
    } else {
        self.dateMaskView.hidden = YES;
        self.dayNumberLabel.hidden = NO;
    }

    df.dateFormat = @"h:mm";
    self.timeSubLabel.text = [df stringFromDate:now];
    self.timeSubLabel.font = [UIFont monospacedDigitSystemFontOfSize:19 weight:UIFontWeightBold];
    self.timeSubLabel.textColor = [fg colorWithAlphaComponent:0.70];

    self.snoopyCanvas.fgColor = fg;
    self.snoopyCanvas.accentColor = acc;
    self.snoopyCanvas.sceneAction = self.config.styleIndex % 3;
    [self loadSnoopySceneForStyle:self.config.styleIndex];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat w = self.view.bounds.size.width, h = self.view.bounds.size.height;
    self.weekdayLabel.frame = CGRectMake(20, h * 0.08, w - 40, 44);
    self.dayNumberLabel.frame = CGRectMake(20, h * 0.16, w - 40, h * 0.64);
    self.snoopyCanvas.frame = self.view.bounds;
    // Date mask covers the 544x544 canvas as in the firmware (1088x1088 @2x rendition).
    self.dateMaskView.frame = self.view.bounds;
    self.frameView.frame = self.view.bounds;
    self.timeSubLabel.frame = CGRectMake(20, h - 42, w - 40, 24);
}

- (void)tickDisplayLinkWithTime:(float)time {
    self.snoopyCanvas.animTime = time;
    if (!self.usingOriginalFrames) [self.snoopyCanvas setNeedsDisplay];
    // suppertime timeline runs at 24 fps (0.041667 s per frame index).
    self.frameAccumulator += 1.0 / 24.0;
    if (self.frameAccumulator >= 0.041667) {
        self.frameAccumulator = 0.0;
        [self advanceSnoopyFrame];
    }
}

- (void)applyRedNightMode:(BOOL)redMode {
    [super applyRedNightMode:redMode];
    [self applyConfigAnimated:NO];
}

@end
