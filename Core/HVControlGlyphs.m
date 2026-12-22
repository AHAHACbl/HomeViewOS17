#import "HVControlGlyphs.h"

#pragma mark - Shared CAAR-compatible spring helpers

static CASpringAnimation *HVMakeSpring(CGFloat mass, CGFloat stiffness, CGFloat damping,
                                       CFTimeInterval duration, CFTimeInterval beginTime,
                                       id _Nullable fromValue, id _Nullable toValue) {
    CASpringAnimation *a = [CASpringAnimation animationWithKeyPath:nil];
    a.mass = mass;
    a.stiffness = stiffness;
    a.damping = damping;
    a.initialVelocity = 0;
    a.duration = duration;
    a.beginTime = beginTime;
    a.fillMode = kCAFillModeBackwards;
    a.fromValue = fromValue;
    a.toValue = toValue;
    return a;
}

static CABasicAnimation *HVMakeEase(NSString *keyPath, CFTimeInterval duration, CFTimeInterval beginTime,
                                    id fromValue, id toValue) {
    CABasicAnimation *a = [CABasicAnimation animationWithKeyPath:keyPath];
    a.duration = duration;
    a.beginTime = beginTime;
    a.fillMode = kCAFillModeBackwards;
    a.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.25f :0.1f :0.25f :1.0f];
    a.fromValue = fromValue;
    a.toValue = toValue;
    return a;
}

static void HVApplyAnimation(NSString *keyPath, CAAnimation *anim, CALayer *layer, id modelValue) {
    ((CAPropertyAnimation *)anim).keyPath = keyPath;
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    [layer setValue:modelValue forKeyPath:keyPath];
    [layer addAnimation:anim forKey:keyPath];
    [CATransaction commit];
}

static UIColor *HVBrightYellow(void) { return [UIColor colorWithRed:1.0 green:204.0/255.0 blue:0.0 alpha:1.0]; }

#pragma mark - HVBrightnessGlyphView

@interface HVBrightnessGlyphView ()
@property (nonatomic, strong) CALayer *docLayer;       // 48x48 document
@property (nonatomic, strong) CATransformLayer *container; // 120x120, scale 0.35
@property (nonatomic, strong) CATransformLayer *t1;
@property (nonatomic, strong) CATransformLayer *t2;
@property (nonatomic, strong) CALayer *sun;
@property (nonatomic, strong) NSMutableArray<CALayer *> *rays;
@property (nonatomic, assign) CGFloat curSunScale;
@property (nonatomic, assign) CGFloat curRayH, curRayW, curRayRadius, curRayDist;
@property (nonatomic, assign) BOOL curMono;
@property (nonatomic, assign) BOOL wasMax;
@end

@implementation HVBrightnessGlyphView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.userInteractionEnabled = NO;
        self.animated = YES;
        _rays = [NSMutableArray array];
        _curSunScale = 1.0; _curRayH = 18.0; _curRayW = 8.0; _curRayRadius = 4.0; _curRayDist = 25.0;

        _docLayer = [CALayer layer];
        _docLayer.bounds = CGRectMake(0, 0, 48, 48);
        _docLayer.anchorPoint = CGPointZero;
        _docLayer.position = CGPointZero;
        [self.layer addSublayer:_docLayer];

        _container = [CATransformLayer layer];
        _container.bounds = CGRectMake(0, 0, 120, 120);
        _container.position = CGPointMake(24, 24);
        _container.transform = CATransform3DMakeScale(0.35, 0.35, 1.0);
        [_docLayer addSublayer:_container];

        _t1 = [CATransformLayer layer];
        _t1.bounds = CGRectMake(0, 0, 120, 120);
        _t1.position = CGPointMake(60, 60);
        [_container addSublayer:_t1];

        _t2 = [CATransformLayer layer];
        _t2.bounds = CGRectMake(0, 0, 120, 120);
        _t2.position = CGPointMake(60, 60);
        [_t1 addSublayer:_t2];

        _sun = [CALayer layer];
        _sun.bounds = CGRectMake(0, 0, 38, 38);
        _sun.position = CGPointMake(60, 60);
        _sun.cornerRadius = 19;
        _sun.backgroundColor = HVBrightYellow().CGColor;
        [_t2 addSublayer:_sun];

        for (int i = 0; i < 8; i++) {
            CALayer *ray = [CALayer layer];
            ray.anchorPoint = CGPointMake(0.5, 0.0);
            ray.cornerRadius = 4.0;
            ray.backgroundColor = HVBrightYellow().CGColor;
            [_t2 addSublayer:ray];
            [_rays addObject:ray];
        }
        [self layoutRaysDistance:25.0];
        [self applyRayGeometryW:8.0 h:18.0 radius:4.0 dist:25.0 animated:NO];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat side = MIN(self.bounds.size.width, self.bounds.size.height);
    if (side < 1) return;
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    _docLayer.position = CGPointMake((self.bounds.size.width - side) * 0.5, (self.bounds.size.height - side) * 0.5);
    _docLayer.transform = CATransform3DMakeScale(side / 48.0, side / 48.0, 1.0);
    [CATransaction commit];
}

