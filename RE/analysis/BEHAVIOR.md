# HomeView OS 27.3 (24V669) — Authoritative Behavior, Config, String & Face/Widget Facts

Evidence base: read-only firmware root mounted at
`/private/var/folders/k8/m588kyfj1k1ggvqxtfdp9_1w0000gp/T/opencode/hv-os` (referred to below as `$HV`).
All paths below are relative to `$HV` unless stated. Machine-readable dumps written by this pass live in
`RE/analysis/data/`, `RE/analysis/strings/` and `RE/analysis/resources/` (see §10).

This file records **what the firmware files actually contain**. Claims that could not be proven from files on
disk are marked **UNVERIFIED / NOT FOUND** rather than filled in from marketing or prior assumptions.

---

## 1. Product identity, hardware, display, always-on

### 1.1 OS / product identity

| Fact | Value | Evidence |
|---|---|---|
| ProductName | `Apple TVOS` | `System/Library/CoreServices/SystemVersion.plist` |
| ProductVersion / Build | `27.3` / `24V669` | same |
| BuildID / SystemImageID | `CAF19C62-F1FA-11F1-AD99-3EB5964FBBF1` / `35F51B76-A764-46CF-9D34-602686F89524` | same |
| Boards | `J490`, `J491` (ThermalMonitor `J490AP`, `J491AP`) | `System/Library/Display/J490`, `System/Library/ThermalMonitor/J490AP-Info.plist`, `J491AP-Info.plist`, `System/Library/LaunchDaemons/com.apple.jetsamproperties.J490.plist` / `J491.plist`, `System/Library/Frameworks/MediaToolbox.framework/J490` / `J491` |
| Board SoC | `T8140` (seen in CoreSpeech feature flag name `support_secure_platform_t8140` and prior Restore metadata) | `System/Library/FeatureFlags/Domain/CoreSpeech.plist` |
| Product marketing name | "HomeView" appears literally in HomeView-specific UI strings | `Applications/PumpkinSiriSystemUI.app` ("Restart HomeView to Finish Siri Setup"); `Applications/Cerberus.app` URL `support.apple.com/apple-homeview/identification` |
| `HomeAccessory17,1` / `HomeAccessory17,2` | **Not present in any plist/resource in the mounted root.** Those values exist only in `Restore.plist` (outside this mount). | not found in `$HV` |
| Restore/SystemVersion platform | SystemVersion reports AppleTVOS 27.3 (tvOS train) | `SystemVersion.plist` |

`Applications/` contains **82 `.app` directories, 81 with an `Info.plist`** (`Applications/TVMusic.app` is a
stub directory without Info.plist; it contains only `LyricsX_LyricsX.bundle` and `PlugIns`).

### 1.2 Display files

- `System/Library/Display/J490/159-od.bin` — 31,168 bytes, binary LCD calibration table starting with tags
  `LCDA`, `CDP`, `DCLB` (gamma/overdrive table). `System/Library/Display/J491` is a **symlink to `J490`**.
- No EDID/display-mode/refresh-rate plist was found anywhere in the mounted root. Refresh rate and a numeric
  corner radius are **NOT FOUND** on disk (PosterKit/SpringBoardHome APIs refer to generic
  `cornerRadius` / `continuousCornerRadius` / `posterCornerRadius`, without a J490 value).

### 1.3 Pixel and point canvas — verified

- **Native pixel canvas = 1088 × 1088 px**
  - `Applications/Home.app/Extensions/HomeFace.appex/Assets.car`: all 20 wallpapers
    (`Wallpapers/material1..4`, `gradient1..8`, `illustrative1..4`, `environment1..4`) have renditions
    `PixelWidth = 1088`, `PixelHeight = 1088` (light + dark each; e.g. `WP_01_light.heic`, `WP_01_dark.heic`);
    extracted copies in `.../T/opencode/hv-assets/HomeFace/*.png` are 1088×1088.
  - `Applications/Home.app/Extensions/CameraFace.appex/Assets.car`: only image asset is `backyard.png`
    at 1088×1088.
  - `Applications/Setup.app`: all **24** `J490_*` / `J491_*` HEVC `.mov` clips (16 for J490: series CL-1_sv,
    CL-2_sg, CL-3_sl, CL-4_rg × 4; 8 for J491: only CL-1_sv and CL-2_sg × 4) have `tkhd` track dimensions
    1088×1088; `particles-J490.mov` is 1124×1124 (effect overscan plate).
- **Logical design canvas = 544 × 544 pt** (so 2× pixel density)
  - `System/Library/PrivateFrameworks/WatchFacesWallpaperSupport.framework/PlugIns/SnoopyPoster.appex/suppertime_*.plist`:
    every sprite atlas has `atlas.assetSize = [544, 544]` (816 occurrences; 250 sprites use `[805.5, 544]` for
    offscreen-width animation strips). This is a direct 544-pt design-space declaration.
  - `1088 / 2 = 544`. (`@2x` assets are 2× point sizes, e.g. `face-grey.pdf` 572×572 px at `Scale=2` = 286 pt.)
- **Corner radius / continuous curvature**: qualitative continuous-corner APIs exist throughout PosterKit/UIKit,
  but **no numeric radius value is stored** in the image. Do not treat a specific number as authoritative.

### 1.4 Always-on / display settings (authoritative strings)

From `Applications/PebbleSettingsApp.app/en.lproj/Localizable.strings`
(extracted to `RE/analysis/strings/Applications__PebbleSettingsApp.app.txt`):

| Key | Value |
|---|---|
| `PSAlwaysActiveDisplayPickerTitle` | `Turn Off Display` |
| `PSAlwaysActiveDisplayTurnOffAutomatically` | `Automatically` |
| `PSAlwaysActiveDisplayTurnOffAfterSeconds` | `After 20 Seconds` |
| `PSAlwaysActiveDisplayTurnOffNever` | `Never` |
| `PSAlwaysActiveDisplayPickerFooter` | `Automatically turn off the display when %@ is inactive. Never letting the display turn off may increase energy usage.` |
| `PSAlwaysActiveDisplayTurnOffNeverAdvisory` | `Never letting the display turn off when %@ is inactive may increase energy usage.` |
| `PSNightModeTitle` / `Header` / `Footer` | `Night Mode` / `Low Light` / `The display will dim and use red tones in low lighting to reduce eye strain and avoid disrupting sleep.` |
| `PSNightShiftTitle` / `Footnote` | `Night Shift` / `Night Shift automatically shifts the colors of the display to the warmer end of the color spectrum after dark.` |
| `PSAdaptiveUITitle` / `Footer` | `Adaptive Display` / `Adjust display text based on how near people are, and allow display faces to subtly react to motion, gaze, and lighting.` |
| `PSTrueToneTitle` / `Footnote` | `True Tone` / `Automatically adapt the display so that colors appear consistent in different ambient lighting conditions.` |
| `PSDisplayTitle` / `PSScreenBrightnessTitle` | `Display & Brightness` / `Brightness` |
| `PSLiquidGlassTitle` / `Clear` / `Tinted` | `Liquid Glass` / `Clear` / `Tinted` |
| `PSLiquidGlassSettingsFooter` | `Choose your preferred look for Liquid Glass. Clear is more transparent, revealing the content beneath. Tinted increases opacity and adds more contrast.` |

Display/always-on implementation evidence:

- `Applications.../System/Library/CoreServices/BreadBoard.app/Info.plist`: `UIApplicationSupportsAlwaysOnDisplay = 1`,
  `FBDisplayManagerTransformer = BBDisplayTransformer`, `UIDeviceFamily = [3, 8]`, scenes supported, hidden app.
- `Applications/Rushmore.app/Info.plist`: `UIApplicationSupportsAlwaysOnDisplay = 1`,
  `UIApplicationShowsViewsWhileLocked = 1`, `UIApplicationSystemWindowsSecureKey = 1`, URL scheme `rushmore`,
  hidden app.
- PosterKit binary (`RE/dsc/PosterKit`, extracted from dyld cache; also strings in framework resources): classes
  `RedModeFilteringView`, `RedModeResponsiveView`, `RedModeResponsiveViewModifier`; keys
  `__Key_renderingForIdle`, `__Key_renderingForRedMode`, `__Key_backlightProgress`,
  `__Key_isBacklightBelowFull`, `__Key_widgetContentReadyTimeout`; logs for backlight luminance/progress ramp
  (`PRRenderingBackdropView ... setTargetBacklightProgress ...`), `ScreenWake`, `Wallpaper Wake Animation`,
  `Wallpaper Linear Wake Animation`, `wakeMass/wakeStiffness/wakeDamping/wakeDuration/linearWakeDuration`,
  `standBySettings`, `StandByInfographLayoutSpecification`, WidgetRenderer `com.apple.chrono.WidgetRenderer-StandBy`.
- `System/Library/LaunchDaemons/com.apple.backboardd.plist`: RunAtLoad=1, KeepAlive=1, services include
  `com.apple.backlightd`, `com.apple.backboard.display.services`, `com.apple.lightsourcesupport.lightstate`.
- `System/Library/DefaultsConfigurations/com.apple.backboardd-cloud-users.defaults`:
  `BKEnableALS = 1` (ambient light sensor enabled by default), `BKALSUserPreferencesEpoch = 1`.

### 1.5 DefaultsConfigurations (complete — only 5 files)

`System/Library/DefaultsConfigurations/` contains only:

- `com.apple.InputModePreferences-cloud-users.defaults` — FuzzyPinyin 0, SpaceConfirmation 1.
- `com.apple.Preferences-cloud-users.defaults` — keyboard defaults (autocap/autocorrect/check spelling/prediction all 1).
- `com.apple.WebUI-cloud-users.defaults` — empty key defaults (AutoFill etc.).
- `com.apple.backboardd-cloud-users.defaults` — `BKEnableALS=1`, `BKALSUserPreferencesEpoch=1`.
- `com.apple.preferences.sounds-cloud-users.defaults` — `lock-audio=1`.

No HomeView face/greeting/always-on defaults plist exists in `DefaultsConfigurations`; those are code/strings-driven.
`System/Library/DeviceConfiguration/Specs/com.apple.Accessibility.plist` only defines one configuration item
`allowAccessibilityAsk` (Boolean, Apple Intelligence for accessibility). No concrete default accessibility toggles
are stored there. `System/Library/Preferences` in the root holds only ProtectedCloudStorage identity plists and network
factors; `/var` and `/Library/Preferences` are empty in this restore-root mount.

### 1.6 FeatureFlags overview

`System/Library/FeatureFlags/` has `Global.plist` (explicitly enabled flags: AppKit/Glade, InCallService/Cleethorpes,
Kettle/SensitiveUI, Messages gp/i/m/p, SiriUI/Pym, SpringBoard Avocado/Dewey/FluidAutoPiPForHomeButton/Huey/LoL/
PictureInPicture), `GlobalDisclosures.plist`, and **422 domain plists / 3,589 keys** (full dump:
`RE/analysis/data/featureflags.json`; `Unified/Domain` contains only `PebblePlay.plist`).

Most HomeView-relevant domains use `"DevelopmentPhase": "FeatureComplete"` (not explicit `Enabled`), e.g.:

- `Cerberus.plist`: `spoofLockoutUI`.
- `HomeApp.plist`: `cameras`, `diffable_data_source` have `Enabled=1`; many others FeatureComplete
  (`adaptive_navigation`, `camera_refresh`, `cameras`, `homeFaceSearch`, `linwood`, `prox_pairing`, `red`, ...).
- `Home.plist`: large list (ArgentiumInstall, AccessoryStateviaStatusKit, Camera*, HomeKit features, ...).
- `PebbleNowPlaying.plist`: `MultiInterface`, `OptimisticMenuPersonalization`.
- `PebbleSettings.plist`: `AmbientEnabled`, `ExpressiveVoiceFilterEnabled`, `ReEnrollment`, `SearchEnabled`,
  `ShowBluetooth`, `TurningOffApps`.
- `PebbleUI.plist`: `OpaqueSheetBlur`.
- `PebblePlay.plist`: `PebblePlay`, `ConversationalApps`, `Video`, `asQuicRapport`, `TemplateImageExtraction`.
- `UserProfiles.plist`: `faceBackupRestore`, `voiceBackupRestore`, `homePod`, `perceptionEnrollment`, `loreto`,
  `loretoFaceCrops`, `anonymousPersona`, `accountEventHandling`, `homeKitCohort`.
- `Perception.plist`: `antiSpoofing`, `applySpoofCheck`, `jointChannelReading`, `spoofsAreLowConfidence`.
- `Posters.plist`: `MoMA`. `WeatherWidget.plist` and `IntercomApp.plist`: empty dicts.
- Explicit flags seen in `Global` output dump: `ProximityControl.Handoff_Animation`, `Handoff_v2`,
  `Lockscreen_Media_Controls`; MediaRemote handoff flags; Siri/SiriAudio flags; etc.

**`BBUsePebbleUI = 1` Info.plist key** is the explicit "run this app/extension in HomeView (Pebble) UI mode" marker,
present on **24 bundles**:

Applications (15): `Alarms`, `CalendarPebble`, `CupBoard`, `FaceTime`, `InCallService`, `MobileSafari`, `Music`,
`NowCooking`, `PBNowPlaying`, `PodcastsPebble`, `Reminders`, `SafariViewHostingService`, `Timers`, `Weather`,
`World Clock`.
Extensions: `CalendarPosterExtension`, `CameraFace`, `HomeFace`, `WeatherFace`, `WidgetFaceExtension`,
`SnoopyPoster`, `SimpleClockPosterExtension`, `SimpleDigitalPosterExtension`, `ResponsiveArtPosterExtension`.
(Notably `DimensionalAnalogPosterExtension` does not carry the key.)

---

## 2. Faces / poster providers (all PR descriptors)

### 2.1 Counts and roles

Scanning every `Info.plist` for `com.apple.posterkit.provider` yields **16 providers**:

- **12 ambient-capable (`PRPosterRoleAmbient`)**: `HomeFace`, `CameraFace`, `CalendarPosterExtension`,
  `WeatherFace`, `WidgetFaceExtension`, `PhotosClockPoster`, `PhotosMemoriesPoster`, `SnoopyPoster`,
  `DimensionalAnalogPosterExtension`, `SimpleClockPosterExtension`, `SimpleDigitalPosterExtension`,
  `ResponsiveArtPosterExtension`.
  (11 declare `PRSupportedRoles` at top level; `CalendarPosterExtension` puts `PRSupportedRoles` inside
  `EXAppExtensionAttributes`.)
- **Non-ambient providers**: `MonogramPosterExtension` (IncomingCall only), `AvatarPosterExtension` (IncomingCall),
  `NullPoster` (LockScreen only), `PhotosPosterProvider` (LockScreen / IncomingCall / Backdrop — **not Ambient**).

