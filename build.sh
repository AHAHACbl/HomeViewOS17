#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SDK="${IOS_SDK:-/Users/arseny/Projects/stuff/homeview-ipad/sdk/iPhoneOS16.5.sdk}"
BUILD_DIR="$ROOT/build"
APP="$BUILD_DIR/HomeViewOS17.app"

if [ ! -d "$SDK" ]; then
    echo "ERROR: iOS SDK not found at $SDK. Set IOS_SDK=/path/to/iPhoneOS.sdk"
    exit 1
fi

rm -rf "$APP"
mkdir -p "$APP"

echo "==> [1/3] Compiling HomeViewOS17 (Objective-C ARC, arm64-apple-ios17.0, UIKit + Metal + AVFoundation + HomeKit)..."

SOURCES=(
    "$ROOT/App/main.m"
    "$ROOT/App/HVAppDelegate.m"
    "$ROOT/Core/HVDesignTokens.m"
    "$ROOT/Core/HVControlGlyphs.m"
    "$ROOT/Core/HVFirmwareAssets.m"
    "$ROOT/Core/HVFirmwareSound.m"
    "$ROOT/Core/HVMaterialLibrary.m"
    "$ROOT/Core/HVMetalEngine.m"
    "$ROOT/Core/HVLiquidGlassView.m"
    "$ROOT/Core/HVDataEngine.m"
    "$ROOT/Widgets/HVWidgetSystem.m"
    "$ROOT/Widgets/HVWidgetGalleryViewController.m"
    "$ROOT/Faces/HVFaceBase.m"
    "$ROOT/Faces/HVPrimaryFaces.m"
    "$ROOT/Faces/HVShaderClockFaces.m"
    "$ROOT/Shell/HVOverlaysAndApps.m"
    "$ROOT/Shell/HVNativeApps.m"
    "$ROOT/Shell/HVShellOverlays.m"
    "$ROOT/Shell/HVSetupViewController.m"
    "$ROOT/Shell/HVFullApps.m"
    "$ROOT/Shell/HVSandwichShellViewController.m"
)

clang -fobjc-arc -O2 -Wall -Wextra -Wno-unused-parameter -Wno-deprecated-declarations \
    -target arm64-apple-ios17.0 \
    -isysroot "$SDK" \
    -I"$ROOT/Core" -I"$ROOT/Widgets" -I"$ROOT/Faces" -I"$ROOT/Shell" -I"$ROOT/App" \
    -framework Foundation \
    -framework UIKit \
    -framework CoreGraphics \
    -framework CoreText \
    -framework CoreImage \
    -framework QuartzCore \
    -framework Metal \
    -framework CoreMotion \
    -framework AVFoundation \
    -framework HomeKit \
    "${SOURCES[@]}" \
    -o "$APP/HomeViewOS17"

cp "$ROOT/App/Info.plist" "$APP/Info.plist"
cp "$ROOT/Shaders/HVShaders.metal" "$APP/HVShaders.metal"
cp "$ROOT/RE/data/materials.json" "$APP/HVMaterials.json"
if [ -d "$ROOT/App/Resources" ]; then
    cp -R "$ROOT/App/Resources/"* "$APP/"
fi

echo "==> [2/3] Codesigning HomeViewOS17.app with DER entitlements..."
codesign --force --sign - --entitlements "$ROOT/App/entitlements.plist" --generate-entitlement-der "$APP"
codesign --verify --strict "$APP"

echo "==> [3/3] Verifying all Metal shaders on local Apple Silicon GPU..."
VERIFY_BIN="$BUILD_DIR/verify_shaders"
clang -fobjc-arc -Wno-deprecated-declarations -framework Foundation -framework Metal -x objective-c - -o "$VERIFY_BIN" << 'OBJCEOF'
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main(int argc, const char *argv[]) {
    @autoreleasepool {
        NSString *src = [NSString stringWithContentsOfFile:[NSString stringWithUTF8String:argv[1]] encoding:NSUTF8StringEncoding error:nil];
        id<MTLDevice> dev = MTLCreateSystemDefaultDevice();
        NSError *err = nil;
        MTLCompileOptions *opts = [MTLCompileOptions new];
        opts.fastMathEnabled = YES;
        id<MTLLibrary> lib = [dev newLibraryWithSource:src options:opts error:&err];
        if (!lib) { fprintf(stderr, "Metal Error: %s\n", err.localizedDescription.UTF8String); return 1; }
        printf("Verified %lu Metal shader entry points on %s (0 errors)\n", (unsigned long)lib.functionNames.count, dev.name.UTF8String);
        return 0;
    }
}
OBJCEOF
"$VERIFY_BIN" "$APP/HVShaders.metal"

echo "==> BUILD SUCCEEDED: $APP"
ls -lh "$APP/HomeViewOS17" "$APP/HVShaders.metal" "$APP/Info.plist"
