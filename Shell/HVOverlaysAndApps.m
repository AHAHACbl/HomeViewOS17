#import "HVOverlaysAndApps.h"
#import "HVFirmwareSound.h"
#import "HVNativeApps.h"
#import "HVFullApps.h"
#import "HVWidgetSystem.h"

#pragma mark - HVLiveActivityPillView (Slice 4)

@interface HVLiveActivityPillView ()
@property (nonatomic, strong) HVLiquidGlassView *glassPill;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *valueLabel;
@property (nonatomic, strong) UIButton *actionBtn;
@property (nonatomic, strong) UIButton *openBtn;
@property (nonatomic, assign) BOOL isExpanded;
@property (nonatomic, copy) NSString *currentAppID;
@end

@implementation HVLiveActivityPillView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        _currentAppID = @"timers";

        _glassPill = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetLiveActivityPill cornerRadius:22.0];
        [self addSubview:_glassPill];

        _iconView = [UIImageView new];
        _iconView.contentMode = UIViewContentModeScaleAspectFit;
        _iconView.tintColor = [UIColor systemOrangeColor];
        [_glassPill.contentView addSubview:_iconView];

        _titleLabel = [UILabel new];
        _titleLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
        _titleLabel.textColor = [UIColor whiteColor];
        [_glassPill.contentView addSubview:_titleLabel];

        _valueLabel = [UILabel new];
        _valueLabel.font = [UIFont monospacedDigitSystemFontOfSize:14 weight:UIFontWeightBold];
        _valueLabel.textColor = [UIColor systemOrangeColor];
        _valueLabel.textAlignment = NSTextAlignmentRight;
        [_glassPill.contentView addSubview:_valueLabel];

        _actionBtn = [UIButton buttonWithType:UIButtonTypeSystem];
        _actionBtn.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightBold];
        _actionBtn.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.18];
        [_actionBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [HVDesignTokens applySquircleRadius:14.0 toLayer:_actionBtn.layer];
        [_actionBtn addTarget:self action:@selector(handleQuickAction) forControlEvents:UIControlEventTouchUpInside];
        [_glassPill.contentView addSubview:_actionBtn];

        _openBtn = [UIButton buttonWithType:UIButtonTypeSystem];
        [_openBtn setTitle:@"Open" forState:UIControlStateNormal];
        _openBtn.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightBold];
        _openBtn.backgroundColor = [UIColor colorWithRed:1.0 green:0.58 blue:0.08 alpha:0.85];
        [_openBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [HVDesignTokens applySquircleRadius:14.0 toLayer:_openBtn.layer];
        [_openBtn addTarget:self action:@selector(handleOpenApp) forControlEvents:UIControlEventTouchUpInside];
        [_glassPill.contentView addSubview:_openBtn];

        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(toggleExpand)];
        [self addGestureRecognizer:tap];

        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(onUpdate) name:HVDataEngineDidUpdateNotification object:nil];
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(onUpdate) name:HVDataEngineTimerTickNotification object:nil];
        [self refreshStateAnimated:NO];
    }
    return self;
}

- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; }
- (void)onUpdate { [self refreshStateAnimated:YES]; }

- (void)toggleExpand {
    self.isExpanded = !self.isExpanded;
    [HVDesignTokens animateWithSpring:[HVDesignTokens liveActivityMorphSpring] animations:^{
        [self layoutPillFrame];
    } completion:nil];
}

- (void)handleQuickAction {
    HVDataEngine *d = [HVDataEngine shared];
    if ([self.currentAppID isEqualToString:@"timers"]) {
        HVTimerItem *t = [d activeRunningTimer] ?: d.timers.firstObject;
        if (t) [d toggleTimer:t];
    } else if ([self.currentAppID isEqualToString:@"checkin"]) {
        [d cancelCheckIn];
    } else if ([self.currentAppID isEqualToString:@"music"]) {
        [d toggleMusicPlayback];
    } else if ([self.currentAppID isEqualToString:@"soundscapes"]) {
        [d stopSoundscape];
    }
}

- (void)handleOpenApp {
    self.isExpanded = NO;
    [self layoutPillFrame];
    if (self.onOpenApp) self.onOpenApp(self.currentAppID);
}

- (void)refreshStateAnimated:(BOOL)animated {
    HVDataEngine *d = [HVDataEngine shared];
    HVTimerItem *running = [d activeRunningTimer];
    BOOL shouldShow = (running != nil || d.checkInActive || d.isMusicPlaying || d.isSoundscapePlaying);

    if (d.checkInActive && d.checkInArrivalDate) {
        self.currentAppID = @"checkin";
        NSInteger secs = MAX(0, (NSInteger)ceil([d.checkInArrivalDate timeIntervalSinceNow]));
        self.iconView.image = [UIImage systemImageNamed:@"figure.walk.motion"];
        self.iconView.tintColor = [UIColor systemBlueColor];
        self.titleLabel.text = [NSString stringWithFormat:@"Check In · %@", d.checkInDestination];
        self.valueLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)(secs / 60), (long)(secs % 60)];
        self.valueLabel.textColor = [UIColor systemBlueColor];
        [self.actionBtn setTitle:@"Cancel" forState:UIControlStateNormal];
    } else if (running) {
        self.currentAppID = @"timers";
        NSInteger rem = (NSInteger)ceil(running.remaining);
        self.iconView.image = [UIImage systemImageNamed:@"timer"];
        self.iconView.tintColor = [UIColor systemOrangeColor];
        self.titleLabel.text = running.label;
        self.valueLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)(rem / 60), (long)(rem % 60)];
        self.valueLabel.textColor = [UIColor systemOrangeColor];
        [self.actionBtn setTitle:@"Pause" forState:UIControlStateNormal];
    } else if (d.isMusicPlaying) {
        self.currentAppID = @"music";
        self.iconView.image = [UIImage systemImageNamed:@"music.note"];
        self.iconView.tintColor = [UIColor systemPinkColor];
        self.titleLabel.text = d.nowPlayingTitle;
        self.valueLabel.text = @"Playing";
        self.valueLabel.textColor = [UIColor systemPinkColor];
        [self.actionBtn setTitle:@"Pause" forState:UIControlStateNormal];
    } else if (d.isSoundscapePlaying) {
        self.currentAppID = @"soundscapes";
        NSDictionary *sc = d.soundscapes[d.activeSoundscapeIndex % d.soundscapes.count];
        self.iconView.image = [UIImage systemImageNamed:sc[@"symbol"]];
        self.iconView.tintColor = sc[@"color"];
        self.titleLabel.text = sc[@"title"];
        self.valueLabel.text = @"Ambient";
        self.valueLabel.textColor = sc[@"color"];
        [self.actionBtn setTitle:@"Stop" forState:UIControlStateNormal];
    }

    if (!shouldShow) self.isExpanded = NO;
    void (^apply)(void) = ^{
        self.alpha = shouldShow ? 1.0 : 0.0;
        self.transform = shouldShow ? CGAffineTransformIdentity : CGAffineTransformMakeTranslation(0, -18);
        [self layoutPillFrame];
    };
    if (animated) {
        [HVDesignTokens animateWithSpring:[HVDesignTokens liveActivityMorphSpring] animations:apply completion:nil];
    } else {
        apply();
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self layoutPillFrame];
}