`System/Library/Posters/HostConfigurationProviders/AmbientHostConfigurationProvider.bundle`
(bundle id `com.apple.Rushmore.AmbientHostConfigurationProvider`, principal class
`AmbientHostConfigurationProvider.RushmoreAmbientHostConfigurationProvider`) is the **Rushmore/tvOS host face
configuration provider**. Its binary string pool contains exactly these extension IDs:
`com.apple.ClockFacePosters.ResponsiveArtPosterExtension`, `com.apple.CalendarPebble.CalendarPosterExtension`,
`com.apple.WidgetFace.WidgetFaceExtension`, `com.apple.ClockFacePosters.SimpleClockPosterExtension`,
`com.apple.ClockFacePosters.SimpleDigitalPosterExtension`, `com.apple.ClockFacePosters.DimensionalAnalogPosterExtension`,
`com.apple.WatchFacesWallpaperSupport.SnoopyPoster`, `com.apple.weather.face`, `com.apple.Home.HomeFace`,
`com.apple.PhotosUIPrivate.` (prefix; Photos provider), plus keys `FaceIdentifiers`, `OverrideEnclosureColor`,
`Platform = tvOS`, `default-installer-color-`. **CameraFace is not in this host-config list**, even though its
Info.plist declares Ambient support.

All static descriptors for the tvOS providers use **`PRStaticDescriptorGalleryDisplayBehavior = hidden`**
(except `WeatherFace` which omits the key and sets `PRHasDynamicDescriptors = 1`,
`PRDescriptorRefreshFrequency = DEFAULT`; `DimensionalAnalog` also has `PRHasDynamicDescriptors = 1`).

### 2.2 Provider summary table

| Provider / bundle id | Display name | Static descriptors (role, posterData defaults) | Key resources / notes |
|---|---|---|---|
| `Applications/Home.app/Extensions/HomeFace.appex` `com.apple.Home.HomeFace` | **Home Modular** | 5 × `default-installer-color-0..4`, role Ambient, hidden, key `Home Modular`. `style = threeColumnSixItems`; `colorLook = {glass:{}}`; `overrideColorScheme = automatic`; `version = 1.2`; 9 placeholder items each. Backgrounds by descriptor: 0→`material1`, 1→`material1`, 2→`material2`, 3→`material4`, 4→`material3`. | Assets.car: 20 wallpapers (light+dark 1088²), 20 thumbnails (120² extracted), reticles `home_reticle_4slot/6slot/9slot` (108×108), `face-grey`, `face-black-numerals`, `face-nonumerals-black`, `hour-ticks`, `glass-swatch-overlay`, `homeface_camera`, 9 Glass/Regular small button sounds + arrow press/release sounds. 94 English strings. |
| `Applications/Home.app/Extensions/CameraFace.appex` `com.apple.Home.CameraFace` | **Home Cameras** | **0 static descriptors** (dynamic). Info keys: `PRSupportedRoles=[Ambient]`, `BBUsePebbleUI=1`. | `Assets.car`: `backyard.png` 1088×1088 only. Strings: `Backyard`, `Home Camera`, `LIVE`, `Loading Cameras`, `No Cameras`, `Select Cameras`, `Style`, iCloud Required etc. Config keys from binary: `layoutStyle`, `cameraIDs`, `cameraRoomIDs`, `selectableCameraIDs`, `allCamerasInSameRoom`, `version`. |
| `Applications/CalendarPebble.app/Extensions/CalendarPosterExtension.appex` `com.apple.CalendarPebble.CalendarPosterExtension` | **Calendar** (`CALENDAR_TITLE`) | 4 × `default-color-1..4`, Ambient, hidden, key `CALENDAR_TITLE`. All: `background=dynamic`, `style=month`, header `dateFormat={"_0":{"format":"E h:mm","title":"Day and Time"}}`, `numerals=arabic`, `version=1`. Looks/typefaces: 1 `Red-Blue`+`newYork`; 2 `Neon-Blue`+`soft`; 3 `Blue-Orange`+`stencil`; 4 `Orange-Purple`+`newYork`. | `Assets.car` has 50 assets: `Looks/*` for **12 palettes** (`Red-Blue, Neon-Blue, Blue-Orange, Orange-Purple, Mauve, Mocha, Rose, Sage, Silver, Slate, SpaceGray, Starlight`, each accent/background/numerals/secondary) plus `Colors/yellow*`. Localizable: only `CALENDAR_TITLE=Calendar`; `CalendarPoster.framework` strings: Style/Font/Widget, New York/Soft/Stencil, Day/Day and Month/Date/Time etc. |
| `Applications/Weather.app/PlugIns/WeatherFace.appex` `com.apple.weather.face` | **Weather** (`WEATHER_FACE_DESCRIPTOR`) | 1 × `weather`, Ambient, key `WEATHER_FACE_DESCRIPTOR`, posterData JSON: `{"version":0.1,"style":"Complication","complication":"automatic"}`. Info: `PRHasDynamicDescriptors=1`, refresh DEFAULT. | 41 strings. Binary also embeds JSON examples `{"version":0.1,"style":"Complication","complication":"Daily Forecast"}`, `...Hourly Forecast`, `{"version":0.1,"style":"Simple","complication":"automatic"}`. UI strings include Daily Details, Daily Forecast, Hourly Forecast, Complication, Feels Like, Humidity, Air Quality/AQI, UV Index/UVI, Sunrise, Sunset, High/Low, Wind, precipitation. Classes: `FaceTwelveHourForecastViewModel`, `FaceDailyForecastViewModel`, `FaceAutomaticCycleViewModel`, `FaceNextHourPrecipitationViewModel`, `FaceConditionDetailsViewModel`, etc. `Assets.car`: 5 assets (`StandBy-Clear`, `StandBy-MostlyClear`, `cloud.sun.moon.fill` + packed). |
| `System/Library/ExtensionKit/Extensions/WidgetFaceExtension.appex` `com.apple.WidgetFace.WidgetFaceExtension` | **Modular** (`WIDGETFACE_TITLE`; InfoPlist `CFBundleDisplayName=Modular`) | 4 × `default-color-1..4`, Ambient, hidden, key `WIDGETFACE_TITLE`. `posterColorScheme={automatic:{}}`, `version=1`; tintColor: 1→`curated_4`, 2→`curated_2`, 3→`curated_3`, 4→`curated_1`. Each has 4 embedded CHSWidget archives (family `1`): **widgetA** kind `com.apple.CalendarWidget.CalendarDateWidget` (ext `CalendarPebble.nonPersonal.CalendarWidgetExtension`), **widgetB** `com.apple.mobiletimer.datetime` (ext `WorldClocks.WorldClockWidget`), **widgetC** `com.apple.CalendarWidget.CalendarMonthWidget`, **widgetD** `com.apple.weather` via WeatherIntent (container `com.apple.weather.nonPersonal`, ext `...WeatherWidget`, family 1). | Binary layout enums: `twoUp` / `Position2Up`, `threePlusOneUp` / `Position3Plus1Up`, `fourUp` / `Position4Up`; metric keys `coverSmall`, `innerSmall`, `extraLargePortrait`, `fullColor`. Strings include 4 color title/subtitle pairs, `WIDGETFACE_TITLE=Modular`, `ZERO_WIDGETS_MESSAGE=Customize this face by adding widgets.`, `EDITOR_WIDGETS_TITLE=Widgets`, `EDITOR_TINT_COLOR_TITLE=Color`, and 98 `TINT_COLOR_*` descriptions (Blue/Green/Orange/Pink/Purple/Yellow 1-3, curated 1-4, hardware 1-4, linen, mauve, mocha, sage, slate, fullcolor). Assets.car has theme folders `blue_1..3`, `curated_1..4`, `green_1..3`, `hardware_1..4`, `linen`, `mauve`, `mocha`, `orange_1..3`, `pink_1..3`, `purple_1..3`, `sage`, `slate`, `yellow_1..3`, `fullColor` each with background/primary/secondary/swatch. |
| `System/Library/ExtensionKit/Extensions/PhotosClockPoster.appex` `com.apple.PhotosUIPrivate.PhotosClockPoster` | **Photos** (`PHOTOSCLOCK_DESCRIPTOR_TITLE`), `CFBundleDisplayName=Photos` | 1 × `default-color-1`, Ambient, hidden, key `PHOTOSCLOCK_DESCRIPTOR_TITLE`. posterData JSON: `codableSelection` (empty asset lists, mode 0), `containsFallbackAssets=false`, `glassFrostLevel=0.3`, `internalSettings{ignoresSegmentationScore:false,maxDigitOverlap:"0.33",showsDebugInfo:false,shufflesAssets:false,simulatesBacklightState:false,useMaterialClock:false}`, `lastProcessedDate=-63114076800`, `lastShuffleSeed=0`, `needsDefaultSelection=true`, `numberSystem=arabicWestern`, `processingState=unknown`, `shuffleFrequency=1`, `timeAppearance=glass`, `timeLayout={horizontalDynamic:{}}`, `version=1`. Info: `PRPosterBundleIdentifierMigration` old `PhotosAmbientPosterProvider`, `PRPosterConfigurationMigration Version 1`, `UIApplicationSupportsBacklightEnvironment=1`. | 7 strings: previous/next photo & do-not-show-photo App Intents (`APPINTENTS_NEXT_PHOTO_TITLE`, etc.) and `PHOTOSCLOCK_DESCRIPTOR_TITLE=Photos`. Binary: `PreviousPhotoIntent`, `posterSelection`. |
| `System/Library/ExtensionKit/Extensions/PhotosMemoriesPoster.appex` `com.apple.PhotosUIPrivate.PhotosMemoriesPoster` | **Photos** (static descriptors absent; strings `Memories`, `Daily Memories`, `Favorite Memories`) | **0 static descriptors**, Ambient (`PRSupportedRoles`), refresh DEFAULT, BacklightEnvironment=1. | 17 strings: Previous/Next/Hide photo and memory intents; titles `MEMORIES_POSTER_DESCRIPTOR_TITLE=Memories`, `MEMORIES_POSTER_DAILY_DESCRIPTOR_TITLE=Daily Memories`, `MEMORIES_POSTER_FAVORITE_DESCRIPTOR_TITLE=Favorite Memories`. Binary: `PreviousMemoryIntent`, `PreviousPhotoIntent`, posterSelection. |
| `System/Library/PrivateFrameworks/WatchFacesWallpaperSupport.framework/PlugIns/SnoopyPoster.appex` `com.apple.WatchFacesWallpaperSupport.SnoopyPoster` | **Snoopy** | 4 × `default-color-1..4`, Ambient, hidden, key `SNOOPY_TITLE`. **All four posterData are identical**: `{"version":1,"look":"sundaySurprise","background":"dynamic","header":{"dateFormat":{"_0":{"format":"E h:mm","title":"Day/Time"}}}}`. Info: `PRDefaultRole=PRPosterRoleAmbient`, `PRWantsLocation=1`, `BBUsePebbleUI=1`, `UIApplicationSupportsBacklightEnvironment=1`, `UIApplicationShowsViewsWhileLocked=1`, location usage string "Snoopy uses your location to choose animations that suit your season and weather." | **191 non-plist resources** including **187 `suppertime_*.plist`**, `DefaultDynamicDates.plist`, `season_almanac.json`, Assets.car. Full details §2.3. |
| `System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/DimensionalAnalogPosterExtension.appex` `com.apple.ClockFacePosters.DimensionalAnalogPosterExtension` | **Fade** (`RESPONSIVE_ANALOG_CLOCK_TITLE=Fade`) | 4 × `default-color-1..4`, Ambient, hidden, key `RESPONSIVE_ANALOG_CLOCK_TITLE`. All: `background=dynamic`, `deboss={rawValue:2}`, `layout=0`, `version=1`. Looks: 1 `silver`, 2 `gray`, 3 `gold`, 4 `rosegold`. `PRHasDynamicDescriptors=1`. | Files: `HourHandNew.obj`, `MinuteHandNew.obj`, `SecondHandNew.obj`, `CenterPost.obj`, `default.metallib`, `Assets.car`. 69 English strings: `EDIT_MODE_COLOR=Color`, `EDIT_MODE_DIAL=Dial`, `EDIT_MODE_STYLE=Style`, `EDIT_OPTION_NUMERALS=Numerals`, `EDIT_OPTION_TICKS=Ticks`, 63 `EDIT_OPTION_LOOK_*` strings describing color-pair looks (light/dark/main). Binary keys: `dialGrainNormalMap`, `numeralsDialHeightMap`, `ticksDialHeightMap`, `ambientCube`, `ambientLightSensor`, `lightColor`, `lightDirection`, `lightEstimationDataModel`, `redMode`, `reduceFrameRateTask`. |
| `System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/SimpleClockPosterExtension.appex` `com.apple.ClockFacePosters.SimpleClockPosterExtension` | **Analog** (InfoPlist.strings; `ANALOG_CLOCK_TITLE=Analog`) | 4 × `default-color-1..4`, Ambient, hidden, key `ANALOG_CLOCK_TITLE`. All: `background=dynamic`, `dialStyle=square`, `layout=numeralsLarge`, `numerals=arabic`, `typeface=soft`, `primaryWidget.dateFormat={h:mm:ss, title:"Digital Time"}`, `version=1`. Looks: 1 purple, 2 green, 3 blue, 4 pink (each `look={colors:[{identifier}], customIdentifier, typeIdentifier:"color"}`). | 81 strings: `EDIT_MODE_STYLE`, `EDIT_MODE_NUMERALS=Font`, `EDIT_MODE_NUMERALS_UNAVAILABLE_MESSAGE=Customization is unavailable for this style.`, `EDIT_OPTION_LARGE_TICKS=Ticks`, `EDIT_OPTION_TICKS_MAJOR_NUMERALS=Ticks and Major Numerals`, `EDIT_OPTION_NUMERALS_DIAL=Numerals Dial`, `EDIT_OPTION_NUMERALS_LARGE=Numerals Large`, `EDIT_OPTION_NEW_YORK=Classic`, `EDIT_OPTION_SOFT_NUMERIC=Modern`, and 70 `EDIT_OPTION_LOOK_*` keys (color-0..7 Silver/Space Gray/Rose/Starlight/olive/lilac/cerulean/amber + black/colored pairs/neutral pairs). Binary values: `newYork`, `soft`, `numeralsDial`, `numeralsLarge`, `ticksAndMajorNumerals`, `square`. `SimpleClockFacePosters.framework` adds numeral scripts (Arabic Western/Eastern, Chinese, Devanagari, Roman, etc.). |
| `System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/SimpleDigitalPosterExtension.appex` `com.apple.ClockFacePosters.SimpleDigitalPosterExtension` | **Digital** (InfoPlist.strings; `DIGITAL_CLOCK_TITLE=Digital`) | 4 × `default-color-1..4`, Ambient, hidden, key `DIGITAL_CLOCK_TITLE`. All: `background=dynamic`, `layout=largeStacked`, `numerals=arabic`, `typeface=softNumeric`, `version=1`. Looks: 1 `yellow-1`, 2 `purple-1`, 3 `orange-1`, 4 `green-1`. Each descriptor embeds two CHSWidget archives of family `12`: **primaryWidget** kind `com.apple.weather.complication.conditions` (extension `com.apple.weather.nonPersonal.widget`), **secondaryWidget** kind `com.apple.weather.complication.sunEvents`. | 35 strings: layouts `EDIT_OPTION_LARGE_STACKED=Stacked`, `EDIT_OPTION_MEDIUM_TOP=Top`, `EDIT_OPTION_MEDIUM_MIDDLE=Middle`, `EDIT_OPTION_MEDIUM_BOTTOM=Bottom`; fonts Classic/Modern/Rounded (`NEW_YORK`, `SOFT_NUMERIC`, `TOKYO`); 24 `EDIT_OPTION_LOOK_COLOR_0..7` light/dark/main strings. Binary layout values `largeStacked`, `mediumTop`, `mediumMiddle`, `mediumBottom`. |
| `System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/ResponsiveArtPosterExtension.appex` `com.apple.ClockFacePosters.ResponsiveArtPosterExtension` | **Flow** (InfoPlist.strings `CFBundleDisplayName=Flow`; `RESPONSIVEART_CLOCK_TITLE=Flow`; raw Info.plist display name `ResponsiveArtPosterExtension`) | **0 static descriptors** (`PRSupportedRoles=[Ambient]`, BBUsePebbleUI=1). | `face.json` (33,002 bytes) has exactly two top-level objects: `colorDefinitions` (90 definitions; `faceHardwareSilver/SpaceGrey/Rose/Starlight` light/dark/swatch, `faceHardwareCycleSwatch`, `faceRainbowUnique*` PinkBlue/PurpleAqua/BlueGreen/SkyLime/GreenYellow/GreenOrange/OrangePink light/dark/swatch, `faceRainbowMono*` green/yellow/orange/pink/purple/blue light/dark/swatch, `faceRainbowMonoCycleSwatch`) and `colorDefinitionCycles` (keyframed `responsiveArt*` cycles, e.g. mono cycle has 6 keyframes at relativeTime 20; editor cycles relativeTime 5). Each colorDefinition uses `interpolationMode:"hermite"` ramps (4 stops, some `grayscalePostProcess:1`). 56 strings: 51 `EDIT_OPTION_LOOK_*` (Hardware/rainbow-mono/rainbow-unique light/dark/main) + `EDIT_OPTION_MURANO_SOLID=Murano Solid`, `EDIT_OPTION_MURANO_STENCIL=Murano Stencil`, `EDIT_MODE_TYPEFACE`, `RESPONSIVEART_EDIT_MODE_COLOR=Color`. Files: `PatchworkScenes_PatchworkScenes.bundle` + `Patchwork_Patchwork.bundle` (metallibs), `ResponsiveArt.binary.metallib`, `gallery_placeholder.heic`, `Assets.car` (4 swatches). Kernels in binary: fluidSim*/Advect/Divergence/Vorticity/Jacobi/Pressure etc. Look IDs in binary: `hardwareCycle/Rose/Silver/SpaceGrey/Starlight`, `rainbowMono*`, `rainbowUnique*`, `muranoSolid`, `muranoStencil`, `softNumeric`. |
| `System/Library/Frameworks/ContactsUI.framework/PlugIns/MonogramPosterExtension.appex` `com.apple.ContactsUI.MonogramPosterExtension` | Monogram | **0 static descriptors; IncomingCall role only** (not Ambient). | Strings: Background Color, Initials, Initials, %@, Natural; default.metallib. |
| `System/Library/ExtensionKit/Extensions/AvatarPosterExtension.appex` `com.apple.AvatarUI.AvatarPosterExtension` | Avatar (Memoji) | IncomingCall only; BacklightEnvironment=1, ShowsViewsWhileLocked=1. | Strings: `AVATAR_PICKER_TITLE=Memoji`, Natural, Background Color, Text Color. |
| `System/Library/ExtensionKit/Extensions/NullPoster.appex` `com.apple.Posters.NullPoster` | NullPoster | LockScreen only, `PRSupportsGallery=false`, `PRHasDynamicDescriptors=false`, `PRDefaultRole=PRPosterRoleLockScreen`. | – |
| `System/Library/ExtensionKit/Extensions/PhotosPosterProvider.appex` `com.apple.PhotosUIPrivate.PhotosPosterProvider` | Photos | Roles LockScreen/IncomingCall/Backdrop (**not Ambient**). 2 static descriptors `CreateAFacePhotos` (key `PHOTOS_WALLPAPER_SWITCHER_TITLE_PHOTOS`) and `CreateAFaceShuffle` (key `PHOTOS_WALLPAPER_SWITCHER_TITLE_SHUFFLE`), role LockScreen. | `CreateAFacePhotos.ca`, `CreateAFaceShuffle.ca` (CAML), `CPAnalyticsConfig-PhotosPosterProvider.json`, Assets.car; 16 strings Photo/Photo Shuffle/People/Live Photo/Featured/1 Person/Pets etc. |

