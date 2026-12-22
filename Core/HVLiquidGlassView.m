#import "HVLiquidGlassView.h"
#import "HVFirmwareSound.h"

#pragma mark - HVGlassDisplayDriver

@interface HVGlassDisplayDriver ()
@property (nonatomic, strong) NSHashTable<HVLiquidGlassView *> *views;
@property (nonatomic, strong, nullable) CADisplayLink *displayLink;
@property (nonatomic, assign) CFTimeInterval startTime;
@property (nonatomic, assign) NSInteger frameCounter;
@end

@implementation HVGlassDisplayDriver

+ (instancetype)shared {
    static HVGlassDisplayDriver *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[HVGlassDisplayDriver alloc] init];
    });
    return inst;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _views = [NSHashTable weakObjectsHashTable];
        _startTime = CACurrentMediaTime();
        _displayLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick:)];
        if (@available(iOS 15.0, *)) {
            _displayLink.preferredFrameRateRange = CAFrameRateRangeMake(30, 60, 60);
        }
        [_displayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    }
    return self;
}

- (void)registerGlassView:(HVLiquidGlassView *)view {
    [self.views addObject:view];
}

- (void)unregisterGlassView:(HVLiquidGlassView *)view {
    [self.views removeObject:view];
}

- (void)requestImmediatePass {
    [self tick:self.displayLink];
}

static BOOL HVIsViewActuallyVisible(UIView *v) {
    if (!v.window || v.bounds.size.width < 2 || v.bounds.size.height < 2) return NO;
    UIView *cur = v;
    while (cur) {
        if (cur.hidden || cur.alpha < 0.02) return NO;
        UIView *sup = cur.superview;
        if (sup && sup.clipsToBounds) {
            // Respect scroll-view paging / clipping: pages parked outside their
            // scroll viewport must not consume Metal drawables.
            CGRect r = [cur convertRect:cur.bounds toView:sup];
            if (!CGRectIntersectsRect(r, sup.bounds)) return NO;
        }
        cur = sup;
    }
    CGRect inWin = [v convertRect:v.bounds toView:v.window];
    return CGRectIntersectsRect(inWin, v.window.bounds);
}

- (void)tick:(CADisplayLink *)link {
    self.frameCounter++;
    float t = (float)(CACurrentMediaTime() - self.startTime);
    // Update shared sculptural wallpaper backdrop every 2nd frame (30fps smooth silk drift, low GPU cost)
    if (self.frameCounter % 2 == 0) {
        [[HVMetalEngine shared] updateSharedWallpaperBackdropWithTime:t];
    }
    for (HVLiquidGlassView *v in self.views.allObjects) {
        if (!HVIsViewActuallyVisible(v)) continue;
        if (v.isPressed || v.renderInterval == 1) {
            [v renderGlassNow];
        } else if (v.renderInterval > 1 && (self.frameCounter % (NSInteger)v.renderInterval) == 0) {
            [v renderGlassNow];
        }
    }
}

@end

#pragma mark - HVLiquidGlassView

@interface HVLiquidGlassView ()
@property (nonatomic, strong) CAMetalLayer *metalLayer;
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong, nullable) UIVisualEffectView *fallbackBlurView;
@property (nonatomic, assign) CGFloat pressProgress;
@property (nonatomic, assign) CGPoint currentTouchUV;
@property (nonatomic, assign) NSInteger soundVariant;
@end

@implementation HVLiquidGlassView

- (instancetype)initWithFrame:(CGRect)frame {
    return [self initWithPreset:HVGlassPresetRegular cornerRadius:HVTileCornerRadius];
}