- (void)layoutPillFrame {
    CGFloat w = self.bounds.size.width;
    // Compact Live Activity pill (ug_49): top-center dark capsule ~92x31 pt with orange glyph + time.
    CGFloat pillW = self.isExpanded ? MIN(w - 28.0, 320.0) : 92.0;
    CGFloat pillH = self.isExpanded ? 88.0 : 31.0;
    self.glassPill.frame = CGRectMake((w - pillW) * 0.5, self.isExpanded ? 6.0 : 8.0, pillW, pillH);
    self.glassPill.glassCornerRadius = self.isExpanded ? 28.0 : 15.5;
    self.glassPill.circularity = self.isExpanded ? 0.0 : 1.0;
    self.glassPill.glassTintColor = [UIColor colorWithWhite:0.06 alpha:0.72];

    if (self.isExpanded) {
        self.titleLabel.hidden = NO;
        self.iconView.frame = CGRectMake(14, 9, 20, 20);
        self.titleLabel.frame = CGRectMake(40, 9, pillW - 118, 20);
        self.valueLabel.textAlignment = NSTextAlignmentRight;
        self.valueLabel.frame = CGRectMake(pillW - 96, 9, 82, 20);
    } else {
        self.titleLabel.hidden = YES;
        self.iconView.frame = CGRectMake(11, 7, 17, 17);
        self.valueLabel.textAlignment = NSTextAlignmentLeft;
        self.valueLabel.font = [UIFont monospacedDigitSystemFontOfSize:16 weight:UIFontWeightSemibold];
        self.valueLabel.frame = CGRectMake(32, 5, pillW - 40, 21);
    }
    self.actionBtn.hidden = !self.isExpanded;
    self.openBtn.hidden = !self.isExpanded;
    if (self.isExpanded) {
        CGFloat bw = (pillW - 38.0) * 0.5;
        self.actionBtn.frame = CGRectMake(14, 46, bw, 30);
        self.openBtn.frame = CGRectMake(24 + bw, 46, bw, 30);
    }
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    if (self.alpha < 0.05) return nil;
    CGPoint p = [self convertPoint:point toView:self.glassPill];
    if (CGRectContainsPoint(self.glassPill.bounds, p)) {
        return [super hitTest:point withEvent:event];
    }
    return nil;
}

@end

#pragma mark - HVSiriOverlayView (reference ug_41: Siri activation face with glass orb)

@interface HVSiriOverlayView ()
@property (nonatomic, assign, readwrite) BOOL isActive;
@property (nonatomic, strong) UIImageView *faceView;
@end

@implementation HVSiriOverlayView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.hidden = YES;
        self.alpha = 0.0;
        _faceView = [[UIImageView alloc] init];
        NSString *path = [[NSBundle mainBundle] pathForResource:@"RefAssets/sc_siriface" ofType:@"png"];
        if (path) _faceView.image = [UIImage imageWithContentsOfFile:path];
        _faceView.contentMode = UIViewContentModeScaleToFill;
        [self addSubview:_faceView];
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismiss)];
        [self addGestureRecognizer:tap];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.faceView.frame = self.bounds;
}

- (void)presentWithPrompt:(nullable NSString *)initialPrompt {
    (void)initialPrompt;
    [[HVFirmwareSound shared] playUISound:@"focus_change_small" volume:0.6f];
    self.isActive = YES;
    self.hidden = NO;
    self.alpha = 0.0;
    [UIView animateWithDuration:0.25 animations:^{ self.alpha = 1.0; }];
}

- (void)dismiss {
    if (!self.isActive) return;
    self.isActive = NO;
    [UIView animateWithDuration:0.22 animations:^{ self.alpha = 0.0; } completion:^(BOOL finished) {
        self.hidden = YES;
        if (self.onDismiss) self.onDismiss();
    }];
}

- (void)tickWithTime:(float)time { (void)time; }

@end

@interface HVCerberusFaceGlyph : UIView
@property (nonatomic, assign) CGFloat blinkAmount;
@end
@implementation HVCerberusFaceGlyph
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) self.backgroundColor = [UIColor clearColor];
    return self;
}
- (void)drawRect:(CGRect)rect {
    // Reimplements Cerberus.app/FaceAnimationDark.ca vector Face ID glyph with blinking eyes!
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    [[UIColor whiteColor] setStroke];
    [[UIColor whiteColor] setFill];
    CGFloat w = rect.size.width, h = rect.size.height;
    UIBezierPath *frame = [UIBezierPath bezierPathWithRoundedRect:CGRectInset(rect, 8, 8) cornerRadius:w * 0.26];
    frame.lineWidth = 6.0;
    [frame stroke];

    CGFloat eyeH = MAX(3.0, 18.0 * (1.0 - self.blinkAmount));
    UIBezierPath *lEye = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(w * 0.30, h * 0.34 + (18.0 - eyeH) * 0.5, 9, eyeH) cornerRadius:4.5];
    UIBezierPath *rEye = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(w * 0.70 - 9, h * 0.34 + (18.0 - eyeH) * 0.5, 9, eyeH) cornerRadius:4.5];
    [lEye fill]; [rEye fill];

    // Nose & smile
    UIBezierPath *smile = [UIBezierPath bezierPath];
    [smile moveToPoint:CGPointMake(w * 0.34, h * 0.65)];
    [smile addQuadCurveToPoint:CGPointMake(w * 0.66, h * 0.65) controlPoint:CGPointMake(w * 0.50, h * 0.77)];
    smile.lineWidth = 5.0; smile.lineCapStyle = kCGLineCapRound;
    [smile stroke];
}
@end

@interface HVCerberusShroudView ()
@property (nonatomic, strong, nullable) CAMetalLayer *metalLayer;
@property (nonatomic, strong) HVCerberusFaceGlyph *faceGlyph;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subLabel;
@property (nonatomic, strong) UIStackView *profileButtons;
@end

@implementation HVCerberusShroudView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.hidden = YES;
        self.alpha = 0.0;
        self.backgroundColor = [UIColor colorWithWhite:0.04 alpha:0.90];
        if ([HVMetalEngine shared].isReady) {
            _metalLayer = [CAMetalLayer layer];
            _metalLayer.device = [HVMetalEngine shared].device;
            _metalLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
            _metalLayer.opaque = NO;
            _metalLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
            [self.layer addSublayer:_metalLayer];
        }
        _faceGlyph = [[HVCerberusFaceGlyph alloc] init];
        [self addSubview:_faceGlyph];

        _titleLabel = [UILabel new];
        _titleLabel.text = @"Personal Requests Shrouded";
        _titleLabel.font = [UIFont systemFontOfSize:22 weight:UIFontWeightBold];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.textAlignment = NSTextAlignmentCenter;
        [self addSubview:_titleLabel];

        _subLabel = [UILabel new];
        _subLabel.text = @"Cerberus Face Recognition • Tap a profile to recognize & unlock";
        _subLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];
        _subLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.72];
        _subLabel.textAlignment = NSTextAlignmentCenter;
        _subLabel.numberOfLines = 2;
        [self addSubview:_subLabel];

        _profileButtons = [[UIStackView alloc] init];
        _profileButtons.axis = UILayoutConstraintAxisHorizontal;
        _profileButtons.spacing = 12;
        _profileButtons.distribution = UIStackViewDistributionFillEqually;
        [self addSubview:_profileButtons];

        NSArray<HVUserProfile *> *profs = [HVDataEngine shared].profiles;
        for (NSInteger i = 0; i < (NSInteger)profs.count; i++) {
            UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
            b.tag = i;
            [b setTitle:profs[i].displayName forState:UIControlStateNormal];
            b.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightBold];
            b.backgroundColor = [profs[i].avatarColor colorWithAlphaComponent:0.85];
            [b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
            [HVDesignTokens applySquircleRadius:18.0 toLayer:b.layer];
            [b addTarget:self action:@selector(unlockWithProfile:) forControlEvents:UIControlEventTouchUpInside];
            [_profileButtons addArrangedSubview:b];
        }
    }
    return self;
}

