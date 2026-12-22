#import "HVSandwichShellViewController.h"
#import "HVDesignTokens.h"
#import "HVDataEngine.h"
#import "HVMetalEngine.h"
#import "HVLiquidGlassView.h"
#import "HVFaceBase.h"
#import "HVPrimaryFaces.h"
#import "HVShaderClockFaces.h"
#import "HVOverlaysAndApps.h"
#import "HVShellOverlays.h"
#import "HVWidgetGalleryViewController.h"
#import "HVFirmwareSound.h"
#import "HVSetupViewController.h"

@interface HVWidgetGalleryViewController (HVAutomation)
- (void)hidePreview;
- (void)previewKindForAutomation:(HVWidgetKind)kind;
@end

@interface HVSandwichShellViewController () <UIScrollViewDelegate, HVFaceHostDelegate>

// DeviceCornerEmulationPresenter continuous squircle stage
@property (nonatomic, strong) UIView *bezelFrameView;
@property (nonatomic, strong) UIView *stageView;

// Slice 0: Ambient Faces Carousel (Rushmore host)
@property (nonatomic, strong) UIScrollView *facesScrollView;
@property (nonatomic, strong) NSMutableArray<HVFaceViewController *> *faceControllers;

// Slice 0B: Rushmore Switcher / Editor / Gallery
@property (nonatomic, strong) HVRushmoreViewController *rushmoreVC;

// Chrono Widget Gallery (all 21 live widgets, add-to-stack + preview)
@property (nonatomic, strong) HVWidgetGalleryViewController *widgetGalleryVC;
@property (nonatomic, assign) BOOL widgetGalleryVisible;

// Slice 1: Charcuterie Swipe-Up App & Widget Drawer
@property (nonatomic, strong) HVAppDrawerViewController *drawerVC;
@property (nonatomic, assign) BOOL drawerVisible;

// Slice 2: Full-Screen Hosted App Container
@property (nonatomic, strong, nullable) HVAppHostViewController *activeAppVC;
@property (nonatomic, strong, nullable) HVSetupViewController *setupVC;

// Slice 3: CupBoard Swipe-Down Control Center
@property (nonatomic, strong) HVCupBoardViewController *cupBoardVC;
@property (nonatomic, assign) BOOL cupBoardVisible;

// Slice 4: Top Floating Live Activity Pill
@property (nonatomic, strong) HVLiveActivityPillView *liveActivityPill;

// Slice 5 & 8: Handoff Shockwave & Notification Banner
@property (nonatomic, strong) HVHandoffAndBannerLayer *handoffBannerLayer;

// Slice 6: Pumpkin Siri / Apple Intelligence Metal Overlay
@property (nonatomic, strong) HVSiriOverlayView *siriOverlay;

// Slice 7: Cerberus Face Recognition & Privacy Shroud
@property (nonatomic, strong) HVCerberusShroudView *cerberusShroud;

// Slice 9: Privacy Indicator, Home Affordance, Face Page Indicator, Red Night Mode Overlay
@property (nonatomic, strong) UIView *privacyDot;
@property (nonatomic, strong) HVLiquidGlassView *homeAffordance;
@property (nonatomic, strong) UIView *homeAffordanceBar;
@property (nonatomic, strong) UIView *redNightOverlay;
@property (nonatomic, strong) UIPageControl *facePageDots;

// Unified 60fps DisplayLink
@property (nonatomic, strong, nullable) CADisplayLink *displayLink;
@property (nonatomic, assign) CFTimeInterval launchTime;

@end

@implementation HVSandwichShellViewController

- (BOOL)prefersStatusBarHidden { return YES; }
- (UIRectEdge)preferredScreenEdgesDeferringSystemGestures { return UIRectEdgeAll; }

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    _faceControllers = [NSMutableArray array];
    _launchTime = CACurrentMediaTime();

    [self setupStageBezel];
    [self setupSlice0Faces];
    [self setupSlice1AppDrawer];
    [self setupSlice3CupBoard];
    [self setupSlice0BRushmore];
    [self setupWidgetGallery];
    [self setupTopSystemSlices];
    [self setupSystemGestures];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(onSystemStateChanged) name:HVDataEngineSystemStateDidChangeNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(onColorSchemePreferenceChanged) name:@"HVColorSchemePreferenceChanged" object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(onOpenURLCommand:) name:@"HVOpenURLCommandNotification" object:nil];
    NSString *envURL = [NSProcessInfo processInfo].environment[@"HV_OPEN_URL"];
    if (envURL.length) {
        __weak typeof(self) weakSelf = self;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.35 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [weakSelf handleAutomationURL:[NSURL URLWithString:envURL]];
        });
    }

    self.displayLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(onDisplayTick:)];
    if (@available(iOS 15.0, *)) {
        self.displayLink.preferredFrameRateRange = CAFrameRateRangeMake(30, 60, 60);
    }
    [self.displayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];

    [self onSystemStateChanged];
}

