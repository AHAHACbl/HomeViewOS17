#import "HVDesignTokens.h"

const CGFloat HVNativeStageSize        = 544.0;
const CGFloat HVNativeCornerRadius     = 86.0;
const CGFloat HVRushmoreSwitcherScale  = 0.643; // RushmoreFramework FaceSwitcherZoomMode.scale
const CGFloat HVTileCornerRadius       = 34.0;
const CGFloat HVPillCornerRadius       = 24.0;
const CGFloat HVAppIconSize            = 80.0; // Charcuterie AppDrawerGrid.Metrics.elementWidth
const CGFloat HVAppIconCornerRadius    = 17.9; // 80pt icon squircle

static UIColor *HVRGB(CGFloat r, CGFloat g, CGFloat b) {
    return [UIColor colorWithRed:r green:g blue:b alpha:1.0];
}

@implementation HVDesignTokens

+ (HVSpringSpec)springWithMass:(CGFloat)mass stiffness:(CGFloat)stiffness damping:(CGFloat)damping duration:(CGFloat)duration {
    return (HVSpringSpec){ mass, stiffness, damping, duration };
}

+ (HVSpringSpec)rushmoreZoomInSpring {
    // RushmoreFramework FaceSwitcherZoomMode.zoomInAnimation: spring(response 0.33, dampingFraction 0.875)
    return [self springWithMass:1.0 stiffness:362.4838 damping:33.3235 duration:0.75];
}

+ (HVSpringSpec)rushmoreZoomOutSpring {
    // RushmoreFramework FaceSwitcherZoomMode.zoomOutAnimation: spring(response 0.45, dampingFraction 0.875)
    return [self springWithMass:1.0 stiffness:194.9736 damping:24.4365 duration:0.9];
}

+ (HVSpringSpec)rushmoreSwipeSnapBackSpring {
    // FaceSwitcherViewingSwipeMaxSnapResponse/Damping: 0.55 / 0.8
    return [self springWithMass:1.0 stiffness:130.5234 damping:18.2793 duration:1.0];
}

+ (HVSpringSpec)drawerPresentSpring {
    return [self springWithMass:2.0 stiffness:300.0 damping:50.0 duration:0.8];
}

+ (HVSpringSpec)cupBoardStretchSpring {
    return [self springWithMass:2.0 stiffness:300.0 damping:36.0 duration:1.0];
}

+ (HVSpringSpec)tilePressSpring {
    return [self springWithMass:2.0 stiffness:300.0 damping:36.0 duration:1.0];
}

+ (HVSpringSpec)liveActivityMorphSpring {
    return [self springWithMass:2.0 stiffness:300.0 damping:50.0 duration:0.8];
}

+ (HVSpringSpec)playPauseSpring {
    return [self springWithMass:1.0 stiffness:845.74 damping:58.1632 duration:0.3175];
}

+ (HVSpringSpec)skipSpring {
    return [self springWithMass:1.0 stiffness:617.051 damping:49.681 duration:0.371708];
}

+ (HVSpringSpec)sliderTrackSpring {
    return [self springWithMass:2.0 stiffness:300.0 damping:36.0 duration:1.0];
}

+ (HVSpringSpec)sliderThumbSpring {
    return [self springWithMass:2.0 stiffness:300.0 damping:50.0 duration:0.8];
}

+ (HVSpringSpec)sliderPeakSpring {
    return [self springWithMass:2.0 stiffness:400.0 damping:39.0 duration:1.0];
}

+ (HVSpringSpec)createAFaceShuffleSpring {
    return [self springWithMass:2.0 stiffness:300.0 damping:50.0 duration:4.0];
}

+ (void)animateLayer:(CALayer *)layer
             keyPath:(NSString *)keyPath
           fromValue:(id)fromValue
             toValue:(id)toValue
              spring:(HVSpringSpec)spec {
    [self animateLayer:layer keyPath:keyPath fromValue:fromValue toValue:toValue spring:spec beginTime:0];
}

+ (void)animateLayer:(CALayer *)layer
             keyPath:(NSString *)keyPath
           fromValue:(id)fromValue
             toValue:(id)toValue
              spring:(HVSpringSpec)spec
           beginTime:(CFTimeInterval)beginTime {
    if (!layer || keyPath.length == 0) return;
    CASpringAnimation *a = [CASpringAnimation animationWithKeyPath:keyPath];
    a.mass = MAX(0.01, spec.mass);
    a.stiffness = MAX(0.01, spec.stiffness);
    a.damping = MAX(0.01, spec.damping);
    a.initialVelocity = 0;
    a.duration = spec.duration;
    a.beginTime = beginTime;
    a.fillMode = kCAFillModeBackwards;
    a.fromValue = fromValue;
    a.toValue = toValue;
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    if (toValue) [layer setValue:toValue forKeyPath:keyPath];
    [layer addAnimation:a forKey:keyPath];
    [CATransaction commit];
}