- (void)unlockWithProfile:(UIButton *)btn {
    [[HVDataEngine shared] selectProfileAtIndex:btn.tag];
    [HVDataEngine shared].privacyShroudLocked = NO;
    [[HVDataEngine shared] notifySystemStateChanged];
    [self dismissShroud];
}

- (void)presentShroud {
    self.hidden = NO;
    [UIView animateWithDuration:0.30 animations:^{ self.alpha = 1.0; }];
}

- (void)dismissShroud {
    [UIView animateWithDuration:0.28 animations:^{ self.alpha = 0.0; } completion:^(BOOL f) {
        self.hidden = YES;
        if (self.onUnlocked) self.onUnlocked();
    }];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat w = self.bounds.size.width, h = self.bounds.size.height;
    if (self.metalLayer) {
        self.metalLayer.frame = self.bounds;
        CGFloat s = self.metalLayer.contentsScale;
        self.metalLayer.drawableSize = CGSizeMake(MAX(2, round(w * s)), MAX(2, round(h * s)));
    }
    self.faceGlyph.frame = CGRectMake((w - 112) * 0.5, h * 0.24, 112, 112);
    self.titleLabel.frame = CGRectMake(24, h * 0.52, w - 48, 30);
    self.subLabel.frame = CGRectMake(32, h * 0.58, w - 64, 38);
    self.profileButtons.frame = CGRectMake(40, h * 0.72, w - 80, 44);
}

- (void)tickWithTime:(float)time {
    if (self.hidden) return;
    // Blink every 3 seconds matching Cerberus main.caml duration=3 keyTimes=[0, 0.05, 0.1]
    float cyc = fmodf(time, 3.0f);
    self.faceGlyph.blinkAmount = (cyc < 0.18f) ? sinf((cyc / 0.18f) * (float)M_PI) : 0.0f;
    [self.faceGlyph setNeedsDisplay];

    HVMetalEngine *eng = [HVMetalEngine shared];
    if (!eng.isReady || !self.metalLayer) return;
    id<MTLRenderPipelineState> pso = [eng pipelineForFragment:@"hv_shockwave_cerberus_fragment" pixelFormat:MTLPixelFormatBGRA8Unorm blending:YES];
    id<CAMetalDrawable> d = [self.metalLayer nextDrawable];
    if (!pso || !d) return;
    HVShockwaveUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)self.bounds.size.width, (float)self.bounds.size.height);
    u.time = time; u.progress = 0.5f; u.mode = 1.0f;
    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = d.texture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionClear;
    rpd.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentBytes:&u length:sizeof(u) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cmd presentDrawable:d];
    [cmd commit];
}

@end

#pragma mark - HVHandoffAndBannerLayer (Slice 5 & 8)

@interface HVHandoffAndBannerLayer ()
@property (nonatomic, strong, nullable) CAMetalLayer *waveLayer;
@property (nonatomic, strong) HVLiquidGlassView *bannerGlass;
@property (nonatomic, strong) UIImageView *bannerIcon;
@property (nonatomic, strong) UILabel *bannerTitle;
@property (nonatomic, strong) UILabel *bannerSub;
@property (nonatomic, assign) float shockwaveStart;
@property (nonatomic, assign) BOOL shockwaveRunning;
@end

@implementation HVHandoffAndBannerLayer

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.userInteractionEnabled = NO;
        self.backgroundColor = [UIColor clearColor];
        if ([HVMetalEngine shared].isReady) {
            _waveLayer = [CAMetalLayer layer];
            _waveLayer.device = [HVMetalEngine shared].device;
            _waveLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
            _waveLayer.opaque = NO;
            _waveLayer.hidden = YES;
            _waveLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
            [self.layer addSublayer:_waveLayer];
        }
        _bannerGlass = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetDark cornerRadius:24.0];
        _bannerGlass.alpha = 0.0;
        [self addSubview:_bannerGlass];

        _bannerIcon = [UIImageView new]; _bannerIcon.tintColor = [UIColor whiteColor]; _bannerIcon.contentMode = UIViewContentModeScaleAspectFit;
        _bannerTitle = [UILabel new]; _bannerTitle.font = [UIFont systemFontOfSize:14 weight:UIFontWeightBold]; _bannerTitle.textColor = [UIColor whiteColor];
        _bannerSub = [UILabel new]; _bannerSub.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium]; _bannerSub.textColor = [UIColor colorWithWhite:1.0 alpha:0.75];
        [_bannerGlass.contentView addSubview:_bannerIcon];
        [_bannerGlass.contentView addSubview:_bannerTitle];
        [_bannerGlass.contentView addSubview:_bannerSub];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat w = self.bounds.size.width;
    if (self.waveLayer) {
        self.waveLayer.frame = self.bounds;
        CGFloat s = self.waveLayer.contentsScale;
        self.waveLayer.drawableSize = CGSizeMake(MAX(2, round(w * s)), MAX(2, round(self.bounds.size.height * s)));
    }
    CGFloat bw = MIN(w - 40.0, 320.0);
    self.bannerGlass.frame = CGRectMake((w - bw) * 0.5, 52.0, bw, 56.0);
    self.bannerIcon.frame = CGRectMake(16, 15, 26, 26);
    self.bannerTitle.frame = CGRectMake(52, 10, bw - 68, 18);
    self.bannerSub.frame = CGRectMake(52, 29, bw - 68, 16);
}

- (void)triggerHandoffShockwaveWithTitle:(NSString *)title subtitle:(NSString *)subtitle {
    [[HVFirmwareSound shared] playUISound:@"home_device_notification" volume:0.8f];
    self.shockwaveStart = [HVMetalEngine shared].elapsedTime;
    self.shockwaveRunning = YES;
    self.waveLayer.hidden = NO;
    [self showBannerWithTitle:title subtitle:subtitle symbol:@"iphone.radiowaves.left.and.right"];
}

- (void)showBannerWithTitle:(NSString *)title subtitle:(NSString *)subtitle symbol:(NSString *)symbol {
    self.bannerIcon.image = [UIImage systemImageNamed:symbol];
    self.bannerTitle.text = title;
    self.bannerSub.text = subtitle;
    self.bannerGlass.transform = CGAffineTransformMakeTranslation(0, -30);
    [HVDesignTokens animateWithSpring:[HVDesignTokens liveActivityMorphSpring] animations:^{
        self.bannerGlass.alpha = 1.0;
        self.bannerGlass.transform = CGAffineTransformIdentity;
    } completion:nil];
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hideBanner) object:nil];
    [self performSelector:@selector(hideBanner) withObject:nil afterDelay:2.8];
}

- (void)hideBanner {
    [UIView animateWithDuration:0.25 animations:^{
        self.bannerGlass.alpha = 0.0;
        self.bannerGlass.transform = CGAffineTransformMakeTranslation(0, -24);
    }];
}

