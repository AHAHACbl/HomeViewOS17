#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Access to original assets extracted verbatim from the HomeView 27.3 (24V669)
/// firmware (HomeFace.appex/Assets.car, System/Library/Audio/UISounds, etc.).
/// All files live in the app bundle under Resources/.
@interface HVFirmwareAssets : NSObject

+ (instancetype)shared;

/// The 20 Home Modular wallpaper backgrounds shipped in HomeFace.appex/Assets.car
/// (Wallpapers/material1..4, gradient1..8, illustrative1..4, environment1..4).
@property (nonatomic, readonly) NSArray<NSString *> *homeWallpaperNames;

/// Original 1088x1088 wallpaper rendered from Assets.car (light/dark variant).
- (nullable UIImage *)homeWallpaperNamed:(NSString *)name dark:(BOOL)dark;
/// 120/250px wallpaper thumbnail rendered from Assets.car.
- (nullable UIImage *)homeWallpaperThumbnailNamed:(NSString *)name dark:(BOOL)dark;

/// HomeFace face art extracted from Assets.car (home_reticle_4slot/6slot/9slot,
/// face-grey@2x, face-black-numerals@2x, face-nonnumerals-black@2x,
/// hour-ticks@2x, glass-swatch-overlay, homeface_camera).
- (nullable UIImage *)homeFaceArtNamed:(NSString *)name;

/// Generic bundle lookup inside Resources/<subdir>/<name>.
- (nullable UIImage *)imageNamed:(NSString *)name inSubdirectory:(nullable NSString *)subdir;
- (nullable NSString *)pathForResource:(NSString *)name ofType:(nullable NSString *)ext inSubdirectory:(nullable NSString *)subdir;

@end

NS_ASSUME_NONNULL_END
