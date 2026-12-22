#import "HVWidgetGalleryViewController.h"
#import "HVLiquidGlassView.h"

@interface HVWidgetGalleryViewController ()
@property (nonatomic, strong) UIVisualEffectView *backdrop;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UIButton *closeButton;
@property (nonatomic, strong) UIScrollView *categoryScroll;
@property (nonatomic, strong) NSMutableArray<UIButton *> *categoryButtons;
@property (nonatomic, strong) UIScrollView *gridScroll;
@property (nonatomic, strong) NSMutableArray<UIView *> *cards;
@property (nonatomic, strong) NSMutableArray<NSNumber *> *visibleKinds;
@property (nonatomic, strong) NSArray<NSString *> *categories;
@property (nonatomic, assign) NSInteger selectedCategory;
// preview overlay
@property (nonatomic, strong) UIView *previewDim;
@property (nonatomic, strong) UIView *previewPanel;
@property (nonatomic, strong) UILabel *previewTitle;
@property (nonatomic, strong) UILabel *previewSubtitle;
@property (nonatomic, strong) HVWidgetView *previewWidget;
@property (nonatomic, strong) UIButton *previewAddButton;
@property (nonatomic, strong) UIButton *previewOpenButton;
@property (nonatomic, assign) HVWidgetKind previewKind;
@end

@implementation HVWidgetGalleryViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    _categories = @[@"All", @"Home", @"Time", @"Weather", @"Media", @"Info"];
    _categoryButtons = [NSMutableArray array];
    _cards = [NSMutableArray array];
    _visibleKinds = [NSMutableArray array];

    _backdrop = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark]];
    _backdrop.frame = self.view.bounds;
    _backdrop.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_backdrop];

    UIView *veil = [[UIView alloc] init];
    veil.backgroundColor = [UIColor colorWithRed:0.03 green:0.04 blue:0.08 alpha:0.54];
    veil.tag = 9001;
    veil.userInteractionEnabled = NO;
    [self.view addSubview:veil];

    _titleLabel = [[UILabel alloc] init];
    _titleLabel.text = @"Widgets";
    _titleLabel.font = [UIFont systemFontOfSize:26 weight:UIFontWeightBold];
    _titleLabel.textColor = [UIColor whiteColor];
    [self.view addSubview:_titleLabel];

    _subtitleLabel = [[UILabel alloc] init];
    _subtitleLabel.text = @"21 live Chrono widgets — swipe a Smart Stack or tap to preview";
    _subtitleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
    _subtitleLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.62];
    [self.view addSubview:_subtitleLabel];

    _closeButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_closeButton setImage:[UIImage systemImageNamed:@"xmark" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:15 weight:UIImageSymbolWeightBold]] forState:UIControlStateNormal];
    _closeButton.tintColor = [UIColor whiteColor];
    _closeButton.backgroundColor = [UIColor colorWithWhite:1 alpha:0.18];
    _closeButton.layer.cornerRadius = 18.0;
    [_closeButton addTarget:self action:@selector(dismissSelf) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:_closeButton];

    _categoryScroll = [[UIScrollView alloc] init];
    _categoryScroll.showsHorizontalScrollIndicator = NO;
    [self.view addSubview:_categoryScroll];
    for (NSInteger i = 0; i < (NSInteger)_categories.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        [b setTitle:_categories[i] forState:UIControlStateNormal];
        [b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        b.titleLabel.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightBold];
        b.layer.cornerRadius = 16.0;
        b.layer.cornerCurve = kCACornerCurveContinuous;
        b.tag = i;
        [b addTarget:self action:@selector(categoryTapped:) forControlEvents:UIControlEventTouchUpInside];
        [_categoryScroll addSubview:b];
        [_categoryButtons addObject:b];
    }

    _gridScroll = [[UIScrollView alloc] init];
    _gridScroll.showsVerticalScrollIndicator = NO;
    _gridScroll.alwaysBounceVertical = YES;
    [self.view addSubview:_gridScroll];

    [self buildPreviewOverlay];
    [self reloadGallery];
}

- (void)dismissSelf { if (self.onDismiss) self.onDismiss(); }

