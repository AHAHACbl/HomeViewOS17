#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Plays the original HomeView / tvOS UI sounds extracted verbatim from the firmware
/// (System/Library/Audio/UISounds, Intercom.app/mic_open-Announce.wav).
@interface HVFirmwareSound : NSObject

+ (instancetype)shared;

@property (nonatomic, assign) BOOL enabled;

/// Play a sound from Resources/Sounds/UISounds by base name without extension,
/// e.g. @"home_device_boot", @"home_device_notification", @"focus_change_small",
/// @"Tock", @"Tink", @"Swish", @"Doorbell", @"alarm", @"begin_record", @"end_record".
- (BOOL)playUISound:(nullable NSString *)name;
- (BOOL)playUISound:(nullable NSString *)name volume:(float)volume;
/// Play Resources/Sounds/<file> verbatim (e.g. Intercom_mic_open-Announce.wav).
- (BOOL)playBundledSoundFile:(NSString *)fileName volume:(float)volume;
- (void)stopAll;

@end

NS_ASSUME_NONNULL_END