- (void)layoutRaysDistance:(CGFloat)dist {
    for (int i = 0; i < 8; i++) {
        CGFloat angle = (CGFloat)i * (-M_PI * 2.0 / 8.0);
        // CAReplicatorLayer instanceTransform = rotation -45deg around the 120x120 rig center (60,60)
        CGFloat x = 60.0 - dist * sin(angle);
        CGFloat y = 60.0 + dist * cos(angle);
        _rays[i].position = CGPointMake(x, y);
        _rays[i].transform = CATransform3DMakeRotation(angle, 0, 0, 1);
    }
}

- (void)applyRayGeometryW:(CGFloat)w h:(CGFloat)h radius:(CGFloat)r dist:(CGFloat)dist animated:(BOOL)animated {
    BOOL geoChanged = (fabs(w - _curRayW) > 0.001 || fabs(h - _curRayH) > 0.001 ||
                       fabs(r - _curRayRadius) > 0.001 || fabs(dist - _curRayDist) > 0.001);
    if (!geoChanged) return;
    for (CALayer *ray in _rays) {
        CGRect nb = CGRectMake(0, 0, w, h);
        if (!animated) {
            [CATransaction begin]; [CATransaction setDisableActions:YES];
            ray.bounds = nb; ray.cornerRadius = r;
            [CATransaction commit];
            continue;
        }
        CGRect ob = ray.bounds;
        CASpringAnimation *bh = HVMakeSpring(2.0, 300.0, 36.0, 1.0, 0, [NSValue valueWithCGRect:ob], [NSValue valueWithCGRect:nb]);
        HVApplyAnimation(@"bounds", bh, ray, [NSValue valueWithCGRect:nb]);
        CASpringAnimation *cr = HVMakeSpring(2.0, 300.0, 36.0, 1.0, 0, @(ray.cornerRadius), @(r));
        HVApplyAnimation(@"cornerRadius", cr, ray, @(r));
        // position.y uses the critically damped m2 k300 d50 0.8 spring in Brightness.caar
        CGPoint oldPos = ray.position;
        CGFloat angle = [self angleForRay:ray];
        CGFloat nx = 60.0 - dist * sin(angle);
        CGFloat ny = 60.0 + dist * cos(angle);
        CASpringAnimation *px = HVMakeSpring(2.0, 300.0, 36.0, 1.0, 0, @(oldPos.x), @(nx));
        HVApplyAnimation(@"position.x", px, ray, @(nx));
        CASpringAnimation *py = HVMakeSpring(2.0, 300.0, 50.0, 0.8, 0, @(oldPos.y), @(ny));
        HVApplyAnimation(@"position.y", py, ray, @(ny));
    }
    _curRayW = w; _curRayH = h; _curRayRadius = r; _curRayDist = dist;
}

- (CGFloat)angleForRay:(CALayer *)ray {
    NSUInteger idx = [_rays indexOfObject:ray];
    return (CGFloat)idx * (-M_PI * 2.0 / 8.0);
}

- (void)applyColor:(UIColor *)color animated:(BOOL)animated {
    if (animated) {
        CASpringAnimation *a = HVMakeSpring(2.0, 300.0, 50.0, 0.8, 0, (id)_sun.backgroundColor, (id)color.CGColor);
        a.keyPath = @"backgroundColor";
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        _sun.backgroundColor = color.CGColor;
        [_sun addAnimation:a forKey:@"backgroundColor"];
        for (CALayer *ray in _rays) {
            CASpringAnimation *r = HVMakeSpring(2.0, 300.0, 50.0, 0.8, 0, (id)ray.backgroundColor, (id)color.CGColor);
            r.keyPath = @"backgroundColor";
            ray.backgroundColor = color.CGColor;
            [ray addAnimation:r forKey:@"backgroundColor"];
        }
        [CATransaction commit];
    } else {
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        _sun.backgroundColor = color.CGColor;
        for (CALayer *ray in _rays) ray.backgroundColor = color.CGColor;
        [CATransaction commit];
    }
}