+ (void)animateWithSpring:(HVSpringSpec)spec
               animations:(void (^)(void))animations
               completion:(void (^)(BOOL))completion {
    UISpringTimingParameters *params = [[UISpringTimingParameters alloc] initWithMass:spec.mass
                                                                            stiffness:spec.stiffness
                                                                              damping:spec.damping
                                                                      initialVelocity:CGVectorMake(0, 0)];
    UIViewPropertyAnimator *anim = [[UIViewPropertyAnimator alloc] initWithDuration:spec.duration
                                                                   timingParameters:params];
    [anim addAnimations:animations];
    if (completion) {
        [anim addCompletion:^(UIViewAnimatingPosition finalPosition) {
            completion(finalPosition == UIViewAnimatingPositionEnd);
        }];
    }
    [anim startAnimation];
}

+ (NSString *)titleForFaceKind:(HVFaceKind)kind {
    switch (kind) {
        case HVFaceKindHomeModular: return @"Home Modular";
        case HVFaceKindModular:     return @"Modular";
        case HVFaceKindDigital:     return @"Digital";
        case HVFaceKindAnalog:      return @"Analog";
        case HVFaceKindFade:        return @"Fade";
        case HVFaceKindFlow:        return @"Flow";
        case HVFaceKindWeather:     return @"Weather";
        case HVFaceKindCalendar:    return @"Calendar";
        case HVFaceKindHomeCameras: return @"Home Cameras";
        case HVFaceKindPhotos:      return @"Photos";
        case HVFaceKindSnoopy:      return @"Snoopy";
        default:                    return @"HomeView";
    }
}

+ (NSString *)symbolForFaceKind:(HVFaceKind)kind {
    switch (kind) {
        case HVFaceKindHomeModular: return @"house.fill";
        case HVFaceKindModular:     return @"square.grid.2x2.fill";
        case HVFaceKindDigital:     return @"clock.fill";
        case HVFaceKindAnalog:      return @"clock.circle.fill";
        case HVFaceKindFade:        return @"circle.lefthalf.filled";
        case HVFaceKindFlow:        return @"drop.fill";
        case HVFaceKindWeather:     return @"cloud.sun.fill";
        case HVFaceKindCalendar:    return @"calendar";
        case HVFaceKindHomeCameras: return @"video.fill";
        case HVFaceKindPhotos:      return @"photo.fill";
        case HVFaceKindSnoopy:      return @"pawprint.fill";
        default:                    return @"sparkles";
    }
}

+ (NSString *)subtitleForFaceKind:(HVFaceKind)kind {
    // Authoritative face display names from each poster extension's Info.plist / Localizable.strings.
    switch (kind) {
        case HVFaceKindHomeModular: return @"Home Modular";
        case HVFaceKindModular:     return @"Modular";
        case HVFaceKindDigital:     return @"Digital";
        case HVFaceKindAnalog:      return @"Analog";
        case HVFaceKindFade:        return @"Fade";
        case HVFaceKindFlow:        return @"Flow";
        case HVFaceKindWeather:     return @"Weather";
        case HVFaceKindCalendar:    return @"Calendar";
        case HVFaceKindHomeCameras: return @"Home Cameras";
        case HVFaceKindPhotos:      return @"Photos";
        case HVFaceKindSnoopy:      return @"Snoopy";
        default:                    return @"";
    }
}

