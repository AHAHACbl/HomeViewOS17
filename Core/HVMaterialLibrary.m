#import "HVMaterialLibrary.h"

@interface HVMaterialLibrary ()
@property (nonatomic, strong) NSDictionary<NSString *, NSDictionary *> *recipes;       // short name -> recipe
@property (nonatomic, strong) NSDictionary<NSString *, NSDictionary *> *styles;        // short name -> visual style set
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *stylePaths;       // short name -> full path
@end

@implementation HVMaterialLibrary

+ (instancetype)shared {
    static HVMaterialLibrary *inst;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ inst = [[HVMaterialLibrary alloc] init]; });
    return inst;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        [self loadBundledRecipes];
    }
    return self;
}

- (void)loadBundledRecipes {
    NSMutableDictionary *r = [NSMutableDictionary dictionary];
    NSMutableDictionary *s = [NSMutableDictionary dictionary];
    NSMutableDictionary *sp = [NSMutableDictionary dictionary];

    NSString *path = [[NSBundle mainBundle] pathForResource:@"HVMaterials" ofType:@"json"];
    NSData *data = path ? [NSData dataWithContentsOfFile:path] : nil;
    NSDictionary *root = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : nil;
    if (![root isKindOfClass:[NSDictionary class]]) {
        _recipes = r; _styles = s; _stylePaths = sp;
        return;
    }

    // Preference order when the same short name exists in multiple frameworks.
    NSArray<NSString *> *preferred = @[@"Charcuterie", @"CoreMaterial", @"SpringBoardHome", @"PosterKit",
                                       @"PosterUIFoundation", @"PebbleNowPlaying", @"NowPlayingControls",
                                       @"SpringBoardFoundation", @"PebbleUI"];
    for (NSString *p in preferred) {
        for (NSString *full in root) {
            if (![full containsString:[NSString stringWithFormat:@"/%@.framework/", p]] &&
                ![full containsString:[NSString stringWithFormat:@"/%@.app/", p]]) continue;
            NSDictionary *d = root[full];
            if (![d isKindOfClass:[NSDictionary class]]) continue;
            NSString *shortName = [[full lastPathComponent] stringByDeletingPathExtension];
            NSString *ext = [full pathExtension];
            if ([ext isEqualToString:@"visualstyleset"] || [ext isEqualToString:@"descendantstyleset"]) {
                if (!s[shortName]) { s[shortName] = d; sp[shortName] = full; }
            } else {
                if (!r[shortName]) { r[shortName] = d; sp[shortName] = full; }
            }
        }
    }
    // Catch anything outside the preferred frameworks.
    for (NSString *full in root) {
        NSDictionary *d = root[full];
        if (![d isKindOfClass:[NSDictionary class]]) continue;
        NSString *shortName = [[full lastPathComponent] stringByDeletingPathExtension];
        NSString *ext = [full pathExtension];
        if ([ext isEqualToString:@"visualstyleset"] || [ext isEqualToString:@"descendantstyleset"]) {
            if (!s[shortName]) { s[shortName] = d; sp[shortName] = full; }
        } else if (!r[shortName]) {
            r[shortName] = d; sp[shortName] = full;
        }
    }
    _recipes = r; _styles = s; _stylePaths = sp;
    NSLog(@"[HVMaterialLibrary] loaded %lu recipes, %lu style sets from firmware", (unsigned long)r.count, (unsigned long)s.count);
}

- (NSUInteger)recipeCount { return self.recipes.count; }
- (NSArray<NSString *> *)allRecipeNames { return [self.recipes.allKeys sortedArrayUsingSelector:@selector(compare:)]; }
- (nullable NSDictionary *)recipeNamed:(NSString *)shortName { return self.recipes[shortName]; }
- (nullable NSDictionary *)styleNamed:(NSString *)styleName { return self.styles[styleName]; }