- (void)applyValue:(CGFloat)value animated:(BOOL)animated {
    _value = MAX(0, MIN(1, value));
    // Exact CupBoard Brightness state mapping (Brightness_stateMapping @ 0x10004708c):
    // 0.0 <= v < 0.17 "min mono"; 0.17 <= v < 0.34 "min"; 0.34 <= v < 0.67 "mid";
    // 0.67 <= v < 1.0 "full"; v == 1.0 "max" (pulse state). Transitions use the archive's springs.
    NSInteger tier = (_value < 0.34) ? 2 : ((_value < 0.67) ? 1 : 0);
    CGFloat sunScale = (tier == 0) ? 1.0 : ((tier == 1) ? 0.95 : 0.8);
    CGFloat rayH = (tier == 0) ? 18.0 : ((tier == 1) ? 12.0 : 8.0);
    CGFloat rayDist = (tier == 2) ? 23.0 : 25.0;
    BOOL mono = (_value < 0.17);
    BOOL animate = animated && self.animated;

    if (fabs(sunScale - _curSunScale) > 0.001) {
        if (animate) {
            CASpringAnimation *a = HVMakeSpring(2.0, 300.0, 36.0, 1.0, 0, @(_curSunScale), @(sunScale));
            HVApplyAnimation(@"transform.scale.xy", a, _sun, @(sunScale));
        } else {
            [CATransaction begin]; [CATransaction setDisableActions:YES];
            _sun.transform = CATransform3DMakeScale(sunScale, sunScale, 1.0);
            [CATransaction commit];
        }
        _curSunScale = sunScale;
    }
    [self applyRayGeometryW:8.0 h:rayH radius:4.0 dist:rayDist animated:animate];
    if (mono != _curMono) {
        [self applyColor:(mono ? [UIColor whiteColor] : HVBrightYellow()) animated:animate];
        _curMono = mono;
    }

    // "max" pulse state: t2.scale 1.08 (0.275s ease 0.25,0.1,0.25,1) + t1.scale 0.925 (spring m2 k200 d20 1.545 begin 0.1)
    BOOL isMax = (_value >= 0.9995);
    if (isMax && !_wasMax && animate) {
        CABasicAnimation *a2 = HVMakeEase(@"transform.scale.xy", 0.275, 0, @1.0, @1.08);
        HVApplyAnimation(@"transform.scale.xy", a2, _t2, @1.0);
        CASpringAnimation *a1 = HVMakeSpring(2.0, 200.0, 20.0, 1.545, 0.1, @1.0, @0.925);
        HVApplyAnimation(@"transform.scale.xy", a1, _t1, @1.0);
        __weak typeof(self) weakSelf = self;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.27 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            HVBrightnessGlyphView *s = weakSelf; if (!s) return;
            CABasicAnimation *r2 = HVMakeEase(@"transform.scale.xy", 0.25, 0, @1.08, @1.0);
            HVApplyAnimation(@"transform.scale.xy", r2, s.t2, @1.0);
        });
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            HVBrightnessGlyphView *s = weakSelf; if (!s) return;
            CABasicAnimation *r1 = HVMakeEase(@"transform.scale.xy", 0.25, 0, @0.925, @1.0);
            HVApplyAnimation(@"transform.scale.xy", r1, s.t1, @1.0);
        });
    }
    _wasMax = isMax;
}

- (void)setValue:(CGFloat)value {
    [self applyValue:value animated:YES];
}

- (void)setAnimated:(BOOL)animated {
    _animated = animated;
}

@end

#pragma mark - HVVolumeGlyphView

@interface HVVolumeGlyphView ()
@property (nonatomic, strong) CALayer *docLayer;
@property (nonatomic, strong) CATransformLayer *container;
@property (nonatomic, strong) CATransformLayer *t1;
@property (nonatomic, strong) CATransformLayer *t2;
@property (nonatomic, strong) CAShapeLayer *speaker;
@property (nonatomic, strong) CAShapeLayer *lowWave, *midWave, *highWave;
@property (nonatomic, strong) CALayer *strike;
@property (nonatomic, assign) NSInteger curState; // 0 full 1 half 2 min 3 off 4 mute
@property (nonatomic, assign) BOOL curMono;
@property (nonatomic, assign) BOOL wasMax;
@end

@implementation HVVolumeGlyphView