- (void)tickWithTime:(float)time {
    if (!self.shockwaveRunning || !self.waveLayer) return;
    float prog = (time - self.shockwaveStart) / 1.15f;
    if (prog >= 1.0f) {
        self.shockwaveRunning = NO;
        self.waveLayer.hidden = YES;
        return;
    }
    HVMetalEngine *eng = [HVMetalEngine shared];
    id<MTLRenderPipelineState> pso = [eng pipelineForFragment:@"hv_shockwave_cerberus_fragment" pixelFormat:MTLPixelFormatBGRA8Unorm blending:YES];
    id<CAMetalDrawable> d = [self.waveLayer nextDrawable];
    if (!pso || !d) return;
    HVShockwaveUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)self.bounds.size.width, (float)self.bounds.size.height);
    u.time = time; u.progress = prog; u.mode = 0.0f;
    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = d.texture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionClear;
    rpd.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentBytes:&u length:sizeof(u) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cmd presentDrawable:d];
    [cmd commit];
}

@end

#pragma mark - Squircle Timer Ring (Exact Timers.app 60-Tick Perimeter Bezel)

@interface HVSquircleTimerRingView : UIView
@property (nonatomic, assign) CGFloat progress;
@end
@implementation HVSquircleTimerRingView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) self.backgroundColor = [UIColor clearColor];
    return self;
}
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) return;
    CGFloat w = rect.size.width, h = rect.size.height;
    CGFloat cx = w * 0.5, cy = h * 0.5;
    CGFloat rx = w * 0.44, ry = h * 0.44;
    int total = 60;
    int lit = (int)round(self.progress * total);
    for (int i = 0; i < total; i++) {
        // Superellipse perimeter mapping (n=5 continuous squircle matching Apple HomeView Timers.app!)
        double theta = (double)i * (M_PI * 2.0 / total) - M_PI_2;
        double ct = cos(theta), st = sin(theta);
        double p = 2.0 / 5.0;
        double px = (ct >= 0 ? 1.0 : -1.0) * pow(fabs(ct), p);
        double py = (st >= 0 ? 1.0 : -1.0) * pow(fabs(st), p);
        CGPoint outer = CGPointMake(cx + px * rx, cy + py * ry);
        CGPoint inner = CGPointMake(cx + px * (rx - 20.0), cy + py * (ry - 20.0));
        BOOL active = (i < lit);
        UIColor *col = active ? [UIColor colorWithRed:1.0 green:0.56 blue:0.06 alpha:1.0]
                              : [UIColor colorWithRed:0.32 green:0.18 blue:0.04 alpha:0.55];
        CGContextSetStrokeColorWithColor(ctx, col.CGColor);
        CGContextSetLineWidth(ctx, 5.2);
        CGContextSetLineCap(ctx, kCGLineCapRound);
        CGContextMoveToPoint(ctx, inner.x, inner.y);
        CGContextAddLineToPoint(ctx, outer.x, outer.y);
        CGContextStrokePath(ctx);
    }
}
@end

#pragma mark - HVAppHostViewController (Slice 2: All Full-Screen Hosted HomeView Apps)

@interface HVAppHostViewController ()
@property (nonatomic, copy) NSString *appIdentifier;
@property (nonatomic, strong) UIScrollView *bodyScroll;
@property (nonatomic, strong) UILabel *navTitleLabel;
@property (nonatomic, strong) UIButton *closeButton;
@property (nonatomic, strong, nullable) HVSquircleTimerRingView *timerRing;
@property (nonatomic, strong, nullable) UILabel *timerBigLabel;
@property (nonatomic, strong, nullable) UILabel *timerSubLabel;
@property (nonatomic, strong, nullable) CAMetalLayer *soundscapeMetalLayer;
@property (nonatomic, assign) NSInteger selectedRecipeIndex;
@property (nonatomic, strong, nullable) HVNativeAppViewController *nativeAppVC;
@property (nonatomic, strong, nullable) HVFullAppViewController *fullAppVC;
@end

@implementation HVAppHostViewController

- (instancetype)initWithAppIdentifier:(NSString *)appID {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _appIdentifier = [appID copy];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.05 alpha:1.0];

    // Full-bleed apps rebuilt from the official HomeView user-guide screens (Home, Timers, Music).
    if ([HVFullAppFactory supportsAppIdentifier:self.appIdentifier]) {
        HVFullAppViewController *vc = [HVFullAppFactory appForIdentifier:self.appIdentifier];
        if (vc) {
            __weak typeof(self) weakSelf = self;
            vc.onClose = ^{ if (weakSelf.onDismiss) weakSelf.onDismiss(); };
            vc.onOpenApp = ^(NSString *appID) { if (weakSelf.onDismiss) weakSelf.onDismiss(); };
            vc.onTriggerSiri = ^(NSString *prompt) { if (weakSelf.onTriggerSiri) weakSelf.onTriggerSiri(prompt); };
            [self addChildViewController:vc];
            vc.view.frame = self.view.bounds;
            vc.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
            [self.view addSubview:vc.view];
            [vc didMoveToParentViewController:self];
            self.fullAppVC = vc;
            return;
        }
    }

    // Rich native app controllers (Intercom, Check In, FaceTime, Find My, Messages,
    // Photos, Cameras, Sing, TV, Mirror, Safari) take over the whole stage.
    if ([HVNativeAppFactory supportsAppIdentifier:self.appIdentifier]) {
        HVNativeAppViewController *vc = [HVNativeAppFactory nativeAppForIdentifier:self.appIdentifier];
        if (vc) {
            __weak typeof(self) weakSelf = self;
            vc.onClose = ^{ if (weakSelf.onDismiss) weakSelf.onDismiss(); };
            vc.onOpenApp = ^(NSString *appID) { if (weakSelf.onDismiss) weakSelf.onDismiss(); };
            vc.onTriggerSiri = ^(NSString *prompt) { if (weakSelf.onTriggerSiri) weakSelf.onTriggerSiri(prompt); };
            [self addChildViewController:vc];
            vc.view.frame = self.view.bounds;
            vc.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
            [self.view addSubview:vc.view];
            [vc didMoveToParentViewController:self];
            self.nativeAppVC = vc;
            return;
        }
    }

    if ([self.appIdentifier isEqualToString:@"soundscapes"] && [HVMetalEngine shared].isReady) {
        _soundscapeMetalLayer = [CAMetalLayer layer];
        _soundscapeMetalLayer.device = [HVMetalEngine shared].device;
        _soundscapeMetalLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
        _soundscapeMetalLayer.contentsScale = MIN([UIScreen mainScreen].scale, 2.0);
        [self.view.layer addSublayer:_soundscapeMetalLayer];
    }

    _bodyScroll = [[UIScrollView alloc] initWithFrame:CGRectZero];
    _bodyScroll.alwaysBounceVertical = YES;
    [self.view addSubview:_bodyScroll];

    _closeButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_closeButton setImage:[UIImage systemImageNamed:@"xmark" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:16 weight:UIImageSymbolWeightBold]] forState:UIControlStateNormal];
    _closeButton.tintColor = [UIColor whiteColor];
    _closeButton.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.18];
    _closeButton.layer.cornerRadius = 19.0;
    [_closeButton addTarget:self action:@selector(dismissSelf) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:_closeButton];

    _navTitleLabel = [UILabel new];
    _navTitleLabel.font = [UIFont systemFontOfSize:20 weight:UIFontWeightBold];
    _navTitleLabel.textColor = [UIColor whiteColor];
    _navTitleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:_navTitleLabel];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(rebuildAppUI) name:HVDataEngineDidUpdateNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(onTimerTick) name:HVDataEngineTimerTickNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(rebuildAppUI) name:HVDataEngineSystemStateDidChangeNotification object:nil];
    [self rebuildAppUI];
}

- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; }
- (void)dismissSelf { if (self.onDismiss) self.onDismiss(); }

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect b = self.view.bounds;
    if (self.fullAppVC) {
        self.fullAppVC.view.frame = b;
        return;
    }
    if (self.nativeAppVC) {
        self.nativeAppVC.view.frame = b;
        return;
    }
    if (self.soundscapeMetalLayer) {
        self.soundscapeMetalLayer.frame = b;
        CGFloat s = self.soundscapeMetalLayer.contentsScale;
        self.soundscapeMetalLayer.drawableSize = CGSizeMake(MAX(2, round(b.size.width * s)), MAX(2, round(b.size.height * s)));
    }
    self.closeButton.frame = CGRectMake(48, 24, 36, 36);
    self.navTitleLabel.frame = CGRectMake(92, 26, b.size.width - 184, 30);
    self.bodyScroll.frame = CGRectMake(0, 66, b.size.width, b.size.height - 66);
    [self rebuildAppUI];
}

- (void)onTimerTick {
    if ([self.appIdentifier isEqualToString:@"timers"] && self.timerBigLabel) {
        HVTimerItem *t = [HVDataEngine shared].timers.firstObject;
        if (t) {
            NSInteger rem = (NSInteger)ceil(t.remaining);
            self.timerBigLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)(rem / 60), (long)(rem % 60)];
            self.timerRing.progress = (t.totalDuration > 0) ? (t.remaining / t.totalDuration) : 0;
            [self.timerRing setNeedsDisplay];
        }
    } else if ([self.appIdentifier isEqualToString:@"music"]) {
        [self rebuildAppUI];
    }
}

- (UIButton *)pillBtn:(NSString *)title bg:(UIColor *)bg action:(SEL)sel tag:(NSInteger)tag frame:(CGRect)f {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    b.frame = f; b.tag = tag;
    [b setTitle:title forState:UIControlStateNormal];
    b.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightBold];
    b.backgroundColor = bg;
    [b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [HVDesignTokens applySquircleRadius:18.0 toLayer:b.layer];
    [b addTarget:self action:sel forControlEvents:UIControlEventTouchUpInside];
    return b;
}

