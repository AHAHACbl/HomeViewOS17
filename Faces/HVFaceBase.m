#import "HVFaceBase.h"

#pragma mark - HVMetalWallpaperView

@interface HVMetalWallpaperView ()
@property (nonatomic, strong, nullable) CAMetalLayer *metalLayer;
@property (nonatomic, strong) CAGradientLayer *fallbackGradient;
@end

@implementation HVMetalWallpaperView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.userInteractionEnabled = NO;
        _fallbackGradient = [CAGradientLayer layer];
        _fallbackGradient.colors = @[
            (id)[UIColor colorWithRed:0.32 green:0.28 blue:0.24 alpha:1].CGColor,
            (id)[UIColor colorWithRed:0.78 green:0.73 blue:0.68 alpha:1].CGColor
        ];
        [self.layer addSublayer:_fallbackGradient];

        if ([HVMetalEngine shared].isReady) {
            _metalLayer = [CAMetalLayer layer];
            _metalLayer.device = [HVMetalEngine shared].device;
            _metalLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
            _metalLayer.framebufferOnly = YES;
            _metalLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
            [self.layer addSublayer:_metalLayer];
        }
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.fallbackGradient.frame = self.bounds;
    if (self.metalLayer) {
        self.metalLayer.frame = self.bounds;
        CGFloat s = self.metalLayer.contentsScale;
        self.metalLayer.drawableSize = CGSizeMake(MAX(2, round(self.bounds.size.width * s)),
                                                  MAX(2, round(self.bounds.size.height * s)));
    }
}

- (void)renderFrameWithTime:(float)time {
    HVMetalEngine *eng = [HVMetalEngine shared];
    if (!eng.isReady || !self.metalLayer || !self.window) return;
    if (self.metalLayer.drawableSize.width < 2) return;
    eng.wallpaperStyle = self.wallpaperStyle;

    id<MTLRenderPipelineState> pso = [eng pipelineForFragment:@"hv_wallpaper_sculpt_fragment"
                                                  pixelFormat:self.metalLayer.pixelFormat
                                                     blending:NO];
    id<CAMetalDrawable> drawable = [self.metalLayer nextDrawable];
    if (!pso || !drawable) return;

    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = drawable.texture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;

    HVWallpaperUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)self.metalLayer.drawableSize.width, (float)self.metalLayer.drawableSize.height);
    u.time = time;
    u.style = (int32_t)self.wallpaperStyle;
    u.redNightMode = eng.redNightModeEnabled ? 1.0f : 0.0f;

    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentBytes:&u length:sizeof(u) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cmd presentDrawable:drawable];
    [cmd commit];
}

@end

#pragma mark - HVCameraFeedView

@interface HVCameraFeedView ()
@property (nonatomic, strong, nullable) UIImageView *photoView;
@property (nonatomic, strong) CAGradientLayer *bgGrad;
@property (nonatomic, strong) CAShapeLayer *horizonLayer;
@property (nonatomic, strong) UIView *livePill;
@property (nonatomic, strong) UIView *liveDot;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *timestampLabel;
@end

@implementation HVCameraFeedView