static const NSInteger kHVVolFull = 0, kHVVolHalf = 1, kHVVolMin = 2, kHVVolOff = 3, kHVVolMute = 4;

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.userInteractionEnabled = NO;
        self.animated = YES;
        _curState = kHVVolFull;
        _curMono = NO;

        _docLayer = [CALayer layer];
        _docLayer.bounds = CGRectMake(0, 0, 48, 48);
        _docLayer.anchorPoint = CGPointZero;
        _docLayer.position = CGPointZero;
        [self.layer addSublayer:_docLayer];

        _container = [CATransformLayer layer];
        _container.bounds = CGRectMake(0, 0, 48, 48);
        _container.position = CGPointMake(24, 24);
        [_docLayer addSublayer:_container];

        _t1 = [CATransformLayer layer];
        _t1.bounds = CGRectMake(0, 0, 48, 48);
        _t1.position = CGPointMake(24, 24);
        [_container addSublayer:_t1];

        _t2 = [CATransformLayer layer];
        _t2.bounds = CGRectMake(0, 0, 48, 48);
        _t2.position = CGPointMake(24, 24);
        [_t1 addSublayer:_t2];

        UIColor *blue = [UIColor colorWithRed:50.0/255.0 green:173.0/255.0 blue:230.0/255.0 alpha:1.0];

        // Speaker body (15.2954 x 22.1191) at center (13.8886, 23.8013)
        _speaker = [CAShapeLayer layer];
        _speaker.bounds = CGRectMake(0, 0, 15.2954, 22.1191);
        _speaker.position = CGPointMake(13.8886, 23.8013);
        _speaker.fillColor = blue.CGColor;
        _speaker.strokeColor = nil;
        _speaker.path = [self speakerPathInBounds:_speaker.bounds].CGPath;
        [_t2 addSublayer:_speaker];

        // Waves: low 4.0853x11.7635 @ (27.2573,23.8196), mid 5.0293x18.4265 @ (32.9621,23.8186), high 5.9794x25.1485 @ (38.6394,23.7962)
        _lowWave = [self waveLayerFrame:CGRectMake(27.2573 - 4.0853/2, 23.8196 - 11.7635/2, 4.0853, 11.7635) color:blue];
        _midWave = [self waveLayerFrame:CGRectMake(32.9621 - 5.0293/2, 23.8186 - 18.4265/2, 5.0293, 18.4265) color:blue];
        _highWave = [self waveLayerFrame:CGRectMake(38.6394 - 5.9794/2, 23.7962 - 25.1485/2, 5.9794, 25.1485) color:blue];
        [_t2 addSublayer:_lowWave];
        [_t2 addSublayer:_midWave];
        [_t2 addSublayer:_highWave];

        // Strike bar: bounds 2x2 r1 @ (13.5012, 44.1314) anchor (0.5,1.0), rotated 45deg, white, opacity 0
        _strike = [CALayer layer];
        _strike.bounds = CGRectMake(0, 0, 2.0, 2.0);
        _strike.position = CGPointMake(13.5012, 44.1314);
        _strike.anchorPoint = CGPointMake(0.5, 1.0);
        _strike.cornerRadius = 1.0;
        _strike.backgroundColor = [UIColor whiteColor].CGColor;
        _strike.opacity = 0.0f;
        _strike.transform = CATransform3DMakeRotation(M_PI / 4.0, 0, 0, 1);
        [_t2 addSublayer:_strike];
    }
    return self;
}

- (UIBezierPath *)speakerPathInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height;
    UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(0, h * 0.255, w * 0.56, h * 0.49) cornerRadius:h * 0.085];
    UIBezierPath *cone = [UIBezierPath bezierPath];
    [cone moveToPoint:CGPointMake(w * 0.44, h * 0.255)];
    [cone addLineToPoint:CGPointMake(w * 0.86, h * 0.035)];
    [cone addQuadCurveToPoint:CGPointMake(w, h * 0.10) controlPoint:CGPointMake(w * 0.97, h * 0.02)];
    [cone addLineToPoint:CGPointMake(w, h * 0.90)];
    [cone addQuadCurveToPoint:CGPointMake(w * 0.86, h * 0.965) controlPoint:CGPointMake(w * 0.97, h * 0.98)];
    [cone addLineToPoint:CGPointMake(w * 0.44, h * 0.745)];
    [cone closePath];
    [p appendPath:cone];
    return p;
}

- (CAShapeLayer *)waveLayerFrame:(CGRect)frame color:(UIColor *)color {
    CAShapeLayer *l = [CAShapeLayer layer];
    l.frame = frame;
    l.fillColor = nil;
    l.strokeColor = color.CGColor;
    l.lineWidth = 1.85;
    l.lineCap = kCALineCapRound;
    CGFloat w = frame.size.width, h = frame.size.height;
    CGFloat theta = 70.0 * M_PI / 180.0;
    CGFloat R = (h * 0.5) / sin(theta);
    CGPoint c = CGPointMake(w - R, h * 0.5);
    UIBezierPath *arc = [UIBezierPath bezierPathWithArcCenter:c radius:R startAngle:-theta endAngle:theta clockwise:YES];
    l.path = arc.CGPath;
    return l;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat side = MIN(self.bounds.size.width, self.bounds.size.height);
    if (side < 1) return;
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    _docLayer.position = CGPointMake((self.bounds.size.width - side) * 0.5, (self.bounds.size.height - side) * 0.5);
    _docLayer.transform = CATransform3DMakeScale(side / 48.0, side / 48.0, 1.0);
    [CATransaction commit];
}

- (void)applyStateColor:(UIColor *)color animated:(BOOL)animated {
    if (!animated) {
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        _speaker.fillColor = color.CGColor;
        _lowWave.strokeColor = color.CGColor; _midWave.strokeColor = color.CGColor; _highWave.strokeColor = color.CGColor;
        [CATransaction commit];
        return;
    }
    // mono/fillColor transitions in Volume.caar: CASpring m2 k300 d50 0.8
    NSArray<CAShapeLayer *> *shapes = @[_speaker, _lowWave, _midWave, _highWave];
    for (CAShapeLayer *l in shapes) {
        NSString *kp = (l == _speaker) ? @"fillColor" : @"strokeColor";
        id oldC = [l valueForKeyPath:kp];
        if (!oldC) continue;
        CASpringAnimation *sp = [CASpringAnimation animationWithKeyPath:kp];
        sp.mass = 2.0; sp.stiffness = 300.0; sp.damping = 50.0; sp.duration = 0.8; sp.fillMode = kCAFillModeBackwards;
        sp.fromValue = oldC; sp.toValue = (id)color.CGColor;
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        [l setValue:(id)color.CGColor forKeyPath:kp];
        [l addAnimation:sp forKey:kp];
        [CATransaction commit];
    }
}

