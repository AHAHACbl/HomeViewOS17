#import "HVFaceBase.h"

NS_ASSUME_NONNULL_BEGIN

// 1. Home Modular Face (HomeFace.appex — 4-tile / 6-tile Hero / 9-tile Liquid Glass)
@interface HVHomeModularFaceVC : HVFaceViewController
- (void)reuploadGlassBackdrop;
@end

// 2. Modular Face (WidgetFaceExtension.appex — 2x2 Interactive Smart Widget Stacks)
@interface HVModularFaceVC : HVFaceViewController
- (void)addWidgetKind:(HVWidgetKind)kind;
@end

// 3. Home Cameras Face (CameraFace.appex — Backyard live camera art)
@interface HVHomeCamerasFaceVC : HVFaceViewController
@end

// 4. Calendar Face (CalendarPosterExtension.appex — Month Grid + Giant Translucent Today Overlay)
@interface HVCalendarFaceVC : HVFaceViewController
@end

NS_ASSUME_NONNULL_END