- (NSArray<NSNumber *> *)kindsForCategory:(NSInteger)cat {
    NSMutableArray *out = [NSMutableArray array];
    for (NSInteger k = 0; k < HVWidgetKindCount; k++) {
        BOOL include = YES;
        switch (cat) {
            case 1: include = (k == HVWidgetKindHomeAccessory || k == HVWidgetKindHomeScene || k == HVWidgetKindCamera || k == HVWidgetKindIntercom); break;
            case 2: include = (k == HVWidgetKindCalendarDate || k == HVWidgetKindCalendarMonth || k == HVWidgetKindAnalogClock || k == HVWidgetKindDigitalClock || k == HVWidgetKindWorldClock || k == HVWidgetKindTimers || k == HVWidgetKindAlarms || k == HVWidgetKindCheckIn); break;
            case 3: include = (k == HVWidgetKindWeatherForecast || k == HVWidgetKindWeatherDetails || k == HVWidgetKindWeatherSunMoon || k == HVWidgetKindWeatherPrecip); break;
            case 4: include = (k == HVWidgetKindMusicNowPlaying || k == HVWidgetKindPodcasts || k == HVWidgetKindSoundscapes); break;
            case 5: include = (k == HVWidgetKindStocks || k == HVWidgetKindReminders); break;
            default: include = YES; break;
        }
        if (include) [out addObject:@(k)];
    }
    return out;
}

- (void)reloadGallery {
    for (UIView *v in self.cards) [v removeFromSuperview];
    [self.cards removeAllObjects];
    [self.visibleKinds removeAllObjects];
    [self.visibleKinds addObjectsFromArray:[self kindsForCategory:self.selectedCategory]];

    for (NSInteger i = 0; i < (NSInteger)self.categoryButtons.count; i++) {
        UIButton *b = self.categoryButtons[i];
        BOOL sel = (i == self.selectedCategory);
        b.backgroundColor = sel ? [UIColor colorWithWhite:1 alpha:0.28] : [UIColor colorWithWhite:1 alpha:0.08];
        b.layer.borderWidth = sel ? 1.0 : 0.0;
        b.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.34].CGColor;
    }

    for (NSInteger idx = 0; idx < (NSInteger)self.visibleKinds.count; idx++) {
        HVWidgetKind kind = (HVWidgetKind)self.visibleKinds[idx].integerValue;
        UIView *card = [[UIView alloc] init];
        card.tag = idx;
        card.backgroundColor = [UIColor colorWithWhite:1 alpha:0.075];
        card.layer.cornerRadius = 24.0;
        card.layer.cornerCurve = kCACornerCurveContinuous;
        card.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.16].CGColor;
        card.layer.borderWidth = 1.0;
        card.clipsToBounds = YES;

        HVWidgetView *wv = [[HVWidgetView alloc] initWithKind:kind];
        wv.itemIndex = idx;
        wv.useDarkStyle = YES;
        wv.themeForegroundColor = [UIColor whiteColor];
        wv.themeAccentColor = [self accentColorForKind:kind];
        wv.userInteractionEnabled = NO;
        wv.tag = 910;
        [wv refreshContent];
        [card addSubview:wv];

        UILabel *name = [[UILabel alloc] init];
        name.text = [HVWidgetView displayNameForKind:kind];
        name.tag = 911;
        name.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightSemibold];
        name.textColor = [UIColor colorWithWhite:1 alpha:0.88];
        name.textAlignment = NSTextAlignmentCenter;
        name.adjustsFontSizeToFitWidth = YES;
        [card addSubview:name];

        UIImageView *sym = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:[HVWidgetView symbolForKind:kind] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:12 weight:UIImageSymbolWeightBold]]];
        sym.tintColor = [UIColor colorWithWhite:1 alpha:0.55];
        sym.tag = 912;
        sym.contentMode = UIViewContentModeScaleAspectFit;
        [card addSubview:sym];

        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(cardTapped:)];
        [card addGestureRecognizer:tap];
        [self.gridScroll addSubview:card];
        [self.cards addObject:card];
    }
    [self.view setNeedsLayout];
}