+ (NSDictionary *)filteringDictionaryInRecipe:(NSDictionary *)dict {
    if (![dict isKindOfClass:[NSDictionary class]]) return nil;
    id base = dict[@"baseMaterial"];
    if ([base isKindOfClass:[NSDictionary class]]) {
        id mf = base[@"materialFiltering"];
        if ([mf isKindOfClass:[NSDictionary class]]) return mf;
    }
    id desc = dict[@"descendantDescription"];
    if ([desc isKindOfClass:[NSDictionary class]]) {
        id dBase = desc[@"baseMaterial"];
        if ([dBase isKindOfClass:[NSDictionary class]]) {
            id mf = dBase[@"materialFiltering"];
            if ([mf isKindOfClass:[NSDictionary class]]) return mf;
        }
    }
    id mf = dict[@"materialFiltering"];
    if ([mf isKindOfClass:[NSDictionary class]]) return mf;
    return nil;
}

+ (NSDictionary *)tintDictionaryInRecipe:(NSDictionary *)dict {
    id base = dict[@"baseMaterial"];
    if ([base isKindOfClass:[NSDictionary class]]) {
        id tint = base[@"tinting"];
        if ([tint isKindOfClass:[NSDictionary class]]) return tint;
    }
    return nil;
}

+ (simd_float4)rgbaFromTintDict:(NSDictionary *)tint alphaKey:(NSString *)alphaKey fallbackAlpha:(float)fallback {
    if (![tint isKindOfClass:[NSDictionary class]]) return simd_make_float4(1, 1, 1, fallback);
    id tc = tint[@"tintColor"];
    float r = 1, g = 1, b = 1, a = fallback;
    if ([tc isKindOfClass:[NSDictionary class]]) {
        if (tc[@"red"]) r = [tc[@"red"] floatValue];
        if (tc[@"green"]) g = [tc[@"green"] floatValue];
        if (tc[@"blue"]) b = [tc[@"blue"] floatValue];
        if (tc[@"white"]) r = g = b = [tc[@"white"] floatValue];
        if (tc[@"alpha"]) a = [tc[@"alpha"] floatValue];
    }
    if (tint[alphaKey]) a = [tint[alphaKey] floatValue];
    return simd_make_float4(r, g, b, a);
}

+ (HVMaterialRecipeSpec)specFromRecipeDictionary:(NSDictionary *)dict {
    HVMaterialRecipeSpec s = {0};
    s.valid = NO;
    s.blurRadius = 0; s.saturation = 1; s.brightness = 0; s.luminanceAmount = 0;
    s.zoom = 0; s.backdropScale = 1; s.tintAlpha = 0; s.tintColor = simd_make_float4(1, 1, 1, 0);
    s.luminanceValues = simd_make_float4(0, 0, 0, 0);
    s.cm0 = simd_make_float4(1, 0, 0, 0);
    s.cm1 = simd_make_float4(0, 1, 0, 0);
    s.cm2 = simd_make_float4(0, 0, 1, 0);
    if (![dict isKindOfClass:[NSDictionary class]]) return s;

    NSDictionary *mf = [self filteringDictionaryInRecipe:dict];
    if (mf) {
        s.valid = YES;
        if (mf[@"blurRadius"]) s.blurRadius = [mf[@"blurRadius"] floatValue];
        if (mf[@"saturation"]) s.saturation = [mf[@"saturation"] floatValue];
        if (mf[@"brightness"]) s.brightness = [mf[@"brightness"] floatValue];
        if (mf[@"luminanceAmount"]) s.luminanceAmount = [mf[@"luminanceAmount"] floatValue];
        if (mf[@"zoom"]) s.zoom = [mf[@"zoom"] floatValue];
        if (mf[@"backdropScale"]) s.backdropScale = [mf[@"backdropScale"] floatValue];
        s.blurAtEnd = [mf[@"blurAtEnd"] boolValue];
        s.averageColorEnabled = [mf[@"averageColorEnabled"] boolValue];
        NSArray *lv = mf[@"luminanceValues"];
        if ([lv isKindOfClass:[NSArray class]] && lv.count >= 3) {
            s.luminanceValues = simd_make_float4([lv[0] floatValue], [lv[1] floatValue], [lv[2] floatValue],
                                                 lv.count > 3 ? [lv[3] floatValue] : 0.0f);
        }
        NSDictionary *cm = mf[@"colorMatrix"];
        if ([cm isKindOfClass:[NSDictionary class]]) {
            s.hasColorMatrix = YES;
            s.cm0 = simd_make_float4([cm[@"m11"] floatValue], [cm[@"m12"] floatValue], [cm[@"m13"] floatValue], [cm[@"m15"] floatValue]);
            s.cm1 = simd_make_float4([cm[@"m21"] floatValue], [cm[@"m22"] floatValue], [cm[@"m23"] floatValue], [cm[@"m25"] floatValue]);
            s.cm2 = simd_make_float4([cm[@"m31"] floatValue], [cm[@"m32"] floatValue], [cm[@"m33"] floatValue], [cm[@"m35"] floatValue]);
        }
    }
    NSDictionary *tint = [self tintDictionaryInRecipe:dict];
    if (tint) {
        s.valid = YES;
        s.tintAlpha = tint[@"tintAlpha"] ? [tint[@"tintAlpha"] floatValue] : 0.0f;
        s.tintColor = [self rgbaFromTintDict:tint alphaKey:@"tintAlpha" fallbackAlpha:s.tintAlpha];
    }
    return s;
}

