#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Brightness glyph — reproduces CupBoard.app/Brightness.caar state machine in a 48x48 document:
/// container 120x120 scaled 0.35 -> t1 -> t2 -> sun disc 38x38 r19 #FFCC00 + 8 rays (8x18 r4, top-center anchor).
/// States full / mid (rays 12, sun 0.95) / min (ray dots 8x8 r4 at y=83, sun 0.8) / min mono (#FFFFFF) / max pulse.
/// Transitions: CASpring m2 k300 d36 1.0 (ray bounds/position/cornerRadius, sun scale),
/// m2 k300 d50 0.8 (ray position.y), max: t2 scale 1.08 CABasic 0.275s (0.25,0.1,0.25,1),
/// t1 scale 0.925 CASpring m2 k200 d20 1.545s beginTime 0.1.
@interface HVBrightnessGlyphView : UIView
@property (nonatomic, assign) CGFloat value; // 0..1
@property (nonatomic, assign) BOOL animated;
@end

/// Volume glyph — reproduces CupBoard.app/Volume.caar state machine in a 48x48 document:
/// speaker 15.295x22.119 @ (13.889,23.801) + waves low 4.085x11.76 @ (27.257,23.82),
/// mid 5.029x18.43 @ (32.962,23.82), high 5.979x25.15 @ (38.639,23.80); fill #32ADE6 when active / #FFFFFF mono.
/// States full / half (high wave opacity 0, scale 0.6, t1 tx=3) / min (mid hidden, tx=6) / off (low hidden, tx=8.5) /
/// mute (strike bar height 32.75, opacity 1, white) / max pulse. Springs: m2 k300 d36 1.0, mute m2 k400 d39 1.0,
/// strike opacity 0.0460093s ease(0.25,0.1,0.25,1), mono/color m2 k300 d50 0.8.
@interface HVVolumeGlyphView : UIView
@property (nonatomic, assign) CGFloat value; // 0..1
@property (nonatomic, assign) BOOL muted;
@property (nonatomic, assign) BOOL mono; // force white / grayscale variant
@property (nonatomic, assign) BOOL animated;
@end

/// Ring/Silent bell glyph — reproduces CupBoard.app/Mute.caar:
/// br1 (scale 1.05, anchor 0.5/0.791667, pos 24,38.7) > br2 (pos 24,38) > bell + clapper + strike slash.
/// ringer: white bell. silent: bell #FE6064, slash #FE6064 grows to 34.8pt opacity 0.5,
/// br1 +30deg (spring m1.25 k300 d25 3.0), br2 -30deg (m2 k300 d25 3.0 begin 0.0475); return:
/// br1 m2 k300 d400 3.0, br2 m1 k800 d8 3.0 begin 0.155; color CABasic 0.215497s.
@interface HVMuteGlyphView : UIView
@property (nonatomic, assign) BOOL silent;
@property (nonatomic, assign) BOOL animated;
@end

NS_ASSUME_NONNULL_END
