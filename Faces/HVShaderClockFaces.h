#import "HVFaceBase.h"

NS_ASSUME_NONNULL_BEGIN

// 5. Digital Face (SimpleDigitalPosterExtension.appex)
@interface HVDigitalFaceVC : HVFaceViewController
@end

// 6. Analog Face (SimpleClockPosterExtension.appex)
@interface HVAnalogFaceVC : HVFaceViewController
@end

// 7. Fade Face (DimensionalAnalogPosterExtension.appex — Metal Heightfield + Variance Shadows + 3D Hands)
@interface HVFadeFaceVC : HVFaceViewController
@end

// 8. Flow Face (ResponsiveArtPosterExtension.appex — Metal 8-Pass 2D Navier-Stokes Fluid Sim + face.json Ramps)
@interface HVFlowFaceVC : HVFaceViewController
@end

// 9. Weather Face (WeatherFace.appex — Metal Atmosphere + Droplets/Frost + MaterialTimeKit Glass Temp)
@interface HVWeatherFaceVC : HVFaceViewController
@end

// 10. Photos / Memories Face (PhotosClockPoster & PhotosMemoriesPoster — Depth-Layered MaterialTimeKit Glass Numerals)
@interface HVPhotosFaceVC : HVFaceViewController
@end

// 11. Snoopy Face (SnoopyPoster.appex — Animated Peanuts Scenes + 14 Official Looks)
@interface HVSnoopyFaceVC : HVFaceViewController
@end

NS_ASSUME_NONNULL_END
