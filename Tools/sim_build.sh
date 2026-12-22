#!/bin/bash
set -e
SIMDIR=/private/var/folders/k8/m588kyfj1k1ggvqxtfdp9_1w0000gp/T/opencode/simsdk
SIMCTL=/Library/Developer/PrivateFrameworks/CoreSimulator.framework/Versions/A/Resources/bin/simctl
UDID=C2B331E7-04F5-4BFD-95B0-33F2971CD5FA
cd /Users/arseny/Projects/stuff/HomeViewOS17
APP=build/HomeViewOS17-sim.app
rm -rf "$APP"; mkdir -p "$APP"
clang -fobjc-arc -O1 -Wall -Wextra -Wno-unused-parameter -Wno-deprecated-declarations -target arm64-apple-ios17.0-simulator -isysroot "$SIMDIR/iPhoneSimulator.sdk" -ICore -IWidgets -IFaces -IShell -IApp -framework Foundation -framework UIKit -framework CoreGraphics -framework CoreText -framework CoreImage -framework QuartzCore -framework Metal -framework CoreMotion -framework AVFoundation -framework HomeKit App/main.m App/HVAppDelegate.m Core/HVDesignTokens.m Core/HVControlGlyphs.m Core/HVFirmwareAssets.m Core/HVFirmwareSound.m Core/HVMaterialLibrary.m Core/HVMetalEngine.m Core/HVLiquidGlassView.m Core/HVDataEngine.m Widgets/HVWidgetSystem.m Widgets/HVWidgetGalleryViewController.m Faces/HVFaceBase.m Faces/HVPrimaryFaces.m Faces/HVShaderClockFaces.m Shell/HVOverlaysAndApps.m Shell/HVNativeApps.m Shell/HVShellOverlays.m Shell/HVSetupViewController.m Shell/HVFullApps.m Shell/HVSandwichShellViewController.m -o "$APP/HomeViewOS17"
cp App/Info.plist "$APP/Info.plist"
/usr/libexec/PlistBuddy -c 'Add :CFBundleSupportedPlatforms array' -c 'Add :CFBundleSupportedPlatforms:0 string iPhoneSimulator' "$APP/Info.plist" >/dev/null
/usr/libexec/PlistBuddy -c 'Add :DTPlatformName string iphonesimulator' "$APP/Info.plist" >/dev/null
cp Shaders/HVShaders.metal "$APP/HVShaders.metal"
cp RE/data/materials.json "$APP/HVMaterials.json"
cp -R App/Resources/* "$APP/"
codesign --force --sign - "$APP" >/dev/null 2>&1
"$SIMCTL" terminate $UDID com.arseny.homeviewos17 >/dev/null 2>&1 || true
"$SIMCTL" install $UDID "$APP" >/dev/null
echo built-installed
