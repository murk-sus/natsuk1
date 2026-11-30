#import <UIKit/UIKit.h>
#import "runners.h"
#import "logger.h"

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property(nonatomic, strong) UIWindow *window;
@property(nonatomic, strong) UITextView *logView;
@property(nonatomic, strong) UIButton *runBtn;
@end

@implementation AppDelegate

- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts
{
    [UIApplication sharedApplication].idleTimerDisabled = YES;
    CGRect b = [UIScreen mainScreen].bounds;
    self.window = [[UIWindow alloc] initWithFrame:b];

    UIViewController *vc = [UIViewController new];
    vc.view.backgroundColor = [UIColor blackColor];

    CGFloat topH = b.size.height * 0.40;
    CGFloat botH = b.size.height * 0.60;

    UIView *top = [[UIView alloc] initWithFrame:CGRectMake(0, 0, b.size.width, topH)];
    top.backgroundColor = [UIColor colorWithWhite:0.08 alpha:1];
    [vc.view addSubview:top];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(16, 48, b.size.width - 32, 28)];
    title.text = @"Natsuk1All";
    title.textColor = [UIColor whiteColor];
    title.font = [UIFont systemFontOfSize:22 weight:UIFontWeightSemibold];
    [top addSubview:title];

    UILabel *sub = [[UILabel alloc] initWithFrame:CGRectMake(16, 80, b.size.width - 32, 40)];
    sub.text = @"GPUSubmit · reconnect · F1OOB · XML target\none shot, logs below";
    sub.textColor = [UIColor colorWithWhite:0.7 alpha:1];
    sub.font = [UIFont systemFontOfSize:13];
    sub.numberOfLines = 2;
    [top addSubview:sub];

    self.runBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.runBtn.frame = CGRectMake(24, topH - 72, b.size.width - 48, 52);
    self.runBtn.backgroundColor = [UIColor colorWithRed:0.15 green:0.55 blue:0.25 alpha:1];
    [self.runBtn setTitle:@"RUN ALL" forState:UIControlStateNormal];
    [self.runBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.runBtn.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
    self.runBtn.layer.cornerRadius = 10;
    [self.runBtn addTarget:self action:@selector(onRun) forControlEvents:UIControlEventTouchUpInside];
    [top addSubview:self.runBtn];

    self.logView = [[UITextView alloc] initWithFrame:CGRectMake(0, topH, b.size.width, botH)];
    self.logView.editable = NO;
    self.logView.selectable = YES;
    self.logView.backgroundColor = [UIColor blackColor];
    self.logView.textColor = [UIColor greenColor];
    self.logView.font = [UIFont monospacedSystemFontOfSize:10 weight:UIFontWeightRegular];
    self.logView.text = @"ready. tap RUN ALL.";
    self.logView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [vc.view addSubview:self.logView];
    ui_set_view(self.logView);

    self.window.rootViewController = vc;
    [self.window makeKeyAndVisible];
    return YES;
}

- (void)onRun
{
    self.runBtn.enabled = NO;
    [self.runBtn setTitle:@"RUNNING…" forState:UIControlStateNormal];
    self.runBtn.backgroundColor = [UIColor colorWithWhite:0.25 alpha:1];
    self.logView.text = @"";
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        @autoreleasepool { run_all(); }
        dispatch_async(dispatch_get_main_queue(), ^{
            self.runBtn.enabled = YES;
            [self.runBtn setTitle:@"RUN ALL" forState:UIControlStateNormal];
            self.runBtn.backgroundColor = [UIColor colorWithRed:0.15 green:0.55 blue:0.25 alpha:1];
        });
    });
}
@end

int main(int argc, char **argv)
{
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([AppDelegate class]));
    }
}
