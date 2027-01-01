(id)objectForPath:(NSString *)rel {
@synchronized (_store) { return _store[rel]; }
}
(NSData *)rawDataForPath:(NSString *)rel {
id o = [self objectForPath:rel];
if ([o isKindOfClass:NSData.class]) return o;
if ([o isKindOfClass:NSString.class]) return [(NSString *)o dataUsingEncoding:NSUTF8StringEncoding];
if ([o isKindOfClass:NSDictionary.class] || [o isKindOfClass:NSArray.class]) {
return [NSJSONSerialization dataWithJSONObject:o options:NSJSONWritingPrettyPrinted error:nil];
}
return nil;
}
(BOOL)writeData:(NSData *)data toPath:(NSString *)rel {
if (!data || !rel.length) return NO;
NSString *home = NSHomeDirectory();
NSString *full;
if ([rel hasPrefix:@"Bundle/"]) {
full = [[NSBundle mainBundle].bundlePath stringByAppendingPathComponent:[rel substringFromIndex:7]];
} else {
full = [home stringByAppendingPathComponent:rel];
}
NSFileManager *fm = [NSFileManager defaultManager];
[fm createDirectoryAtPath:[full stringByDeletingLastPathComponent]
withIntermediateDirectories:YES attributes:nil error:nil];
BOOL ok = [data writeToFile:full atomically:YES];
if (ok) {
id obj = [self decodeData:data path:full];
@synchronized (_store) {
_store[rel] = obj ?: data;
if (![_paths containsObject:rel]) [_paths addObject:rel];
}
}
return ok;
}
(BOOL)writeObject:(id)obj toPath:(NSString *)rel {
if ([obj isKindOfClass:NSData.class]) return [self writeData:obj toPath:rel];
if ([obj isKindOfClass:NSString.class]) return [self writeData:[(NSString *)obj dataUsingEncoding:NSUTF8StringEncoding] toPath:rel];
if ([obj isKindOfClass:NSDictionary.class] || [obj isKindOfClass:NSArray.class]) {
NSData *d = [NSJSONSerialization dataWithJSONObject:obj options:NSJSONWritingPrettyPrinted error:nil];
return [self writeData:d toPath:rel];
}
return NO;
}
(NSDictionary *)snapshot {
@synchronized (_store) { return [_store copy]; }
}
@end