### 2.3 SnoopyPoster detailed resources

- **14 looks** (exact `Localizable.strings` keys, corresponding to binary look values):
  `LOOK_NEWSPAPER=Newspaper`, `LOOK_BLANKETBLUE=Blanket Blue`, `LOOK_DOGHOUSERED=Doghouse Red`,
  `LOOK_WOODSTOCKYELLOW=Woodstock Yellow`, `LOOK_BEACHTEAL=Beach Teal`, `LOOK_CAMPFIREORANGE=Campfire Orange`,
  `LOOK_GREATPUMPKIN=Great Pumpkin`, `LOOK_LUCYBLUE=Lucy Blue`, `LOOK_LUNARLAVENDER=Lunar Lavender`,
  `LOOK_PEPPERMINTPATTY=Peppermint Patty`, `LOOK_SCOUTGREEN=Scout Green`, `LOOK_SUNDAYSURPRISE=Sunday Surprise`,
  `LOOK_SUNSETPINK=Sunset Pink`, `LOOK_VIOLETGRAY=Violet Gray`.
  **There is no "MIDNIGHT INK" look in this build** (prior dossier claim is wrong).
- **187 `suppertime_*.plist` files** (not "100+"), categories:
  - `generic_01..15` (15), `date_*` (**34**: date_00 has 3, date_01/02 have 5 each, date_03..09 have 3 each), `nightmode_01..20` (20),
    `calendar_*` (**25**: christmas 3, halloween 3, thanksgiving 3, valentines 3, holiday_season 3, sports 1 each
    americanfootball/baseball/basketball/college_basketball/football/golf/tennis, aprilfools, newyear, redcarpet),
    `weather_{sunny,rainy,snowy,stormy,windy,icy}_01..05` (30), `season_{spring,summer,autumn,winter}_01..03` (12),
    `morning_01..05`, `evening_01..05`, `wakeup_01..05`, `bedtime_01..05`, `home_01..03`, `music_01..03`,
    `noisy_01..03`, `telephony_01..03`, `timer_01..03`, `school_work_01..05`, `inactive_01..02`,
    `monday_01`, `wednesday_01`, `friday_01`, `weekend_01..02`, `birthday_01..03`, `idealized_01`, `generic`...
- **Suppertime plist schema** (binary plists): top-level keys `description`, `name`, `id` (UUID), `info` (array of
  condition dicts), `dayRule` (`{day:{any:{}} | {day:{digit:{unit:N}}}, id:UUID}`), `timeRules`
  (`[{hour:{any|...}, minute:{any|...}, id:UUID}]`), `timeline` (`{frames:int}` 1..324),
  `sprites` (array; each: `id`, `atlas:{assetBaseName, assetSize:[544,544] or [805.5,544]}`,
  `placement:{anchored:{alignment:{center:{}}, to:{viewport:{}}}}`, `plane:{forefront|foreground|background}`,
  `timing:{start:int, end:int, endBehavior:{remove|loopIntro|loopOutro|freeze}}`).
  Observed `info` condition types/counts across 187 files:
  calendar 46, weather 30, generic 30, routine 25, nightMode 20, music 3, noise 3, telephony 3, timer 3, idealized 1.
  Example weather: `info=[{weather:{conditions:[rainy]}}]`; calendar: `info=[{calendar:{event:christmas}}]`;
  nightmode: `info=[{nightMode:{}}]`, dayRule digit unit; date: `info=[]`, dayRule digit unit.
- **Localized VO descriptions**: 186 of 187 plists have `VO_DESCRIPTION_<name>` strings (all except
  `suppertime_idealized_01`). Full table in `RE/analysis/strings/...SnoopyPoster.appex.txt`.
- **`DefaultDynamicDates.plist`**: 46 dynamic calendar events for 2026–2027 (sports championships, awards shows,
  etc.), each `{identifier, startDate, endDate?, calendarEvents:[tag]}` (tags: e.g. golf, tennis,
  americanfootball, collegebasketball, basketball, baseball, redcarpet). Used to boost matching calendar scenes.
- **`season_almanac.json`**: JSON list of 77 annual entries (`apiversion "4.0.1"`, `year` **2024–2100**, `dst:false`,
  `tz:0`), each `data` array of `{month, day, phenom, time, year}` for `Perihelion`, `Equinox`, `Solstice`,
  `Aphelion` (astronomical events used to compute season & hemisphere).
- Other Snoopy binary facts: `NightModeSource` (`colors/nightMode/background`, `colors/nightMode/foreground`),
  `WeatherSource` (WeatherKit condition → Esterbrook condition), `RoutineSource` (morning/evening/wakeUp/bedtime/
  school/work), `TimerSource` (MTTimerManager), `CalendarSource` (DynamicDates), `MultiUserBirthdayManager`
  (birthdays tied to profile store), `LunarNewYear` locale/region gating, `NightModeSource` red/night variants,
  scene scorer with frecency/weather/routine/calendar boosts and fallback to random generic scene after ~ms,
  `PresenceState` near/far (ambient presence sensing).
- Snoopy strings for widgets: `WIDGETS=Widgets`, `WIDGET_DAY=Day`, `WIDGET_MONTH=Month`, `WIDGET_DAY_MONTH=Day/Month`,
  `WIDGET_DAY_TIME=Day/Time`, `COLOR=Color` (Snoopy face supports widgets? these are face picker/widget option labels).

### 2.4 Face switcher / gallery / editing

- `Applications/Rushmore.app` is the face switcher/editor app (`com.apple.Rushmore`, URL scheme `rushmore`,
  hidden, AOD + shows views while locked). Its own binary is thin; UI lives in `RushmoreFramework.framework`
  (`RushmoreFramework.strings`, 33 keys): `Add New`, `Add face`, `Customize`, `Edit face`, `Delete face`,
  `Delete this Face?`, `Face %1$lld of %2$lld`, `Scroll to switch between faces.`, `Allow in StandBy`,
  `Unlock %@ in StandBy`, `StandBy will show %@ alongside other widgets.`, `Unlock to view %@`,
  `iOS StandBy Editing Not Enabled`, `Gallery is not yet enabled on iOS...` (reused iOS StandBy strings).
- Charcuterie binary (source file name strings) confirms **PosterBoard.FaceGalleryModel/FaceGalleryViewController/
  FaceEditorLoader/FaceEditorView/FaceEditorViewModel**, `PebbleFaceGalleryViewSpec`, `SNAPSHOT_FACE_GALLERY`,
  `FaceDeadSpaceTapAction`, `PRRenderingEventTypeSwipeLeft`/`SwipeRight`, and log lines:
  `Failed to create new configuration from face gallery`, `Failed to update selected poster after face gallery creation`.
- PosterBoard binary strings: `PBFInitialPosterHelper` with hardwired ambient fallback; adjacent literal pool lists
  `com.apple.WidgetFace.WidgetFaceExtension`, `com.apple.ClockFacePosters.SimpleClockPosterExtension`,
  `com.apple.ClockFacePosters.SimpleDigitalPosterExtension`, `com.apple.mobilecal.CalendarPosterExtension`,
  `com.apple.CalendarPebble.CalendarPosterExtension` (the hardwired/fallback default extension set).
  Logs include `No host-provided default posters for ambient role. Using hardwired defaults.` and
  `Hero Poster default wallpaper was setup`.
- `Charcuterie` binary string: `This face is inspired by the colors of the Pan-African Flag. The shapes change as
  you move, creating a face that's unique to you.` (gallery description string present in PosterBoard; no matching
  extension on disk — likely demo/removed face).
- Setup tutorial copy confirms face switching gesture: `Swipe left and right to switch to a different face.`,
  `Switch between ambient faces`.

---

## 3. Widgets

### 3.1 Exact WidgetKit extensions (10 verified)

Every appex with `NSExtensionPointIdentifier == com.apple.widgetkit-extension`:

| Extension path | Bundle ID | Display name | UIDeviceFamily | Recovered kinds / classes / config |
|---|---|---|---|---|
| `Applications/Alarms.app/PlugIns/AlarmWidget.appex` | `com.apple.mobiletimer.Alarms.AlarmWidget` | Alarm Widget | [3,8] | Kind **`com.apple.mobiletimer.alarm`**; `AlarmWidgetBundle`, `AlarmsWidget`, `AlarmProvider/AlarmDataProvider`, `AlarmEntry`, `AlarmSmallWidgetView`, `AlarmComplicationCircular/Rectangular/InlineView`. Localized (shared mobiletimer table): Alarm, Next Alarm, No Alarms, Alarms Off, Snoozed Alarm, Snoozed Sleep Alarm, Upcoming Alarm, Wake Up, Dog Walk, Today/Tomorrow/Yesterday. Widget description strings in binary: "The name/description of the clock Widget showing next alarm"; strings file: `Display upcoming alarm.`, `Next Alarm`. |
| `Applications/Timers.app/PlugIns/TimersWidgetExtension.appex` | `com.apple.mobiletimer.TimersWidget` | TimersWidget | [3,8] | Kind **`com.apple.mobiletimer.timers`**; `TimersWidgetBundle`, `TimersWidget`, `TimersEntry`, `WidgetTimerManager`, `StylingModel`, `Formatter`. Strings from Timers.app apply: styles `ROUND`, `PLATTER`, `CAPSULE`, `FULLSCREEN`; `The name of the clock Widget showing timers`; Pause/Resume/Start, All Timers, auto-pause media description; app intents `OpenTimersIntent`, `PauseTimerIntent`/`ResumeTimerIntent` etc. |
| `Applications/ClimateProxy.app/PlugIns/WeatherWidget.appex` | `com.apple.weather.nonPersonal.widget` | WeatherWidget | [3,5,8] | `WeatherWidgetBundle`; classes: `ForecastWidget`, `DailyForecastWidget`, `DataDenseWidget`, `SunriseSunsetWidget`, `MoonWidget`, `MoonComplicationWidget`, `AdaptiveConditionsComplicationWidget`, `AQIComplicationWidget`, `LocationComplicationWidget`, `RainComplicationWidget`, `SunComplicationWidget`, `TemperatureComplicationWidget`, `UVIndexComplicationWidget`, `WindComplicationWidget`. Verified kind strings: `com.apple.weather.complication.aqi`, `.moonEvents`, `.sunEvents`, `.uvIndex`, `.wind`, `com.apple.weather.widget.location`; plus `com.apple.weather.complication.conditions` verified from SimpleDigital default descriptor. Config intent `WeatherIntent`/`WeatherLocation` ("Show Weather", "What location?", table `WeatherIntents`, bundle `com.apple.weather.nonPersonal.widget`). Display strings in Localizable (141): Daily Forecast, Next Hour Precipitation, Air Quality, UV Index, Moon, Sunrise and Sunset, Temperature, Wind, Severe Weather Alert, and "See ..." gallery descriptions for each family; settings intents for Temperature Unit, Home/Work labels, Reset Privacy Identifier. |
| `Applications/CalendarPebbleNonPersonal.app/PlugIns/CalendarWidgetExtension.appex` | `com.apple.CalendarPebble.nonPersonal.CalendarWidgetExtension` | CalendarWidgetExtension | [3,8] | Thin binary + `CalendarWidget.framework`. Verified kinds from WidgetFace defaults: **`com.apple.CalendarWidget.CalendarDateWidget`**, **`com.apple.CalendarWidget.CalendarMonthWidget`**. Localizable (4 keys): `Date`, `Month`, "Track the current date.", "Track the day of the month." `CalendarWidget.framework` strings (74): Calendar Next Event, Next Event, Up Next, Your Schedule, List, Timeline, Calendar, No Events, No Events Today, Multiple events, track upcoming events / next upcoming event, etc. |
| `Applications/Home.app/PlugIns/HomeWidgetTV.appex` | `com.apple.Home.HomeWidgetTV` | HomeWidgetTV | [8] | `HomeAdaptiveTilesWidget`, `HomeAdaptiveTilesTimelineProvider`, `HomeWidgetTimelineEntry`, `WidgetGridView`, `WidgetTileGridView`. `HomeWidgetTV.strings`: `HomeAdaptiveTileWidget.DisplayName = Accessories`, `HomeAdaptiveTileWidget.Description = Quickly control your favorite home accessories or scenes.`, `ChooseSceneOrAccessory = Choose Scene or Accessory`, `Recommended`, `WidgetHomePicker = Home`, `RecommendedItemIntent` (params `useHomeKitRecommendations`, `home`, `accessoriesAndScenes`), `ToggleIntentTitle/Description` ("Forwards and opens URLs in the Home app when an in-widget toggle cannot be performed"), `WidgetTileGridView.Hint`, `WidgetTileURL.Hint`. Binary has `_widgetKind`, `serviceKind`, `com.apple.Home-private://`, `HomeAdaptiveTileWidget`. |
| `Applications/MusicNonPersonal.app/PlugIns/MusicWidgets.appex` | `com.apple.Music.nonPersonal.MusicWidgets` | MusicWidgets | [3] | `MusicWidgetBundle`, `RecentlyPlayedWidget`, `TopChartsWidget`, timeline providers, `NowPlayingDataProvider`, `TopChartsWidgetDataProvider`, playback widget intents `PausePlaybackWidgetIntent`, `ResumePlaybackWidgetIntent`, `StartPlaybackWidgetIntent`; config `ConfigurationIntent` param `selectedChart` (Chart), entities `ChartDescriptor` (`Global Charts`, `City Charts`, `Country and Region Charts`). Strings (21): `Recently Played` ("Find all your recently played music, and see what’s currently playing."), `Top Charts` ("Play Top Charts based on a location or city of your choice."), Chart/City Charts/Country and Region Charts/Global Charts, Play/Pause, "No Recently Played Music", "Open Music App to Enable Widget", "Widget Not Enabled". |
| `Applications/PodcastsPebbleNonPersonal.app/PlugIns/PebblePodcastsWidgetExtension.appex` | `com.apple.podcasts.nonPersonal.widget` | PebblePodcastsWidgetExtension | [8] | Thin bundle linking `PodcastsWidgetKit.framework`; widget classes `ThinUpNextWidget`, `EpisodeListWidgetMain`, `EpisodeListWidgetSingle`, intents `SelectWidgetShowAppIntent`, query `SingleShowWidgetShowQuery`; strings in `PodcastsWidgetKit.framework` / widget Localizable (2079 keys): Up Next/Now Playing/library widgets, episode lists, `WIDGET_EMPTY_MESSAGE`, `WIDGET_NO_EPISODES_MESSAGE`, "Selects the list to show in the library widget", "Selects the podcast show to display in the library widget". Kind literals not statically in cstring; likely `com.apple.podcasts.widget.*` but **UNVERIFIED exact kind strings**. |
| `Applications/SoundScapesApp.app/PlugIns/SoundScapesWidget.appex` | `com.apple.SoundScapesApp.SoundScapesWidget` | SoundScapesWidget | [8] | `SoundScapesWidgetBundle`, `FavoriteSoundScapeWidget`, `RecentlyPlayedWidget`, `WidgetPlaySoundScapeIntent`, `FavoriteSoundScapeConfigurationIntent` (param `selectedSoundScape`, title "Favorite Soundscape"), `FavoriteSoundScapeEntityQuery`. Kind literal **`soundscapes-widget`** (also bundle id string). Strings (19): `FAVORITE_WIDGET_TITLE=Favorite Soundscape`, `FAVORITE_WIDGET_DESCRIPTION=Create ambiance by playing your favorite soundscape.`, `RECENT_WIDGET_TITLE=Recently Played`, `RECENT_WIDGET_DESCRIPTION=See your recently played soundscapes or what’s currently playing.`, WIDGET_TITLE=Soundscapes, Play/Pause, and play/pause/resume soundscape intent titles/descriptions. |
| `Applications/SymbolProxy.app/PlugIns/StocksWidget.appex` | `com.apple.stocks.widget` | StocksWidget | [3,5,8] | Kind **`com.apple.stocks.widget`** (+ `com.apple.stocks.widget.demo` demo kind). `StocksWidgetBundle`, `OverviewWidget` (watchlist), `DetailWidget` (symbol), `DetailChartWidget` (symbol chart), providers `OverviewTimelineProvider`, `DetailTimelineProvider`, services `LocalWatchlistViewModelService` etc. Strings (348) include display/description strings: watchlist overview / symbol / symbol chart, "View stock quotes, interactive charts, and other financial metrics.", "Watchlist", "Symbol", "Symbol with Chart", "No Symbols", "Chart Unavailable", "Double tap to cycle price change display format." |
| `Applications/World Clock.app/PlugIns/WorldClockWidget.appex` | `com.apple.mobiletimer.WorldClocks.WorldClockWidget` | World Clock | [3] | Bundles `AnalogCityWidgetBundle`, `AnalogClockWidgetBundle`, `DigitalClockWidgetBundle`; classes `DateTimeWidget`, `DigitalClockWidget`, `AlarmsWidget`, `WorldClockWidget`, `NonNumericWidget`, `SquareWidget`, multi/single providers. Kind literals found: **`com.apple.mobiletimer.datetime`**, `com.apple.mobiletimer.city.analogue`, `com.apple.mobiletimer.city.digital`, `com.apple.mobiletimer.clock.digital`, `com.apple.mobiletimer.digital.city`, `com.apple.mobiletimer.square`, `com.apple.mobiletimer.nonumeral`, `com.apple.mobiletimer.alarm` (plus `com.apple.mobiletimer.City/NonNumeralCity/SquareCity/WorldClock`). Shared Localizable (36): Clock, City, City Analog, City Digital, Clock I/II/III, City I/II/III, Digital Clock, World Clock, Simple, Next Alarm, No Alarms, Alarms Off, Snoozed Alarm, Snoozed Sleep Alarm, Upcoming Alarm, Alarm, Dog Walk, Wake Up, HRS, MINS, Now, Today/Tomorrow/Yesterday, descriptions "Display the current time.", "Add a clock for a city...", "Display upcoming alarm.", "View the system time", "View the time in multiple cities around the world." |

Additional system widget infrastructure:

- `Applications/WidgetRenderer_Default.app`, `WidgetRenderer_StandBy.app`, `WidgetRenderer_Snapshots.app`
  (bundle IDs `com.apple.chrono.WidgetRenderer-Default`, `-StandBy`, `-Snapshots`) render widget extensions
  out-of-process; all hidden (`SBAppTags=hidden`), StandBy has `UIApplicationShowsViewsWhileLocked=1`.
- `System/Library/ExtensionKit/Extensions/WidgetKitAppReplacementExtension.appex`
  (`com.apple.chrono.WidgetKitAppReplacementExtension`, extension point `com.apple.private.superseded-app-replacement`).
- 4 Now Playing content extensions (`com.apple.nowplaying.nowplayingcontentkit.extension`):
  `Applications/PodcastsPebbleNonPersonal.app/Extensions/NowPlayingContentExtension.appex`
  (`com.apple.podcasts.nonPersonal.nowPlayingContentExtension`),
  `System/Library/ExtensionKit/Extensions/MusicNowPlayingContentExtension.appex`
  (`com.apple.Music.nowPlayingContentExtension`),
  `SafariNowPlayingContentExtension.appex` (`com.apple.mobilesafari.nowPlayingContentExtension`),
  `SoundScapesNowPlayingExtension.appex` (`com.apple.SoundScapesApp.nowPlayingContentExtension`).
- `WidgetPreviewsShellPlugin.bundle` exists under `System/Library/Previews/ShellPlugins`.
- `chronod` (`System/Library/PrivateFrameworks/ChronoCore.framework/Support/chronod`) is the timeline/relevance
  daemon; LaunchDaemon plist has RunAtLoad not set, KeepAlive Crashed=1, EnablePressuredExit=1, LaunchEvents on
  installs/notifications/time/keybag/accessibility/environment changes (not always running). `ChronoCore` binary
  strings cover refresh throttling/DAS budget/relevance refresh.
- **Default Modular face widgets** (from WidgetFaceExtension default descriptor): 4 widgets all family=1:
  Calendar Date, World Clock datetime (clock), Calendar Month, Weather (kind `com.apple.weather`, location intent).
  **Default Digital face widgets** (SimpleDigital): weather conditions complication + weather sunEvents complication
  (family=12).
- Prior dossier's "21 live widget kinds / 4 Smart Stacks / 2 Smart Stacks + 25 app icons" is a **replica design**,
  not a firmware enumeration; firmware only gives the 10 extensions and kinds above.

---

## 4. Strings & localization

### 4.1 Extraction done in this pass

- Every `.app`/`.appex`/framework/preference/accessibility bundle with `en.lproj` strings found: **948 bundles**
  (`data/string_bundles.json`).
- **111 HomeView-relevant bundles** dumped to `RE/analysis/strings/<bundle-path with __>.txt`
  (**35,089 keys total**, `data/strings_summary.json`). Files include InfoPlist.strings prefixed when a bundle has
  multiple tables. Biggest: Home.app 5793, Home.framework 4653, PhotosUICore 4352, HomeDataModel 3683,
  PodcastsPebble 2079, PebbleSettingsAccessibility 1724, ContactsUI 868, WeatherAppSupport 701, MobileTimer 663,
  Weather.framework 567, HomeKitDaemon 492, PebbleSettingsApp 451 (403 Localizable + 53 HomekitFeatures merged),
  Setup 327, Weather.app 229, Snoopy 209, SpringBoardHome 188, CalendarPebble 146, WeatherWidget 141,
  Intercom 116, WidgetFaceExtension 106, HomeFace 94, PosterKit 90, Siri 87, SpeakerGroupSetup 85,
  SimpleClock 81, CalendarWidget 74, FindMy 71, PebbleNowPlaying 67, ProximityControl 38, etc.
- Existing `RE/data/localization.json` has only **22 bundles / 1,807 keys** (not 24 bundles as the dossier claims),
  missing BreadBoard/Charcuterie, PebbleUI/Settings/Kit, PosterKit/Board, WidgetFaceExtension, Setup, WeatherWidget,
  Snoopy old count 207 vs 209, Home app tables, HomeFace asset tables, etc. Use the new `strings/` dumps instead.

### 4.2 Key HomeView UI flow strings (verbatim)

- **Greeting / home screen (BreadBoard.app + Charcuterie.framework share exact table, 43 keys)**:
  - `MORNING1_GREETING_%@` / `MORNING2_GREETING_%@` → `Good Morning,\n%@`
  - `NOON_GREETING_%@` → `Good Afternoon,\n%@`; `AFTERNOON1/2_GREETING_%@` → `Good Afternoon,\n%@`
  - `EVENING1/2_GREETING_%@` → `Good Evening,\n%@`; `NIGHT1/2_GREETING_%@` → `Good Evening,\n%@`;
    `MIDNIGHT_GREETING_%@` → `Good Evening,\n%@`; `UNKNOWN_GREETING_%@` → `Hello,\n%@`
  - `Swipe up to begin`, `USER_PROFILE`, `USER_PROFILE` = "User Profile"
  - Drawer editing: `DRAWER_VIEW_EDIT=Edit`, `Done`, `Customize`, `Add Widget`; style tabs `Default`, `Dark`, `Clear`,
    `Tinted`; color scheme `Auto`, `Light`, `Dark`, `Always`
  - Widget stack editing: `Touch and Hold to Add Widgets`, `WIDGET_STACK_SMART_ROTATE=Smart Rotate`,
    `Remove Stack?`, `Remove “%@” Widget?`, `Remove “%@”?`, explanatory messages for removing app/widget.
  - Identity gate: `Confirm Your Identity to Edit Home Screen`, `Recognition Required to Edit Home Screen`,
    `App Unavailable`, `This app uses features that are not available on %1$@.`
- **Charcuterie binary source-file names** give the actual slice/surface inventory (stronger than prior dossier):
  `SandwichWindowScene`, `SandwichWindowSceneDelegate`, `SandwichViewModel`, `SandwichSliceView`,
  `AmbientContentView`, `AppDrawerContentView` (+ `AppDrawerGrid`, `AppDrawerGreetingViewModel`,
  `AppDrawerStyleEditorView`, `AppDrawerWidgetGallerySheet`, `AppDrawerWidgetConfigurationSheet`,
  `WidgetStackView/EditingView`), `AppPresentationView`, `AppSwitcherSandwichSliceView`,
  `ControlCenterSandwichSliceView`, `CupBoardSceneModifier`, `LiveActivitySandwichSliceView`,
  `LiveActivityStack`, `LiveActivityContentView`, `LiveActivityDisplayList`, `HandoffSandwichSliceView`,
  `BulletinBoardSandwichSliceView`, `CFUserNotificationSandwichSliceView`, `ModalAlertSandwichSliceView`,
  `CampoSandwichSliceView`, `SiriGlassHost`, `HomeAffordance*`, `ShroudView`, `VolumeHUDEnablementModifier`,
  `SystemGestureCoordinator`, `SystemGestureDefermentSceneExtension`, `DismissAppDrawer`,
  `DismissControlCenter`, `ShowAppDrawer`, `ShowControlCenter`, `BuddyOverrideTopEdgePan/BottomEdgePan`,
  `Bottom edge countdown`, `ControlCenterPresentationGestureThreshold`,
  `Long Press To Edit Duration`, `Minimum Translation Fraction for Swipe To Dismiss`, `Short Swipe Max Expected Velocity`.
- **CupBoard (Control Center, 32 keys)**: Silent Mode, Wi-Fi, WLAN, Intercom, Center Stage, Mic Mode
  (`Automatic`, `Voice Isolation`, `Wide Spectrum`), Video Effects (`Portrait`, `Studio Lighting`, `Reactions`,
  `None`), `Lock Sensitive UI`, `Ping companion`/`Pinging companion`, `Open Settings`, `Mirror`, `Home`,
  Accessibility, Background, Standard, `Allow User Switch Notices`, `Prevent User Switch Notices`,
  `AX_BRIGHTNESS_DESCRIPTION=Brightness`, `AX_VOLUME_DESCRIPTION=Volume`. Classes add
  `ControlCenterModel`, `BrightnessModel/Controller`, `VolumeModel/Controller`, `SilentModeModel/Controller`,
  `WiFiStateModel/Monitor/Controller`, `MicMode*`, `VideoEffect*`, `AccessibilityShortcut(s)*`,
  `PrivacyIndicatorViewModel`, `SwitchingNoticesViewModel`, `HomeRecommendationsView`, `HomeButton`,
  `BackgroundTapGesture`, `PressObservingGesture`, `CCPresentationState`, `NoticeModel`.