- (instancetype)initWithCamera:(HVHomeCamera *)camera {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _camera = camera;
        _showRoomOverlay = YES;
        self.clipsToBounds = YES;
        [HVDesignTokens applySquircleRadius:26.0 toLayer:self.layer];

        _bgGrad = [CAGradientLayer layer];
        _bgGrad.colors = @[(id)camera.skyColor.CGColor, (id)camera.groundColor.CGColor];
        _bgGrad.locations = @[@0.0, @0.62];
        [self.layer addSublayer:_bgGrad];

        // Original CameraFace.appex/Assets.car "Backyard" still (1088x1088) used as the live feed plate.
        NSString *photoPath = [[NSBundle mainBundle] pathForResource:@"CameraFace/backyard" ofType:@"png"];
        if (photoPath) {
            _photoView = [[UIImageView alloc] initWithImage:[UIImage imageWithContentsOfFile:photoPath]];
            _photoView.contentMode = UIViewContentModeScaleAspectFill;
            _photoView.clipsToBounds = YES;
            [self addSubview:_photoView];
        }

        _horizonLayer = [CAShapeLayer layer];
        _horizonLayer.fillColor = [UIColor colorWithWhite:0.08 alpha:0.35].CGColor;
        _horizonLayer.hidden = (_photoView != nil);
        [self.layer addSublayer:_horizonLayer];

        _livePill = [[UIView alloc] init];
        _livePill.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
        _livePill.layer.cornerRadius = 9.0;
        [self addSubview:_livePill];

        _liveDot = [[UIView alloc] initWithFrame:CGRectMake(6, 6, 6, 6)];
        _liveDot.backgroundColor = [UIColor systemRedColor];
        _liveDot.layer.cornerRadius = 3.0;
        [_livePill addSubview:_liveDot];

        UILabel *liveTxt = [[UILabel alloc] initWithFrame:CGRectMake(15, 0, 32, 18)];
        liveTxt.text = @"LIVE";
        liveTxt.font = [UIFont systemFontOfSize:9.5 weight:UIFontWeightBold];
        liveTxt.textColor = [UIColor whiteColor];
        [_livePill addSubview:liveTxt];

        _titleLabel = [[UILabel alloc] init];
        _titleLabel.text = camera.name;
        _titleLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.layer.shadowOpacity = 0.6;
        _titleLabel.layer.shadowRadius = 4;
        [self addSubview:_titleLabel];

        _timestampLabel = [[UILabel alloc] init];
        _timestampLabel.font = [UIFont monospacedDigitSystemFontOfSize:10.5 weight:UIFontWeightMedium];
        _timestampLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.85];
        [self addSubview:_timestampLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGRect b = self.bounds;
    self.bgGrad.frame = b;
    self.photoView.bounds = b;
    self.photoView.center = CGPointMake(b.size.width * 0.5, b.size.height * 0.5);
    self.livePill.frame = CGRectMake(10, 10, 48, 18);
    self.titleLabel.frame = CGRectMake(12, b.size.height - 28, b.size.width - 70, 20);
    self.timestampLabel.frame = CGRectMake(b.size.width - 66, b.size.height - 26, 56, 16);
    self.timestampLabel.textAlignment = NSTextAlignmentRight;
    self.titleLabel.hidden = !self.showRoomOverlay;
    self.timestampLabel.hidden = !self.showRoomOverlay;
    self.livePill.hidden = !self.showRoomOverlay;

    // Architectural porch/garden silhouette
    UIBezierPath *p = [UIBezierPath bezierPath];
    CGFloat midY = b.size.height * 0.60;
    [p moveToPoint:CGPointMake(0, b.size.height)];
    [p addLineToPoint:CGPointMake(0, midY)];
    [p addCurveToPoint:CGPointMake(b.size.width * 0.45, midY - 14)
         controlPoint1:CGPointMake(b.size.width * 0.15, midY - 18)
         controlPoint2:CGPointMake(b.size.width * 0.30, midY + 4)];
    [p addLineToPoint:CGPointMake(b.size.width * 0.60, midY - 28)];
    [p addLineToPoint:CGPointMake(b.size.width * 0.85, midY - 28)];
    [p addLineToPoint:CGPointMake(b.size.width, midY - 6)];
    [p addLineToPoint:CGPointMake(b.size.width, b.size.height)];
    [p closePath];
    self.horizonLayer.path = p.CGPath;
}

- (void)tickAnimationWithTime:(float)time {
    self.liveDot.alpha = 0.45 + 0.55 * sin(time * 3.5);
    if (self.photoView) {
        // Gentle live-camera pan/zoom over the original Backyard still; per-camera offset.
        NSUInteger seed = [self.camera.identifier hash] % 7;
        CGFloat zoom = 1.06 + 0.035 * sin(time * 0.35 + seed * 0.9);
        CGFloat tx = 8.0 * sin(time * 0.22 + seed);
        CGFloat ty = 6.0 * cos(time * 0.19 + seed * 1.3);
        self.photoView.transform = CGAffineTransformMakeTranslation(tx, ty);
        self.photoView.transform = CGAffineTransformScale(self.photoView.transform, zoom, zoom);
    }
    static NSDateFormatter *tf = nil;
    if (!tf) { tf = [NSDateFormatter new]; tf.dateFormat = @"HH:mm:ss"; }
    self.timestampLabel.text = [tf stringFromDate:[NSDate date]];
}

@end

#pragma mark - HVFaceViewController

@implementation HVFaceViewController

- (instancetype)initWithConfig:(HVFaceConfig *)config {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _config = config;
        _levelOfDetail = [HVDataEngine shared].levelOfDetail;
        _redNightMode = [HVDataEngine shared].redNightMode;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.view.clipsToBounds = YES;
}

- (void)applyConfigAnimated:(BOOL)animated {}
- (void)applyLevelOfDetail:(HVLevelOfDetail)lod animated:(BOOL)animated {
    self.levelOfDetail = lod;
}
- (void)applyRedNightMode:(BOOL)redMode {
    self.redNightMode = redMode;
}
- (void)tickDisplayLinkWithTime:(float)time {}

- (NSArray<NSString *> *)availableLookNames { return @[@"Default"]; }
- (NSArray<NSString *> *)availableStyleNames { return @[@"Standard"]; }
- (BOOL)supportsFontCustomization { return NO; }

@end