// Extracted from DimensionalAnalogPosterExtension Localizable.strings
+ (NSArray<NSDictionary<NSString *, id> *> *)fadeLooks {
    // DimensionalAnalogPosterExtension.appex Assets.car colors.json: all 21 looks (background/hands/secondHand, light appearance).
    return @[
        @{@"name": @"Blue and Midnight Blue", @"bg": HVRGB(0.329, 0.494, 0.682), @"hand": HVRGB(0.133, 0.196, 0.275), @"accent": HVRGB(0.729, 0.808, 0.910)},
        @{@"name": @"Light Mauve and Dark Mauve", @"bg": HVRGB(0.702, 0.624, 0.682), @"hand": HVRGB(0.286, 0.212, 0.271), @"accent": HVRGB(0.761, 0.878, 0.467)},
        @{@"name": @"Sienna and Dark Sienna", @"bg": HVRGB(0.698, 0.439, 0.294), @"hand": HVRGB(0.318, 0.165, 0.102), @"accent": HVRGB(0.306, 0.729, 1.000)},
        @{@"name": @"Light Sage Green and Dark Moss Green", @"bg": HVRGB(0.557, 0.655, 0.549), @"hand": HVRGB(0.204, 0.278, 0.220), @"accent": HVRGB(1.000, 0.753, 0.753)},
        @{@"name": @"Light Eucalyptus and Dark Spruce", @"bg": HVRGB(0.545, 0.655, 0.659), @"hand": HVRGB(0.176, 0.263, 0.271), @"accent": HVRGB(1.000, 0.788, 0.118)},
        @{@"name": @"Gold", @"bg": HVRGB(0.812, 0.765, 0.718), @"hand": HVRGB(0.392, 0.298, 0.224), @"accent": HVRGB(1.000, 0.569, 0.224)},
        @{@"name": @"Space Gray and Anthracite", @"bg": HVRGB(0.494, 0.486, 0.522), @"hand": HVRGB(0.243, 0.235, 0.271), @"accent": HVRGB(0.486, 0.839, 0.996)},
        @{@"name": @"Green and Evergreen", @"bg": HVRGB(0.243, 0.576, 0.361), @"hand": HVRGB(0.098, 0.231, 0.145), @"accent": HVRGB(0.729, 0.851, 0.776)},
        @{@"name": @"Sky Blue and Blue", @"bg": HVRGB(0.729, 0.808, 0.910), @"hand": HVRGB(0.196, 0.298, 0.408), @"accent": HVRGB(0.329, 0.494, 0.682)},
        @{@"name": @"Mint and Hunter Green", @"bg": HVRGB(0.729, 0.851, 0.776), @"hand": HVRGB(0.145, 0.345, 0.216), @"accent": HVRGB(0.243, 0.576, 0.361)},
        @{@"name": @"Light Peach and Terracotta", @"bg": HVRGB(1.000, 0.796, 0.690), @"hand": HVRGB(0.533, 0.263, 0.176), @"accent": HVRGB(0.890, 0.439, 0.294)},
        @{@"name": @"Lavender and Purple", @"bg": HVRGB(0.784, 0.769, 0.898), @"hand": HVRGB(0.306, 0.298, 0.420), @"accent": HVRGB(0.510, 0.494, 0.698)},
        @{@"name": @"Light Red", @"bg": HVRGB(1.000, 0.808, 0.855), @"hand": HVRGB(0.522, 0.224, 0.294), @"accent": HVRGB(0.871, 0.373, 0.490)},
        @{@"name": @"Light Yellow", @"bg": HVRGB(0.988, 0.933, 0.718), @"hand": HVRGB(0.439, 0.314, 0.102), @"accent": HVRGB(1.000, 0.729, 0.243)},
        @{@"name": @"Orange and Burnt Umber", @"bg": HVRGB(0.890, 0.439, 0.294), @"hand": HVRGB(0.357, 0.176, 0.118), @"accent": HVRGB(1.000, 0.796, 0.690)},
        @{@"name": @"Purple and Dark Purple", @"bg": HVRGB(0.510, 0.494, 0.698), @"hand": HVRGB(0.204, 0.196, 0.278), @"accent": HVRGB(0.784, 0.769, 0.898)},
        @{@"name": @"Pink and Dark Burgundy", @"bg": HVRGB(0.871, 0.373, 0.490), @"hand": HVRGB(0.349, 0.149, 0.196), @"accent": HVRGB(1.000, 0.808, 0.855)},
        @{@"name": @"Rose and Red Clay", @"bg": HVRGB(0.812, 0.698, 0.686), @"hand": HVRGB(0.392, 0.200, 0.184), @"accent": HVRGB(1.000, 0.416, 0.816)},
        @{@"name": @"Silver and Graphite", @"bg": HVRGB(0.706, 0.714, 0.733), @"hand": HVRGB(0.239, 0.247, 0.271), @"accent": HVRGB(0.835, 0.996, 0.518)},
        @{@"name": @"Cream and Charcoal", @"bg": HVRGB(0.929, 0.922, 0.910), @"hand": HVRGB(0.243, 0.235, 0.271), @"accent": HVRGB(1.000, 0.322, 0.118)},
        @{@"name": @"Marigold and Walnut", @"bg": HVRGB(1.000, 0.729, 0.243), @"hand": HVRGB(0.427, 0.243, 0.027), @"accent": HVRGB(0.988, 0.933, 0.718)},
    ];
}

