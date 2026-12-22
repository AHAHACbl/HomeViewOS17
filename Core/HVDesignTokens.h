#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

NS_ASSUME_NONNULL_BEGIN

// Native HomeView OS 27.3 ("Pebble") Display & Shell Geometry Constants
extern const CGFloat HVNativeStageSize;          // 544.0 pt (@2x = 1088x1088 px)
extern const CGFloat HVNativeCornerRadius;       // 86.0 pt continuous squircle bezel
extern const CGFloat HVRushmoreSwitcherScale;    // 0.643x Richmore FaceSwitcherZoomMode.scale
extern const CGFloat HVTileCornerRadius;         // 34.0 pt continuous tile squircle
extern const CGFloat HVPillCornerRadius;         // 24.0 pt capsule radius
extern const CGFloat HVAppIconSize;              // 80.0 pt Drawer app icon (AppDrawerGrid.Metrics.elementWidth)
extern const CGFloat HVAppIconCornerRadius;      // 18.0 pt continuous icon squircle

typedef NS_ENUM(NSInteger, HVFaceKind) {
    HVFaceKindHomeModular = 0,
    HVFaceKindModular,
    HVFaceKindDigital,
    HVFaceKindAnalog,
    HVFaceKindFade,
    HVFaceKindFlow,
    HVFaceKindWeather,
    HVFaceKindCalendar,
    HVFaceKindHomeCameras,
    HVFaceKindPhotos,
    HVFaceKindSnoopy,
    HVFaceKindCount
};

typedef NS_ENUM(NSInteger, HVIconAppearanceMode) {
    HVIconAppearanceDefault = 0,
    HVIconAppearanceDark,
    HVIconAppearanceClear,
    HVIconAppearanceTinted
};

typedef NS_ENUM(NSInteger, HVLevelOfDetail) {
    HVLevelOfDetailNear = 0,    // Interactive close-up (<1.2m)
    HVLevelOfDetailFar = 1      // Ambient across-the-room (>1.2m)
};

typedef NS_ENUM(NSInteger, HVGlassPreset) {
    HVGlassPresetClear = 0,
    HVGlassPresetRegular,
    HVGlassPresetDark,
    HVGlassPresetTinted,
    HVGlassPresetHomeTile,
    HVGlassPresetControlCenterTile,
    HVGlassPresetLiveActivityPill,
    HVGlassPresetHomeAffordance
};

typedef struct {
    CGFloat mass;
    CGFloat stiffness;
    CGFloat damping;
    CGFloat duration;
} HVSpringSpec;

@interface HVDesignTokens : NSObject

// Firmware-derived spring curves (decoded from .caar NSKeyedArchiver / .ca CAML)
// Sources are recorded in RE/data/animations.json (mass, stiffness, damping, duration).
+ (HVSpringSpec)springWithMass:(CGFloat)mass stiffness:(CGFloat)stiffness damping:(CGFloat)damping duration:(CGFloat)duration;
+ (HVSpringSpec)rushmoreZoomInSpring;        // SpringBoardHome "Icon Size Toggle": m1 k300 d24 0.6s
+ (HVSpringSpec)rushmoreZoomOutSpring;       // RushmoreFramework zoomOutAnimation:  response 0.45 dampingFraction 0.875
+ (HVSpringSpec)rushmoreSwipeSnapBackSpring; // FaceSwitcherViewingSwipeMaxSnap*:    response 0.55 dampingFraction 0.8
+ (HVSpringSpec)drawerPresentSpring;         // SpringBoardHome "suggestion-icon":   m2 k300 d50 0.8s
+ (HVSpringSpec)cupBoardStretchSpring;       // CupBoard Brightness/Volume slider:   m2 k300 d36 1.0s
+ (HVSpringSpec)tilePressSpring;             // CupBoard Brightness glyph press:     m2 k300 d36 1.0s
+ (HVSpringSpec)liveActivityMorphSpring;     // SpringBoardHome suggestion / NowPlaying m2 k300 d50 0.8s
+ (HVSpringSpec)playPauseSpring;             // PebbleNowPlaying PlayPauseStop:      m1 k845.74 d58.1632 0.3175s
+ (HVSpringSpec)skipSpring;                  // PebbleNowPlaying Skip:               m1 k617.051 d49.681 0.371708s
+ (HVSpringSpec)sliderTrackSpring;           // CupBoard slider bounds.size.height:  m2 k300 d36 1.0s
+ (HVSpringSpec)sliderThumbSpring;           // CupBoard Volume position/opacity:    m2 k300 d50 0.8s
+ (HVSpringSpec)sliderPeakSpring;            // CupBoard/NowPlaying volume glyph:    m2 k400 d39 1.0s
+ (HVSpringSpec)createAFaceShuffleSpring;    // Photos CreateAFaceShuffle:           m2 k300 d50 4.0s

// Direct CASpringAnimation matching the firmware .caar/.ca timings on a CALayer keyPath.
+ (void)animateLayer:(CALayer *)layer
             keyPath:(NSString *)keyPath
           fromValue:(nullable id)fromValue
             toValue:(nullable id)toValue
              spring:(HVSpringSpec)spec;
+ (void)animateLayer:(CALayer *)layer
             keyPath:(NSString *)keyPath
           fromValue:(nullable id)fromValue
             toValue:(nullable id)toValue
              spring:(HVSpringSpec)spec
           beginTime:(CFTimeInterval)beginTime;

// Helper to animate with HomeView spring physics
+ (void)animateWithSpring:(HVSpringSpec)spec
               animations:(void (^)(void))animations
               completion:(void (^ _Nullable)(BOOL finished))completion;

// Display names & SF Symbols for all 11 faces
+ (NSString *)titleForFaceKind:(HVFaceKind)kind;
+ (NSString *)symbolForFaceKind:(HVFaceKind)kind;
+ (NSString *)subtitleForFaceKind:(HVFaceKind)kind;

// Curated Color Palettes extracted from Firmware Localization & face.json
+ (NSArray<NSDictionary<NSString *, id> *> *)fadeLooks;          // 7 official Light/Dark DimensionalAnalog looks
+ (NSArray<NSDictionary<NSString *, id> *> *)flowLooks;          // 6 official face.json Hermite ramps
+ (NSArray<NSDictionary<NSString *, id> *> *)modularThemes;      // 8 official WidgetFaceExpression looks
+ (NSArray<NSDictionary<NSString *, id> *> *)snoopyLooks;        // 14 official SnoopyPoster looks
+ (NSArray<NSDictionary<NSString *, id> *> *)calendarLooks;      // 12 official CalendarPosterExtension looks
+ (NSArray<NSDictionary<NSString *, id> *> *)digitalLooks;       // 8 official SimpleDigital looks
+ (NSArray<NSDictionary<NSString *, id> *> *)analogLooks;        // 8 official SimpleClock looks
+ (NSArray<UIFont *> *)clockFaceFontsOfSize:(CGFloat)size;       // 6 ClockFaceTypeface options

// Continuous squircle helper (iOS 17 kCACornerCurveContinuous)
+ (void)applySquircleRadius:(CGFloat)radius toLayer:(CALayer *)layer;

// Crimson Red Night Mode (RedModeTrait) color helper
+ (UIColor *)redNightColorWithLuminance:(CGFloat)luma alpha:(CGFloat)alpha;

@end

NS_ASSUME_NONNULL_END