- (UIColor *)accentColorForKind:(HVWidgetKind)kind {
    switch (kind) {
        case HVWidgetKindCheckIn: case HVWidgetKindWeatherForecast: case HVWidgetKindWeatherDetails: case HVWidgetKindWeatherPrecip: return [UIColor systemBlueColor];
        case HVWidgetKindIntercom: case HVWidgetKindHomeScene: return [UIColor systemGreenColor];
        case HVWidgetKindTimers: case HVWidgetKindAlarms: case HVWidgetKindHomeAccessory: return [UIColor systemOrangeColor];
        case HVWidgetKindMusicNowPlaying: case HVWidgetKindPodcasts: return [UIColor systemPinkColor];
        case HVWidgetKindSoundscapes: return [UIColor systemTealColor];
        case HVWidgetKindStocks: return [UIColor systemGreenColor];
        case HVWidgetKindReminders: return [UIColor systemBlueColor];
        case HVWidgetKindCamera: return [UIColor systemIndigoColor];
        default: return [UIColor systemOrangeColor];
    }
}

- (void)categoryTapped:(UIButton *)b {
    self.selectedCategory = b.tag;
    [self reloadGallery];
}

- (void)buildPreviewOverlay {
    _previewDim = [[UIView alloc] init];
    _previewDim.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.62];
    _previewDim.hidden = YES;
    UITapGestureRecognizer *dimTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(hidePreview)];
    [_previewDim addGestureRecognizer:dimTap];
    [self.view addSubview:_previewDim];

    _previewPanel = [[UIView alloc] init];
    _previewPanel.backgroundColor = [UIColor colorWithRed:0.09 green:0.10 blue:0.15 alpha:0.98];
    _previewPanel.layer.cornerRadius = 34.0;
    _previewPanel.layer.cornerCurve = kCACornerCurveContinuous;
    _previewPanel.layer.borderWidth = 1.0;
    _previewPanel.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.22].CGColor;
    _previewPanel.hidden = YES;
    _previewPanel.clipsToBounds = YES;
    [self.view addSubview:_previewPanel];

    _previewWidget = [[HVWidgetView alloc] initWithKind:HVWidgetKindCalendarDate];
    _previewWidget.useDarkStyle = YES;
    _previewWidget.useGlassCard = YES;
    _previewWidget.themeForegroundColor = [UIColor whiteColor];
    _previewWidget.themeAccentColor = [UIColor systemOrangeColor];
    _previewWidget.userInteractionEnabled = NO;
    [_previewPanel addSubview:_previewWidget];

    _previewTitle = [[UILabel alloc] init];
    _previewTitle.font = [UIFont systemFontOfSize:20 weight:UIFontWeightBold];
    _previewTitle.textColor = [UIColor whiteColor];
    [_previewPanel addSubview:_previewTitle];

    _previewSubtitle = [[UILabel alloc] init];
    _previewSubtitle.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightMedium];
    _previewSubtitle.textColor = [UIColor colorWithWhite:1 alpha:0.64];
    _previewSubtitle.numberOfLines = 2;
    _previewSubtitle.textAlignment = NSTextAlignmentCenter;
    [_previewPanel addSubview:_previewSubtitle];

    _previewAddButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_previewAddButton setTitle:@"Add Widget" forState:UIControlStateNormal];
    [_previewAddButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    _previewAddButton.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightBold];
    _previewAddButton.backgroundColor = [UIColor systemBlueColor];
    _previewAddButton.layer.cornerRadius = 20.0;
    [_previewAddButton addTarget:self action:@selector(addPreviewWidget) forControlEvents:UIControlEventTouchUpInside];
    [_previewPanel addSubview:_previewAddButton];

    _previewOpenButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_previewOpenButton setTitle:@"Open App" forState:UIControlStateNormal];
    [_previewOpenButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    _previewOpenButton.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightBold];
    _previewOpenButton.backgroundColor = [UIColor colorWithWhite:1 alpha:0.16];
    _previewOpenButton.layer.cornerRadius = 20.0;
    [_previewOpenButton addTarget:self action:@selector(openPreviewApp) forControlEvents:UIControlEventTouchUpInside];
    [_previewPanel addSubview:_previewOpenButton];
}

