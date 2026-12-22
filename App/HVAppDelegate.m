#import "HVAppDelegate.h"
#import "HVSandwichShellViewController.h"
#import "HVMetalEngine.h"
#import "HVDataEngine.h"
#import <CoreText/CoreText.h>

static void HVRegisterBundledFonts(void) {
    NSArray<NSString *> *exts = @[@"ttf", @"otf", @"ttc"];
    for (NSString *ext in exts) {
        for (NSString *path in [[NSBundle mainBundle] pathsForResourcesOfType:ext inDirectory:@"Fonts"]) {
            CFErrorRef err = NULL;
            CTFontManagerRegisterFontsForURL((__bridge CFURLRef)[NSURL fileURLWithPath:path], kCTFontManagerScopeProcess, &err);
            if (err) CFRelease(err);
        }
    }
}

@implementation HVAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    [UIApplication sharedApplication].idleTimerDisabled = YES;
    HVRegisterBundledFonts();
    [HVMetalEngine shared];
    [HVDataEngine shared];

    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    self.window.backgroundColor = [UIColor blackColor];
    // HomeView defaults to its light "material" wallpapers (style editor Light/Dark/Auto lets the user switch).
    self.window.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    self.window.rootViewController = [[HVSandwichShellViewController alloc] init];
    [self.window makeKeyAndVisible];
    return YES;
}

- (BOOL)application:(UIApplication *)app openURL:(NSURL *)url options:(NSDictionary<UIApplicationOpenURLOptionsKey, id> *)options {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"HVOpenURLCommandNotification" object:url];
    return YES;
}

@end