- **PebbleSettingsApp (Settings, 451 merged keys = 403 Localizable + 53 HomekitFeatures minus 5 duplicates)**: see §1.4 plus:
  - `PSAdaptiveUITitle=Adaptive Display`; `PSAmbientSensingTitle=Recognition & Sensing`,
    `PSAmbientSensingHeaderMessage=%1$@ uses the camera to securely recognize home members and respond to its surroundings.`,
    `PSAutomaticRecognitionTitle=Automatic Face Recognition`, footer "Switch profiles automatically when people are
    recognized by their face. If someone is already using %@, it won’t attempt to recognize anyone else."
  - `PSAddUserTitle=Add User`, `PSAddUserErrorTitle=%@ Limit Reached`,
    `PSAddUserErrorMessage=Only six people can be set up on %1$@ at a time. Before %2$@ can get set up, someone else will need to turn off recognition.`
  - `PSPeopleTitle=People`, `PSPrimaryUserTitle=Primary Account` ("The person selected manages the default Region settings for this %@. Their Apple Account is also used for Music and Podcasts requests from people who aren't recognized or set up."),
    `PSPersonalTitle=Personal`, `PSPersonalContent=Personal Content` (access messages/reminders/calendar from iPhone when recognized;
    media apps do not require personal content), `PSPersonalIncomingCalls=Incoming Calls`,
    `PSUnrecognizedUserName=Guest`, `PSUnrecognizedUserAccessToApps=Access to Apps`, `PSSystemApps=System Apps`,
    `PSRemovedAppsTitle=Removed Apps`, `PSPersonalAllowedAppBody` (removed apps disappear from Home Screen, widgets, Siri),
    `PSRemoteAllowedAppBody` (apps from iPhone only when recognized + primary device on same network),
    `PSPersonalMeDeviceName=Primary Device`, status Connected/Not Connected.
  - `PSHandoffTitle=Handoff from iPhone`, `PSHandoffFooter=Hold your iPhone close to the screen to hand off media, FaceTime calls, and Safari tabs to %@.`
  - `PSAirPlayTitle=AirPlay & Continuity`, `PSAirPlayReceiver=AirPlay Receiver`, `PSAirPlayTitle` headers/options:
    Everyone / Only Home Members / Anyone on the Same Network; Ask to AirPlay Never / Always; Require Password.
  - `PSSilentModeTitle=Silent Mode` footers (alarms/timers/system sounds behavior).
  - Siri: `PSSiriTitle=Siri`, `PSSiriTriggerAnyTitle=“Siri” or “Hey Siri”`, `PSSiriTriggerHeader=Listen For`,
    `PSSiriTriggerFooter=Your Siri-enabled Apple Home devices will listen for “Hey Siri” or “Siri” at the beginning of requests.`,
    voice download/delete history, `PSSoundTitle=Sounds`, `PSAlarmTimerVolumeHeader=Alarms and Timers Volume`,
    `PSReduceBassTitle=Reduce Bass`, `PSTextSize*` (80%–280%), language/region, time zone, location services,
    Bluetooth, Network, About, Restart, Reset/Remove from Home (`PSResetAlertDescription` mentions hold iPhone nearby),
    `PSResetFaceRecognition=Update Face Recognition`, `PSResetVoiceRecognition=Update Voice Recognition`.
  - Classes: `NightShiftSettings`, `BrightnessSettings`, `BrightnessControlViewModel`, `HomeSettingsController`,
    `HomeLocationManager/Setting`, `PersonalSettingsProvider`, `PersonalContentTracker`, `AirPlayManager`,
    `SiriVoiceManager/Downloader/Previewer`, `BluetoothManager`, `DeviceHomeAccessoryController`,
    `ExistingUsersDefinition`, `CandidateUsersDefinition`, `AlwaysActiveDisplaySettingFooterModel`,
    `GlassDiffusionLivePreview`.
- **HomeFace (94 keys)** exact layout help:
  - `4-tile layout. Four tiles are equally arranged in a 2x2 grid.`
  - `6-tile layout. One large tile is in the top-left corner, and five smaller tiles are arranged along the bottom and right side of the display.`
  - `9-tile layout. Nine tiles are equally arranged in a 3x3 grid.`
  - Tile labels `Widget 1..9` (positions), colors Blue, Celadon, Green, Linen, Orange, Pink, Purple, Quartz, Rose,
    Sandstone, Silver, Space Gray, Starlight, Yellow; scenes/accessories: `Good Morning`, `Good Night`,
    `Movie Time`, `Scenes`, `Cameras`, `Intercom`, `Light`, `Fan`, `Thermostat` (Heating/Cooling/Off),
    `Lock` (Locked/Unlocked/Open/Closed), `Garage Door`, `Sconces`, `Entryway`, `Living Room`, `Front Door`,
    `Everywhere`, `Now %@`, `No Accessories`, `No Home Set Up`, `Loading Homes and Accessories`, `iCloud Required`,
    `iCloud Keychain Required`, `Backgrounds are not available when modules are in color.`
  - Localizable-Argentium.strings: `Finish Setting Up %@` (one key, onboarding prompt on face).
- **CameraFace (14 keys)**: `Backyard`, `Home Camera`, `LIVE`, `Loading Cameras`, `Loading Homes and Accessories`,
  `No Cameras`, `No Home Set Up`, `Select Cameras`, `Style`, `iCloud Required`, `iCloud Keychain Required`.
- **WeatherFace (41 keys)**: `Daily Details`, `Daily Forecast`, `Hourly Forecast`, `Complication`,
  `Conditions for the next 12 hours`, `Conditions for the next four days`, `Daily Details` etc,
  `Suggested Details`, `Relevant details update throughout the day`, `Info customization not available for this style.`,
  `Feels Like`, `Humidity`, `Air Quality`, `UVI`, `Sunrise`, `Sunset`, `Wind`, `H%1$@ L:%2$@`, `↑%@ ↓%@`,
  `Weather Unavailable`, `No Internet Connection`, `Location Access Needed`, `Hail`, `Sleet`, `Snow`, `Rain`, `Mix`.
- **WidgetFaceExtension (106 keys)**: `WIDGETFACE_TITLE=Modular`, `ZERO_WIDGETS_MESSAGE=Customize this face by adding widgets.`,
  `EDITOR_WIDGETS_TITLE=Widgets`, `EDITOR_TINT_COLOR_TITLE=Color`, `EDITOR_WELL_AX_EMPTY=Add Widget`,
  `EDITOR_WELL_AX_WIDGET=%@, Widget`, `EDITOR_WELL_AX_WIDGET_STACK=%@, Widget Stack`, and 98 tint labels.
- **CupBoard/Home/HomeUI2/Home.framework** – Home.framework (4653) and HomeDataModel (3683) contain accessory
  names/states/automation strings; Home app (5793) dashboard/room/accessory/camera/automation/doorbell strings.
  Home app binary classes: `DashboardViewModel`, `RoomViewModel`, `CategoryViewModel`, `HomeAppNavigator`,
  `*DeepLinkHandler` (Dashboard/CameraDetails/AccessoryControl/Room/SearchResponse/Answer/Category/Composite),
  `NearbyAccessoriesViewModel`, `AccessoryControlSheetViewModel`, `DoorbellActivity*` (Attributes, Manager,
  ChimeController, FullScreenDoorbellActivity, CapsuleDoorbellActivity), `CameraView`, `CamerasGrid`,
  `CamerasRoomView`, `ActionSetsRoomView`, `EphemeralClimateStatusTiles`.
- **PebbleUI (54 keys)**: `%@ Doesn’t Recognize You`, `Add New Profile`, `App Restricted`, `App Unavailable`,
  `Apple Account Signed Out`, `Household members can create their own profiles...`,
  `Personal Content Unavailable`, `Periodically unlock your iPhone to keep personal content available on this %@.`,
  `Turn on Personal Content in Settings to use this app.`, `Install this app on your iPhone to use it on %@.`,
  `Voice Control listening/not listening`, connectivity/permission error states. (Also `PebbleSettingsKit`:
  Admin/Resident, “%@ Doesn’t Recognize You”.)
- **BreadBoardFramework**: `CANDIDATE_NOTICE_HELLO=Hello`, `CANDIDATE_NOTICE_LOADING=Switching…`,
  `CANDIDATE_NOTICE_SWITCH%@=Switch to %@?`, `CANDIDATE_NOTICE_TAP=Tap to Switch`,
  `SETTING_LANGUAGE=Setting language…`, `SETTING_REGION=Setting region…`, `LOW_POWER_ALERT_*`, `THERMAL_TRAP_ALERT_TITLE=%1$@ is too hot`,
  `AIRDROP_TITLE`, `GATHER_SYSDIAGNOSE`.
- **Cerberus (25 keys)**: see §6.
- **Intercom (116 keys)**: full state machine table (Send/Sending/Sent, Read/Reply, failure reasons:
  `failureNoHomepod`, `failureRecipientsAnnouncementsDisabled`, `failureNoOtherHomepodToReceiveAnnouncements`,
  `failureOnlyAnnouncersDeviceIsAvailable`, `failureAnnouncingToSelf`, `failureRecipientCannotReceiveAnnouncements`,
  `failureRecipientHomepodsUpdateRequired`, `failureRemoteAccessNotAllowed`, …), UI: `Awaiting user`, `Capturing`,
  `To %@`, `To Everywhere`, `From %@`, `Intercom`, `Unable to Play/Record/Send Message`, `Send`, `Send another`,
  `Stop`, `Previous`, `Skip`, `Connecting to Intercom Devices`, `This may take a few moments.`
- **Check In (5 keys)**: `Checking In`, `Connecting…`, `Ending…`, `Ending in %@`, `Unknown`.
- **NowCooking (6 keys)**: `Now Cooking`, `Close`, `Step %lld`, `Continue Step %lld of %lld`,
  `This is the Now Cooking app, not the Live Activity.` (plus prefix/suffix ` of %lld`).
- **Timers (46 keys)**: All Timers, New Timer, Timer, Timer Details, Label, Sound, Repeat, Start, Cancel, Done,
  Pause/Resume, Running/Paused, Time remaining, `Sleep Timer`, `Automatically pause any media that is playing when the timer ends.`,
  styles `ACTIVITY_STYLE`, `ROUND`, `PLATTER`, `CAPSULE`, `FULLSCREEN`, `SHOW_TIMER_ACTIVITY`, `Double tap to open timer`.
- **Alarms (59 keys)**: Add Alarm, Edit Alarm, Delete Alarm, No Alarms Set, Alarm, Label, Repeat, Repeat Day,
  Snooze, Snooze Duration, Sound, Stop, On/Off, weekdays, `Shows Alarm status as Notice`,
  `UPDATE_ALARM_ACTIVITY_STYLE`, styles ROUND/PLATTER/CAPSULE/FULLSCREEN, `OPEN_ASSISTANT_ALARM`.
- **World Clock app (34 keys)**: Add/remove city, current location, choose city, "Okay, I've added %@ to World Clock.",
  etc.
- **Weather app (229 keys)**: full weather UI (charts for temperature/feels like/precip chance/intensity/humidity/
  pressure/UV/wind/visibility, 10-day forecast, next-hour precipitation, air quality, moon details, sunrise/sunset,
  location add/remove limit "To add more locations, you’ll need to remove others.", "Search for a city or airport",
  "My Location", units).
- **Siri / Siri AI / Pumpkin / SiriSetup**: see §6.
- **ProximityControl (38 keys)**: see §6.
- **PebbleNowPlaying (67 keys)**: see §6.
- **PhotosPosterUI (79 keys) / Photos providers** – photo poster editing vocabulary (Depth Effect, Live Effect,
  Solid Background, High Key/Low Key, Style Color, Photo Shuffle, Shuffle Frequency Hourly/Daily/On Lock/On Tap,
  Use Album, Select Photos Manually, Featured Photos, Spatial Scene, Extend Poster/Wallpaper, Background Color).
- **Accessibility**: PebbleSettingsAccessibility bundle 1724 keys (VoiceOver, Zoom, AssistiveTouch, Switch Control,
  Voice Control, Display & Text Size, Reduce Transparency, Bold Text, Contrast, Back Tap, etc.);
  `Home Module.axbundle` Control Center module AX labels: `home.module.title=Home`, `now.playing.module.title=Now Playing`,
  `airplay.routing.module.title=Playback Destination, %@`, `expanse.module.title=SharePlay`,
  `search.module.title=Search`, `sleep.module.title=Sleep`.
- **TV-side frameworks** also present (TVSystemUI, TVSystemPanelUI, etc.) are tvOS leftovers and are not part of
  HomeView ambient UI except shared components.

---

## 5. Launch / daemons / angels / preferences / system behavior

### 5.1 LaunchDaemons / LaunchAgents / LaunchAngels on disk

`System/Library/LaunchDaemons` has **422 plists**, `LaunchAngels` has **11**, `LaunchAgents` is empty.
Full parsed index (ProgramArguments, RunAtLoad, KeepAlive, MachServices, LaunchEvents, EnvironmentVariables):
`RE/analysis/data/launchd.json` (440 plists including DeveloperMode daemons).

Key HomeView services (exact values from plists):