- (void)rebuildAppUI {
    if (self.fullAppVC) return;
    if (self.nativeAppVC) return;
    for (UIView *v in self.bodyScroll.subviews) [v removeFromSuperview];
    self.timerRing = nil; self.timerBigLabel = nil;
    CGFloat w = self.bodyScroll.bounds.size.width;
    CGFloat h = self.bodyScroll.bounds.size.height;
    if (w < 40) return;

    HVDataEngine *d = [HVDataEngine shared];
    NSString *aid = self.appIdentifier;
    CGFloat y = 12.0;

    if ([aid isEqualToString:@"timers"]) {
        self.navTitleLabel.text = @"Timers";
        self.view.backgroundColor = [UIColor blackColor];
        HVTimerItem *t = d.timers.firstObject;
        CGFloat ringSz = MIN(w - 28, h - 108);
        self.timerRing = [[HVSquircleTimerRingView alloc] initWithFrame:CGRectMake((w - ringSz) * 0.5, 4, ringSz, ringSz)];
        self.timerRing.progress = (t.totalDuration > 0) ? (t.remaining / t.totalDuration) : 0;
        [self.bodyScroll addSubview:self.timerRing];

        NSInteger rem = (NSInteger)ceil(t.remaining);
        self.timerBigLabel = [[UILabel alloc] initWithFrame:CGRectMake(24, ringSz * 0.34, w - 48, 76)];
        self.timerBigLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)(rem / 60), (long)(rem % 60)];
        self.timerBigLabel.font = [UIFont monospacedDigitSystemFontOfSize:74 weight:UIFontWeightMedium];
        self.timerBigLabel.textColor = [UIColor whiteColor];
        self.timerBigLabel.textAlignment = NSTextAlignmentCenter;
        [self.bodyScroll addSubview:self.timerBigLabel];

        self.timerSubLabel = [[UILabel alloc] initWithFrame:CGRectMake(24, ringSz * 0.56, w - 48, 28)];
        self.timerSubLabel.text = [NSString stringWithFormat:@"%@ • %ld MIN", t.label.uppercaseString, (long)(t.totalDuration / 60)];
        self.timerSubLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
        self.timerSubLabel.textColor = [UIColor systemOrangeColor];
        self.timerSubLabel.textAlignment = NSTextAlignmentCenter;
        [self.bodyScroll addSubview:self.timerSubLabel];

        CGFloat btnY = ringSz + 18;
        CGFloat bw = (w - 64) / 4.0;
        [self.bodyScroll addSubview:[self pillBtn:(t.isRunning ? @"Pause" : @"Start") bg:[UIColor systemOrangeColor] action:@selector(actToggleFirstTimer) tag:0 frame:CGRectMake(20, btnY, bw, 42)]];
        [self.bodyScroll addSubview:[self pillBtn:@"Reset" bg:[UIColor colorWithWhite:0.22 alpha:1] action:@selector(actResetFirstTimer) tag:0 frame:CGRectMake(28 + bw, btnY, bw, 42)]];
        [self.bodyScroll addSubview:[self pillBtn:@"+5 Min" bg:[UIColor colorWithWhite:0.22 alpha:1] action:@selector(actNewTimerPreset:) tag:300 frame:CGRectMake(36 + bw * 2, btnY, bw, 42)]];
        [self.bodyScroll addSubview:[self pillBtn:@"+15 Min" bg:[UIColor colorWithWhite:0.22 alpha:1] action:@selector(actNewTimerPreset:) tag:900 frame:CGRectMake(44 + bw * 3, btnY, bw, 42)]];
        y = btnY + 60;
    } else if ([aid isEqualToString:@"soundscapes"]) {
        self.navTitleLabel.text = @"Soundscapes";
        self.view.backgroundColor = [UIColor colorWithWhite:0.04 alpha:1];
        CGFloat gap = 12, pad = 20, cw = (w - pad * 2 - gap) * 0.5;
        for (NSInteger i = 0; i < (NSInteger)d.soundscapes.count; i++) {
            NSDictionary *sc = d.soundscapes[i];
            BOOL active = (d.isSoundscapePlaying && d.activeSoundscapeIndex == i);
            CGRect f = CGRectMake(pad + (i % 2) * (cw + gap), y + (i / 2) * 86, cw, 74);
            UIButton *b = [self pillBtn:[NSString stringWithFormat:@"%@  %@", sc[@"title"], active ? @"●" : @""]
                                     bg:(active ? sc[@"color"] : [UIColor colorWithWhite:0.16 alpha:0.78])
                                 action:@selector(actToggleSoundscape:) tag:i frame:f];
            [b setImage:[UIImage systemImageNamed:sc[@"symbol"]] forState:UIControlStateNormal];
            b.tintColor = [UIColor whiteColor];
            [self.bodyScroll addSubview:b];
        }
        y += ((d.soundscapes.count + 1) / 2) * 86 + 20;
    } else if ([aid isEqualToString:@"cooking"]) {
        self.navTitleLabel.text = @"Now Cooking";
        HVRecipeItem *r = d.recipes[self.selectedRecipeIndex % d.recipes.count];
        UIView *hdr = [[UIView alloc] initWithFrame:CGRectMake(20, y, w - 40, 118)];
        hdr.backgroundColor = [r.accentColor colorWithAlphaComponent:0.28];
        [HVDesignTokens applySquircleRadius:24.0 toLayer:hdr.layer];
        UILabel *tl = [[UILabel alloc] initWithFrame:CGRectMake(18, 16, w - 76, 30)];
        tl.text = r.title; tl.font = [UIFont systemFontOfSize:24 weight:UIFontWeightBold]; tl.textColor = [UIColor whiteColor];
        UILabel *sl = [[UILabel alloc] initWithFrame:CGRectMake(18, 48, w - 76, 20)];
        sl.text = r.subtitle; sl.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium]; sl.textColor = [UIColor colorWithWhite:1 alpha:0.78];
        UIButton *sw = [self pillBtn:@"Next Recipe" bg:[UIColor colorWithWhite:1 alpha:0.2] action:@selector(actNextRecipe) tag:0 frame:CGRectMake(18, 74, 120, 32)];
        [hdr addSubview:tl]; [hdr addSubview:sl]; [hdr addSubview:sw];
        [self.bodyScroll addSubview:hdr];
        y += 132;
        for (NSInteger i = 0; i < (NSInteger)r.steps.count; i++) {
            NSDictionary *st = r.steps[i];
            UIView *card = [[UIView alloc] initWithFrame:CGRectMake(20, y, w - 40, 88)];
            card.backgroundColor = [UIColor colorWithWhite:0.14 alpha:1];
            [HVDesignTokens applySquircleRadius:20.0 toLayer:card.layer];
            UILabel *slbl = [[UILabel alloc] initWithFrame:CGRectMake(14, 10, w - 160, 68)];
            slbl.text = [NSString stringWithFormat:@"Step %ld: %@", (long)(i + 1), st[@"text"]];
            slbl.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium]; slbl.textColor = [UIColor whiteColor]; slbl.numberOfLines = 3;
            NSInteger secs = [st[@"timer"] integerValue];
            UIButton *tb = [self pillBtn:[NSString stringWithFormat:@"%ldm Timer", (long)(secs / 60)] bg:[UIColor systemOrangeColor] action:@selector(actNewTimerPreset:) tag:secs frame:CGRectMake(w - 138, 24, 86, 38)];
            [card addSubview:slbl]; [card addSubview:tb];
            [self.bodyScroll addSubview:card];
            y += 98;
        }
    } else if ([aid isEqualToString:@"music"] || [aid isEqualToString:@"podcasts"]) {
        BOOL pod = [aid isEqualToString:@"podcasts"];
        self.navTitleLabel.text = pod ? @"Podcasts" : @"Music";
        NSDictionary *tr = d.musicLibrary[d.currentTrackIndex % d.musicLibrary.count];
        NSDictionary *ep = d.podcastEpisodes[d.currentPodcastIndex % d.podcastEpisodes.count];
        UIView *art = [[UIView alloc] initWithFrame:CGRectMake((w - 200) * 0.5, y + 6, 200, 200)];
        art.backgroundColor = pod ? ep[@"color"] : tr[@"c1"];
        [HVDesignTokens applySquircleRadius:28.0 toLayer:art.layer];
        UIImageView *iv = [[UIImageView alloc] initWithFrame:CGRectInset(art.bounds, 56, 56)];
        iv.image = [UIImage systemImageNamed:(pod ? @"podcasts" : @"music.note")];
        iv.tintColor = [UIColor whiteColor]; iv.contentMode = UIViewContentModeScaleAspectFit;
        [art addSubview:iv];
        [self.bodyScroll addSubview:art];
        y += 222;
        UILabel *tl = [[UILabel alloc] initWithFrame:CGRectMake(24, y, w - 48, 28)];
        tl.text = pod ? ep[@"episode"] : d.nowPlayingTitle;
        tl.font = [UIFont systemFontOfSize:21 weight:UIFontWeightBold]; tl.textColor = [UIColor whiteColor]; tl.textAlignment = NSTextAlignmentCenter;
        UILabel *al = [[UILabel alloc] initWithFrame:CGRectMake(24, y + 30, w - 48, 22)];
        al.text = pod ? ep[@"show"] : [NSString stringWithFormat:@"%@ — %@", d.nowPlayingArtist, d.nowPlayingAlbum];
        al.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium]; al.textColor = [UIColor colorWithWhite:1 alpha:0.7]; al.textAlignment = NSTextAlignmentCenter;
        [self.bodyScroll addSubview:tl]; [self.bodyScroll addSubview:al];
        y += 66;
        UIProgressView *pv = [[UIProgressView alloc] initWithFrame:CGRectMake(36, y, w - 72, 6)];
        pv.progress = (float)d.trackProgress; pv.tintColor = [UIColor whiteColor];
        [self.bodyScroll addSubview:pv];
        y += 26;
        CGFloat bw = 88;
        [self.bodyScroll addSubview:[self pillBtn:@"Prev" bg:[UIColor colorWithWhite:0.2 alpha:1] action:@selector(actPrevTrack) tag:0 frame:CGRectMake(w * 0.5 - bw * 1.6, y, bw, 44)]];
        BOOL playing = pod ? d.isPodcastPlaying : d.isMusicPlaying;
        [self.bodyScroll addSubview:[self pillBtn:(playing ? @"Pause" : @"Play") bg:[UIColor systemPinkColor] action:(pod ? @selector(actTogglePodcast) : @selector(actToggleMusic)) tag:0 frame:CGRectMake(w * 0.5 - bw * 0.5, y, bw, 44)]];
        [self.bodyScroll addSubview:[self pillBtn:@"Next" bg:[UIColor colorWithWhite:0.2 alpha:1] action:@selector(actNextTrack) tag:0 frame:CGRectMake(w * 0.5 + bw * 0.6, y, bw, 44)]];
        y += 66;
    } else if ([aid isEqualToString:@"settings"]) {
        self.navTitleLabel.text = @"HomeView Settings";
        NSArray *rows = @[
            @[@"Display Stage Mode", d.fullscreenStageMode ? @"Fullscreen iOS 17" : @"1:1 HomeView 544pt Squircle", @"actToggleStageMode"],
            @[@"Red Night Mode (RedModeTrait)", d.redNightMode ? @"ON (Crimson Optical)" : @"OFF", @"actToggleRedMode"],
            @[@"Level of Detail (Presence)", d.levelOfDetail == HVLevelOfDetailFar ? @"Far (Ambient)" : @"Near (Interactive)", @"actToggleLOD"],
            @[@"App Icon Material", @[@"Default", @"Dark", @"Clear Glass", @"Tinted"][d.iconAppearanceMode % 4], @"actCycleIconMode"],
            @[@"Liquid Glass Refraction", [NSString stringWithFormat:@"%.0f%%", [HVMetalEngine shared].refractionScale * 100], @"actCycleRefraction"],
            @[@"Chromatic Aberration (7-Tap)", [NSString stringWithFormat:@"%.0f%%", [HVMetalEngine shared].aberrationScale * 100], @"actCycleAberration"],
            @[@"Apple HomeKit Bridge", d.homeKitEnabled ? @"Connected" : @"Tap to Enable", @"actEnableHomeKit"],
            @[@"Live Weather (Open-Meteo)", [NSString stringWithFormat:@"%@ %ld° — Refresh", d.weather.cityName, (long)d.weather.currentTempF], @"actRefreshWeather"],
            @[@"Trigger Proximity Handoff", @"shockwave-warp shader", @"actTriggerHandoff"],
            @[@"Launch Siri / Apple Intelligence", @"DesignLibrary Metal shader", @"actLaunchSiri"]
        ];
        for (NSArray *row in rows) {
            UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
            b.frame = CGRectMake(20, y, w - 40, 52);
            b.backgroundColor = [UIColor colorWithWhite:0.14 alpha:1];
            [HVDesignTokens applySquircleRadius:16.0 toLayer:b.layer];
            b.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
            b.contentEdgeInsets = UIEdgeInsetsMake(0, 16, 0, 16);
            [b setTitle:[NSString stringWithFormat:@"%@   —   %@", row[0], row[1]] forState:UIControlStateNormal];
            [b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
            b.titleLabel.font = [UIFont systemFontOfSize:13.5 weight:UIFontWeightSemibold];
            [b addTarget:self action:NSSelectorFromString(row[2]) forControlEvents:UIControlEventTouchUpInside];
            [self.bodyScroll addSubview:b];
            y += 60;
        }
    } else if ([aid isEqualToString:@"home"]) {
        self.navTitleLabel.text = @"Home";
        CGFloat pad = 20, gap = 10, cw = (w - pad * 2 - gap) * 0.5;
        for (NSInteger i = 0; i < (NSInteger)d.accessories.count; i++) {
            HVHomeAccessory *a = d.accessories[i];
            CGRect f = CGRectMake(pad + (i % 2) * (cw + gap), y + (i / 2) * 82, cw, 72);
            UIButton *b = [self pillBtn:[NSString stringWithFormat:@"%@\n%@ • %@", a.name, a.room, a.isOn ? @"ON" : @"OFF"]
                                     bg:(a.isOn ? [a.accentColor colorWithAlphaComponent:0.85] : [UIColor colorWithWhite:0.16 alpha:1])
                                 action:@selector(actToggleAccessory:) tag:i frame:f];
            b.titleLabel.numberOfLines = 2; b.titleLabel.textAlignment = NSTextAlignmentCenter;
            [self.bodyScroll addSubview:b];
        }
        y += ((d.accessories.count + 1) / 2) * 82 + 20;
    } else if ([aid isEqualToString:@"alarms"]) {
        self.navTitleLabel.text = @"Alarms";
        for (NSInteger i = 0; i < (NSInteger)d.alarms.count; i++) {
            HVAlarmItem *al = d.alarms[i];
            UIButton *b = [self pillBtn:[NSString stringWithFormat:@"%02ld:%02ld  —  %@ (%@)   [%@]", (long)al.hour, (long)al.minute, al.label, al.repeatSummary, al.enabled ? @"ON" : @"OFF"]
                                     bg:(al.enabled ? [UIColor colorWithRed:0.95 green:0.54 blue:0.08 alpha:0.85] : [UIColor colorWithWhite:0.16 alpha:1])
                                 action:@selector(actToggleAlarm:) tag:i frame:CGRectMake(20, y, w - 40, 58)];
            [self.bodyScroll addSubview:b];
            y += 68;
        }
    } else if ([aid isEqualToString:@"stocks"]) {
        self.navTitleLabel.text = @"Stocks";
        for (NSInteger i = 0; i < (NSInteger)d.stocks.count; i++) {
            HVStockQuote *q = d.stocks[i];
            UILabel *card = [[UILabel alloc] initWithFrame:CGRectMake(20, y, w - 40, 56)];
            card.backgroundColor = [UIColor colorWithWhite:0.14 alpha:1];
            [HVDesignTokens applySquircleRadius:16.0 toLayer:card.layer];
            card.clipsToBounds = YES;
            card.text = [NSString stringWithFormat:@"   %@ (%@)     $%.2f   (%+.2f%%)", q.symbol, q.company, q.price, q.changePercent];
            card.font = [UIFont monospacedDigitSystemFontOfSize:14.5 weight:UIFontWeightSemibold];
            card.textColor = (q.changePercent >= 0) ? [UIColor systemGreenColor] : [UIColor systemRedColor];
            [self.bodyScroll addSubview:card];
            y += 66;
        }
    } else if ([aid isEqualToString:@"calendar"] || [aid isEqualToString:@"reminders"]) {
        BOOL isRem = [aid isEqualToString:@"reminders"];
        self.navTitleLabel.text = isRem ? @"Reminders" : @"Calendar";
        if (isRem) {
            for (NSInteger i = 0; i < (NSInteger)d.reminders.count; i++) {
                HVReminderItem *r = d.reminders[i];
                UIButton *b = [self pillBtn:[NSString stringWithFormat:@"%@  %@  (%@)", r.completed ? @"✓" : @"○", r.title, r.dueText]
                                         bg:(r.completed ? [UIColor colorWithWhite:0.12 alpha:1] : [UIColor colorWithRed:0.16 green:0.42 blue:0.86 alpha:0.8])
                                     action:@selector(actToggleReminder:) tag:i frame:CGRectMake(20, y, w - 40, 54)];
                [self.bodyScroll addSubview:b];
                y += 64;
            }
        } else {
            for (HVCalendarEvent *ev in d.calendarEvents) {
                UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(20, y, w - 40, 58)];
                l.backgroundColor = [ev.calendarColor colorWithAlphaComponent:0.25];
                [HVDesignTokens applySquircleRadius:16.0 toLayer:l.layer]; l.clipsToBounds = YES;
                l.text = [NSString stringWithFormat:@"   %@  •  %@  (%@)", ev.title, ev.timeRange, ev.location];
                l.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold]; l.textColor = [UIColor whiteColor];
                [self.bodyScroll addSubview:l];
                y += 68;
            }
        }
    } else if ([aid isEqualToString:@"weather"]) {
        self.navTitleLabel.text = d.weather.cityName;
        HVWeatherSnapshot *ws = d.weather;
        UILabel *big = [[UILabel alloc] initWithFrame:CGRectMake(20, y, w - 40, 96)];
        big.text = [NSString stringWithFormat:@"%ld°  %@", (long)ws.currentTempF, ws.conditionText];
        big.font = [UIFont systemFontOfSize:48 weight:UIFontWeightLight]; big.textColor = [UIColor whiteColor]; big.textAlignment = NSTextAlignmentCenter;
        [self.bodyScroll addSubview:big];
        y += 106;
        for (NSDictionary *dy in ws.daily) {
            UILabel *row = [[UILabel alloc] initWithFrame:CGRectMake(20, y, w - 40, 48)];
            row.backgroundColor = [UIColor colorWithWhite:0.14 alpha:1];
            [HVDesignTokens applySquircleRadius:14.0 toLayer:row.layer]; row.clipsToBounds = YES;
            row.text = [NSString stringWithFormat:@"   %@     Low %@°   —   High %@°", dy[@"d"], dy[@"lo"], dy[@"hi"]];
            row.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold]; row.textColor = [UIColor whiteColor];
            [self.bodyScroll addSubview:row];
            y += 56;
        }
    } else if ([aid isEqualToString:@"worldclock"]) {
        self.navTitleLabel.text = @"World Clock";
        CGFloat pad = 20, gap = 12, cw = (w - pad * 2 - gap) * 0.5;
        CGFloat fitH = (h - 16.0 - gap) * 0.5;
        CGFloat cardH = MIN(cw, MAX(160.0, fitH));
        for (NSInteger i = 0; i < (NSInteger)d.worldCities.count; i++) {
            HVWidgetView *wc = [[HVWidgetView alloc] initWithKind:HVWidgetKindWorldClock];
            wc.itemIndex = i;
            wc.themeForegroundColor = [UIColor whiteColor];
            wc.themeAccentColor = [UIColor systemOrangeColor];
            wc.backgroundColor = [UIColor colorWithWhite:0.14 alpha:1];
            [HVDesignTokens applySquircleRadius:22.0 toLayer:wc.layer];
            wc.frame = CGRectMake(pad + (i % 2) * (cw + gap), y + (i / 2) * (cardH + gap), cw, cardH);
            [wc refreshContent];
            [self.bodyScroll addSubview:wc];
        }
        y += ((d.worldCities.count + 1) / 2) * (cardH + gap) + 20;
    } else {
        // Intercom / FaceTime / Mirror / Siri AI
        self.navTitleLabel.text = aid.capitalizedString;
        UILabel *info = [[UILabel alloc] initWithFrame:CGRectMake(24, 60, w - 48, 120)];
        info.numberOfLines = 0;
        info.textAlignment = NSTextAlignmentCenter;
        info.textColor = [UIColor whiteColor];
        info.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
        info.text = [aid isEqualToString:@"intercom"]
            ? @"Intercom Ready • Broadcast to Kitchen, Living Room, and Bedroom HomePods"
            : @"Center Stage Camera & Liquid Glass Call Controls Ready";
        [self.bodyScroll addSubview:info];
        [self.bodyScroll addSubview:[self pillBtn:@"Start Session" bg:[UIColor systemGreenColor] action:@selector(dismissSelf) tag:0 frame:CGRectMake((w - 180) * 0.5, 200, 180, 48)]];
        y = 280;
    }
    self.bodyScroll.contentSize = CGSizeMake(w, MAX(h + 1, y + 24));
}