- (void)applyValue:(CGFloat)value animated:(BOOL)animated {
    _value = MAX(0, MIN(1, value));
    // Exact CupBoard Volume state mapping (Volume_stateMapping @ 0x10008686c):
    // v == 0.0 "mute"; 0 < v < 0.17 "min mono"; 0.17 <= v < 0.34 "min"; 0.34 <= v < 0.67 "half";
    // 0.67 <= v < 1.0 "full"; v == 1.0 "max". ("off" is the intermediate base of "mute" in the archive.)
    NSInteger state;
    if (_muted || _value <= 0.0005) state = kHVVolMute;
    else if (_value < 0.17) state = kHVVolMin;
    else if (_value < 0.34) state = kHVVolMin;
    else if (_value < 0.67) state = kHVVolHalf;
    else state = kHVVolFull;
    BOOL animate = animated && self.animated;

    // Wave visibility per Volume.caar states (full: 3 waves, half: high hidden, min: mid hidden, off: low hidden, mute: all hidden)
    BOOL hideHigh = (state >= kHVVolHalf);
    BOOL hideMid  = (state >= kHVVolMin);
    BOOL hideLow  = (state >= kHVVolOff);
    [self updateWave:_highWave hidden:hideHigh animated:animate];
    [self updateWave:_midWave hidden:hideMid animated:animate];
    [self updateWave:_lowWave hidden:hideLow animated:animate];

    // t1.transform.translation.x: full 0, half 3, min 6, off/mute 8.5
    CGFloat tx = 0.0;
    if (state == kHVVolHalf) tx = 3.0;
    else if (state == kHVVolMin) tx = 6.0;
    else if (state >= kHVVolOff) tx = 8.5;
    CGFloat oldTx = _t1.transform.m41;
    if (fabs(oldTx - tx) > 0.001) {
        if (animate) {
            CASpringAnimation *a = HVMakeSpring(2.0, 300.0, 36.0, 1.0, 0, @(oldTx), @(tx));
            HVApplyAnimation(@"transform.translation.x", a, _t1, @(tx));
        } else {
            [CATransaction begin]; [CATransaction setDisableActions:YES];
            _t1.transform = CATransform3DMakeTranslation(tx, 0, 0);
            [CATransaction commit];
        }
    }

    // Color: blue #32ADE6 normal, white for mute / min-mono (v < 0.17)
    BOOL mono = _muted || _mono || (_value < 0.17);
    if (mono != _curMono || state == kHVVolMute) {
        UIColor *c = mono ? [UIColor whiteColor] : [UIColor colorWithRed:50.0/255.0 green:173.0/255.0 blue:230.0/255.0 alpha:1.0];
        if (mono != _curMono) [self applyStateColor:c animated:animate];
        _curMono = mono;
    }

    // Mute strike: *→mute spring m2 k400 d39 1.0 on bounds.size.height; opacity CABasic 0.0460093 ease(0.25,0.1,0.25,1)
    BOOL wantStrike = (state == kHVVolMute);
    BOOL hasStrike = (_curState == kHVVolMute);
    if (wantStrike != hasStrike) {
        CGFloat fromH = _strike.bounds.size.height;
        CGFloat toH = wantStrike ? 32.75 : 2.0;
        CGFloat fromOp = _strike.opacity, toOp = wantStrike ? 1.0f : 0.0f;
        if (animate) {
            if (wantStrike) {
                CASpringAnimation *a = HVMakeSpring(2.0, 400.0, 39.0, 1.0, 0, @(fromH), @(toH));
                HVApplyAnimation(@"bounds.size.height", a, _strike, @(toH));
                CABasicAnimation *op = HVMakeEase(@"opacity", 0.0460093, 0, @(fromOp), @(toOp));
                HVApplyAnimation(@"opacity", op, _strike, @(toOp));
            } else {
                // mute→*: CASpring m2 k300 d50 0.8 on height; opacity CABasic 0.25
                CASpringAnimation *a = HVMakeSpring(2.0, 300.0, 50.0, 0.8, 0, @(fromH), @(toH));
                HVApplyAnimation(@"bounds.size.height", a, _strike, @(toH));
                CABasicAnimation *op = HVMakeEase(@"opacity", 0.25, 0, @(fromOp), @(toOp));
                HVApplyAnimation(@"opacity", op, _strike, @(toOp));
            }
        } else {
            [CATransaction begin]; [CATransaction setDisableActions:YES];
            _strike.bounds = CGRectMake(0, 0, 2.0, toH);
            _strike.opacity = toOp;
            [CATransaction commit];
        }
    }

    // "max" pulse at full volume: same as Brightness max state.
    BOOL isMax = (state == kHVVolFull && _value >= 0.9995);
    if (isMax && !_wasMax && animate) {
        CABasicAnimation *a2 = HVMakeEase(@"transform.scale.xy", 0.275, 0, @1.0, @1.08);
        HVApplyAnimation(@"transform.scale.xy", a2, _t2, @1.0);
        CASpringAnimation *a1 = HVMakeSpring(2.0, 200.0, 20.0, 1.545, 0.1, @1.0, @0.925);
        HVApplyAnimation(@"transform.scale.xy", a1, _t1, @1.0);
        __weak typeof(self) weakSelf = self;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.27 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            HVVolumeGlyphView *s = weakSelf; if (!s) return;
            CABasicAnimation *r2 = HVMakeEase(@"transform.scale.xy", 0.25, 0, @1.08, @1.0);
            HVApplyAnimation(@"transform.scale.xy", r2, s.t2, @1.0);
        });
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            HVVolumeGlyphView *s = weakSelf; if (!s) return;
            CABasicAnimation *r1 = HVMakeEase(@"transform.scale.xy", 0.25, 0, @0.925, @1.0);
            HVApplyAnimation(@"transform.scale.xy", r1, s.t1, @1.0);
        });
    }
    _wasMax = isMax;
    _curState = state;
}