| Service | Type | ProgramArguments | RunAtLoad / KeepAlive | Notable MachServices / notes |
|---|---|---|---|---|
| `com.apple.backboardd` | Daemon | `/usr/libexec/backboardd` | RunAtLoad=1, KeepAlive=1 | HID/display/backlight (`com.apple.backlightd`, `com.apple.backboard.display.services`, `com.apple.backboard.system-app-server`, `com.apple.iohideventsystem`, `com.apple.AttentionAwareness`, `com.apple.accessibility.AXBackBoardServer`, `PurpleSystemEventPort`, `com.apple.lightsourcesupport.lightstate`) |
| `com.apple.runningboardd` | Daemon | `/usr/libexec/runningboardd` | RunAtLoad=1, KeepAlive=1 | `com.apple.runningboard`, `com.apple.runningboard.resource_notify`, `.watchdog` |
| `com.apple.BreadBoard` | Daemon | `/System/Library/CoreServices/BreadBoard.app/BreadBoard` | **RunAtLoad=1, KeepAlive=1**, EnablePressuredExit=0, ProcessType=App, UserName=mobile, **`EmbeddedHomeScreen=1`** | 23 MachServices: `com.apple.frontboard.systemappservices`, `com.apple.frontboard.workspace-service`, `com.apple.breadboardservices`, `com.apple.multiuserservices` (+ `.session-claim`, `.user-identification`), `com.apple.siri.activation` (+ `.service`), `com.apple.usernotifications.*`, `com.apple.accessibility.AXBreadBoardServer`, `com.apple.proactive.HomeScreenSuggestion.xpc`, `com.apple.sundae.services`, etc. -> **BreadBoard is the home-screen/SpringBoard process and launches at boot.** |
| `com.apple.chronod` | Daemon | `ChronoCore.framework/Support/chronod` | RunAtLoad absent, KeepAlive `{Crashed:1}`, EnablePressuredExit=1 | 7 Mach services; LaunchEvents for app install/uninstall, chronod replicator, accessibility/locale/time/keybag notifications |
| `com.apple.homed` | Daemon | `HomeKitDaemon.framework/Support/homed` | RunAtLoad=1, KeepAlive `{PathState:{/var/mobile/Library/homed/com.apple.relaunch.assertion.plist:1}}`, EnableTransactions=1, POSIXSpawnType=Adaptive | 15 Mach services (`com.apple.homed.xpc`, `com.apple.homekit.xpc`, `com.apple.aps.homekit`, Matter, etc.) |
| `com.apple.mobiletimerd` | Daemon | `MobileTimer.framework/Executables/mobiletimerd` | RunAtLoad=1, KeepAlive absent, EnablePressuredExit=1 | Timers/Alarms/World Clock backend |
| `com.apple.userprofilesd` | Daemon | `UserProfilesDaemon.framework/Support/userprofilesd` | RunAtLoad absent, KeepAlive absent, EnablePressuredExit=1, UserName=mobile | `com.apple.userprofiles`, `com.apple.aps.userprofiles`; LaunchEvents on AppleAccount/GameCenter/iTunes account changes, authkit profile changes, springboard.finishedstartup, Siri RMV shared user update; daily bg tasks |
| `com.apple.SoundScapes` | Daemon | `/usr/libexec/SoundScapes` | RunAtLoad absent, KeepAlive absent, POSIXSpawnType=Adaptive, UserName=mobile | `com.apple.soundscapes.server`, app intents delegate; LaunchEvents on MediaRemote commands, language change, MobileAsset updates |
| `com.apple.pebbleplaysyncd` | Daemon | `PebblePlayUIFramework.framework/pebbleplaysyncd` | RunAtLoad absent, KeepAlive absent, ProcessType=Adaptive, UserName=mobile | `com.apple.internal.pebbleplaysyncd.server`; Rapport matching `pebbleplay-application-service` |
| `com.apple.proximitycontrold` | Daemon | `/usr/libexec/proximitycontrold` | RunAtLoad absent, KeepAlive absent, EnablePressuredExit=1, UserName=mobile | `com.apple.ProximityControl.server(.launching)`, `...ProximityHandoffInteractions`; BLE discovery ProxControl threshold -70; publishes `com.apple.ProximityControl.LockScreenDiscovery` |
| `com.apple.perceptiond` | Daemon | `/usr/libexec/perceptiond` | on-demand | Face/vision perception backbone (Perception*.framework, Cerberus) |
| `com.apple.soundanalysisd`, `com.apple.homehubd`, `com.apple.homepodsettingsd`, `com.apple.homepodsensed`, `com.apple.homeeventsd`, `com.apple.homeenergyd` | Daemons | various | mixed | Home hub / HomePod settings / sensing / energy |
| `com.apple.siriactionsd`, `siriappintentsd`, `siriinferenced`, `siriknowledged`, `sirittsd`, `com.apple.SiriRequestService` (`assistantd --remora`) | Daemons | various | mixed | Siri subsystems |
| `com.apple.PosterBoard` | **LaunchAngel** | `/Applications/PosterBoard.app/PosterBoard` | RunAtLoad=0, KeepAlive=0, POSIXSpawnType=App, ProcessType=App, UserName=mobile | `com.apple.posterboardservices.services` (`_ExperimentalNonLaunching`), managed/reported by RunningBoard; Info.plist has `BSServiceDomains`, `FBDisplayManagerTransformer=PBFDisplayTransformer`, `NSPrincipalClass=PosterBoardApplication`, `SBShouldLaunchLiveImmediately=1` |
| `com.apple.pebblenowplaying` | Angel | `/Applications/PBNowPlaying.app/PBNowPlaying` | RunAtLoad=0, KeepAlive=0 | `com.apple.pebblenowplaying`; `_ManagedBy=com.apple.runningboard` |
| `com.apple.siri.PumpkinSiriSystemUI` | Angel | `/Applications/PumpkinSiriSystemUI.app/PumpkinSiriSystemUI` | on-demand, managed by runningboard | `com.apple.siri.PumpkinSiriSystemUI.xpc` |
| `com.apple.ProximityControlUI` | Angel | `/Applications/ProximityControlUI.app/ProximityControlUI` | on-demand | `com.apple.ProximityControlUI.xpc` |
| `com.apple.campo` | Angel | `/Applications/Siri AI.app/Siri AI` | on-demand | `com.apple.campo` |

Other LaunchAngels observed: `AccessibilityUIServer`, `CompanionUIService`, `MediaRemoteUI`,
`SafariViewHostingService`, `SpeakerGroupSetup`, `StoreKitUISceneService`, `TVSystemUIService`,
`networkendpointpickerui`, `tcc.AuthorizationPromptService`. **CupBoard, Setup, SetupBackground, Rushmore,
PreBoard, Cerberus, Check In, Intercom, SoundScapesApp are NOT launchd daemons/angels**; they are apps launched
by BreadBoard/FrontBoard/RunningBoard (hidden apps with `SBAppTags=hidden`, some `SBIsLaunchableDuringSetup=1`).
`com.apple.Setup` is `SBIsLaunchableDuringSetup=1`, UIBackgroundModes continuous; `com.apple.PreBoard` hidden.
`com.apple.BreadBoard`'s Info.plist declares `LSLaunchDLabel`? not needed — LaunchDaemon plist owns it.

### 5.2 What boots / home screen

1. Early daemons: `backboardd` (RunAtLoad), `runningboardd` (RunAtLoad), `powerd`, `homed`, `mobiletimerd`,
   then **`BreadBoard`** (RunAtLoad + KeepAlive + `EmbeddedHomeScreen=1`) hosting the system UI services and home
   screen. `Setup`/`SetupBackground` run during onboarding (SetupBackground draws the ambient video behind Setup).
2. BreadBoard's home screen is the **ambient face stage**: PosterBoard (on-demand angel) manages configured
   ambient posters; Rushmore provides the face switcher/editor; face extensions
   (`PRPosterRoleAmbient`) render faces; WidgetFace/SimpleDigital embed weather/calendar/clock widget archives.
3. Overlays/slices are composed by **Charcuterie** (Sandwich window scenes): App Drawer (bottom edge swipe up),
   Control Center (top-right swipe down, CupBoard), Siri glass/Campo, Live Activities stack, App Switcher, Handoff,
   notifications/bulletin/modal alerts, home affordance.
4. Setup tutorial gives the **authoritative gestures**:
   - `Welcome. Swipe Up to Begin`
   - `Swipe left and right to switch to a different face.` / `Switch between ambient faces`
   - `Swipe up from the bottom edge of the screen to see all apps.` / `See your apps`
   - `Swipe down from the top right corner of the screen to adjust brightness, volume, and more.` / `Open Control Center`
   - `Say “Hey Siri” or swipe down from the top edge of the screen to start a conversation with Siri.`
   - `Swipe left to go back to the previous step`, `Swipe right to continue to the next step`,
     `Swipe left or right to navigate between tutorial steps`, `Press Play/Pause to hide this panel.`
   - Control Center popup (CupBoard) also supports drag-to-dismiss with gesture proxy, touch-outside dismissal,
     background tap, long-press editing of controls.
5. Multi-user: up to **6 people** at once (`Only six people can be set up on %1$@ at a time...`), profiles backed by
   `userprofilesd` and Core Data models including **`UserProfilesModel-Pebble.momd`** (many versions under
   `UserProfilesDaemon.framework/UserProfilesModel-Pebble.momd` and `UserProfilesModel.momd`), feature flags
   `UserProfiles` (`homePod`, `perceptionEnrollment`, `faceBackupRestore`, `voiceBackupRestore`), `PebbleUI` strings
   for Add New Profile / Personal Content Unavailable / app availability, Recognition & Sensing settings.
6. Defaults/state: no user preferences exist in the restore root; `/var` empty; defaults are code-driven. Only
   `DefaultsConfigurations` listed in §1.5.

---

## 6. Live Activity / Now Playing / Siri / Cerberus / Handoff / Proximity / Check In

| Area | Bundle / app | Info.plist + attributes + resources | Authoritative strings / behavior |
|---|---|---|---|
| **Live Activities (general)** | Charcuterie `LiveActivityStack`/`LiveActivitySandwichSliceView`/`LiveActivityContentView`, `ActivityKit` | Apps with ActivityKit code: `Check In` (`NSSupportsLiveActivities=1`, `CheckInActivityAttributes`), `Home` (`DoorbellActivityAttributes` + `DoorbellActivityManager/ChimeController/FullScreenDoorbellActivity/CapsuleDoorbellActivity/DoorbellContentState`), `Intercom` (`IntercomLiveActivity`, dismiss timer, buttons, sender text/user image), `NowCooking` (`Compact/Platter/FullscreenCookingModeLiveActivityView`, `LiveActivityRootViewModel`), `Timers` (`TimerActivityView`, `LiveActivityStyle`, `RequestLiveActivityStyleAction`), `Alarms` (`LiveActivityStyle`, `RequestLiveActivityStyleAction`), `TermsAndConditionsViewService` (`ScreenSharingLiveActivityAttributes`), PBNowPlaying/NowPlaying; plus `WidgetKit` extension point `com.apple.nowplaying.nowplayingcontentkit.extension` (4 content extensions). | Style enums in Timers/Alarms: `CAPSULE`, `ROUND`, `PLATTER`, `FULLSCREEN`; strings `ACTIVITY_STYLE`, `SHOW_TIMER_ACTIVITY`, `UPDATE_ALARM_ACTIVITY_STYLE`. Charcuterie strings: `LiveActivityPresentationTransition`, `LiveActivityDisplayList*`, `LiveActivityStack`, `Timeline refresh ... reason=ambient_state_changed / app_presentation_changed / system_ui_changed / no_activities`. |
| **Now Playing** | `Applications/PBNowPlaying.app` (`com.apple.pebblenowplaying`, hidden, display name "Now Playing", BBUsePebbleUI=1, BSServiceDomains `com.apple.pebblenowplaying` service) + `PebbleNowPlaying.framework` | `PebbleNowPlaying.plist` (resources copy): feature keys `MultiInterface` ("Enables support for switching between content types"), `OptimisticMenuPersonalization`. `Info.plist`: `MCUIDefaultCacheBucketID=default`, `LSLaunchDLabel=com.apple.pebblenowplaying`, UIDeviceFamily [8]. Assets.car. | 67 strings: `Now Playing`, `Not Playing`, `Compact`, `Platter`, `Fullscreen`, `Style` ("Change Now Playing style", "Changes Now Playing live activity style"), `Briefly shows information about the current item in ambient mode`, `Double-tap to hide/show controls`, `Show Now Playing controls`, `Reveal Now Playing info`, `Queue`, `Clear Queue`, `Playing Next`, `Autoplay`/`Auto Play`, `Similar music will keep playing`, `Repeat`, `Shuffle`, `Lyrics`, `Transcript`, `Dolby Atmos`, `Dolby Audio`, `Playback Speed`, `Song Transitions`, `Mixing`, skip ±seconds, `Previous`/`Next`/`Play`/`Pause`/`Stop`, `LIVE`, `Explicit`, `Artwork`, `Close Now Playing View`, `Unable to %@ %@`, `%@ is not available`, `Back to %@`. |
| **Check In** | `Applications/Check In.app` (`com.apple.checkin`, hidden, `NSSupportsLiveActivities=1`, UIDeviceFamily [8], `UIUserInterfaceStyle=Automatic`) | No resources besides binary. Classes: `CheckInManager`, `CheckInModel`, `CheckInAppStateController`, `CheckInAppStateControllerProtocol`, `CheckInActivityAttributes`, `LiveActivityManager`, `LiveActivityStyle`, `LiveActivityContentView`, `ContentView`, `StatusTextView`, `ConnectingCircle`, `BackgroundView`. | Strings (5): `Checking In`, `Connecting…`, `Ending…`, `Ending in %@`, `Unknown`. Binary logs: "Ending Activity: %s", "Looking up name and image for DropInUser", "Searching for matching User Profile". |
| **Intercom** | `Applications/Intercom.app` (`com.apple.intercom`, hidden, UIDeviceFamily [8], URL scheme `intercom`, `UIBackgroundModes=[audio]`) | `Assets.car`, `mic_open-Announce.wav`, `Metadata.appintents/` (App Intents `SendAnnouncementIntent`, `ReadAnnouncementIntent`, `StopAnnouncementIntent`, `CheckTargetSupportIntent`, `DismissIntercomIntent`, `OpenAnnouncementIntent`, `PlayAnnouncementSoundIntent`). Classes: `AnnounceController`, `AnnounceHelper`, `AnnouncePlaybackManager`, `AudioCaptureManager`, `AudioRecorder`, `AudioNormalizer`, `AudioSpectrumAnalyzer`, `AudioPlayer`, `HomeKitController`, `HomeHelper`, `IntercomConfiguration`, `SendMessageController`, `SendMessageViewModel`, `RecipientSelectionViewModel`, `PlaybackMessageViewModel`, `IntercomLiveActivity`, etc. | 116 strings incl. state/intent parameter keys and all failure enum strings; user labels Above. |
| **Cerberus (recognition / identity)** | `Applications/Cerberus.app` (`com.apple.Cerberus`, hidden, UIDeviceFamily [3,8]) | `FaceAnimationDark.ca`, `FaceAnimationLight.ca` (CAML/CAAR archives), `default.metallib`. Classes: `CerberusAppModel`, `LandingViewModel`, `CerberusPickerViewModel`, `CerberusProfileViewModel`, `HorizontalUserPickerViewModel`, `IlluminationViewModel`, `RecognitionAvatarViewModel`, `FlowViewModel`, `FlowEventRecorder`, `SwirlRenderer`, `SwirlVFXView`, `PrivateMetalRenderer`, `MetalRenderer`, `MicaPlayer`, `QuadMesh`, `GlowPulseViewModel`, `PerceptionBrightnessMonitor`, `BrightnessRampingCoordinator`, `CoreBrightnessFloorClient`, `BrightnessSystemFloorClient`, `PerceptionAnalyticsPublisher`, `PrivacySettingsProvider`. | 25 strings: `Recognition Required`, `Confirm Your Identity`, `Recognition Required to Open %@`, `Confirm Your Identity to Open %@`, `Recognizing…`, `Who is using %@?` (`CB_PICKER_TITLE_[DEVICE-%@]`), `No profiles found`, picker footer "`%@ was unable to recognize you automatically. Select your profile and then confirm it’s you with a nearby personal device.`", `Too Dark` (`ILLUMINATION_TITLE`), `ILLUMINATION_SUBTITLE_[DEVICE-%@] = %@ will temporarily increase the brightness of the screen to help illuminate your face.`, `Use Personal Device`, `Continue`, `Cancel`, `Close`, `Back`, `Guest`, `LANDING_FOOTER = The private camera sensor can be used to recognize you. Your settings won’t be changed.`, `LANDING_FOOTER_RECOGNIZING = Keep looking at the screen until you’re recognized.`, `LANDING_LOCKED_OUT_TITLE_APP_[APP-%@]`, `LANDING_LOCKED_OUT_BODY_[DEVICE-%@]` ("%1$@ needs to confirm it’s you before continuing. If this issue continues, try moving your %1$@ so nothing else is in view."), support link `support.apple.com/apple-homeview/identification`. |
| **Siri / Apple Intelligence** | `Applications/Siri.app` (`com.apple.siri`, hidden, bg audio/processing, MachServices `com.apple.siri.app`); `Applications/Siri AI.app` (`com.apple.campo`, display name "Siri", URL scheme `siri`, BundleName `Siri AI`; LaunchAngel `com.apple.campo`; App icon gated by feature flag `IntelligenceFlow/CampoHomeScreenIcon`); `Applications/PumpkinSiriSystemUI.app` (`com.apple.siri.PumpkinSiriSystemUI`, Angel, UIDeviceFamily [8]); `SiriSetup.framework` (435 keys); `SiriUI`/`SiriUICore`; Charcuterie `CampoSandwichSliceView`, `CampoChatSessionController`, `SiriGlassHost`, `BarSwipeDismissCampo`, `OrbSwipeDismissCampo`. | Siri AI.app strings: `Siri App Settings`, Pin/Unpin Conversation, Internal Settings…, usage descriptions (camera/photo library/Siri/speech recognition). PumpkinSiriSystemUI strings: `Downloading Support for Siri`, `%lld%% complete…`, `Complete.`, `Restart HomeView to Finish Siri Setup`, `Notice Label`; classes `NoticeModel`, `ConnectionListener`, `SiriTTSSessionManager`, `AssetDownloadTracker`, `AssetDownloadProgressStore`, `LostElectionPresentable`, `LatencyNoticePresentable`, `MissingAssetsNoticePresentable`, `SpeechSynthesizer`. Siri.app strings: `What can I help you with?`, `Go ahead, I’m listening…`, `Siri Not Available`, `Siri is adding new users every day...`, `Downloading Support for Siri`, `Finish Setting Up Siri`, `Type to Siri`, `Ask Siri…`, `Some things you can ask me:`, `Announce`, `See More on %@`, etc. SiriSetup onboarding: `Siri`, `Enable Ask Siri`, `Just Say “Siri” and Your Request`, `Continue speaking without saying “Siri” again.`, `Set Up Later`, `Listen for “Siri” and “%TRIGGER_PHRASE%”`, `Start Voice Enrollment.` (`AX_START_TRAINING`), `Data Sharing`/`Improve Siri & Dictation`, J490 strings `SIRIAI_HOME_ENABLEMENT_BODY` ("Ask about the world, find info from your apps, get detailed answers, and pick up where you left off with Siri AI on your %DEVICE_NAME% and Apple Home devices."). |
| **Handoff / Proximity / banners** | `Applications/ProximityControlUI.app` (`com.apple.ProximityControlUI`, hidden, Angel) + `ProximityControl.framework` + `proximitycontrold` daemon + `Applications/MediaRemoteUI.app` | ProximityControlUI resources: `shockwave-warp.ca` (CAML assetManifest/main + assets). Classes: `ProximityControlUIClient/Server`, `HandoffUICoordinator`, `ShockwaveViewModel`, `ShockwavesContainerViewModel`, `HandoffHintNoticePresentable`, `BannerPresentable`, `NoticePresenter`, `NoticeViewModel`, `Transaction`, `Stopwatch`. Feature flags: `ProximityControl.Handoff_Animation`, `Handoff_v2`, `Lockscreen_Media_Controls`; MediaRemote `handoff`, `proximity_handoff`, `handoff_v2_behavior_proximity/pull`. | ProximityControl.framework (38 keys): `Transfer from iPhone`, `Transfer to iPhone`, `Move Closer or Tap for Controls`, `Bring iPhone close to HomePod to view controls, or when playing music, to move music between iPhone and HomePod.`, `EDUCATION_TITLE_TEXT=Transfer Music and Control HomePod`, `Continue moving closer.`, `You can bring iPhone near HomePod again later to view controls or transfer music.`, `% @ HomePod`, `Playing`, `Not Playing`, `Media`, `Timer`, `Alarm`, `Phone Call`, `FaceTime Audio/Video`, `Announcing…`, `Waiting to receive…`, `Connected`, `Unable to Connect`; J490 strings: `Access Denied`, `Handoff Unavailable` ("ERROR_ANOTHER_USER_IS_ACTIVE"), `App Unavailable`, `Unlock iPhone to Hand Off`, `Same Network Required`, `No Website Open`, `Unable to Hand Off Call`, `Recognition Required`, `Open in %@`, `Open on %@`, `Share Tab`, `Share private tab?` + message "This tab will open on %@ and appear in your browsing history, which may sync to your other devices." MediaRemoteUI strings: SharePlay/Connect proximity cards ("Connect to %@?", "SharePlay with %@", "Tap to Connect/Join", "Recently Used Speaker"). Settings: `Handoff from iPhone` footer above. |
| **Home Live Activity / Doorbell** | `Applications/Home.app` | `DoorbellActivityAttributes`, `DoorbellActivity`, `FullScreenDoorbellActivity`, `CapsuleDoorbellActivity`, `DoorbellActivityManager`, `DoorbellChimeController`, `DoorbellChimeMode`. | Home app strings (5793) include all Home dashboard/accessory/camera/doorbell flows; live activity analytics `com.apple.Home.LiveActivityAnalytics`. |
| **NowCooking** | `Applications/NowCooking.app` (`com.apple.nowcooking`, hidden, display name "Now Cooking", BBUsePebbleUI=1, UIDeviceFamily [3,8]) | `Assets.car`; classes `NowCookingCommandHandler`, `LiveActivityRootViewModel`, `CompactCookingModeLiveActivityViewModel`, `PlatterCookingModeLiveActivityViewModel`. | 6 strings above; live-activity label "Step %lld"/"Continue Step %lld of %lld". |
| **Music/Podcasts/Safari/SoundScapes Now Playing content** | 4 `com.apple.nowplaying.nowplayingcontentkit.extension` appex (§3.1) | Info.plist only; used by PBNowPlaying/Now Playing UI. | Localized tables under their host bundles (MusicNowPlayingContentExtension has `Localizable.strings`, etc.). |
| **Soundscapes** | `Applications/SoundScapesApp.app` (`com.apple.SoundScapesApp`, display name "Soundscapes", UIDeviceFamily [8], bg audio) + widget | `Assets.car`? (not listed; binary small), widget ext has Assets.car & Metadata.appintents. Daemon `com.apple.SoundScapes` (`/usr/libexec/SoundScapes`). | App strings: `Soundscapes`, `Soundscapes Subtitle`, `Process Playback Update`; widget strings in §3.1; `SoundScapesNowPlayingExtension`; frameworks `SoundScapes.framework`, `SoundScapesKit`, `SoundScapesVFXKit`, `SoundScapesVFXScenes`, `SoundScapes-NowPlaying`, `CookingKit/CookingSupport`. |