- (void)dealloc {
    [self.displayLink invalidate];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

#pragma mark - Stage Setup (DeviceCornerEmulationPresenter)

- (void)setupStageBezel {
    _bezelFrameView = [[UIView alloc] init];
    _bezelFrameView.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    _bezelFrameView.layer.borderWidth = 2.0;
    _bezelFrameView.layer.borderColor = [UIColor colorWithWhite:0.28 alpha:0.9].CGColor;
    [self.view addSubview:_bezelFrameView];

    _stageView = [[UIView alloc] init];
    _stageView.backgroundColor = [UIColor blackColor];
    _stageView.clipsToBounds = YES;
    [self.bezelFrameView addSubview:_stageView];
}

#pragma mark - Slice 0: All 11 Ambient Faces

- (void)setupSlice0Faces {
    _facesScrollView = [[UIScrollView alloc] init];
    _facesScrollView.pagingEnabled = YES;
    _facesScrollView.showsHorizontalScrollIndicator = NO;
    _facesScrollView.showsVerticalScrollIndicator = NO;
    _facesScrollView.bounces = YES;
    _facesScrollView.delegate = self;
    [self.stageView addSubview:_facesScrollView];

    _facePageDots = [[UIPageControl alloc] init];
    _facePageDots.hidesForSinglePage = YES;
    _facePageDots.userInteractionEnabled = NO;
    _facePageDots.alpha = 0.0;
    _facePageDots.pageIndicatorTintColor = [UIColor colorWithWhite:1.0 alpha:0.26];
    _facePageDots.currentPageIndicatorTintColor = [UIColor colorWithWhite:1.0 alpha:0.88];
    [self.stageView addSubview:_facePageDots];

    [self rebuildFacesDeck];
}

- (HVFaceViewController *)makeFaceVCForConfig:(HVFaceConfig *)cfg {
    switch (cfg.kind) {
        case HVFaceKindHomeModular: return [[HVHomeModularFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindModular:     return [[HVModularFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindDigital:     return [[HVDigitalFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindAnalog:      return [[HVAnalogFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindFade:        return [[HVFadeFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindFlow:        return [[HVFlowFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindWeather:     return [[HVWeatherFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindCalendar:    return [[HVCalendarFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindHomeCameras: return [[HVHomeCamerasFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindPhotos:      return [[HVPhotosFaceVC alloc] initWithConfig:cfg];
        case HVFaceKindSnoopy:      return [[HVSnoopyFaceVC alloc] initWithConfig:cfg];
        default:                    return [[HVHomeModularFaceVC alloc] initWithConfig:cfg];
    }
}

- (void)rebuildFacesDeck {
    for (HVFaceViewController *vc in self.faceControllers) {
        [vc willMoveToParentViewController:nil];
        [vc.view removeFromSuperview];
        [vc removeFromParentViewController];
    }
    [self.faceControllers removeAllObjects];

    NSArray<HVFaceConfig *> *configs = [HVDataEngine shared].faces;
    for (HVFaceConfig *cfg in configs) {
        HVFaceViewController *vc = [self makeFaceVCForConfig:cfg];
        vc.hostDelegate = self;
        [self addChildViewController:vc];
        [self.facesScrollView addSubview:vc.view];
        [vc didMoveToParentViewController:self];
        [self.faceControllers addObject:vc];
    }
    self.facePageDots.numberOfPages = configs.count;
    self.facePageDots.currentPage = MIN([HVDataEngine shared].activeFaceIndex, MAX(0, (NSInteger)configs.count - 1));
    [self layoutFacesScroll];
}

- (void)layoutFacesScroll {
    CGRect sb = self.stageView.bounds;
    CGFloat w = sb.size.width, h = sb.size.height;
    if (w < 20 || h < 20) return;
    self.facesScrollView.frame = sb;
    self.facesScrollView.contentSize = CGSizeMake(w * MAX(1, self.faceControllers.count), h);
    for (NSInteger i = 0; i < (NSInteger)self.faceControllers.count; i++) {
        self.faceControllers[i].view.frame = CGRectMake(i * w, 0, w, h);
    }
    NSInteger active = MIN(MAX(0, [HVDataEngine shared].activeFaceIndex), MAX(0, (NSInteger)self.faceControllers.count - 1));
    [self.facesScrollView setContentOffset:CGPointMake(active * w, 0) animated:NO];
    self.facePageDots.frame = CGRectMake(24, h - 48, w - 48, 16);
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    if (scrollView == self.facesScrollView) {
        [UIView animateWithDuration:0.2 animations:^{ self.facePageDots.alpha = 0.9; }];
    }
}

- (void)refreshGlassBackdropForActiveFace {
    NSInteger active = [HVDataEngine shared].activeFaceIndex;
    if (active >= 0 && active < (NSInteger)self.faceControllers.count && [self.faceControllers[active] isKindOfClass:[HVHomeModularFaceVC class]]) {
        [(HVHomeModularFaceVC *)self.faceControllers[active] reuploadGlassBackdrop];
    } else {
        [[HVMetalEngine shared] useProceduralBackdrop];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    if (scrollView == self.facesScrollView) {
        CGFloat w = MAX(self.stageView.bounds.size.width, 1.0);
        NSInteger idx = (NSInteger)round(scrollView.contentOffset.x / w);
        if (idx != [HVDataEngine shared].activeFaceIndex) [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.55f];
        [HVDataEngine shared].activeFaceIndex = MAX(0, MIN(idx, (NSInteger)self.faceControllers.count - 1));
        [self refreshGlassBackdropForActiveFace];
        self.facePageDots.currentPage = [HVDataEngine shared].activeFaceIndex;
        [UIView animateWithDuration:0.35 delay:0.8 options:0 animations:^{ self.facePageDots.alpha = 0.0; } completion:nil];
    }
}

- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView {
    if (scrollView == self.facesScrollView) {
        [UIView animateWithDuration:0.35 delay:0.8 options:0 animations:^{ self.facePageDots.alpha = 0.0; } completion:nil];
    }
}

#pragma mark - Slice 1: Charcuterie App & Widget Drawer

- (void)setupSlice1AppDrawer {
    _drawerVC = [[HVAppDrawerViewController alloc] init];
    __weak typeof(self) weakSelf = self;
    _drawerVC.onLaunchApp = ^(NSString *appID) {
        [weakSelf setDrawerVisible:NO animated:YES];
        if ([appID isEqualToString:@"siri"]) {
            [weakSelf.siriOverlay presentWithPrompt:nil];
        } else {
            [weakSelf presentAppWithIdentifier:appID];
        }
    };
    _drawerVC.onDismiss = ^{
        [weakSelf setDrawerVisible:NO animated:YES];
    };
    _drawerVC.onOpenWidgetGallery = ^{
        [weakSelf setWidgetGalleryVisible:YES];
    };
    [self addChildViewController:_drawerVC];
    _drawerVC.view.hidden = YES;
    _drawerVC.view.alpha = 0.0;
    [self.stageView addSubview:_drawerVC.view];
    [_drawerVC didMoveToParentViewController:self];
}

- (void)setDrawerVisible:(BOOL)visible animated:(BOOL)animated {
    self.drawerVisible = visible;
    [self.view setNeedsLayout];
    if (visible) {
        [self setCupBoardVisible:NO animated:NO];
        if (self.widgetGalleryVisible) [self setWidgetGalleryVisible:NO];
        [[HVFirmwareSound shared] playUISound:@"focus_change_large"];
        [self.drawerVC refreshGreetingAndIcons];
        self.drawerVC.view.hidden = NO;
        self.drawerVC.view.transform = CGAffineTransformMakeTranslation(0, self.stageView.bounds.size.height * 0.25);
    }
    void (^anim)(void) = ^{
        self.drawerVC.view.alpha = visible ? 1.0 : 0.0;
        self.drawerVC.view.transform = visible ? CGAffineTransformIdentity : CGAffineTransformMakeTranslation(0, self.stageView.bounds.size.height * 0.22);
        self.facesScrollView.transform = visible ? CGAffineTransformMakeScale(0.92, 0.92) : CGAffineTransformIdentity;
    };
    void (^done)(BOOL) = ^(BOOL f) {
        if (!visible) { self.drawerVC.view.hidden = YES; [[HVFirmwareSound shared] playUISound:@"focus_change_small"]; }
    };
    if (animated) [HVDesignTokens animateWithSpring:[HVDesignTokens drawerPresentSpring] animations:anim completion:done];
    else { anim(); done(YES); }
}

#pragma mark - Slice 2: Full-Screen App Host

- (void)presentSetup {
    if (self.setupVC) return;
    [self dismissActiveAppAnimated:NO];
    [self setDrawerVisible:NO animated:NO];
    [self setCupBoardVisible:NO animated:NO];
    HVSetupViewController *vc = [[HVSetupViewController alloc] init];
    __weak typeof(self) weakSelf = self;
    vc.onFinish = ^{
        HVSetupViewController *s = weakSelf.setupVC;
        if (!s) return;
        weakSelf.setupVC = nil;
        [s willMoveToParentViewController:nil];
        [s.view removeFromSuperview];
        [s removeFromParentViewController];
        [weakSelf.view setNeedsLayout];
    };
    [self addChildViewController:vc];
    vc.view.frame = self.stageView.bounds;
    [self.stageView insertSubview:vc.view belowSubview:self.cupBoardVC.view];
    [vc didMoveToParentViewController:self];
    self.setupVC = vc;
    [self.view setNeedsLayout];
}

- (void)presentAppWithIdentifier:(NSString *)appID {
    if ([appID isEqualToString:@"setup"]) { [self presentSetup]; return; }
    [self dismissActiveAppAnimated:NO];
    HVAppHostViewController *vc = [[HVAppHostViewController alloc] initWithAppIdentifier:appID];
    __weak typeof(self) weakSelf = self;
    vc.onDismiss = ^{ [weakSelf dismissActiveAppAnimated:YES]; };
    vc.onTriggerSiri = ^(NSString *prompt) { [weakSelf.siriOverlay presentWithPrompt:prompt]; };
    vc.onTriggerHandoff = ^{
        [weakSelf.handoffBannerLayer triggerHandoffShockwaveWithTitle:@"Handoff from iPhone" subtitle:@"Transferring Audio & Now Playing"];
    };
    [[HVFirmwareSound shared] playUISound:@"focus_change_app_icon"];
    [self addChildViewController:vc];
    vc.view.frame = self.stageView.bounds;
    vc.view.alpha = 0.0;
    vc.view.transform = CGAffineTransformMakeScale(0.88, 0.88);
    // Insert beneath Top Live Activity Pill & System Overlays
    [self.stageView insertSubview:vc.view belowSubview:self.cupBoardVC.view];
    [vc didMoveToParentViewController:self];
    self.activeAppVC = vc;
    [self.view setNeedsLayout];

    [HVDesignTokens animateWithSpring:[HVDesignTokens drawerPresentSpring] animations:^{
        vc.view.alpha = 1.0;
        vc.view.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)dismissActiveAppAnimated:(BOOL)animated {
    HVAppHostViewController *vc = self.activeAppVC;
    if (!vc) return;
    self.activeAppVC = nil;
    [self.view setNeedsLayout];
    void (^anim)(void) = ^{
        vc.view.alpha = 0.0;
        vc.view.transform = CGAffineTransformMakeScale(0.90, 0.90);
    };
    void (^done)(BOOL) = ^(BOOL f) {
        [vc willMoveToParentViewController:nil];
        [vc.view removeFromSuperview];
        [vc removeFromParentViewController];
    };
    if (animated) [HVDesignTokens animateWithSpring:[HVDesignTokens rushmoreZoomOutSpring] animations:anim completion:done];
    else { anim(); done(YES); }
    [[HVFirmwareSound shared] playUISound:@"navigation_pop"];
}

#pragma mark - Slice 3: CupBoard Control Center

- (void)setupSlice3CupBoard {
    _cupBoardVC = [[HVCupBoardViewController alloc] init];
    __weak typeof(self) weakSelf = self;
    _cupBoardVC.onDismiss = ^{ [weakSelf setCupBoardVisible:NO animated:YES]; };
    _cupBoardVC.onOpenApp = ^(NSString *appID) { [weakSelf presentAppWithIdentifier:appID]; };
    _cupBoardVC.onTriggerSiri = ^{ [weakSelf.siriOverlay presentWithPrompt:nil]; };
    _cupBoardVC.onTriggerHandoff = ^{
        [weakSelf.handoffBannerLayer triggerHandoffShockwaveWithTitle:@"Proximity Handoff" subtitle:@"iPhone nearby — tap to transfer"];
    };
    _cupBoardVC.onLockPrivacyShroud = ^{ [weakSelf.cerberusShroud presentShroud]; };

    [self addChildViewController:_cupBoardVC];
    _cupBoardVC.view.hidden = YES;
    _cupBoardVC.view.alpha = 0.0;
    [self.stageView addSubview:_cupBoardVC.view];
    [_cupBoardVC didMoveToParentViewController:self];
}

- (void)setCupBoardVisible:(BOOL)visible animated:(BOOL)animated {
    self.cupBoardVisible = visible;
    [self.view setNeedsLayout];
    if (visible) {
        [self setDrawerVisible:NO animated:NO];
        if (self.widgetGalleryVisible) [self setWidgetGalleryVisible:NO];
        [[HVFirmwareSound shared] playUISound:@"focus_change_large"];
        [self.cupBoardVC refreshControls];
        self.cupBoardVC.view.hidden = NO;
        self.cupBoardVC.view.transform = CGAffineTransformMakeTranslation(0, -60);
    }
    void (^anim)(void) = ^{
        self.cupBoardVC.view.alpha = visible ? 1.0 : 0.0;
        self.cupBoardVC.view.transform = visible ? CGAffineTransformIdentity : CGAffineTransformMakeTranslation(0, -45);
    };
    void (^done)(BOOL) = ^(BOOL f) {
        if (!visible) { self.cupBoardVC.view.hidden = YES; [[HVFirmwareSound shared] playUISound:@"focus_change_small"]; }
    };
    if (animated) [HVDesignTokens animateWithSpring:[HVDesignTokens cupBoardStretchSpring] animations:anim completion:done];
    else { anim(); done(YES); }
}

#pragma mark - Slice 0B: Rushmore Switcher / Customizer / Gallery

- (void)setupSlice0BRushmore {
    _rushmoreVC = [[HVRushmoreViewController alloc] init];
    __weak typeof(self) weakSelf = self;
    _rushmoreVC.onSelectFaceIndex = ^(NSInteger idx) {
        [HVDataEngine shared].activeFaceIndex = idx;
        weakSelf.facePageDots.currentPage = idx;
        CGFloat w = weakSelf.stageView.bounds.size.width;
        [weakSelf.facesScrollView setContentOffset:CGPointMake(idx * w, 0) animated:NO];
    };
    _rushmoreVC.onFacesChanged = ^{
        [weakSelf rebuildFacesDeck];
    };
    _rushmoreVC.onDismiss = ^{
        [weakSelf setRushmoreVisible:NO];
    };
    _rushmoreVC.onOpenWidgetGallery = ^{
        [weakSelf setWidgetGalleryVisible:YES];
    };
    [self addChildViewController:_rushmoreVC];
    _rushmoreVC.view.hidden = YES;
    _rushmoreVC.view.alpha = 0.0;
    [self.stageView addSubview:_rushmoreVC.view];
    [_rushmoreVC didMoveToParentViewController:self];
}

- (void)setRushmoreVisible:(BOOL)visible {
    [self.view setNeedsLayout];
    if (visible) {
        if (self.widgetGalleryVisible) [self setWidgetGalleryVisible:NO];
        [self setDrawerVisible:NO animated:NO];
        [self setCupBoardVisible:NO animated:NO];
        if (self.widgetGalleryVisible) [self setWidgetGalleryVisible:NO];
        [self dismissActiveAppAnimated:NO];
        [[HVFirmwareSound shared] playUISound:@"focus_change_large"];
        [self.rushmoreVC reloadCarouselAnimated:NO];
        self.rushmoreVC.view.hidden = NO;
        self.rushmoreVC.view.transform = CGAffineTransformMakeScale(1.12, 1.12);
    }
    [HVDesignTokens animateWithSpring:(visible ? [HVDesignTokens rushmoreZoomInSpring] : [HVDesignTokens rushmoreZoomOutSpring]) animations:^{
        self.rushmoreVC.view.alpha = visible ? 1.0 : 0.0;
        self.rushmoreVC.view.transform = visible ? CGAffineTransformIdentity : CGAffineTransformMakeScale(1.10, 1.10);
        self.facesScrollView.transform = visible ? CGAffineTransformMakeScale(HVRushmoreSwitcherScale, HVRushmoreSwitcherScale) : CGAffineTransformIdentity;
    } completion:^(BOOL finished) {
        if (!visible) self.rushmoreVC.view.hidden = YES;
    }];
}

#pragma mark - Chrono Widget Gallery

- (void)setupWidgetGallery {
    _widgetGalleryVC = [[HVWidgetGalleryViewController alloc] init];
    __weak typeof(self) weakSelf = self;
    _widgetGalleryVC.onDismiss = ^{
        [weakSelf setWidgetGalleryVisible:NO];
    };
    _widgetGalleryVC.onOpenWidgetApp = ^(NSString *appID) {
        [weakSelf setWidgetGalleryVisible:NO];
        if ([appID isEqualToString:@"siri"]) [weakSelf.siriOverlay presentWithPrompt:nil];
        else [weakSelf presentAppWithIdentifier:appID];
    };
    _widgetGalleryVC.onAddWidgetKind = ^(HVWidgetKind kind) {
        NSInteger active = [HVDataEngine shared].activeFaceIndex;
        HVFaceViewController *activeFace = (active >= 0 && active < (NSInteger)weakSelf.faceControllers.count) ? weakSelf.faceControllers[active] : nil;
        NSString *where = @"Drawer Smart Stack";
        if ([activeFace isKindOfClass:[HVModularFaceVC class]]) {
            [(HVModularFaceVC *)activeFace addWidgetKind:kind];
            where = @"Modular Face";
        } else {
            [weakSelf.drawerVC addPinnedWidget:kind];
        }
        [weakSelf setWidgetGalleryVisible:NO];
        [weakSelf.handoffBannerLayer showBannerWithTitle:@"Widget Added"
                                                subtitle:[NSString stringWithFormat:@"%@ → %@", [HVWidgetView displayNameForKind:kind], where]
                                                  symbol:[HVWidgetView symbolForKind:kind]];
    };
    [self addChildViewController:_widgetGalleryVC];
    _widgetGalleryVC.view.hidden = YES;
    _widgetGalleryVC.view.alpha = 0.0;
    [self.stageView addSubview:_widgetGalleryVC.view];
    [_widgetGalleryVC didMoveToParentViewController:self];
}

- (void)setWidgetGalleryVisible:(BOOL)visible {
    _widgetGalleryVisible = visible;
    [self.view setNeedsLayout];
    if (visible) {
        [self setDrawerVisible:NO animated:NO];
        [self setCupBoardVisible:NO animated:NO];
        [self setRushmoreVisible:NO];
        [self dismissActiveAppAnimated:NO];
        [self.widgetGalleryVC reloadGallery];
        self.widgetGalleryVC.view.hidden = NO;
        self.widgetGalleryVC.view.transform = CGAffineTransformMakeScale(0.92, 0.92);
    }
    [HVDesignTokens animateWithSpring:[HVDesignTokens drawerPresentSpring] animations:^{
        self.widgetGalleryVC.view.alpha = visible ? 1.0 : 0.0;
        self.widgetGalleryVC.view.transform = visible ? CGAffineTransformIdentity : CGAffineTransformMakeScale(0.94, 0.94);
    } completion:^(BOOL finished) {
        if (!visible) self.widgetGalleryVC.view.hidden = YES;
    }];
}

#pragma mark - Slices 4, 5, 6, 7, 8, 9 (Live Activity, Handoff, Siri, Cerberus, Privacy, Home Affordance, Red Night)

- (void)setupTopSystemSlices {
    // Slice 4: Live Activity Pill
    _liveActivityPill = [[HVLiveActivityPillView alloc] init];
    __weak typeof(self) weakSelf = self;
    _liveActivityPill.onOpenApp = ^(NSString *appID) {
        [weakSelf presentAppWithIdentifier:appID];
    };
    [self.stageView addSubview:_liveActivityPill];

    // Slice 5 & 8: Handoff Shockwave & Notification Banner
    _handoffBannerLayer = [[HVHandoffAndBannerLayer alloc] init];
    [self.stageView addSubview:_handoffBannerLayer];

    // Slice 6: Pumpkin Siri Metal Edge Glow & Floating Orb
    _siriOverlay = [[HVSiriOverlayView alloc] init];
    [self.stageView addSubview:_siriOverlay];

    // Slice 7: Cerberus Face Recognition & Privacy Shroud
    _cerberusShroud = [[HVCerberusShroudView alloc] init];
    _cerberusShroud.onUnlocked = ^{
        [weakSelf.handoffBannerLayer showBannerWithTitle:[NSString stringWithFormat:@"Welcome, %@", [HVDataEngine shared].activeProfile.displayName]
                                                subtitle:@"Cerberus Face Recognition verified"
                                                  symbol:@"faceid"];
    };
    [self.stageView addSubview:_cerberusShroud];

    // Slice 9A: Privacy Indicator Dot (top center camera/mic indicator)
    _privacyDot = [[UIView alloc] init];
    _privacyDot.backgroundColor = [UIColor systemGreenColor];
    _privacyDot.layer.cornerRadius = 3.5;
    _privacyDot.alpha = 0.0;
    [self.stageView addSubview:_privacyDot];

    // Slice 9B: Bottom home affordance — plain white capsule (reference ug_47/prod dashboard: no glass refraction)
    _homeAffordance = [[HVLiquidGlassView alloc] initWithPreset:HVGlassPresetHomeAffordance cornerRadius:3.0];
    _homeAffordance.hidden = YES;
    UIView *affBar = [[UIView alloc] init];
    affBar.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.88];
    affBar.layer.cornerRadius = 2.75;
    affBar.tag = 8801;
    [self.stageView addSubview:affBar];
    self.homeAffordanceBar = affBar;
    UITapGestureRecognizer *affTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleHomeAffordanceTap)];
    UITapGestureRecognizer *affDouble = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleHomeAffordanceDoubleTap)];
    affDouble.numberOfTapsRequired = 2;
    [affTap requireGestureRecognizerToFail:affDouble];
    [_homeAffordance addGestureRecognizer:affTap];
    [_homeAffordance addGestureRecognizer:affDouble];
    [self.stageView addSubview:_homeAffordance];

    // Slice 9C: Global Red Night Mode Optical Tint Filter (RedModeTrait)
    _redNightOverlay = [[UIView alloc] init];
    _redNightOverlay.userInteractionEnabled = NO;
    _redNightOverlay.backgroundColor = [UIColor colorWithRed:0.45 green:0.0 blue:0.0 alpha:0.28];
    _redNightOverlay.alpha = 0.0;
    [self.stageView addSubview:_redNightOverlay];
}

#pragma mark - System Gesture Arbitration (SystemGestureArbitrationMap)

- (void)setupSystemGestures {
    UILongPressGestureRecognizer *longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleFaceLongPress:)];
    longPress.minimumPressDuration = 0.45;
    [self.facesScrollView addGestureRecognizer:longPress];

    UISwipeGestureRecognizer *swipeUp = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleSwipeUp)];
    swipeUp.direction = UISwipeGestureRecognizerDirectionUp;
    [self.stageView addGestureRecognizer:swipeUp];

    UISwipeGestureRecognizer *swipeDown = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleSwipeDown)];
    swipeDown.direction = UISwipeGestureRecognizerDirectionDown;
    [self.stageView addGestureRecognizer:swipeDown];
}

- (void)handleFaceLongPress:(UILongPressGestureRecognizer *)gr {
    if (gr.state == UIGestureRecognizerStateBegan && !self.drawerVisible && !self.cupBoardVisible && !self.activeAppVC) {
        UIImpactFeedbackGenerator *h = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
        [h impactOccurred];
        [self setRushmoreVisible:YES];
    }
}

- (void)handleSwipeUp {
    if (self.widgetGalleryVisible) return;
    if (self.cupBoardVisible) {
        [self setCupBoardVisible:NO animated:YES];
    } else if (self.activeAppVC) {
        [self dismissActiveAppAnimated:YES];
    } else if (!self.drawerVisible && self.rushmoreVC.view.hidden) {
        [self setDrawerVisible:YES animated:YES];
    }
}

- (void)handleSwipeDown {
    if (self.widgetGalleryVisible) return;
    if (self.drawerVisible) {
        [self setDrawerVisible:NO animated:YES];
    } else if (!self.cupBoardVisible && self.rushmoreVC.view.hidden) {
        [self setCupBoardVisible:YES animated:YES];
    }
}

- (void)handleHomeAffordanceTap {
    [[HVFirmwareSound shared] playUISound:@"Tock" volume:0.5f];
    if (self.widgetGalleryVisible) { [self setWidgetGalleryVisible:NO]; return; }
    if (self.siriOverlay.isActive) { [self.siriOverlay dismiss]; return; }
    if (self.activeAppVC) { [self dismissActiveAppAnimated:YES]; return; }
    if (self.cupBoardVisible) { [self setCupBoardVisible:NO animated:YES]; return; }
    [self setDrawerVisible:!self.drawerVisible animated:YES];
}

- (void)handleHomeAffordanceDoubleTap {
    [self.siriOverlay presentWithPrompt:nil];
}

#pragma mark - HVFaceHostDelegate

- (void)faceDidRequestOpenApp:(NSString *)appIdentifier {
    [self presentAppWithIdentifier:appIdentifier];
}

- (void)faceDidRequestIntercom {
    [self presentAppWithIdentifier:@"intercom"];
}

- (void)faceDidRequestWidgetGallery {
    [self setWidgetGalleryVisible:YES];
}

#pragma mark - Deep links / automation (homeview:// URLs)

- (void)onOpenURLCommand:(NSNotification *)note {
    NSURL *url = [note.object isKindOfClass:[NSURL class]] ? note.object : nil;
    if (url) [self handleAutomationURL:url];
}

- (void)handleAutomationURL:(NSURL *)url {
    if (![url.scheme.lowercaseString isEqualToString:@"homeview"]) return;
    NSString *host = url.host.lowercaseString ?: @"";
    NSURLComponents *comp = [NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:NO];
    NSMutableDictionary<NSString *, NSString *> *q = [NSMutableDictionary dictionary];
    for (NSURLQueryItem *item in comp.queryItems) if (item.name && item.value) q[item.name.lowercaseString] = item.value;
    HVDataEngine *d = [HVDataEngine shared];

    if ([host isEqualToString:@"face"]) {
        NSInteger idx = [q[@"index"] integerValue];
        idx = MAX(0, MIN(idx, (NSInteger)self.faceControllers.count - 1));
        d.activeFaceIndex = idx;
        self.facePageDots.currentPage = idx;
        CGFloat w = MAX(self.stageView.bounds.size.width, 1.0);
        [self.facesScrollView setContentOffset:CGPointMake(idx * w, 0) animated:NO];
        [self setDrawerVisible:NO animated:NO]; [self setCupBoardVisible:NO animated:NO];
        [self setRushmoreVisible:NO]; [self setWidgetGalleryVisible:NO];
        [self refreshGlassBackdropForActiveFace];
        if ([q[@"checkin"] boolValue]) [d startCheckInTo:@"Home" contact:@"Maya" etaMinutes:18];
        if (q[@"look"]) { d.faces[idx].lookIndex = [q[@"look"] integerValue]; [self.faceControllers[idx] applyConfigAnimated:NO]; }
        if (q[@"style"]) { d.faces[idx].styleIndex = [q[@"style"] integerValue]; [self.faceControllers[idx] applyConfigAnimated:NO]; }
        HVFaceConfig *fcfg = d.faces[idx];
        BOOL changed = NO;
        if (q[@"look"]) { fcfg.lookIndex = [q[@"look"] integerValue]; changed = YES; }
        if (q[@"style"]) { fcfg.styleIndex = [q[@"style"] integerValue]; changed = YES; }
        if (q[@"font"]) { fcfg.fontIndex = [q[@"font"] integerValue]; changed = YES; }
        if (changed) [self.faceControllers[idx] applyConfigAnimated:NO];
        if (q[@"red"]) d.redNightMode = [q[@"red"] boolValue];
        if ([self.faceControllers[idx] isKindOfClass:[HVModularFaceVC class]]) {
            // optional: add a widget via ?add=kind alongside face selection
            if (q[@"add"]) [(HVModularFaceVC *)self.faceControllers[idx] addWidgetKind:(HVWidgetKind)[q[@"add"] integerValue]];
        }
    } else if ([host isEqualToString:@"look"] || [host isEqualToString:@"style"] || [host isEqualToString:@"font"]) {
        NSInteger idx = MAX(0, MIN(d.activeFaceIndex, (NSInteger)d.faces.count - 1));
        HVFaceConfig *cfg = d.faces[idx];
        if ([host isEqualToString:@"look"]) cfg.lookIndex = [q[@"v"] integerValue];
        if ([host isEqualToString:@"style"]) cfg.styleIndex = [q[@"v"] integerValue];
        if ([host isEqualToString:@"font"]) cfg.fontIndex = [q[@"v"] integerValue];
        [self.faceControllers[idx] applyConfigAnimated:YES];
    } else if ([host isEqualToString:@"drawer"]) {
        [self setDrawerVisible:YES animated:YES];
        if ([q[@"edit"] boolValue]) {
            __weak typeof(self) weakSelf = self;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf.drawerVC toggleStyleEditor];
            });
        }
    } else if ([host isEqualToString:@"cupboard"]) {
        [self setCupBoardVisible:YES animated:YES];
    } else if ([host isEqualToString:@"rushmore"]) {
        [self setRushmoreVisible:YES];
        if ([q[@"add"] boolValue]) {
            __weak typeof(self) weakSelf = self;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf.rushmoreVC openAddGallery];
            });
        } else if ([q[@"customize"] boolValue]) {
            __weak typeof(self) weakSelf = self;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf.rushmoreVC openStyleEditorScreen];
            });
        }
    } else if ([host isEqualToString:@"faceedit"]) {
        [self setRushmoreVisible:YES];
        __weak typeof(self) weakSelf = self;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [weakSelf.rushmoreVC openStyleEditorScreen];
        });
    } else if ([host isEqualToString:@"setup"]) {
        [self presentSetup];
    } else if ([host isEqualToString:@"widgets"]) {
        [self setWidgetGalleryVisible:YES];
    } else if ([host isEqualToString:@"app"]) {
        NSString *appID = q[@"id"] ?: @"home";
        if ([q[@"checkin"] boolValue]) [d startCheckInTo:q[@"dest"] ?: @"Home" contact:q[@"contact"] ?: @"Maya" etaMinutes:q[@"eta"] ? [q[@"eta"] integerValue] : 18];
        [self presentAppWithIdentifier:appID];
    } else if ([host isEqualToString:@"close"]) {
        [self setDrawerVisible:NO animated:YES];
        [self setCupBoardVisible:NO animated:YES];
        [self setRushmoreVisible:NO];
        [self setWidgetGalleryVisible:NO];
        [self dismissActiveAppAnimated:YES];
        if (self.setupVC) { HVSetupViewController *s = self.setupVC; self.setupVC = nil; [s willMoveToParentViewController:nil]; [s.view removeFromSuperview]; [s removeFromParentViewController]; }
        [self.siriOverlay dismiss];
        [self.cerberusShroud dismissShroud];
        [self.widgetGalleryVC hidePreview];
    } else if ([host isEqualToString:@"siri"]) {
        [self.siriOverlay presentWithPrompt:q[@"prompt"]];
    } else if ([host isEqualToString:@"shroud"]) {
        [self.cerberusShroud presentShroud];
    } else if ([host isEqualToString:@"red"]) {
        d.redNightMode = [q[@"on"] boolValue] || (q[@"on"] == nil);
    } else if ([host isEqualToString:@"fullscreen"]) {
        d.fullscreenStageMode = [q[@"on"] boolValue] || (q[@"on"] == nil);
        [d notifySystemStateChanged];
    } else if ([host isEqualToString:@"checkin"]) {
        if ([q[@"cancel"] boolValue]) [d cancelCheckIn];
        else [d startCheckInTo:q[@"dest"] ?: @"Home" contact:q[@"contact"] ?: @"Maya" etaMinutes:q[@"eta"] ? [q[@"eta"] integerValue] : 18];
    } else if ([host isEqualToString:@"lockshroud"]) {
        d.privacyShroudLocked = [q[@"on"] boolValue] || (q[@"on"] == nil);
        [d notifySystemStateChanged];
    } else if ([host isEqualToString:@"preview"]) {
        // Widget gallery preview: ?kind=16
        [self setWidgetGalleryVisible:YES];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.widgetGalleryVC previewKindForAutomation:(HVWidgetKind)[q[@"kind"] integerValue]];
        });
    }
}

