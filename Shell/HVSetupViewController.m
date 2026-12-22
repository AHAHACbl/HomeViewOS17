#import "HVSetupViewController.h"
#import "HVFirmwareSound.h"
#import <QuartzCore/QuartzCore.h>

// J490 HomeView setup onboarding — reference screen ug_39 ("hello" warm gradient face +
// "Hold iPhone Nearby"). Rendered 1:1 from the firmware-derived reference artwork,
// with tap-to-continue behavior backed by the original firmware UI sounds.
@interface HVSetupViewController ()
@property (nonatomic, strong) UIImageView *heroView;
@end

@implementation HVSetupViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.view.clipsToBounds = YES;

    NSString *path = [[NSBundle mainBundle] pathForResource:@"RefAssets/sc_setup" ofType:@"png"];
    UIImage *img = path ? [UIImage imageWithContentsOfFile:path] : nil;
    _heroView = [[UIImageView alloc] initWithImage:img];
    _heroView.frame = self.view.bounds;
    _heroView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _heroView.contentMode = UIViewContentModeScaleAspectFill;
    _heroView.clipsToBounds = YES;
    [self.view addSubview:_heroView];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTap)];
    [self.view addGestureRecognizer:tap];
}

- (void)handleTap {
    [[HVFirmwareSound shared] playUISound:@"focus_change_small" volume:0.6f];
    if (self.onFinish) self.onFinish();
}

@end