- (void)updateWave:(CAShapeLayer *)wave hidden:(BOOL)hidden animated:(BOOL)animated {
    BOOL currentlyHidden = (wave.opacity < 0.5f);
    if (currentlyHidden == hidden) return;
    if (!animated) {
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        wave.opacity = hidden ? 0.0f : 1.0f;
        wave.transform = hidden ? CATransform3DMakeScale(0.6, 0.6, 1.0) : CATransform3DIdentity;
        [CATransaction commit];
        return;
    }
    // Volume.caar: wave transform.scale.xy & opacity use CASpringAnimation m2 k300 d36 dur 1.0
    CGFloat fromScale = currentlyHidden ? 0.6 : 1.0, toScale = hidden ? 0.6 : 1.0;
    CASpringAnimation *sc = HVMakeSpring(2.0, 300.0, 36.0, 1.0, 0, @(fromScale), @(toScale));
    sc.keyPath = @"transform.scale.xy";
    CASpringAnimation *op = HVMakeSpring(2.0, 300.0, 36.0, 1.0, 0, @(currentlyHidden ? 0.0 : 1.0), @(hidden ? 0.0 : 1.0));
    op.keyPath = @"opacity";
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    wave.transform = hidden ? CATransform3DMakeScale(0.6, 0.6, 1.0) : CATransform3DIdentity;
    wave.opacity = hidden ? 0.0f : 1.0f;
    [wave addAnimation:sc forKey:@"transform.scale.xy"];
    [wave addAnimation:op forKey:@"opacity"];
    [CATransaction commit];
}

- (void)setValue:(CGFloat)value {
    [self applyValue:value animated:YES];
}
- (void)setMuted:(BOOL)muted {
    if (_muted == muted) return;
    _muted = muted;
    [self applyValue:_value animated:YES];
}
- (void)setMono:(BOOL)mono {
    if (_mono == mono) return;
    _mono = mono;
    [self applyValue:_value animated:YES];
}

@end

#pragma mark - HVMuteGlyphView (CupBoard.app/Mute.caar ring/silent bell)

@interface HVMuteGlyphView ()
@property (nonatomic, strong) CALayer *docLayer;
@property (nonatomic, strong) CATransformLayer *br1;
@property (nonatomic, strong) CATransformLayer *br2;
@property (nonatomic, strong) CAShapeLayer *bell;
@property (nonatomic, strong) CAShapeLayer *clapper;
@property (nonatomic, strong) CALayer *strike;
@property (nonatomic, assign) BOOL curSilent;
@end

