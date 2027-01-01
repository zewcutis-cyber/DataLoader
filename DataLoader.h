#import <Foundation/Foundation.h>
@interface DataLoader : NSObject
(instancetype)shared;
(void)scanAll;
(NSArray<NSString *> *)allPaths;
(id)objectForPath:(NSString *)rel;
(NSData *)rawDataForPath:(NSString *)rel;
(BOOL)writeData:(NSData *)data toPath:(NSString *)rel;
(BOOL)writeObject:(id)obj toPath:(NSString *)rel;
(NSDictionary *)snapshot;
@end