#pragma mark - System State Updates & Layout

- (void)onColorSchemePreferenceChanged {
    [self refreshGlassBackdropForActiveFace];
    for (HVFaceViewController *vc in self.faceControllers) [vc applyConfigAnimated:NO];
}

- (void)onSystemStateChanged {
    HVDataEngine *d = [HVDataEngine shared];
    for (HVFaceViewController *vc in self.faceControllers) {
        [vc applyRedNightMode:d.redNightMode];
        [vc applyLevelOfDetail:d.levelOfDetail animated:YES];
    }
    [UIView animateWithDuration:0.35 animations:^{
        self.redNightOverlay.alpha = d.redNightMode ? 1.0 : 0.0;
        self.privacyDot.alpha = (d.privacyCameraActive || d.privacyMicActive || self.siriOverlay.isActive) ? 1.0 : 0.0;
        self.privacyDot.backgroundColor = d.privacyCameraActive ? [UIColor systemGreenColor] : [UIColor systemOrangeColor];
    }];
    if (d.privacyShroudLocked && self.cerberusShroud.hidden) {
        [self.cerberusShroud presentShroud];
    }
    [self.drawerVC refreshGreetingAndIcons];
    [self.cupBoardVC refreshControls];
    [self viewDidLayoutSubviews];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect vb = self.view.bounds;
    BOOL fullscreen = [HVDataEngine shared].fullscreenStageMode;

    // HomeView UI is authored on a fixed 544x544 pt canvas. Keep stageView.bounds at 544x544 and
    // scale it with a transform so every slice (faces, drawer, CupBoard, Rushmore, apps, sheets)
    // uses exact 544-pt design coordinates regardless of the host device's point size.
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    if (fullscreen) {
        self.bezelFrameView.frame = vb;
        self.bezelFrameView.layer.borderWidth = 0;
        self.bezelFrameView.layer.cornerRadius = 0;
        CGFloat side = MIN(vb.size.width, vb.size.height);
        self.stageView.bounds = CGRectMake(0, 0, HVNativeStageSize, HVNativeStageSize);
        self.stageView.center = CGPointMake(CGRectGetMidX(vb), CGRectGetMidY(vb));
        self.stageView.transform = CGAffineTransformMakeScale(side / HVNativeStageSize, side / HVNativeStageSize);
        self.stageView.layer.cornerRadius = 0;
    } else {
        // 1:1 HomeView Native 544x544 pt square stage scaled proportionally with continuous squircle bezel!
        CGFloat safeSide = MIN(vb.size.width, vb.size.height) - (MIN(vb.size.width, vb.size.height) > 650 ? 24.0 : 8.0);
        CGFloat bezelPad = (safeSide > 500) ? 14.0 : 8.0;
        CGFloat outerSide = safeSide;
        CGFloat innerSide = outerSide - bezelPad * 2.0;
        CGFloat scale = innerSide / HVNativeStageSize;
        CGFloat outerCR = HVNativeCornerRadius * scale + bezelPad;

        self.bezelFrameView.frame = CGRectMake((vb.size.width - outerSide) * 0.5,
                                               (vb.size.height - outerSide) * 0.5,
                                               outerSide, outerSide);
        self.bezelFrameView.layer.borderWidth = 2.0;
        [HVDesignTokens applySquircleRadius:outerCR toLayer:self.bezelFrameView.layer];

        self.stageView.bounds = CGRectMake(0, 0, HVNativeStageSize, HVNativeStageSize);
        self.stageView.center = CGPointMake(CGRectGetMidX(self.bezelFrameView.bounds), CGRectGetMidY(self.bezelFrameView.bounds));
        self.stageView.transform = CGAffineTransformMakeScale(scale, scale);
        self.stageView.layer.cornerRadius = HVNativeCornerRadius;
        self.stageView.layer.cornerCurve = kCACornerCurveContinuous;
    }
    [CATransaction commit];

    CGRect sb = self.stageView.bounds;
    [self layoutFacesScroll];
    self.drawerVC.view.frame = sb;
    self.cupBoardVC.view.frame = sb;
    self.rushmoreVC.view.frame = sb;
    self.widgetGalleryVC.view.frame = sb;
    if (self.activeAppVC) self.activeAppVC.view.frame = sb;
    if (self.setupVC) self.setupVC.view.frame = sb;
    self.liveActivityPill.frame = CGRectMake(0, 8, sb.size.width, 108);
    self.handoffBannerLayer.frame = sb;
    self.siriOverlay.frame = sb;
    self.cerberusShroud.frame = sb;
    self.redNightOverlay.frame = sb;
    self.privacyDot.frame = CGRectMake((sb.size.width - 7) * 0.5, 6, 7, 7);
    CGFloat affW = MIN(124.0, sb.size.width * 0.26);
    self.homeAffordanceBar.frame = CGRectMake((sb.size.width - affW) * 0.5, sb.size.height - 11.0, affW, 5.0);
    // Reference HomeView faces/screens render edge-to-edge without a system home indicator.
    self.homeAffordanceBar.hidden = YES;
    self.homeAffordance.hidden = YES;
}