- (instancetype)initWithPreset:(HVGlassPreset)preset cornerRadius:(CGFloat)cornerRadius {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _preset = preset;
        _glassCornerRadius = cornerRadius;
        _circularity = (preset == HVGlassPresetLiveActivityPill || preset == HVGlassPresetHomeAffordance) ? 1.0 : 0.0;
        _interactivePressEffect = YES;
        _renderInterval = 2;
        _currentTouchUV = CGPointMake(0.5, 0.5);
        self.backgroundColor = [UIColor clearColor];
        self.opaque = NO;

        if ([HVMetalEngine shared].isReady) {
            _metalLayer = [CAMetalLayer layer];
            _metalLayer.device = [HVMetalEngine shared].device;
            _metalLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
            _metalLayer.framebufferOnly = YES;
            _metalLayer.maximumDrawableCount = 2;
            _metalLayer.opaque = NO;
            _metalLayer.backgroundColor = [UIColor clearColor].CGColor;
            _metalLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
            [self.layer addSublayer:_metalLayer];
        } else {
            // Graceful fallback when Metal is unavailable
            UIBlurEffectStyle style = (preset == HVGlassPresetDark || preset == HVGlassPresetControlCenterTile || preset == HVGlassPresetLiveActivityPill)
                ? UIBlurEffectStyleSystemUltraThinMaterialDark
                : UIBlurEffectStyleSystemUltraThinMaterialLight;
            _fallbackBlurView = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:style]];
            _fallbackBlurView.clipsToBounds = YES;
            [HVDesignTokens applySquircleRadius:cornerRadius toLayer:_fallbackBlurView.layer];
            _fallbackBlurView.layer.borderWidth = 1.0;
            _fallbackBlurView.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.35].CGColor;
            [self addSubview:_fallbackBlurView];
        }

        _contentView = [[UIView alloc] initWithFrame:CGRectZero];
        _contentView.backgroundColor = [UIColor clearColor];
        _contentView.clipsToBounds = YES;
        [HVDesignTokens applySquircleRadius:cornerRadius toLayer:_contentView.layer];
        [self addSubview:_contentView];

        [[HVGlassDisplayDriver shared] registerGlassView:self];
    }
    return self;
}

- (void)dealloc {
    [[HVGlassDisplayDriver shared] unregisterGlassView:self];
}

- (void)setGlassCornerRadius:(CGFloat)glassCornerRadius {
    _glassCornerRadius = glassCornerRadius;
    [HVDesignTokens applySquircleRadius:glassCornerRadius toLayer:self.contentView.layer];
    if (self.fallbackBlurView) {
        [HVDesignTokens applySquircleRadius:glassCornerRadius toLayer:self.fallbackBlurView.layer];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.contentView.frame = self.bounds;
    if (self.fallbackBlurView) {
        self.fallbackBlurView.frame = self.bounds;
    }
    if (self.metalLayer) {
        CGFloat pad = (self.preset == HVGlassPresetHomeAffordance) ? 0.0 : 10.0;
        CGRect mFrame = CGRectInset(self.bounds, -pad, -pad);
        self.metalLayer.frame = mFrame;
        CGFloat scale = self.metalLayer.contentsScale;
        CGSize pxSize = CGSizeMake(MAX(1.0, round(mFrame.size.width * scale)),
                                   MAX(1.0, round(mFrame.size.height * scale)));
        if (!CGSizeEqualToSize(self.metalLayer.drawableSize, pxSize)) {
            self.metalLayer.drawableSize = pxSize;
        }
        if (HVIsViewActuallyVisible(self)) {
            [self renderGlassNow];
        }
    }
}

- (BOOL)isPressed { return self.pressProgress > 0.01; }

- (void)setPressProgress:(CGFloat)progress touchUV:(CGPoint)uv {
    _pressProgress = progress;
    _currentTouchUV = uv;
    [self renderGlassNow];
}

- (void)playHomeFaceSoundPress:(BOOL)press {
    if (self.homeFaceSoundStyle.length == 0) return;
    if (press) self.soundVariant = 1 + (NSInteger)(arc4random_uniform(9));
    NSString *prefix = [self.homeFaceSoundStyle isEqualToString:@"Glass"] ? @"glass_" : @"";
    NSString *name = [NSString stringWithFormat:@"%@button_small_%@_%02ld.wav", prefix, press ? @"press" : @"release", (long)self.soundVariant];
    NSString *rel = [NSString stringWithFormat:@"HomeFace/%@/%@", self.homeFaceSoundStyle, name];
    [[HVFirmwareSound shared] playBundledSoundFile:rel volume:0.75f];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesBegan:touches withEvent:event];
    [self playHomeFaceSoundPress:YES];
    if (!self.interactivePressEffect) return;
    CGPoint pt = [touches.anyObject locationInView:self];
    CGPoint uv = CGPointMake(pt.x / MAX(self.bounds.size.width, 1.0), pt.y / MAX(self.bounds.size.height, 1.0));
    self.currentTouchUV = uv;
    self.pressProgress = 1.0;
    [HVDesignTokens animateWithSpring:[HVDesignTokens tilePressSpring] animations:^{
        self.transform = CGAffineTransformMakeScale(0.965, 0.965);
    } completion:nil];
    [self renderGlassNow];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesMoved:touches withEvent:event];
    if (!self.interactivePressEffect) return;
    CGPoint pt = [touches.anyObject locationInView:self];
    self.currentTouchUV = CGPointMake(pt.x / MAX(self.bounds.size.width, 1.0), pt.y / MAX(self.bounds.size.height, 1.0));
    [self renderGlassNow];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesEnded:touches withEvent:event];
    [self playHomeFaceSoundPress:NO];
    if (!self.interactivePressEffect) return;
    self.pressProgress = 0.0;
    [HVDesignTokens animateWithSpring:[HVDesignTokens tilePressSpring] animations:^{
        self.transform = CGAffineTransformIdentity;
    } completion:nil];
    [self renderGlassNow];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesCancelled:touches withEvent:event];
    [self playHomeFaceSoundPress:NO];
    if (!self.interactivePressEffect) return;
    self.pressProgress = 0.0;
    [HVDesignTokens animateWithSpring:[HVDesignTokens tilePressSpring] animations:^{
        self.transform = CGAffineTransformIdentity;
    } completion:nil];
    [self renderGlassNow];
}