// Exact color ramps extracted from ResponsiveArtPosterExtension.appex/face.json
+ (NSArray<NSDictionary<NSString *, id> *> *)flowLooks {
    return @[
        @{@"name": @"Pink & Blue", @"dark": @NO, @"ramp": @[
            HVRGB(0.780, 0.761, 0.894), HVRGB(0.902, 0.502, 0.773), HVRGB(0.984, 0.380, 0.702),
            HVRGB(0.290, 0.635, 0.898), HVRGB(0.286, 0.376, 0.894)
        ]},
        @{@"name": @"Purple & Aqua", @"dark": @NO, @"ramp": @[
            HVRGB(0.718, 0.737, 0.886), HVRGB(0.710, 0.694, 0.882), HVRGB(0.678, 0.557, 0.875),
            HVRGB(0.573, 0.851, 0.714), HVRGB(0.169, 0.569, 0.686)
        ]},
        @{@"name": @"Silver", @"dark": @NO, @"ramp": @[
            HVRGB(0.706, 0.714, 0.733), HVRGB(0.706, 0.714, 0.733), HVRGB(0.608, 0.620, 0.639),
            HVRGB(0.510, 0.525, 0.545), HVRGB(0.706, 0.714, 0.733)
        ]},
        @{@"name": @"Space Gray Dark", @"dark": @YES, @"ramp": @[
            HVRGB(0.020, 0.020, 0.030), HVRGB(0.120, 0.120, 0.145), HVRGB(0.320, 0.315, 0.355),
            HVRGB(0.494, 0.486, 0.522), HVRGB(0.140, 0.135, 0.160)
        ]},
        @{@"name": @"Rose Dark", @"dark": @YES, @"ramp": @[
            HVRGB(0.030, 0.015, 0.020), HVRGB(0.240, 0.140, 0.150), HVRGB(0.592, 0.412, 0.396),
            HVRGB(0.812, 0.698, 0.686), HVRGB(0.220, 0.130, 0.140)
        ]},
        @{@"name": @"Starlight", @"dark": @NO, @"ramp": @[
            HVRGB(0.812, 0.765, 0.718), HVRGB(0.740, 0.670, 0.610), HVRGB(0.592, 0.510, 0.439),
            HVRGB(0.710, 0.640, 0.580), HVRGB(0.812, 0.765, 0.718)
        ]}
    ];
}

