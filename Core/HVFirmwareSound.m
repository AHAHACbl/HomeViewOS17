#import "HVFirmwareSound.h"
#import <AVFoundation/AVFoundation.h>

@interface HVFirmwareSound () <AVAudioPlayerDelegate>
@property (nonatomic, strong) NSMutableSet<AVAudioPlayer *> *activePlayers;
@property (nonatomic, strong, nullable) AVAudioPlayer *intercomPlayer;
@end

@implementation HVFirmwareSound

+ (instancetype)shared {
    static HVFirmwareSound *s;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ s = [[HVFirmwareSound alloc] init]; });
    return s;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _enabled = YES;
        _activePlayers = [NSMutableSet set];
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(audioSessionInterrupted:)
                                                     name:AVAudioSessionInterruptionNotification object:nil];
    }
    return self;
}

- (void)audioSessionInterrupted:(NSNotification *)note {
    [self stopAll];
}

- (void)configureSessionIfNeeded {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        AVAudioSession *session = [AVAudioSession sharedInstance];
        [session setCategory:AVAudioSessionCategoryAmbient withOptions:AVAudioSessionCategoryOptionMixWithOthers error:nil];
        [session setActive:YES error:nil];
    });
}

- (BOOL)playUISound:(nullable NSString *)name {
    return [self playUISound:name volume:1.0f];
}

- (BOOL)playUISound:(NSString *)name volume:(float)volume {
    if (!self.enabled || name.length == 0) return NO;
    NSString *base = [@"Sounds/UISounds/" stringByAppendingString:name];
    NSString *path = nil;
    for (NSString *prefix in @[@"", @"Resources/"]) {
        for (NSString *ext in @[@"caf", @"wav", @"m4a"]) {
            if (!path) path = [[NSBundle mainBundle] pathForResource:[prefix stringByAppendingString:base] ofType:ext];
        }
        if (path) break;
    }
    if (!path) return NO;
    return [self playFileAtPath:path volume:volume];
}

- (BOOL)playBundledSoundFile:(NSString *)fileName volume:(float)volume {
    if (!self.enabled || fileName.length == 0) return NO;
    NSString *path = [[NSBundle mainBundle] pathForResource:[@"Sounds/" stringByAppendingString:fileName] ofType:nil];
    if (!path) path = [[NSBundle mainBundle] pathForResource:[@"Resources/Sounds/" stringByAppendingString:fileName] ofType:nil];
    if (!path) return NO;
    return [self playFileAtPath:path volume:volume];
}

- (BOOL)playFileAtPath:(NSString *)path volume:(float)volume {
    if (!self.enabled) return NO;
    [self configureSessionIfNeeded];
    NSError *err = nil;
    AVAudioPlayer *p = [[AVAudioPlayer alloc] initWithContentsOfURL:[NSURL fileURLWithPath:path] error:&err];
    if (!p) return NO;
    p.volume = volume;
    p.delegate = self;
    [self.activePlayers addObject:p];
    [p prepareToPlay];
    [p play];
    return YES;
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag {
    [self.activePlayers removeObject:player];
}

- (void)audioPlayerDecodeErrorDidOccur:(AVAudioPlayer *)player error:(NSError *)error {
    [self.activePlayers removeObject:player];
}

- (void)stopAll {
    for (AVAudioPlayer *p in self.activePlayers) [p stop];
    [self.activePlayers removeAllObjects];
}

@end