- (void)renderGlassNow {
    HVMetalEngine *eng = [HVMetalEngine shared];
    if (!eng.isReady || !self.metalLayer || !HVIsViewActuallyVisible(self)) return;
    if (self.metalLayer.drawableSize.width < 2 || self.metalLayer.drawableSize.height < 2) return;

    id<MTLTexture> backdrop = self.customBackdropTexture ?: eng.sharedBackdropTexture;
    if (!backdrop) return;

    id<CAMetalDrawable> drawable = [self.metalLayer nextDrawable];
    if (!drawable) return;

    id<MTLRenderPipelineState> pso = [eng pipelineForFragment:@"hv_glass_qc_sdf_all"
                                                  pixelFormat:self.metalLayer.pixelFormat
                                                     blending:NO];
    if (!pso) return;

    CGSize mSize = self.metalLayer.bounds.size;
    CGSize glassSize = self.bounds.size;

    // Compute normalized backdrop UV rect matching this tile's exact screen location
    simd_float4 brect = simd_make_float4(0.0f, 0.0f, 1.0f, 1.0f);
    UIView *refView = self.backdropReferenceView ?: self.window;
    if (refView && refView.bounds.size.width > 1 && refView.bounds.size.height > 1) {
        CGRect inRef = [self convertRect:self.metalLayer.frame toView:refView];
        brect = simd_make_float4((float)(inRef.origin.x / refView.bounds.size.width),
                                 (float)(inRef.origin.y / refView.bounds.size.height),
                                 (float)(inRef.size.width / refView.bounds.size.width),
                                 (float)(inRef.size.height / refView.bounds.size.height));
    }

    // Recovered QuartzCore CA::OGL::Metal glass_background_sdf_all uniform set
    HVQCGlassParamsCPU q = [eng qcParamsForPreset:self.preset
                                         viewSize:mSize
                                        glassSize:glassSize
                                     cornerRadius:self.glassCornerRadius
                                        tintColor:self.glassTintColor
                                     backdropRect:brect
                                     circularity:(float)self.circularity];
    q.pressAmount = (float)self.pressProgress;
    q.touchUV = simd_make_float2((float)self.currentTouchUV.x, (float)self.currentTouchUV.y);

    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = drawable.texture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionClear;
    rpd.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;

    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentTexture:backdrop atIndex:0];
    [enc setFragmentBytes:&q length:sizeof(q) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cmd presentDrawable:drawable];
    [cmd commit];
}

