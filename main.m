#import <UIKit/UIKit.h>
#import "DataLoader.h"

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (strong, nonatomic) UIWindow *window;
@end

@implementation AppDelegate

MINUS (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
  self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
  UIViewController *vc = [UIViewController new];
  vc.view.backgroundColor = UIColor.blackColor;
  UITextView *tv = [[UITextView alloc] initWithFrame:vc.view.bounds];
  tv.backgroundColor = UIColor.blackColor;
  tv.textColor = UIColor.greenColor;
  tv.font = [UIFont systemFontOfSize:14];
  tv.text = @"MyTool dang quet file...";
  [vc.view addSubview:tv];
  self.window.rootViewController = vc;
  [self.window makeKeyAndVisible];

  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 1000000000LL), dispatch_get_main_queue(), ^{
    [[DataLoader shared] scanAll];
    NSArray *arr = [[DataLoader shared] allPaths];
    NSMutableString *s = [NSMutableString stringWithFormat:@"MyTool loaded!\nFiles: %lu\n\n", (unsigned long)arr.count];
    for (NSString *x in arr) {
      [s appendFormat:@"%@\n", x];
    }
    tv.text = s;
    NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
    [s writeToFile:[docs stringByAppendingPathComponent:@"mytool.txt"] atomically:YES encoding:NSUTF8StringEncoding error:nil];
  });
  return YES;
}
@end

int main(int argc, char *argv[]) {
  @autoreleasepool {
    return UIApplicationMain(argc, argv, nil, NSStringFromClass([AppDelegate class]));
  }
}