- (void)tickDisplayLinkWithTime:(float)time {
    if (self.fullAppVC) {
        [self.fullAppVC tickWithTime:time];
        return;
    }
    if (self.nativeAppVC) {
        [self.nativeAppVC tickWithTime:time];
        return;
    }
    if (!self.soundscapeMetalLayer || !self.view.window) return;
    HVMetalEngine *eng = [HVMetalEngine shared];
    id<MTLRenderPipelineState> pso = [eng pipelineForFragment:@"hv_soundscapes_vfx_fragment" pixelFormat:MTLPixelFormatBGRA8Unorm blending:NO];
    id<CAMetalDrawable> d = [self.soundscapeMetalLayer nextDrawable];
    if (!pso || !d) return;
    HVSoundscapeUniformsCPU u = {0};
    u.viewSize = simd_make_float2((float)self.soundscapeMetalLayer.drawableSize.width, (float)self.soundscapeMetalLayer.drawableSize.height);
    u.time = time;
    u.scene = (int32_t)[HVDataEngine shared].activeSoundscapeIndex;
    u.intensity = [HVDataEngine shared].isSoundscapePlaying ? 1.0f : 0.45f;
    u.redNightMode = eng.redNightModeEnabled ? 1.0f : 0.0f;
    MTLRenderPassDescriptor *rpd = [MTLRenderPassDescriptor renderPassDescriptor];
    rpd.colorAttachments[0].texture = d.texture;
    rpd.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rpd.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLCommandBuffer> cmd = [eng.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmd renderCommandEncoderWithDescriptor:rpd];
    [enc setRenderPipelineState:pso];
    [enc setFragmentBytes:&u length:sizeof(u) atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cmd presentDrawable:d];
    [cmd commit];
}