@end

#pragma mark - HVGlassIconView

@interface HVGlassIconView ()
@property (nonatomic, strong) HVLiquidGlassView *glassPlate;
@property (nonatomic, strong) CAGradientLayer *iconGradient;
@property (nonatomic, strong) UIImageView *symbolView;
@property (nonatomic, strong) UIImageView *iconImageView;
@property (nonatomic, strong) UILabel *titleLabel;
@end

@implementation HVGlassIconView

- (instancetype)initWithAppID:(NSString *)appID
                        title:(NSString *)title
                       symbol:(NSString *)symbol
                 primaryColor:(UIColor *)primary
               secondaryColor:(UIColor *)secondary {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _appIdentifier = [appID copy];
        _appTitle = [title copy];
        _symbolName = [symbol copy];
        _primaryColor = primary;
        _secondaryColor = secondary;
        _customTintColor = [UIColor colorWithRed:0.32 green:0.64 blue:1.0 alpha:1.0];

        _glassPlate = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetClear cornerRadius:HVAppIconCornerRadius];
        _glassPlate.userInteractionEnabled = NO;
        _glassPlate.renderInterval = 0; // 25 drawer icons render on demand only (appearance, layout, touch)
        [self addSubview:_glassPlate];

        _iconGradient = [CAGradientLayer layer];
        _iconGradient.startPoint = CGPointMake(0.15, 0.0);
        _iconGradient.endPoint = CGPointMake(0.85, 1.0);
        [HVDesignTokens applySquircleRadius:HVAppIconCornerRadius toLayer:_iconGradient];
        [_glassPlate.contentView.layer addSublayer:_iconGradient];

        _symbolView = [[UIImageView alloc] init];
        _symbolView.contentMode = UIViewContentModeScaleAspectFit;
        [_glassPlate.contentView addSubview:_symbolView];

        _iconImageView = [[UIImageView alloc] init];
        _iconImageView.contentMode = UIViewContentModeScaleAspectFill;
        _iconImageView.clipsToBounds = YES;
        _iconImageView.hidden = YES;
        [_glassPlate.contentView addSubview:_iconImageView];

        _titleLabel = [[UILabel alloc] init];
        _titleLabel.text = title;
        _titleLabel.font = [UIFont systemFontOfSize:14.0 weight:UIFontWeightMedium]; // ElementView label size table 14/15/17/18/19/21
        _titleLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.94];
        _titleLabel.textAlignment = NSTextAlignmentCenter;
        _titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
        [self addSubview:_titleLabel];

        [self refreshAppearance];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat w = self.bounds.size.width;
    CGFloat iconSz = MIN(w, HVAppIconSize);
    self.glassPlate.frame = CGRectMake((w - iconSz) * 0.5, 0, iconSz, iconSz);
    self.iconGradient.frame = CGRectMake(0, 0, iconSz, iconSz);
    CGFloat symSz = iconSz * 0.52;
    self.symbolView.frame = CGRectMake((iconSz - symSz) * 0.5, (iconSz - symSz) * 0.5, symSz, symSz);
    self.iconImageView.frame = CGRectMake(0, 0, iconSz, iconSz);
    [HVDesignTokens applySquircleRadius:iconSz * 0.2237 toLayer:self.iconImageView.layer]; // tvOS icon squircle ~22.37%
    self.titleLabel.frame = CGRectMake(-4, iconSz + 1.0, w + 8, 20.0);
}

- (void)setIconImageResource:(NSString *)resource {
    if (_iconImageResource == resource) return;
    _iconImageResource = [resource copy];
    [self refreshAppearance];
}

