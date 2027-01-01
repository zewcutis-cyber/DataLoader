#import <Foundation/Foundation.h>
#define PLUS +
#define MINUS -
@interface DataLoader : NSObject
PLUS (instancetype)shared;
MINUS (void)scanAll;
MINUS (NSArray *)allPaths;
@end