// App Actions
- (void)actToggleFirstTimer { if ([HVDataEngine shared].timers.firstObject) [[HVDataEngine shared] toggleTimer:[HVDataEngine shared].timers.firstObject]; }
- (void)actResetFirstTimer { if ([HVDataEngine shared].timers.firstObject) [[HVDataEngine shared] resetTimer:[HVDataEngine shared].timers.firstObject]; }
- (void)actNewTimerPreset:(UIButton *)b { [[HVDataEngine shared] startNewTimerWithLabel:@"Quick Timer" duration:(NSTimeInterval)b.tag]; }
- (void)actToggleSoundscape:(UIButton *)b { [[HVDataEngine shared] toggleSoundscapeAtIndex:b.tag]; }
- (void)actNextRecipe { self.selectedRecipeIndex++; [self rebuildAppUI]; }
- (void)actToggleMusic { [[HVDataEngine shared] toggleMusicPlayback]; }
- (void)actTogglePodcast { [[HVDataEngine shared] togglePodcastPlayback]; }
- (void)actNextTrack { [[HVDataEngine shared] nextMusicTrack]; }
- (void)actPrevTrack { [[HVDataEngine shared] previousMusicTrack]; }
- (void)actToggleAccessory:(UIButton *)b { [[HVDataEngine shared] toggleAccessory:[HVDataEngine shared].accessories[b.tag]]; }
- (void)actToggleAlarm:(UIButton *)b { [HVDataEngine shared].alarms[b.tag].enabled = ![HVDataEngine shared].alarms[b.tag].enabled; [[HVDataEngine shared] notifyDataUpdated]; }
- (void)actToggleReminder:(UIButton *)b { [HVDataEngine shared].reminders[b.tag].completed = ![HVDataEngine shared].reminders[b.tag].completed; [[HVDataEngine shared] notifyDataUpdated]; }
- (void)actToggleStageMode { [HVDataEngine shared].fullscreenStageMode = ![HVDataEngine shared].fullscreenStageMode; [[HVDataEngine shared] notifySystemStateChanged]; }
- (void)actToggleRedMode { [HVDataEngine shared].redNightMode = ![HVDataEngine shared].redNightMode; }
- (void)actToggleLOD { [HVDataEngine shared].levelOfDetail = ([HVDataEngine shared].levelOfDetail == HVLevelOfDetailNear) ? HVLevelOfDetailFar : HVLevelOfDetailNear; [[HVDataEngine shared] notifySystemStateChanged]; }
- (void)actCycleIconMode { [HVDataEngine shared].iconAppearanceMode = (HVIconAppearanceMode)(([HVDataEngine shared].iconAppearanceMode + 1) % 4); [[HVDataEngine shared] notifySystemStateChanged]; }
- (void)actCycleRefraction { float r = [HVMetalEngine shared].refractionScale + 0.35f; [HVMetalEngine shared].refractionScale = (r > 1.8f) ? 0.4f : r; [self rebuildAppUI]; }
- (void)actCycleAberration { float a = [HVMetalEngine shared].aberrationScale + 0.4f; [HVMetalEngine shared].aberrationScale = (a > 2.0f) ? 0.0f : a; [self rebuildAppUI]; }
- (void)actEnableHomeKit { [[HVDataEngine shared] enableHomeKitBridge]; }
- (void)actRefreshWeather { [[HVDataEngine shared] refreshLiveWeather]; }
- (void)actTriggerHandoff { [self dismissSelf]; if (self.onTriggerHandoff) self.onTriggerHandoff(); }
- (void)actLaunchSiri { [self dismissSelf]; if (self.onTriggerSiri) self.onTriggerSiri(@"What's the largest park in Mexico City?"); }

@end