- (void)refreshAppearance {
    UIImageSymbolConfiguration *cfg = [UIImageSymbolConfiguration configurationWithPointSize:30 weight:UIImageSymbolWeightSemibold];
    UIImage *img = [UIImage systemImageNamed:self.symbolName withConfiguration:cfg];
    self.symbolView.image = img;

    switch (self.appearanceMode) {
        case HVIconAppearanceDefault:
            self.iconGradient.hidden = NO;
            self.iconGradient.colors = @[(id)self.primaryColor.CGColor, (id)self.secondaryColor.CGColor];
            self.iconGradient.opacity = 0.88f;
            self.symbolView.tintColor = [UIColor whiteColor];
            self.glassPlate.preset = HVGlassPresetClear;
            self.glassPlate.glassTintColor = [UIColor colorWithWhite:1.0 alpha:0.06];
            break;
        case HVIconAppearanceDark:
            self.iconGradient.hidden = NO;
            self.iconGradient.colors = @[
                (id)[UIColor colorWithWhite:0.16 alpha:0.94].CGColor,
                (id)[UIColor colorWithWhite:0.06 alpha:0.96].CGColor
            ];
            self.iconGradient.opacity = 0.92f;
            self.symbolView.tintColor = self.primaryColor;
            self.glassPlate.preset = HVGlassPresetDark;
            self.glassPlate.glassTintColor = [UIColor colorWithWhite:0.05 alpha:0.50];
            break;
        case HVIconAppearanceClear:
            self.iconGradient.hidden = YES;
            self.symbolView.tintColor = [UIColor colorWithWhite:1.0 alpha:0.95];
            self.glassPlate.preset = HVGlassPresetClear;
            self.glassPlate.glassTintColor = [UIColor colorWithWhite:1.0 alpha:0.12];
            break;
        case HVIconAppearanceTinted:
            self.iconGradient.hidden = NO;
            self.iconGradient.colors = @[
                (id)[self.customTintColor colorWithAlphaComponent:0.30].CGColor,
                (id)[UIColor colorWithWhite:0.08 alpha:0.84].CGColor
            ];
            self.iconGradient.opacity = 0.90f;
            self.symbolView.tintColor = self.customTintColor;
            self.glassPlate.preset = HVGlassPresetTinted;
            self.glassPlate.glassTintColor = [self.customTintColor colorWithAlphaComponent:0.22];
            break;
    }
    // Original firmware icon artwork (if bundled) replaces the procedural symbol plate.
    UIImage *iconArt = nil;
    if (self.iconImageResource.length) {
        NSString *rel = self.iconImageResource;
        NSString *path = [[NSBundle mainBundle] pathForResource:rel ofType:@"png"];
        if (!path) path = [[NSBundle mainBundle] pathForResource:[@"Icons/" stringByAppendingString:rel] ofType:@"png"];
        if (path) iconArt = [UIImage imageWithContentsOfFile:path];
    }
    if (iconArt) {
        self.iconImageView.image = iconArt;
        self.iconImageView.hidden = NO;
        self.symbolView.hidden = YES;
        self.iconGradient.hidden = YES;
        switch (self.appearanceMode) {
            case HVIconAppearanceDefault:
                self.iconImageView.alpha = 1.0;
                self.iconImageView.layer.compositingFilter = nil;
                break;
            case HVIconAppearanceDark:
                self.iconImageView.alpha = 0.82;
                self.iconImageView.layer.compositingFilter = @"plusD";
                break;
            case HVIconAppearanceClear:
                self.iconImageView.alpha = 0.90;
                self.iconImageView.layer.compositingFilter = nil;
                break;
            case HVIconAppearanceTinted:
                self.iconImageView.alpha = 0.92;
                self.iconImageView.layer.compositingFilter = @"colorBurn";
                break;
        }
    } else {
        self.iconImageView.hidden = YES;
        self.symbolView.hidden = NO;
        if (self.appearanceMode == HVIconAppearanceDark) self.iconGradient.hidden = NO;
    }
    [self.glassPlate renderGlassNow];
}

- (void)setHighlighted:(BOOL)highlighted {
    [super setHighlighted:highlighted];
    [HVDesignTokens animateWithSpring:[HVDesignTokens tilePressSpring] animations:^{
        self.transform = highlighted ? CGAffineTransformMakeScale(0.90, 0.90) : CGAffineTransformIdentity;
    } completion:nil];
    [self.glassPlate setPressProgress:(highlighted ? 1.0 : 0.0) touchUV:CGPointMake(0.5, 0.5)];
}

@end