@implementation HVMuteGlyphView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.userInteractionEnabled = NO;
        self.animated = YES;

        _docLayer = [CALayer layer];
        _docLayer.bounds = CGRectMake(0, 0, 48, 48);
        _docLayer.anchorPoint = CGPointZero;
        _docLayer.position = CGPointZero;
        [self.layer addSublayer:_docLayer];

        // br1: 48x48 @ (24,38.7), anchor (0.5, 0.791667), scale 1.05
        _br1 = [CATransformLayer layer];
        _br1.bounds = CGRectMake(0, 0, 48, 48);
        _br1.anchorPoint = CGPointMake(0.5, 0.791667);
        _br1.position = CGPointMake(24, 38.7);
        _br1.transform = CATransform3DMakeScale(1.05, 1.05, 1.0);
        [_docLayer addSublayer:_br1];

        // br2: 48x48 @ (24,38) inside br1, anchor (0.5, 0.791667)
        _br2 = [CATransformLayer layer];
        _br2.bounds = CGRectMake(0, 0, 48, 48);
        _br2.anchorPoint = CGPointMake(0.5, 0.791667);
        _br2.position = CGPointMake(24, 38);
        [_br1 addSublayer:_br2];

        // Dynamic bell (unmuted bell ~24.43 x 22.0 @ (23.7, 27) after 0.3 scale of the 81.4x73.3 vector)
        _bell = [CAShapeLayer layer];
        _bell.bounds = CGRectMake(0, 0, 25.0, 22.5);
        _bell.position = CGPointMake(23.8, 26.6);
        _bell.fillColor = [UIColor whiteColor].CGColor;
        _bell.path = [self bellPathInBounds:_bell.bounds].CGPath;
        [_br2 addSublayer:_bell];

        _clapper = [CAShapeLayer layer];
        _clapper.bounds = CGRectMake(0, 0, 8.0, 8.0);
        _clapper.position = CGPointMake(24.0, 37.6);
        _clapper.fillColor = [UIColor whiteColor].CGColor;
        _clapper.path = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(0, 0, 8, 8)].CGPath;
        [_br2 addSublayer:_clapper];

        // strike: bounds 2.07x2.07 @ (12,36.7), anchor (0.5,1.0), r 1.035, #FE6064 rotated 45deg, opacity 0
        _strike = [CALayer layer];
        _strike.bounds = CGRectMake(0, 0, 2.07, 2.07);
        _strike.position = CGPointMake(12, 36.7);
        _strike.anchorPoint = CGPointMake(0.5, 1.0);
        _strike.cornerRadius = 1.035;
        _strike.backgroundColor = [UIColor colorWithRed:254.0/255.0 green:96.0/255.0 blue:100.0/255.0 alpha:1.0].CGColor;
        _strike.opacity = 0.0f;
        _strike.transform = CATransform3DMakeRotation(M_PI / 4.0, 0, 0, 1);
        [_br2 addSublayer:_strike];
    }
    return self;
}

- (UIBezierPath *)bellPathInBounds:(CGRect)b {
    CGFloat w = b.size.width, h = b.size.height;
    UIBezierPath *p = [UIBezierPath bezierPath];
    // top knob + dome + flare
    [p moveToPoint:CGPointMake(w * 0.5, h * 0.02)];
    [p addCurveToPoint:CGPointMake(w * 0.58, h * 0.11) controlPoint1:CGPointMake(w * 0.54, h * 0.02) controlPoint2:CGPointMake(w * 0.58, h * 0.06)];
    [p addCurveToPoint:CGPointMake(w * 0.86, h * 0.58) controlPoint1:CGPointMake(w * 0.78, h * 0.17) controlPoint2:CGPointMake(w * 0.86, h * 0.38)];
    [p addLineToPoint:CGPointMake(w * 0.86, h * 0.70)];
    [p addCurveToPoint:CGPointMake(w * 0.98, h * 0.86) controlPoint1:CGPointMake(w * 0.86, h * 0.77) controlPoint2:CGPointMake(w * 0.92, h * 0.82)];
    [p addCurveToPoint:CGPointMake(w * 0.93, h * 0.92) controlPoint1:CGPointMake(w * 0.99, h * 0.89) controlPoint2:CGPointMake(w * 0.96, h * 0.92)];
    [p addLineToPoint:CGPointMake(w * 0.07, h * 0.92)];
    [p addCurveToPoint:CGPointMake(w * 0.02, h * 0.86) controlPoint1:CGPointMake(w * 0.04, h * 0.92) controlPoint2:CGPointMake(w * 0.01, h * 0.89)];
    [p addCurveToPoint:CGPointMake(w * 0.14, h * 0.70) controlPoint1:CGPointMake(w * 0.08, h * 0.82) controlPoint2:CGPointMake(w * 0.14, h * 0.77)];
    [p addLineToPoint:CGPointMake(w * 0.14, h * 0.58)];
    [p addCurveToPoint:CGPointMake(w * 0.42, h * 0.11) controlPoint1:CGPointMake(w * 0.14, h * 0.38) controlPoint2:CGPointMake(w * 0.22, h * 0.17)];
    [p addCurveToPoint:CGPointMake(w * 0.5, h * 0.02) controlPoint1:CGPointMake(w * 0.42, h * 0.06) controlPoint2:CGPointMake(w * 0.46, h * 0.02)];
    [p closePath];
    return p;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat side = MIN(self.bounds.size.width, self.bounds.size.height);
    if (side < 1) return;
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    _docLayer.position = CGPointMake((self.bounds.size.width - side) * 0.5, (self.bounds.size.height - side) * 0.5);
    _docLayer.transform = CATransform3DMakeScale(side / 48.0, side / 48.0, 1.0);
    [CATransaction commit];
}

- (void)setSilent:(BOOL)silent {
    [self setSilent:silent animated:YES];
}

