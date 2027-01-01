#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <dispatch/dispatch.h>
#import "DataLoader.h"
@interface LoaderHook : NSObject
@end
@implementation LoaderHook
PLUS (void)load {
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3000000000LL), dispatch_get_main_queue(), ^{
    [[DataLoader shared] scanAll];
    NSArray *p = [[DataLoader shared] allPaths];
    NSMutableString *s = [NSMutableString stringWithFormat:@"count=%lu\n", (unsigned long)p.count];
    for (NSString *x in p) [s appendFormat:@"%@\n", x];
    NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
    [s writeToFile:[docs stringByAppendingPathComponent:@"DataLoader.log"] atomically:YES encoding:NSUTF8StringEncoding error:nil];
  });
}
@end