#pragma mark - Unified 60fps DisplayLink Loop

- (void)onDisplayTick:(CADisplayLink *)link {
    float t = (float)(CACurrentMediaTime() - self.launchTime);
    // Live Activity pill is a home-stage overlay; keep it out of full-screen
    // overlays/apps where it would cover titles and controls.
    self.liveActivityPill.hidden = (self.activeAppVC != nil || self.drawerVisible || self.cupBoardVisible ||
                                    self.widgetGalleryVisible || !self.rushmoreVC.view.hidden ||
                                    self.siriOverlay.isActive || !self.cerberusShroud.hidden);

    // Tick active Ambient Face (drives Metal Fluid Sim, Fade Heightfield, Weather Clouds/Droplets, Photos Glass, Wallpaper, Analog Sweeps)
    NSInteger active = [HVDataEngine shared].activeFaceIndex;
    if (active >= 0 && active < (NSInteger)self.faceControllers.count && !self.drawerVisible && !self.cupBoardVisible && !self.activeAppVC) {
        [self.faceControllers[active] tickDisplayLinkWithTime:t];
    }
    if (self.drawerVisible) {
        [self.drawerVC tickWidgets];
    }
    if (self.activeAppVC) {
        [self.activeAppVC tickDisplayLinkWithTime:t];
    }
    if (self.siriOverlay.isActive) {
        [self.siriOverlay tickWithTime:t];
    }
    if (!self.cerberusShroud.hidden) {
        [self.cerberusShroud tickWithTime:t];
    }
    [self.handoffBannerLayer tickWithTime:t];
}

@end