- (HVMaterialRecipeSpec)specForRecipeNamed:(NSString *)shortName {
    NSDictionary *r = self.recipes[shortName];
    if (!r) return (HVMaterialRecipeSpec){0};
    HVMaterialRecipeSpec spec = [HVMaterialLibrary specFromRecipeDictionary:r];
    // Descendant recipes layer changes over their ancestor recipe.
    NSString *ancestor = r[@"ancestorRecipe"];
    if ([ancestor isKindOfClass:[NSString class]]) {
        HVMaterialRecipeSpec base = [self specForRecipeNamed:ancestor];
        NSDictionary *mf = [HVMaterialLibrary filteringDictionaryInRecipe:r];
        if (base.valid) {
            if (!mf[@"blurRadius"]) spec.blurRadius = base.blurRadius;
            if (!mf[@"saturation"]) spec.saturation = base.saturation;
            if (!mf[@"brightness"]) spec.brightness = base.brightness;
            if (!mf[@"luminanceAmount"]) spec.luminanceAmount = base.luminanceAmount;
            if (!mf[@"blurAtEnd"]) spec.blurAtEnd = base.blurAtEnd;
            if (!spec.hasColorMatrix && base.hasColorMatrix) {
                spec.hasColorMatrix = YES; spec.cm0 = base.cm0; spec.cm1 = base.cm1; spec.cm2 = base.cm2;
            }
            spec.valid = YES;
        }
    }
    return spec;
}

- (HVMaterialRecipeSpec)specForGlassPreset:(HVGlassPreset)preset {
    switch (preset) {
        case HVGlassPresetClear:
            return [self specForRecipeNamed:@"platformContentGlass"];
        case HVGlassPresetRegular:
            return [self specForRecipeNamed:@"platformContentLight"];
        case HVGlassPresetDark:
            return [self specForRecipeNamed:@"platformContentDark"];
        case HVGlassPresetTinted:
            return [self specForRecipeNamed:@"tintablePlatters"];
        case HVGlassPresetHomeTile:
            return [self specForRecipeNamed:@"platters"];
        case HVGlassPresetControlCenterTile:
            return [self specForRecipeNamed:@"controlCenter"];
        case HVGlassPresetLiveActivityPill:
            return [self specForRecipeNamed:@"nowPlayingPlatter"];
        case HVGlassPresetHomeAffordance:
            return [self specForRecipeNamed:@"homeScreenLegibility"];
    }
    return [self specForRecipeNamed:@"platformContentGlass"];
}

@end