---

## 7. Setup / onboarding

### 7.1 `Applications/Setup.app` (`com.apple.Setup`, hidden, `SBIsLaunchableDuringSetup=1`, `UIBackgroundModes=[continuous]`, `UIDeviceFamily=[3,5,8]`)

- Two scene delegates in `Info.plist`: `Setup.HPSetupSceneDelegate` for `CAPSceneSessionRoleApplication` /
  `UISceneConfigurationName = HomePod Setup` (approach-paired setup), and `Setup.SceneDelegate` for hosted/window
  application scenes. Declares `UTImportedTypeDeclarations` incl. **Photos Asset Bundle** `com.apple.photos.asset-bundle`
  (used for Photo Setup sent to iPhone/iPad).
- Pairing / setup audio in app root: `HomePodPasscode.m4a`, `HomePodReadyToSetUp.m4a`, `HomePodSetupSource1/2.m4a`,
  `HomePodSetupTarget.m4a`, `PairSound_1-J490.wav`, `PairSound_3-J490.wav`, `DeviceTurnsGreen_1-J490.wav`,
  `SiriPortionComplete-J490.wav`, `DeviceTurnsGreen_1-J490.wav`, `Welcome_Flourish-J490.wav`,
  `Part4_WelcomeSound_Optional-J490.caf`, `V2Part1_Hello_Appear-J490.caf`,
  `hello-global-ambience-J490.wav`, `write-on-1/2/3-J490.wav`.
- **J490/J491 media**: **24** clips total — 16 `J490_CL-{1..4}_{sv,sg,sl,rg}_{01..04}-HEVC.mov` and 8
  `J491_CL-{1,2}_{sv,sg}_{01..04}-HEVC.mov`, each 1088×1088 (0.67–6.4 MB; `particles-J490.mov` 44 MB 1124×1124).
  `Remote_Remote-Pairing_Loop.mov` (200×760). Tutorial videos: `VideoScreen_ClickWheel(_HD).mp4` and
  `VideoScreen_ControlCenter(_HD)(_RTL).mp4`, `VideoScreen_Siri(_HD)(_RTL).mp4`,
  `VideoScreen_SiriLinwood(_HD)(_RTL).mp4` (non-HD 2250×1266, HD 1126×634).
- 33 `.caar` animation archives: `Analytics`, `App Analytics`, `Apps Install`, `Country Americas/Asia Oceania/EU Africa/India Asia`,
  `Data & Privacy`, `Home`, `Improve Siri & Dictation`, `Language-TV`, `Location`, `NearbyPhone_Large-J490`,
  `NearbyPhone_Small-J490`, `Quick Start`, `Remote_Tour`, `Remote_Tour_RTL`, `Setup-J490`, `SetupAll`,
  `Siri & Dictation`, `Sync`, `TV Provider`, `TV`, `Terms`, `Volume-J490`, `Volume_RTL-J490`, `Wifi Network`,
  `globe-{africa,americas,asia,australia}-J490`, `language-J490`, `sysdiagnose-heartbeat-J490`.
- `Assets.car` (20 assets): app icons (Calendar, FaceTime, Home, Messages, Music, Photos, Podcasts, Safari, iCloud,
  FFM-Intro oob_far_field_asset@2x, remote hardware, iPhone/iPad outline drawings for pairing, deviceTime, SUBuildIcon).
- `default.metallib`, `PatchworkScenes.metallib` (same Responsive Art fluid kernels embedded!), `ribbon.vfx`.
- `en.lproj/Localizable.strings` (327 keys incl. J265/Linwood tables) is a mix of tvOS setup leftovers and the
  HomeView/HomePod setup flow; `{ProductName}` / `{ProductName}` placeholders are substituted with HomeView/device name.
  Key HomeView setup copy:
  - `Welcome. Swipe Up to Begin`, `Welcome to %@`, `Continue with setup`, `Set Up Recognition`,
    `Set up recognition later?`, `Set Up Later`, `Skip`, `Not Now`, `Exit Setup`, `Reset Setup`.
  - Tutorial gesture lines in §5.2; `Lastly, here are a few ways you can navigate around your {ProductName}.`
  - Recognition flow: `Face Recognition`, `Voice Recognition`, `Face and Voice Recognition`,
    `Alright, you're signed in. Now, let's get started with face and voice recognition so you can get a customized experience.`
    (also face-only and voice-only variants), `Your face and voice profiles from another {ProductName} will be used on this one.`,
    `Recognize My Voice`, `Siri Can Recognize Your Voice`, `Siri can recognize your voice to play your music, ask Siri questions, or complete Personal Requests.`,
    `{ProductName} uses face and voice recognition to customize your experience.`
  - Recognition & Privacy legal text (long string in Localizable, also in binary): explains on-device face representations,
    end-to-end encrypted iCloud sync of enrollment images/audio, refinement, proximity/gaze/motion responses, adaptive
    text based on distance, and how to disable under `Settings > Privacy > Recognition & Sensing > Automatic Face Recognition`.
  - `When you enroll in Recognition and Personal Content is turned on, your {ProductName} can recognize your face and your voice and switch to your profile when your iOS or iPadOS device is nearby so you can access Personal Content such as Messages, Calendar, and Reminders.`
  - `You can skip voice setup and use face recognition to get your personal content on {ProductName}.`
  - `Personalized responses from Siri require Siri AI on your iPhone. Personal content is shown only when you’re recognized. Anyone can open and play media from Music and Podcasts.` (Linwood table).
- Setup binary Swift classes (107 total): `HPSetupApp`, `HPSetupState`, `HPSetupSceneDelegate`, `HPInterfaceController`,
  `HPRenderer`, `HAHelloManager`, `TVHelloManager`, `HASetupViewState`, `HASetupViewFactory`, `HAMainSetupView`,
  `HAManualSetupController`, `HALocaleController`, `HAProfileDataModel`, `HACompanionDeviceModel`,
  `HASetupVolumeModel`, `HASysdiagnoseObserver`, `HASiriLightLayer/UIView`, `HAWelcomeView`,
  `HAWelcomeGlassSheetView`, `CursiveWelcomeViewController`, `HAFaceEnrollmentView`, `HAVoiceEnrollmentViewController`,
  `HARecognizeMeView`, `HARecognizeMePrivacyView`, `HAAddUserView`, `HAPhotoSetupView`, `HAHoldDeviceNearbyView`,
  `HAPINPairView`, `HAEnrollmentImportCompleteView`, `HATutorialView`, `HATutorialVideoManager`, `HAWiFiPickerView`,
  `HASoftwareUpdate*`, `HAProgressAnimationView`, `HAVisualConfirmParticleLayer`, `HABackgroundView`,
  `HABackgroundViewTextureTap`, `HAMainSetupAmbientSoundController`, `HASoundPlayer`, `HASpeechPlayer`,
  `TVWelcomeView`, `TVHelloView`, `TVTermsView`, `TVTimeZonePickerView`, `TVWiFiPickerView`, `TVPINPairView`,
  `TVRemotePairingView`, `TVRemoteTutorialView`, `TVFarFieldMicViews`, `TVCloudConfigLoginView`, etc.
  Logs confirm: `Add User was canceled/finished`, `Ending Add User server`, `Photo Setup server`,
  `Account Repair server`, `HPSetup-finishTask`, `Setup done and scene backgrounded; terminating`,
  `Capturing backdrop context %u for welcome refraction`, `Main display bounds changed: w=... h=...`,
  `Frame in screen ..., screen height ...`, `HPSetup` audio helpers.
- Thus Setup is dual-purpose: Apple TV (J265) setup paths remain, while the **HomePod/HomeView (HA + HP) setup**
  performs language/region, Wi-Fi, software update, Apple Account / home join, Siri & Voice Enrollment
  (HATutorialVideoManager / SiriSetup), Face Recognition enrollment, Recognition & Privacy, photo setup handoff,
  Add User (up to 6), hold-iPhone-nearby pairing, PIN pairing, tutorial videos, ambient sound/welcome animation
  (PatchworkScenes/Mica/Swirl renderers).

### 7.2 `Applications/SetupBackground.app` (`com.apple.SetupBackground`, hidden, UIDeviceFamily [3])

- Only `Info.plist` + binary (no bundled media). Classes: `SetupBackgroundApp`, `SetupAssistantBackground`,
  `VideoManager`, `VideoView`, `VideoPlayerLayerView`, `VideoPlayerView`, `ContentView`, `WindowReader`,
  `CallbackView`, `BlackOverlayListener`.