- (void)setSilent:(BOOL)silent animated:(BOOL)animated {
    if (_silent == silent && _curSilent == silent && _strike.opacity > 0) return;
    _silent = silent;
    BOOL animate = animated && self.animated;
    UIColor *ringerColor = [UIColor whiteColor];
    UIColor *silentColor = [UIColor colorWithRed:254.0/255.0 green:96.0/255.0 blue:100.0/255.0 alpha:1.0];
    UIColor *target = silent ? silentColor : ringerColor;

    if (!animate) {
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        _bell.fillColor = target.CGColor;
        _clapper.fillColor = target.CGColor;
        CGFloat h = silent ? 34.8 : 2.07;
        _strike.bounds = CGRectMake(0, 0, 2.07, h);
        _strike.opacity = silent ? 0.5f : 0.0f;
        _br1.transform = silent ? CATransform3DConcat(CATransform3DMakeScale(1.05, 1.05, 1.0), CATransform3DMakeRotation(M_PI / 6.0, 0, 0, 1))
                                : CATransform3DMakeScale(1.05, 1.05, 1.0);
        _br2.transform = silent ? CATransform3DMakeRotation(-M_PI / 6.0, 0, 0, 1) : CATransform3DIdentity;
        [CATransaction commit];
        _curSilent = silent;
        return;
    }

    CGFloat oldH = _strike.bounds.size.height;
    if (silent) {
        // ringer → silent
        CASpringAnimation *a = HVMakeSpring(2.0, 400.0, 39.0, 1.0, 0, @(oldH), @34.8);
        HVApplyAnimation(@"bounds.size.height", a, _strike, @34.8);
        CABasicAnimation *op = HVMakeEase(@"opacity", 0.0460093, 0, @(_strike.opacity), @0.5);
        HVApplyAnimation(@"opacity", op, _strike, @0.5);
        // bell colors: CABasic 0.215497s ease(0.25,0.1,0.25,1)
        for (CAShapeLayer *l in @[_bell, _clapper]) {
            CABasicAnimation *ca = HVMakeEase(@"fillColor", 0.215497, 0, (id)l.fillColor, (id)silentColor.CGColor);
            HVApplyAnimation(@"fillColor", ca, l, (id)silentColor.CGColor);
        }
        // br1 +30deg: m1.25 k300 d25 3.0 ; br2 -30deg: m2 k300 d25 3.0 begin 0.0475
        CATransform3D base1 = CATransform3DMakeScale(1.05, 1.05, 1.0);
        CATransform3D to1 = CATransform3DConcat(base1, CATransform3DMakeRotation(M_PI / 6.0, 0, 0, 1));
        CASpringAnimation *r1 = HVMakeSpring(1.25, 300.0, 25.0, 3.0, 0, [NSValue valueWithCATransform3D:base1], [NSValue valueWithCATransform3D:to1]);
        HVApplyAnimation(@"transform", r1, _br1, [NSValue valueWithCATransform3D:to1]);
        CATransform3D to2 = CATransform3DMakeRotation(-M_PI / 6.0, 0, 0, 1);
        CASpringAnimation *r2 = HVMakeSpring(2.0, 300.0, 25.0, 3.0, 0.0475, [NSValue valueWithCATransform3D:CATransform3DIdentity], [NSValue valueWithCATransform3D:to2]);
        HVApplyAnimation(@"transform", r2, _br2, [NSValue valueWithCATransform3D:to2]);
    } else {
        // silent → ringer
        CABasicAnimation *ba = HVMakeEase(@"bounds.size.height", 0.25, 0, @(oldH), @2.07);
        HVApplyAnimation(@"bounds.size.height", ba, _strike, @2.07);
        CABasicAnimation *op = HVMakeEase(@"opacity", 0.25, 0, @(_strike.opacity), @0.0);
        HVApplyAnimation(@"opacity", op, _strike, @0.0);
        for (CAShapeLayer *l in @[_bell, _clapper]) {
            CABasicAnimation *ca = HVMakeEase(@"fillColor", 0.215497, 0, (id)l.fillColor, (id)ringerColor.CGColor);
            HVApplyAnimation(@"fillColor", ca, l, (id)ringerColor.CGColor);
        }
        CATransform3D base1 = CATransform3DMakeScale(1.05, 1.05, 1.0);
        CATransform3D from1 = CATransform3DConcat(base1, CATransform3DMakeRotation(M_PI / 6.0, 0, 0, 1));
        CASpringAnimation *r1 = HVMakeSpring(2.0, 300.0, 400.0, 3.0, 0, [NSValue valueWithCATransform3D:from1], [NSValue valueWithCATransform3D:base1]);
        HVApplyAnimation(@"transform", r1, _br1, [NSValue valueWithCATransform3D:base1]);
        CATransform3D from2 = CATransform3DMakeRotation(-M_PI / 6.0, 0, 0, 1);
        CASpringAnimation *r2 = HVMakeSpring(1.0, 800.0, 8.0, 3.0, 0.155, [NSValue valueWithCATransform3D:from2], [NSValue valueWithCATransform3D:CATransform3DIdentity]);
        HVApplyAnimation(@"transform", r2, _br2, [NSValue valueWithCATransform3D:CATransform3DIdentity]);
    }
    _curSilent = silent;
}

@end
