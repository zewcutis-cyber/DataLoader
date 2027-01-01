#import <Foundation/Foundation.h>
#import "DataLoader.h"

static void writeScanLog(void) {
NSArray *paths = [[DataLoader shared] allPaths];
NSMutableString *s = [NSMutableString string];
[s appendFormat:@"count=%lu\n", (unsigned long)paths.count];
for (NSString *p in paths) {
id obj = [[DataLoader shared] objectForPath:p];
[s appendFormat:@"%@ | %@\n", p, NSStringFromClass([obj class])];
}
NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
NSString *logPath = [docs stringByAppendingPathComponent:@"DataLoader.log"];
[s writeToFile:logPath atomically:YES encoding:NSUTF8StringEncoding error:nil];
NSLog(@"[DataLoader] log -> %@", logPath);
}

attribute((constructor))
static void dataLoaderInit(void) {
dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)),
dispatch_get_main_queue(), ^{
[[DataLoader shared] scanAll];
dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(4.0 * NSEC_PER_SEC)),
dispatch_get_main_queue(), ^{ writeScanLog(); });
});

[NSTimer scheduledTimerWithTimeInterval:15.0 repeats:YES block:^(NSTimer *t) {
    [[DataLoader shared] scanAll];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{ writeScanLog(); });
}];
}