- Binary strings: `### failed to locate default aerial URL from IdleScreenUI`, `### failed to load asset duration`,
  `crossfade duration`, `### asset duration %f is not longer than 2`, `### failedToPlayToEnd; rebuilding tracks`,
  `media services reset; rebuilding tracks`, `### failed to set audio session category`, audio-session interruption
  resume, `isOverlayVisible: %{bool}d`, boundary-time observers, `setPreventsDisplaySleepDuringVideoPlayback`,
  `seekToTime`, `stop start`, `stop done`. It plays an IdleScreenUI aerial video loop behind Setup with
  crossfades and reacts to overlay visibility. Prior claim of "aerial video wallpaper with boundary observers"
  is supported by these strings/classes.

---

## 8. Verification of `RE/REVERSE_ENGINEERING.md` claims

| Prior claim | Verdict | Evidence / correction |
|---|---|---|
| 82 installed applications | **Mostly true, with caveat** | 82 `.app` directories in `/Applications`, but `TVMusic.app` has no Info.plist; 81 valid app bundles. |
| 161 app extensions | **WRONG** | `find $HV -type d -name '*.appex'` = **259** (37 under `Applications`, 222 under `System/Library`; 264 Info.plist files if nested `.storyboardc/Info.plist` counted). |
| 10 WidgetKit/Chrono extensions | **Correct** | Exactly 10 appex with `NSExtensionPointIdentifier=com.apple.widgetkit-extension` (table §3.1). Plus 3 WidgetRenderer apps and 4 nowplaying content extensions. |
| 10 ambient poster providers list incl. "Fade" and "Dimensional Analog" separately | **WRONG / imprecise** | 16 `com.apple.posterkit.provider` providers; **12** declare `PRPosterRoleAmbient` (adds `WidgetFaceExtension`/"Modular", `PhotosClockPoster`, `PhotosMemoriesPoster`; `CalendarPosterExtension` declares role inside `EXAppExtensionAttributes`). "Fade" IS the display name of `DimensionalAnalogPosterExtension` (not a separate provider). `Monogram` and `Avatar` are IncomingCall-only; `PhotosPosterProvider` is Lock/Incoming/Backdrop, not Ambient. `AmbientHostConfigurationProvider` lists 10 extension IDs/prefix (no CameraFace). |
| 24 localized English string tables in `localization.json` | **WRONG count** | `RE/data/localization.json` actually has **22** bundles / 1,807 keys. This pass extracted **111** priority bundles / **35,089** keys; whole image has **948** bundles with en.lproj strings. |
| Display 544×544 pt (1088×1088 px @2x) | **Supported** | 1088×1088 px: HomeFace wallpapers/Assets.car + all Setup J490/J491 clips; 544 pt: Snoopy atlas `assetSize [544,544]`. (Direct UIScreen scale plist not present; 2× inferred.) |
| Continuous-curvature corner radius | **UNSUPPORTED numeric** | Only generic continuous-corner APIs; no radius value anywhere in resources. |
| "Touch wall display, far-field mics, Face ID-class private camera sensor" | **Mostly supported qualitatively** | Setup gestures (swipe/tap) + HAFaceEnrollment/HAVoiceEnrollment + Cerberus "private camera sensor" string; no "Face ID" branding or mic array count in strings. |
| Home Modular: 5 static installers, threeColumnSixItems, material1..4, glass, 9 placeholders each | **Correct** (bg mapping detail) | Backgrounds are color0=material1, color1=material1, color2=material2, color3=material4, color4=material3. Layout names include `twoColumnFourUp`, `threeColumnSixItems`, `threeColumnNineUp`. |
| Home Cameras: "1-up / 2-up / 4-up" | **UNSUPPORTED** | No 1-up/2-up/4-up strings or layout enum found; only `layoutStyle`, `CameraFaceGrid`, `allCamerasInSameRoom`, `Backyard`/`LIVE`/`Select Cameras`/`No Cameras` strings, one `backyard.png` 1088². |
| Weather face styles "Daily Details, Hourly Forecast, Daily Forecast, Complication" | **Partially supported** | UI strings exist for Daily Details/Daily Forecast/Hourly Forecast/Complication. Serialized posterData JSON examples in binary use `style: "Simple"` or `"Complication"` with `complication: "automatic" | "Daily Forecast" | "Hourly Forecast"`. Static descriptor JSON = `{"version":0.1,"style":"Complication","complication":"automatic"}`. Data points/strings verified. |
| Calendar "matches + Obsidian & Coral, Cobalt Paper" | **UNSUPPORTED names** | 4 default looks verified (Red-Blue/Neon-Blue/Blue-Orange/Orange-Purple) and typefaces newYork/soft/stencil. Assets.car has **12** `Looks/*` palettes (adds Mauve, Mocha, Rose, Sage, Silver, Slate, SpaceGray, Starlight); no "Obsidian & Coral"/"Cobalt Paper" strings. |
| Snoopy 14 looks including `MIDNIGHT INK` and `LOOK_NEWSPAPER` | **Wrong look list** | 14 looks verified, but no `MIDNIGHT INK` key in this build. Exact keys: `LOOK_NEWSPAPER, LOOK_BLANKETBLUE, LOOK_DOGHOUSERED, LOOK_WOODSTOCKYELLOW, LOOK_BEACHTEAL, LOOK_CAMPFIREORANGE, LOOK_GREATPUMPKIN, LOOK_LUCYBLUE, LOOK_LUNARLAVENDER, LOOK_PEPPERMINTPATTY, LOOK_SCOUTGREEN, LOOK_SUNDAYSURPRISE, LOOK_SUNSETPINK, LOOK_VIOLETGRAY`. |
| Snoopy "100+ pepto suppertime_*.plist" | **Understated** | **187** `suppertime_*.plist` + `DefaultDynamicDates.plist` (46 events) + `season_almanac.json` (77 years 2024–2100). 186 VO descriptions (all except `suppertime_idealized_01`). Default descriptor look is `sundaySurprise` with background dynamic, header E h:mm. |
| Fade/DimensionalAnalog "65 look options across 13+ color pairs" | **Imprecise/wrong** | Default looks silver/gray/gold/rosegold; 69 total Localizable keys = 3 edit modes + Numerals + Ticks + title + **63 `EDIT_OPTION_LOOK_*` strings** (light/dark/main descriptions). 4 `.obj` hand meshes + `default.metallib` verified. |
| Analog "76 look options", styles Ticks/Modern etc. | **Imprecise** | SimpleClockPosterExtension: 81 Localizable keys; **70 `EDIT_OPTION_LOOK_*` strings** (light/dark descriptions), 4 editor options `Large Ticks`, `Ticks and Major Numerals`, `Numerals Dial`, `Numerals Large`, fonts `Classic`(newYork)/`Modern`(soft); default dialStyle square, layout numeralsLarge, typeface soft. |
| Digital "31 look options; styles Stacked/Inline/Top/Middle/Bottom" | **Wrong option names/count** | SimpleDigitalPosterExtension: 35 keys; **24 `EDIT_OPTION_LOOK_COLOR_0..7` strings** (light/dark/main); layout options `Stacked`(largeStacked), `Top`, `Middle`, `Bottom` (mediumTop/Middle/Bottom) — no "Inline". Fonts Classic/Modern/Rounded (newYork/softNumeric/tokyo). Default layout largeStacked; widgets weather conditions + sunEvents. |
| Flow "6 curated ramps (Pink & Blue, Purple & Aqua, Silver, Space Gray Dark, Rose Dark, Starlight)" | **Unsupported specifics** | `face.json` has 90 named `colorDefinitions` + cycles; Localizable has 51 `EDIT_OPTION_LOOK_*` (Hardware Silver/Space Gray/Rose/Starlight/Metallic; Rainbow Mono/Unique variants; Murano Solid/Stencil typefaces) — not 6 named ramps. Kernels/metallib/placeholder verified; title "Flow". |
| Monogram contact monogram face | **Wrong role** | MonogramPosterExtension supports only `PRPosterRoleIncomingCall` (not Ambient), same for AvatarPosterExtension. |
| WidgetFaceExtension "2×2 interactive Smart Stacks; 8 modular themes" | **Partially unsupported** | Default descriptors embed **4** widgets of family 1 (Calendar Date, datetime clock, Calendar Month, Weather via location intent) = fourUp layout; supported layout enums twoUp/threePlusOneUp/fourUp. Tint themes in Assets.car are exactly **32** theme folders (`blue_1..3`, `curated_1..4`, `green_1..3`, `hardware_1..4`, `linen`, `mauve`, `mocha`, `orange_1..3`, `pink_1..3`, `purple_1..3`, `sage`, `slate`, `yellow_1..3`, `fullColor`), not "8"; no "2×2 Smart Stacks" string in firmware (widget stack editing strings are in BreadBoard/Charcuterie). |
| Photos face = PhotosClockPoster with shuffle etc. | **Conflation** | `PhotosClockPoster` is ambient clock/photo face with `timeAppearance=glass`, `timeLayout=horizontalDynamic`, `glassFrostLevel=0.3`, `shuffleFrequency=1`; `PhotosMemoriesPoster` is a separate ambient provider (Memories/Daily Memories/Favorite Memories); `PhotosPosterProvider` (Photos/Photo Shuffle, CreateAFacePhotos/Shuffle CAML) is LockScreen/IncomingCall/Backdrop, NOT ambient. |
| "82 apps, 10 widget extensions, 21 widget kinds" | 21 widgets **not firmware fact** | 21 is replica UI inventory; firmware evidence supports the 10 extensions + kinds listed §3.1 (and weather complication kinds). |
| CoreMaterial 119 recipes / 10 matrices etc. | **Not re-verified here** | Out of scope of this pass; prior data files remain. |
| `chronod`/daemons descriptions | **Mostly right, nuance** | chronod/PosterBoard/pebblenowplaying/Pumpkin/Proximity/campo are on-demand (RunAtLoad absent/0, KeepAlive false/crashed-only), not RunAtLoad always-on; only `BreadBoard`, `backboardd`, `runningboardd`, `homed`, `mobiletimerd`, etc. are RunAtLoad. |

---

## 9. Actionable behavior list for the replica

1. **Greeting** deck uses `Good Morning,`, `Good Afternoon,`, `Good Evening,` (Night/Midnight all map to Good Evening), `Hello,` + `%@` and `Swipe up to begin`; time buckets from `MORNING1/2`, `NOON`, `AFTERNOON1/2`, `EVENING1/2`, `NIGHT1/2`, `MIDNIGHT`, `UNKNOWN` keys.
2. **Home screen** = ambient face stage + layered Charcuterie "sandwich" slices (App Drawer, Control Center/CupBoard, App Switcher, Live Activities, Handoff, BulletinBoard/alerts, CampoSiri, notices, HomeAffordance).
3. **Gestures**: swipe up from bottom edge → app drawer ("See your apps"); swipe down top-right → Control Center (brightness/volume/etc); swipe down top edge → Siri; swipe left/right on face → switch ambient face. Setup tutorial wording is exact and should be reused.
4. **Faces**: default Modular face has 4 small widgets (Calendar Date, clock `com.apple.mobiletimer.datetime`, Calendar Month, Weather location) with curated tint `curated_*`; default Digital face has weather conditions + sunEvents complications; Home Modular defaults to `threeColumnSixItems`, material backgrounds, glass color look; Snoopy defaults to `sundaySurprise` look with dynamic background and `E h:mm` header; Fade defaults silver/gray/gold/rosegold; Analog purple/green/blue/pink; Flow has no static descriptors (picker-driven); Photos clock uses glass numerals + `glassFrostLevel 0.3`.
5. **Settings**: display can stay on (`Never`) or auto-off (`Automatically` / `After 20 Seconds`), separate Night Mode (red tones low light), Night Shift, True Tone, Adaptive Display, Liquid Glass Clear/Tinted; Recognition & Sensing with automatic face recognition, max 6 enrolled users, personal content off by default (media apps always open), Guest restrictions, Handoff from iPhone, AirPlay modes, Siri trigger “Siri”/“Hey Siri”.
6. **Widgets**: 10 extensions; recover exact kinds listed §3.1; use only those kinds for firmware-accurate widgets (Weather complications `.conditions`, `.sunEvents`, `.aqi`, `.uvIndex`, `.wind`, `.moonEvents`; Clock `datetime`/city/square/nonumeral/clock.digital/digital.city/alarm; Calendar `CalendarDateWidget`/`CalendarMonthWidget`/next event; Stocks `com.apple.stocks.widget`; Soundscapes `soundscapes-widget`; Music Recently Played/Top Charts; Podcasts Up Next/library; Home `Accessories`; Timers/Alarms).
7. **Setup**: Welcome ("Swipe Up to Begin") → language/region → Wi-Fi/software update → Apple Account/Home → Siri/voice enrollment → face recognition → Recognition & Privacy → photo setup / Add User / tutorial videos → ambient welcome sounds; Settings/Reset flows use `Erase and Remove from Home`, `Leave This %@`, etc. Product name substitution uses `HomeView` where literal (Pumpkin/Cerberus URLs) or `%@`/`{ProductName}` from strings.
8. **Live Activities**: capsule/round/platter/fullscreen styles; Now Playing styles Compact/Platter/Fullscreen + ambient brief info/double-tap controls; Check In text states; Now Cooking step labels; Doorbell full-screen/capsule activity; Intercom sender/playback live activity.

---

## 10. Artifacts produced by this pass

Under `RE/analysis/`:

- `BEHAVIOR.md` — this file.
- `strings/*.txt` — 111 English string tables (35,089 keys), filename = bundle path with `/` → `__`.
- `data/string_bundles.json` — all 948 bundles found with en.lproj strings.
- `data/strings_summary.json` — per-bundle files/key counts for the 111 dumped bundles.
- `data/display.json` — display/product/always-on facts.
- `data/apps_info.json` — 81 app Info.plist summaries (IDs, display names, BBUsePebbleUI, AOD, LiveActivity, URL schemes, UIDeviceFamily, …).
- `data/extensions_index.json` — 356 app/appex entries with extension points, Info keys, PRStaticDescriptors.
- `data/faces_verified.json`, `data/faces_summary.json` — all poster provider Info/descriptors (decoded posterData & nested widget archives), resources, string counts.
- `data/widgets_extensions.json`, `data/widgets_summary.json` — 10 WidgetKit extensions + files.
- `data/launchd.json` — all 440 LaunchDaemon/Agent/Angel/DeveloperMode plists parsed.
- `data/featureflags.json` — Global + 422 domains (3,589 keys).
- `data/setup_videos.json`, `data/Setup_bin_strings.txt`, `data/Setup_classes.txt`, `data/SetupBackground_bin_strings.txt`, `data/SetupBackground_classes.txt`.
- `data/face_bin_strings_*.txt` — filtered human-readable strings from 12 face binaries.
- `data/AmbientHostConfigurationProvider_strings.txt`.
- `resources/` — copies of `ResponsiveArt_face.json`, `Snoopy_DefaultDynamicDates.plist`, `Snoopy_season_almanac.json`, `Snoopy_suppertime_generic_13.plist`, `PebbleNowPlaying.plist`, `AmbientHostConfigurationProvider_Info.plist`.
- `scripts/` — reproducible extraction scripts (`common.py`, `dump_strings.py`, `extract_extensions.py`, `dump_host_config.py`).