- (void)cardTapped:(UITapGestureRecognizer *)gr {
    NSInteger idx = gr.view.tag;
    if (idx < 0 || idx >= (NSInteger)self.visibleKinds.count) return;
    HVWidgetKind kind = (HVWidgetKind)self.visibleKinds[idx].integerValue;
    self.previewKind = kind;
    [self.previewWidget removeFromSuperview];
    self.previewWidget = [[HVWidgetView alloc] initWithKind:kind];
    self.previewWidget.useDarkStyle = YES;
    self.previewWidget.useGlassCard = YES;
    self.previewWidget.themeForegroundColor = [UIColor whiteColor];
    self.previewWidget.themeAccentColor = [self accentColorForKind:kind];
    self.previewWidget.userInteractionEnabled = NO;
    [self.previewWidget refreshContent];
    [self.previewPanel insertSubview:self.previewWidget atIndex:0];
    self.previewTitle.text = [HVWidgetView displayNameForKind:kind];
    self.previewSubtitle.text = [NSString stringWithFormat:@"%@  ·  Live preview\nOpens in %@", [HVWidgetView symbolForKind:kind], [[HVWidgetView companionAppIDForKind:kind] capitalizedString]];
    self.previewDim.hidden = NO; self.previewPanel.hidden = NO;
    self.previewDim.alpha = 0.0; self.previewPanel.alpha = 0.0;
    self.previewPanel.transform = CGAffineTransformMakeScale(0.86, 0.86);
    [self.view setNeedsLayout]; [self.view layoutIfNeeded];
    [HVDesignTokens animateWithSpring:[HVDesignTokens drawerPresentSpring] animations:^{
        self.previewDim.alpha = 1.0; self.previewPanel.alpha = 1.0; self.previewPanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)previewKindForAutomation:(HVWidgetKind)kind {
    if (kind < 0 || kind >= HVWidgetKindCount) return;
    // Find or force the card in the visible list, then open the preview.
    for (NSInteger i = 0; i < (NSInteger)self.visibleKinds.count; i++) {
        if (self.visibleKinds[i].integerValue == kind) {
            [self cardTappedByIndex:i];
            return;
        }
    }
    self.selectedCategory = 0;
    [self reloadGallery];
    [self.view layoutIfNeeded];
    for (NSInteger i = 0; i < (NSInteger)self.visibleKinds.count; i++) {
        if (self.visibleKinds[i].integerValue == kind) { [self cardTappedByIndex:i]; return; }
    }
}

- (void)cardTappedByIndex:(NSInteger)idx {
    if (idx < 0 || idx >= (NSInteger)self.visibleKinds.count) return;
    HVWidgetKind kind = (HVWidgetKind)self.visibleKinds[idx].integerValue;
    self.previewKind = kind;
    [self.previewWidget removeFromSuperview];
    self.previewWidget = [[HVWidgetView alloc] initWithKind:kind];
    self.previewWidget.useDarkStyle = YES;
    self.previewWidget.useGlassCard = YES;
    self.previewWidget.themeForegroundColor = [UIColor whiteColor];
    self.previewWidget.themeAccentColor = [self accentColorForKind:kind];
    self.previewWidget.userInteractionEnabled = NO;
    [self.previewWidget refreshContent];
    [self.previewPanel insertSubview:self.previewWidget atIndex:0];
    self.previewTitle.text = [HVWidgetView displayNameForKind:kind];
    self.previewSubtitle.text = [NSString stringWithFormat:@"%@  ·  Live preview\nOpens in %@", [HVWidgetView symbolForKind:kind], [[HVWidgetView companionAppIDForKind:kind] capitalizedString]];
    self.previewDim.hidden = NO; self.previewPanel.hidden = NO; self.previewDim.alpha = 1.0; self.previewPanel.alpha = 1.0;
    self.previewPanel.transform = CGAffineTransformIdentity;
    [self.view setNeedsLayout]; [self.view layoutIfNeeded];
}

- (void)hidePreview {
    self.previewDim.hidden = YES;
    self.previewPanel.hidden = YES;
}

- (void)addPreviewWidget {
    HVWidgetKind kind = self.previewKind;
    [self hidePreview];
    if (self.onAddWidgetKind) self.onAddWidgetKind(kind);
}

- (void)openPreviewApp {
    NSString *appID = [HVWidgetView companionAppIDForKind:self.previewKind];
    [self hidePreview];
    if (self.onOpenWidgetApp) self.onOpenWidgetApp(appID);
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect b = self.view.bounds;
    CGFloat w = b.size.width, h = b.size.height;
    [self.view viewWithTag:9001].frame = b;
    self.titleLabel.frame = CGRectMake(46, 24, w - 130, 34);
    self.subtitleLabel.frame = CGRectMake(46, 56, w - 134, 18);
    self.closeButton.frame = CGRectMake(w - 84, 24, 36, 36);
    self.categoryScroll.frame = CGRectMake(0, 78, w, 36);
    CGFloat cx = 44;
    for (UIButton *b in self.categoryButtons) {
        CGSize sz = [b.titleLabel sizeThatFits:CGSizeMake(200, 30)];
        CGFloat bw = MAX(54, sz.width + 26);
        b.frame = CGRectMake(cx, 2, bw, 32);
        cx += bw + 7;
    }
    self.categoryScroll.contentSize = CGSizeMake(cx + 12, 36);
    self.gridScroll.frame = CGRectMake(0, 118, w, h - 138);

    CGFloat pad = 40, gap = 10;
    NSInteger cols = 3;
    CGFloat cw = (w - pad * 2 - gap * (cols - 1)) / cols;
    CGFloat ch = MIN(170, cw + 40);
    for (NSInteger i = 0; i < (NSInteger)self.cards.count; i++) {
        UIView *card = self.cards[i];
        card.frame = CGRectMake(pad + (i % cols) * (cw + gap), 4 + (i / cols) * (ch + gap), cw, ch);
        HVWidgetView *wv = [card viewWithTag:910];
        // Lay the widget out at its natural 196x160 design size, then scale the
        // composited view to fit the gallery tile (prevents label overlap).
        const CGFloat dw = 196.0, dh = 160.0;
        CGFloat availW = cw - 14.0, availH = ch - 44.0;
        CGFloat sc = MIN(availW / dw, availH / dh);
        wv.transform = CGAffineTransformIdentity;
        wv.bounds = CGRectMake(0, 0, dw, dh);
        wv.center = CGPointMake(cw * 0.5, 7.0 + availH * 0.5);
        wv.transform = CGAffineTransformMakeScale(sc, sc);
        [wv setNeedsLayout];
        [wv refreshContent];
        [card viewWithTag:911].frame = CGRectMake(24, ch - 25, cw - 48, 16);
        [card viewWithTag:912].frame = CGRectMake(8, ch - 25, 13, 14);
    }
    NSInteger rows = ((NSInteger)self.cards.count + cols - 1) / cols;
    self.gridScroll.contentSize = CGSizeMake(w, 8 + rows * (ch + gap) + 18);

    CGFloat pw = MIN(360, w - 56), ph = MIN(450, h - 80);
    self.previewDim.frame = b;
    self.previewPanel.frame = CGRectMake((w - pw) * 0.5, (h - ph) * 0.5, pw, ph);
    CGFloat widgetSz = MIN(pw - 80, 224);
    self.previewWidget.frame = CGRectMake((pw - widgetSz) * 0.5, 22, widgetSz, widgetSz);
    self.previewTitle.frame = CGRectMake(16, 22 + widgetSz + 10, pw - 32, 26);
    self.previewTitle.textAlignment = NSTextAlignmentCenter;
    self.previewSubtitle.frame = CGRectMake(18, 22 + widgetSz + 38, pw - 36, 34);
    CGFloat bw = (pw - 46) * 0.5;
    self.previewAddButton.frame = CGRectMake(16, ph - 54, bw, 38);
    self.previewOpenButton.frame = CGRectMake(30 + bw, ph - 54, bw, 38);
}
@end
