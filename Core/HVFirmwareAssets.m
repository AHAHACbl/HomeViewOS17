#import "HVFirmwareAssets.h"

@implementation HVFirmwareAssets

+ (instancetype)shared {
    static HVFirmwareAssets *s;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ s = [[HVFirmwareAssets alloc] init]; });
    return s;
}

- (NSArray<NSString *> *)homeWallpaperNames {
    return @[
        @"material1", @"material2", @"material3", @"material4",
        @"gradient1", @"gradient2", @"gradient3", @"gradient4",
        @"gradient5", @"gradient6", @"gradient7", @"gradient8",
        @"illustrative1", @"illustrative2", @"illustrative3", @"illustrative4",
        @"environment1", @"environment2", @"environment3", @"environment4"
    ];
}

- (nullable NSString *)bundlePathFor:(NSString *)relative withoutExtension:(BOOL)noExt {
    NSArray<NSString *> *prefixes = @[@"", @"Resources/"];
    for (NSString *prefix in prefixes) {
        NSString *file = [prefix stringByAppendingString:relative];
        if (noExt) {
            NSString *p = [[NSBundle mainBundle] pathForResource:file ofType:nil];
            if (p) return p;
        } else {
            NSString *p = [[NSBundle mainBundle] pathForResource:[file stringByDeletingPathExtension] ofType:[file pathExtension]];
            if (p) return p;
        }
    }
    return nil;
}

- (nullable NSString *)pathForResource:(NSString *)name ofType:(NSString *)ext inSubdirectory:(NSString *)subdir {
    NSString *res = [subdir stringByAppendingPathComponent:name];
    NSString *rel = ext.length ? [res stringByAppendingPathExtension:ext] : res;
    return [self bundlePathFor:rel withoutExtension:(ext.length == 0)];
}

- (nullable UIImage *)imageNamed:(NSString *)name inSubdirectory:(NSString *)subdir {
    NSString *path = nil;
    if (subdir.length) path = [self bundlePathFor:[[subdir stringByAppendingPathComponent:name] stringByAppendingPathExtension:@"png"] withoutExtension:NO];
    if (!path) path = [self bundlePathFor:[name stringByAppendingPathExtension:@"png"] withoutExtension:NO];
    if (!path) return nil;
    return [UIImage imageWithContentsOfFile:path];
}

- (nullable UIImage *)homeWallpaperNamed:(NSString *)name dark:(BOOL)dark {
    NSString *file = [NSString stringWithFormat:@"HomeFace/Wallpapers/%@_%@.png", name, dark ? @"dark" : @"light"];
    NSString *path = [self bundlePathFor:file withoutExtension:NO];
    return path ? [UIImage imageWithContentsOfFile:path] : nil;
}

- (nullable UIImage *)homeWallpaperThumbnailNamed:(NSString *)name dark:(BOOL)dark {
    NSString *file = [NSString stringWithFormat:@"HomeFace/Thumbnails/%@_%@.png", name, dark ? @"dark" : @"light"];
    NSString *path = [self bundlePathFor:file withoutExtension:NO];
    if (!path) {
        file = [NSString stringWithFormat:@"HomeFace/Thumbnails/%@_light.png", name];
        path = [self bundlePathFor:file withoutExtension:NO];
    }
    return path ? [UIImage imageWithContentsOfFile:path] : nil;
}

- (nullable UIImage *)homeFaceArtNamed:(NSString *)name {
    NSString *path = [self bundlePathFor:[NSString stringWithFormat:@"HomeFace/FaceArt/%@.png", name] withoutExtension:NO];
    return path ? [UIImage imageWithContentsOfFile:path] : nil;
}

@end
