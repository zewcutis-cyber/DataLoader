#import "DataLoader.h"
#import <dispatch/dispatch.h>
@implementation DataLoader {
  NSMutableDictionary *store;
  NSMutableArray *paths;
}
PLUS (instancetype)shared {
  static DataLoader *i;
  static dispatch_once_t once;
  dispatch_once(&once, ^{ i = [DataLoader new]; });
  return i;
}
MINUS (instancetype)init {
  self = [super init];
  if (self) {
    store = [NSMutableDictionary new];
    paths = [NSMutableArray new];
  }
  return self;
}
MINUS (void)scanAll {
  [store removeAllObjects];
  [paths removeAllObjects];
  NSFileManager *fm = [NSFileManager defaultManager];
  NSString *home = NSHomeDirectory();
  NSArray *roots = @[
    NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject,
    NSSearchPathForDirectoriesInDomains(NSLibraryDirectory, NSUserDomainMask, YES).firstObject,
    NSTemporaryDirectory(),
    [NSBundle mainBundle].bundlePath
  ];
  for (NSString *r in roots) {
    if (!r.length) continue;
    if (![fm fileExistsAtPath:r]) continue;
    NSDirectoryEnumerator *e = [fm enumeratorAtPath:r];
    for (NSString *rel in e) {
      NSString *full = [r stringByAppendingPathComponent:rel];
      BOOL isDir = NO;
      [fm fileExistsAtPath:full isDirectory:&isDir];
      if (isDir) continue;
      NSData *d = [NSData dataWithContentsOfFile:full];
      if (!d) continue;
      if (!d.length) continue;
      if (d.length > 5000000) continue;
      NSString *key = rel;
      if (![r containsString:home]) {
        key = [@"Bundle/" stringByAppendingString:rel];
      }
      [store setObject:d forKey:key];
      [paths addObject:key];
    }
  }
}
MINUS (NSArray *)allPaths { return [paths copy]; }
@end