// Extracted from WidgetFaceExtension Localizable.strings
+ (NSArray<NSDictionary<NSString *, id> *> *)modularThemes {
    // WidgetFaceExtension.appex Assets.car colors.json: all 32 theme groups (light palette).
    return @[
        @{@"name": @"Blue 1", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.329, 0.494, 0.682), @"dark": @NO},
        @{@"name": @"Blue 2", @"bg": HVRGB(0.133, 0.196, 0.275), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.729, 0.808, 0.910), @"dark": @NO},
        @{@"name": @"Blue 3", @"bg": HVRGB(0.133, 0.196, 0.275), @"fg": HVRGB(0.729, 0.808, 0.910), @"accent": HVRGB(0.329, 0.494, 0.682), @"dark": @NO},
        @{@"name": @"Curated 1", @"bg": HVRGB(0.192, 0.075, 0.075), @"fg": HVRGB(0.992, 0.749, 0.580), @"accent": HVRGB(0.655, 0.361, 0.361), @"dark": @NO},
        @{@"name": @"Curated 2", @"bg": HVRGB(0.082, 0.118, 0.184), @"fg": HVRGB(0.663, 0.961, 1.000), @"accent": HVRGB(0.373, 0.451, 0.592), @"dark": @NO},
        @{@"name": @"Curated 3", @"bg": HVRGB(0.102, 0.122, 0.086), @"fg": HVRGB(0.988, 0.980, 0.420), @"accent": HVRGB(0.455, 0.529, 0.302), @"dark": @NO},
        @{@"name": @"Curated 4", @"bg": HVRGB(0.098, 0.145, 0.137), @"fg": HVRGB(0.859, 1.000, 0.455), @"accent": HVRGB(0.427, 0.612, 0.545), @"dark": @NO},
        @{@"name": @"Fullcolor", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(1.000, 1.000, 1.000), @"dark": @NO},
        @{@"name": @"Green 1", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.243, 0.576, 0.361), @"dark": @NO},
        @{@"name": @"Green 2", @"bg": HVRGB(0.098, 0.231, 0.145), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.729, 0.851, 0.776), @"dark": @NO},
        @{@"name": @"Green 3", @"bg": HVRGB(0.098, 0.231, 0.145), @"fg": HVRGB(0.729, 0.851, 0.776), @"accent": HVRGB(0.243, 0.576, 0.361), @"dark": @NO},
        @{@"name": @"Hardware 1", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.706, 0.714, 0.733), @"dark": @NO},
        @{@"name": @"Hardware 2", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.494, 0.486, 0.522), @"dark": @NO},
        @{@"name": @"Hardware 3", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.812, 0.698, 0.686), @"dark": @NO},
        @{@"name": @"Hardware 4", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.812, 0.765, 0.718), @"dark": @NO},
        @{@"name": @"Linen", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.839, 0.824, 0.808), @"dark": @NO},
        @{@"name": @"Mauve", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.675, 0.608, 0.624), @"dark": @NO},
        @{@"name": @"Mocha", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.671, 0.639, 0.596), @"dark": @NO},
        @{@"name": @"Orange 1", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.890, 0.439, 0.294), @"dark": @NO},
        @{@"name": @"Orange 2", @"bg": HVRGB(0.357, 0.176, 0.118), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(1.000, 0.796, 0.690), @"dark": @NO},
        @{@"name": @"Orange 3", @"bg": HVRGB(0.357, 0.176, 0.118), @"fg": HVRGB(1.000, 0.796, 0.690), @"accent": HVRGB(0.890, 0.439, 0.294), @"dark": @NO},
        @{@"name": @"Pink 1", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.867, 0.373, 0.490), @"dark": @NO},
        @{@"name": @"Pink 2", @"bg": HVRGB(0.349, 0.149, 0.196), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(1.000, 0.808, 0.855), @"dark": @NO},
        @{@"name": @"Pink 3", @"bg": HVRGB(0.349, 0.149, 0.196), @"fg": HVRGB(1.000, 0.808, 0.855), @"accent": HVRGB(0.867, 0.373, 0.490), @"dark": @NO},
        @{@"name": @"Purple 1", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.510, 0.494, 0.698), @"dark": @NO},
        @{@"name": @"Purple 2", @"bg": HVRGB(0.204, 0.196, 0.278), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.784, 0.769, 0.898), @"dark": @NO},
        @{@"name": @"Purple 3", @"bg": HVRGB(0.204, 0.196, 0.278), @"fg": HVRGB(0.784, 0.769, 0.898), @"accent": HVRGB(0.510, 0.494, 0.698), @"dark": @NO},
        @{@"name": @"Sage", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.643, 0.722, 0.616), @"dark": @NO},
        @{@"name": @"Slate", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.573, 0.671, 0.694), @"dark": @NO},
        @{@"name": @"Yellow 1", @"bg": HVRGB(0.000, 0.000, 0.000), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(1.000, 0.729, 0.243), @"dark": @NO},
        @{@"name": @"Yellow 2", @"bg": HVRGB(0.427, 0.243, 0.027), @"fg": HVRGB(1.000, 1.000, 1.000), @"accent": HVRGB(0.988, 0.863, 0.553), @"dark": @NO},
        @{@"name": @"Yellow 3", @"bg": HVRGB(0.427, 0.243, 0.027), @"fg": HVRGB(0.988, 0.933, 0.718), @"accent": HVRGB(1.000, 0.729, 0.243), @"dark": @NO},
    ];
}

// All 14 official looks extracted from SnoopyPoster.appex Localizable.strings
+ (NSArray<NSDictionary<NSString *, id> *> *)snoopyLooks {
    // Exact SnoopyPoster.appex Assets.car colors.json (UIAppearanceAny light palette); Sunday Surprise is dynamic in firmware.
    return @[
        @{@"name": @"Newspaper", @"bg": HVRGB(0.894, 0.894, 0.894), @"fg": HVRGB(0.141, 0.141, 0.141), @"accent": HVRGB(0.141, 0.141, 0.141), @"dark": @NO},
        @{@"name": @"Blanket Blue", @"bg": HVRGB(0.478, 0.608, 0.871), @"fg": HVRGB(0.141, 0.180, 0.259), @"accent": HVRGB(0.141, 0.180, 0.259), @"dark": @YES},
        @{@"name": @"Doghouse Red", @"bg": HVRGB(0.902, 0.369, 0.408), @"fg": HVRGB(0.271, 0.110, 0.122), @"accent": HVRGB(0.271, 0.110, 0.122), @"dark": @YES},
        @{@"name": @"Woodstock Yellow", @"bg": HVRGB(0.937, 0.808, 0.502), @"fg": HVRGB(0.302, 0.200, 0.133), @"accent": HVRGB(0.302, 0.200, 0.133), @"dark": @NO},
        @{@"name": @"Beach Teal", @"bg": HVRGB(0.451, 0.729, 0.741), @"fg": HVRGB(0.133, 0.220, 0.224), @"accent": HVRGB(0.133, 0.220, 0.224), @"dark": @YES},
        @{@"name": @"Campfire Orange", @"bg": HVRGB(0.925, 0.522, 0.502), @"fg": HVRGB(0.275, 0.153, 0.149), @"accent": HVRGB(0.275, 0.153, 0.149), @"dark": @YES},
        @{@"name": @"Great Pumpkin", @"bg": HVRGB(1.000, 0.671, 0.439), @"fg": HVRGB(0.302, 0.200, 0.133), @"accent": HVRGB(0.302, 0.200, 0.133), @"dark": @NO},
        @{@"name": @"Lucy Blue", @"bg": HVRGB(0.412, 0.510, 0.851), @"fg": HVRGB(0.122, 0.153, 0.259), @"accent": HVRGB(0.122, 0.153, 0.259), @"dark": @YES},
        @{@"name": @"Lunar Lavender", @"bg": HVRGB(0.694, 0.600, 0.859), @"fg": HVRGB(0.208, 0.180, 0.259), @"accent": HVRGB(0.208, 0.180, 0.259), @"dark": @YES},
        @{@"name": @"Peppermint Patty", @"bg": HVRGB(0.675, 0.851, 0.553), @"fg": HVRGB(0.204, 0.255, 0.169), @"accent": HVRGB(0.204, 0.255, 0.169), @"dark": @NO},
        @{@"name": @"Scout Green", @"bg": HVRGB(0.486, 0.733, 0.573), @"fg": HVRGB(0.145, 0.220, 0.173), @"accent": HVRGB(0.145, 0.220, 0.173), @"dark": @YES},
        @{@"name": @"Sunday Surprise", @"bg": HVRGB(0.894, 0.894, 0.894), @"fg": HVRGB(0.141, 0.141, 0.141), @"accent": HVRGB(0.141, 0.141, 0.141), @"dark": @NO},
        @{@"name": @"Sunset Pink", @"bg": HVRGB(0.812, 0.502, 0.682), @"fg": HVRGB(0.243, 0.149, 0.204), @"accent": HVRGB(0.243, 0.149, 0.204), @"dark": @YES},
        @{@"name": @"Violet Gray", @"bg": HVRGB(0.502, 0.502, 0.714), @"fg": HVRGB(0.153, 0.149, 0.216), @"accent": HVRGB(0.153, 0.149, 0.216), @"dark": @YES},
    ];
}

// Extracted from SimpleDigitalPosterExtension Localizable.strings
+ (NSArray<NSDictionary<NSString *, id> *> *)digitalLooks {
    // SimpleDigitalPosterExtension.appex Assets.car colors.json Looks/color-0..7 (light palette).
    return @[
        @{@"name": @"Silver", @"bg": HVRGB(0.706, 0.714, 0.733), @"fg": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(1.000, 1.000, 1.000)},
        @{@"name": @"Space Gray", @"bg": HVRGB(0.494, 0.486, 0.522), @"fg": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(1.000, 1.000, 1.000)},
        @{@"name": @"Rose", @"bg": HVRGB(0.812, 0.698, 0.686), @"fg": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(1.000, 1.000, 1.000)},
        @{@"name": @"Starlight", @"bg": HVRGB(0.812, 0.765, 0.718), @"fg": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(1.000, 1.000, 1.000)},
        @{@"name": @"Dark Sky Blue and Navy", @"bg": HVRGB(0.196, 0.396, 0.576), @"fg": HVRGB(1.000, 0.843, 0.224), @"accent": HVRGB(1.000, 1.000, 1.000)},
        @{@"name": @"Dark Gold and Dark Sepia", @"bg": HVRGB(0.663, 0.518, 0.000), @"fg": HVRGB(0.729, 0.851, 0.776), @"accent": HVRGB(1.000, 1.000, 1.000)},
        @{@"name": @"Sea Blue and Dark Blue-Green", @"bg": HVRGB(0.141, 0.357, 0.431), @"fg": HVRGB(1.000, 0.808, 0.855), @"accent": HVRGB(1.000, 1.000, 1.000)},
        @{@"name": @"Light Khaki and Dark Taupe", @"bg": HVRGB(0.859, 0.816, 0.725), @"fg": HVRGB(1.000, 0.467, 0.424), @"accent": HVRGB(1.000, 1.000, 1.000)},
    ];
}

// Extracted from SimpleClockPosterExtension Localizable.strings
+ (NSArray<NSDictionary<NSString *, id> *> *)analogLooks {
    // SimpleClockPosterExtension.appex Assets.car colors.json Colors/color-0..7 (light palette).
    return @[
        @{@"name": @"Silver", @"bg": HVRGB(0.706, 0.714, 0.733), @"marks": HVRGB(0.000, 0.000, 0.000), @"hand": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(0.510, 0.525, 0.545)},
        @{@"name": @"Space Gray", @"bg": HVRGB(0.494, 0.486, 0.522), @"marks": HVRGB(0.000, 0.000, 0.000), @"hand": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(0.784, 0.780, 0.796)},
        @{@"name": @"Rose", @"bg": HVRGB(0.812, 0.698, 0.686), @"marks": HVRGB(0.000, 0.000, 0.000), @"hand": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(0.592, 0.412, 0.396)},
        @{@"name": @"Starlight", @"bg": HVRGB(0.812, 0.765, 0.718), @"marks": HVRGB(0.000, 0.000, 0.000), @"hand": HVRGB(0.000, 0.000, 0.000), @"accent": HVRGB(0.592, 0.510, 0.439)},
        @{@"name": @"Olive and Dark Olive", @"bg": HVRGB(0.675, 0.675, 0.176), @"marks": HVRGB(1.000, 0.945, 0.576), @"hand": HVRGB(1.000, 0.945, 0.576), @"accent": HVRGB(0.769, 0.149, 0.553)},
        @{@"name": @"Lilac and Dark Pine", @"bg": HVRGB(0.820, 0.741, 0.851), @"marks": HVRGB(0.024, 0.247, 0.251), @"hand": HVRGB(0.024, 0.247, 0.251), @"accent": HVRGB(1.000, 0.322, 0.118)},
        @{@"name": @"Cerulean and Dark Mahogany", @"bg": HVRGB(0.184, 0.565, 0.729), @"marks": HVRGB(0.388, 0.133, 0.133), @"hand": HVRGB(0.388, 0.133, 0.133), @"accent": HVRGB(1.000, 0.894, 0.196)},
        @{@"name": @"Amber and Dark Khaki", @"bg": HVRGB(0.729, 0.525, 0.173), @"marks": HVRGB(1.000, 0.792, 0.000), @"hand": HVRGB(1.000, 0.792, 0.000), @"accent": HVRGB(0.157, 0.576, 0.757)},
    ];
}

+ (NSArray<NSDictionary<NSString *, id> *> *)calendarLooks {
    // CalendarPosterExtension.appex Assets.car colors.json: 12 look palettes (light + dark appearances).
    return @[
        @{@"name": @"Blue-Orange", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.922, 0.922, 0.922), @"numerals": HVRGB(0.580, 0.812, 1.000), @"secondary": HVRGB(1.000, 0.400, 0.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.180, 0.075, 0.000), @"darkNumerals": HVRGB(0.580, 0.812, 1.000), @"darkSecondary": HVRGB(1.000, 0.400, 0.000)},
        @{@"name": @"Mauve", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.675, 0.608, 0.624), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.675, 0.608, 0.624), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
        @{@"name": @"Mocha", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.671, 0.639, 0.596), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.671, 0.639, 0.596), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
        @{@"name": @"Neon-Blue", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.922, 0.922, 0.922), @"numerals": HVRGB(0.549, 0.831, 0.263), @"secondary": HVRGB(0.000, 0.769, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.004, 0.153, 0.188), @"darkNumerals": HVRGB(0.549, 0.831, 0.263), @"darkSecondary": HVRGB(0.000, 0.769, 1.000)},
        @{@"name": @"Orange-Purple", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.922, 0.922, 0.922), @"numerals": HVRGB(1.000, 0.729, 0.227), @"secondary": HVRGB(1.000, 0.239, 0.969), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.173, 0.035, 0.165), @"darkNumerals": HVRGB(1.000, 0.729, 0.227), @"darkSecondary": HVRGB(1.000, 0.239, 0.969)},
        @{@"name": @"Red-Blue", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.922, 0.922, 0.922), @"numerals": HVRGB(1.000, 0.322, 0.322), @"secondary": HVRGB(0.000, 0.435, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.027, 0.106, 0.216), @"darkNumerals": HVRGB(1.000, 0.322, 0.322), @"darkSecondary": HVRGB(0.000, 0.435, 1.000)},
        @{@"name": @"Rose", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.812, 0.698, 0.686), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.812, 0.698, 0.686), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
        @{@"name": @"Sage", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.643, 0.722, 0.616), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.643, 0.722, 0.616), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
        @{@"name": @"Silver", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.706, 0.714, 0.733), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.706, 0.714, 0.733), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
        @{@"name": @"Slate", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.573, 0.671, 0.694), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.573, 0.671, 0.694), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
        @{@"name": @"SpaceGray", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.494, 0.486, 0.522), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.494, 0.486, 0.522), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
        @{@"name": @"Starlight", @"accent": HVRGB(1.000, 1.000, 1.000), @"bg": HVRGB(0.812, 0.765, 0.718), @"numerals": HVRGB(0.000, 0.000, 0.000), @"secondary": HVRGB(0.996, 1.000, 1.000), @"darkAccent": HVRGB(1.000, 1.000, 1.000), @"darkBg": HVRGB(0.000, 0.000, 0.000), @"darkNumerals": HVRGB(0.812, 0.765, 0.718), @"darkSecondary": HVRGB(0.996, 1.000, 1.000)},
    ];
}

+ (NSArray<UIFont *> *)clockFaceFontsOfSize:(CGFloat)size {
    // Firmware typefaces (ClockFacePosters FontIdentifier): New York, SF Soft numeric, SF Rounded, Fakt Slab Stencil, ADT Slab Numeric, DIN.
    NSArray<NSString *> *psNames = @[@".NewYork-Regular", @".SFUISoft-Bold", @".SFUIRounded-Regular",
                                     @"FaktSlabStencilPro-Medium", @".ADTSlabNumeric-Bold", @"DINAlternate-Bold"];
    UIFontDescriptor *rounded = [[UIFont systemFontOfSize:size weight:UIFontWeightBold].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    UIFontDescriptor *serif   = [[UIFont systemFontOfSize:size weight:UIFontWeightSemibold].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignSerif];
    UIFontDescriptor *mono    = [[UIFont systemFontOfSize:size weight:UIFontWeightMedium].fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignMonospaced];
    NSArray<UIFont *> *fallbacks = @[
        [UIFont systemFontOfSize:size weight:UIFontWeightLight],
        [UIFont systemFontOfSize:size weight:UIFontWeightBold],
        rounded ? [UIFont fontWithDescriptor:rounded size:size] : [UIFont systemFontOfSize:size weight:UIFontWeightBold],
        serif   ? [UIFont fontWithDescriptor:serif   size:size] : [UIFont systemFontOfSize:size weight:UIFontWeightSemibold],
        mono    ? [UIFont fontWithDescriptor:mono    size:size] : [UIFont monospacedDigitSystemFontOfSize:size weight:UIFontWeightMedium],
        [UIFont systemFontOfSize:size weight:UIFontWeightBlack]
    ];
    NSMutableArray<UIFont *> *out = [NSMutableArray array];
    for (NSUInteger i = 0; i < psNames.count; i++) {
        UIFont *f = [UIFont fontWithName:psNames[i] size:size];
        if (!f) f = [UIFont fontWithName:[psNames[i] stringByReplacingOccurrencesOfString:@".SFUISoft-Bold" withString:@".SFUISoft-Semibold"] size:size];
        [out addObject:f ?: fallbacks[i]];
    }
    return out;
}

+ (void)applySquircleRadius:(CGFloat)radius toLayer:(CALayer *)layer {
    layer.cornerRadius = radius;
    layer.cornerCurve = kCACornerCurveContinuous;
}

+ (UIColor *)redNightColorWithLuminance:(CGFloat)luma alpha:(CGFloat)alpha {
    return [UIColor colorWithRed:MIN(1.0, luma * 0.96 + 0.04)
                           green:luma * 0.04
                            blue:luma * 0.02
                           alpha:alpha];
}

@end
