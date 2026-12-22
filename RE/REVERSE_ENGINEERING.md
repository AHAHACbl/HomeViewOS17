# Apple HomeView OS 27.3 (`24V669`) — Complete Reverse-Engineering Dossier

Source image: `homeview-firmware/HomeView_27.3_24V669_OS.dmg` (10.7 GB raw APFS restore image, mounted read-only).
Companion metadata: `Restore.plist`, `SystemVersion.plist`, `BuildManifest.plist` in `homeview-firmware/`.
Every machine-readable claim in this document is reproducible with the tools in `RE/tools/`; the extracted evidence lives in `RE/data/`.

---

## 1. Evidence base & numbers

| Artifact | Count | Where |
|---|---|---|
| Installed applications (`.app`) | **82** | `RE/data/inventory.json` |
| App extensions (`.appex`, all subsystems) | **161** | `RE/data/inventory.json` |
| WidgetKit / Chrono extensions | **10** | `RE/data/widgets.json` |
| Ambient poster / face providers | **10** (Home Modular, Home Cameras, Calendar, Weather, Snoopy, Fade, Dimensional Analog, Simple Clock, Simple Digital, Responsive Art) | `RE/data/faces.json` |
| Material recipes + visual style sets | **119** files, **10** distinct 3×4 color matrices | `RE/data/materials.json` |
| CoreAnimation `.caar` / `.ca` archives | **166** files, **10,308** decoded animation entries | `RE/data/animations.json` |
| Metal libraries profiled | **9** | `RE/data/metallibs.json` |
| Standalone Mach-O binaries scanned (`dyld_info -objc`) | **234** binaries, **2,183** classes | `RE/data/objc_classes.json` |
| Localized English string tables | 24 bundles | `RE/data/localization.json` |

**Companion dossiers (deeper passes).** `RE/analysis/FRAMEWORKS.md` documents 22 shared-cache dylibs extracted with `ipsw dyld extract --slide --objc` (`RE/dsc/`), ObjC metadata, disassembly addresses and exact `.caar` state geometry; `RE/analysis/BEHAVIOR.md` catalogues verified config/behavior facts and explicitly marks unproven items; `RE/analysis/ASSETS.md` documents the `CUICatalog` extractor and the 3,585-file / 541 MB asset tree in `RE/assets/firmware/`; `RE/analysis/caar/` holds 95 decoded CoreAnimation archives + 78 CAML bundles; `RE/analysis/shaders/` holds Metal IR inventories and pseudo-source; `RE/analysis/strings/` holds per-binary string dumps.

**Method.** Binary plists and `NSKeyedArchiver` CA archives were decoded with Python `plistlib`; CoreAnimation CAML packages were parsed as XML (`<caml>`); Mach-O class surfaces came from `dyld_info -objc`; Metal library entry-point candidates and uniform struct names were recovered from the `__GPU_METADATA` / symbol strings in each `default.metallib`; asset catalogs were inventoried with Apple's `assetutil --info`. Framework code itself lives in the compressed arm64e dyld shared cache (~4 GB across `.dyld_shared_cache_arm64e` slices), which is why framework behavior is evidenced through resources, metallibs, recipes, localized strings, and the standalone apps/extensions that link against them.

**Honest limits.** No runtime trace of the physical HomeView was available. Selected shared-cache functions and Metal shader AIR were analysed (`FRAMEWORKS.md`, `RE/analysis/shaders/`), but not every function in every framework is fully reversed; the shaders in `Shaders/HVShaders.metal` are clean-room implementations matching the exposed shader entry points, uniform fields, decoded constants, material recipes, and observed output. Spring constants, face styles, widget inventory, localized labels, and color matrices are exact extractions. App UI source is UIKit/ObjC reconstruction, not Apple's SwiftUI source.

---

## 2. Hardware & OS identity

| Field | Value | Source |
|---|---|---|
| ProductVersion / Build | **27.3 / 24V669** (Apple TVOS train) | `SystemVersion.plist` |
| Product types | `HomeAccessory17,1`, `HomeAccessory17,2` | `Restore.plist` |
| Boards / SoC | `j490ap`, `j491ap` — `t8140`, CPID `0x8140` | `Restore.plist` |
| Display | Square wall panel, **544×544 pt** logical (1088×1088 px @2x), continuous-curvature corner radius | Poster/layout resources, marketing specs |
| Input | Touch wall display, far-field mics, Face ID-class private camera sensor (`Cerberus`) | App bundles, strings |
| Identity | Marketing name **Apple HomeView**; HomePod-class wall display with acoustic system | Localization, product metadata |

The logical 544 pt square is the design canvas preserved by `HVSandwichShellViewController` (`HVNativeStageSize = 544`).

---

## 3. System architecture: who runs the screen

### 3.1 Launch daemons / angels observed

| Service | Plist | Role inferred from resources / linked bundles |
|---|---|---|
| `com.apple.BreadBoard` | `LaunchDaemons/com.apple.BreadBoard.plist` | SpringBoard equivalent. `BreadBoard.app` declares `UIApplicationSupportsAlwaysOnDisplay`, `UIApplicationSceneManifest`, `FBDisplayManagerTransformer = BBDisplayTransformer`; shells the ambient home screen. |
| `com.apple.chronod` | `LaunchDaemons/com.apple.chronod.plist` | Chrono timeline/relevance daemon hosting widget extensions. |
| `com.apple.homed` | `LaunchDaemons/com.apple.homed.plist` | HomeKit data model for Home.app / HomeFace / HomeWidgetTV. |
| `com.apple.userprofilesd` | `LaunchDaemons/com.apple.userprofilesd.plist` | Multi-user profiles (`UserProfilesModel-Pebble.momd`). |
| `com.apple.SoundScapes` | `LaunchDaemons/com.apple.SoundScapes.plist` | Ambient soundscapes playback service. |
| `com.apple.pebbleplaysyncd` | `LaunchDaemons/com.apple.pebbleplaysyncd.plist` | Template playback sync (PebblePlayApp). |
| `com.apple.PosterBoard` | `LaunchAngels/com.apple.PosterBoard.plist` | Poster/face selection and rendering host. |
| `com.apple.pebblenowplaying` | `LaunchAngels/com.apple.pebblenowplaying.plist` | Now Playing system UI. |
| `com.apple.siri.PumpkinSiriSystemUI` | `LaunchAngels/com.apple.siri.PumpkinSiriSystemUI.plist` | Siri / Apple Intelligence edge glow overlay. |
| `com.apple.ProximityControlUI` | `LaunchAngels/com.apple.ProximityControlUI.plist` | Handoff shockwave / proximity banners. |
| `com.apple.campo` | `LaunchAngels/com.apple.campo.plist` | Siri AI app (bundle id `com.apple.campo`). |

### 3.2 The stacked "sandwich" UI model

HomeView is a single square display where every system surface is a full-stage slice that animates in with springs and scales the layer below. Reconstructed slices (implemented 1:1 in `HVSandwichShellViewController`):

| Slice | Surface | Firmware evidence | Replica class |
|---|---|---|---|
| 0 | **Ambient Face stage** (`PRPosterRoleAmbient`), horizontally paged faces | 10 poster providers in `RE/data/faces.json`; `WidgetFaceExtension` in `ExtensionKit` | `HVFaceViewController` deck + 11 face controllers |
| 0B | **Rushmore face switcher / customizer / gallery** at 0.78× corner zoom | `Rushmore.app`, `PosterBoard`, `PosterKit` `Compact Time Toggle.ca` | `HVRushmoreViewController` |
| 1 | **Charcuterie swipe-up App & Widget drawer** (greeting, Smart Stacks, Liquid Glass icons in Default/Dark/Clear/Tinted) | `Charcuterie.framework` recipes: `appDrawerBackground`, `userPickerMenu`, `labelVisibility`; classes `AppDrawerWidgetStackViewModel` referenced in strings | `HVAppDrawerViewController` + `HVWidgetStackView` |
| 2 | **Full-screen apps** (launch from drawer/widgets) | 82 apps, 10 widget extensions, standalone Swift apps | `HVAppHostViewController` + 25 apps (11 native in `HVNativeApps.m`, rest in host) |
| 3 | **CupBoard swipe-down Control Center** (brightness/volume sliders, Wi-Fi, Silent Mode, user pill, handoff, interruptor, settings) | `CupBoard.app`, `Charcuterie/controlCenter.materialrecipe`, `Brightness.caar`, `Volume.caar`, `Mute.caar` | `HVCupBoardViewController` + `HVVerticalGlassSlider` |
| 4 | **Top Live Activity pill** (Timers, Check In, Music, Soundscapes, Cooking) | `ActivityKit`, `PebbleNowPlaying`, `NowCooking` LiveActivity view models, `PebbleNowPlaying/*.caar` | `HVLiveActivityPillView` |
| 5/8 | **Handoff shockwave + notification banner** | `ProximityControlUI` (`ShockwaveViewModel`, `ShockwavesContainerViewModel`, `BannerPresentable`) | `HVHandoffAndBannerLayer` |
| 6 | **Siri / Apple Intelligence perimeter wave + orb** | `PumpkinSiriSystemUI.app`, `DesignLibrary.framework` (`SiriEffectUniforms`, `siriEffect`), `Siri AI.app` (`com.apple.campo`) | `HVSiriOverlayView` |
| 7 | **Cerberus face recognition & privacy shroud** | `Cerberus.app` (`CerberusPickerViewModel`, `SwirlRenderer`, `PrivateMetalRenderer`, `PerceptionBrightnessMonitor`), app strings "Recognition Required", "Too Dark", "Who is using…" | `HVCerberusShroudView` |
| 9 | **System chrome**: privacy green/orange dot, home affordance, red night mode, page dots | `Timers.app` class `RedModeTrait` / `RedModeCustomColorTrait`; `ProgressUI`/system privacy indicators; `home_affordance_base` | Shell properties |

### 3.3 Window / layer order (back → front)

```
0. Physical display (square 544pt, continuous-curved active area)
1. Wallpaper / face plate            (original HomeFace Assets.car 1088×1088 PNGs; HVMetalWallpaperView GPU silk fallback)
2. Ambient face content              (HVFaceViewController: glass tiles / widgets / shaders)
3. Paged face scroll + page dots
4. Space-scaled backdrop layers      (CoreMaterial materialFiltering → colorMatrix/blur/luminance)
5. Liquid Glass surfaces             (HVLiquidGlassView CAMetalLayer: SDF, refraction, 7-tap CA, edge bleed, rim)
   ├─ face tiles & widget stacks
   ├─ app icons / drawer cards
   └─ CupBoard tiles/sliders & Live Activity pill
6. Frosted overlay chrome            (drawer/Control Center blur, banners, modals)
7. Slice overlays                    (drawer, CupBoard, Rushmore, Widget Gallery, App host, Siri, Cerberus, Handoff)
8. Top Live Activity pill
9. Privacy indicator dot, red-night optical tint, bottom home affordance
```

### 3.4 Key apps and what their own binaries reveal

Classes below are selected from `RE/data/objc_classes.json` (full lists there).

- **CupBoard.app** — `ControlCenterModel`, `BrightnessController`, `VolumeController`, `SilentModeController`, `WiFiStateController`, `MicModeModuleViewModel`, `VideoEffectsModuleViewModel`, `CCPresentationState`, `NoticeModel`. Resources: `Brightness.caar`, `Volume.caar`, `Mute.caar` (+ RTL / IncreasedContrast variants), `controlCenter` / `userPickerMenu` / `appDrawerBackground` recipes.
- **Timers.app** — `TimerModel`, `GlobalTimerManager`, `TimerObservableModel`, `StylingModel`, `RedModeTrait`, `RedModeCustomColorTrait`; widget ext `TimersWidgetExtension` (`.appex`) with `WidgetTimerManager`; resource `TimerFiringBackground`.
- **Alarms.app** — `AlarmModel`, `GlobalAlarmsManager`, `ObservableAlarmViewModel`; `AlarmWidget.appex`.
- **World Clock.app** — `WorldClocksCityModel`, `WorldClocksManagerModel`, `WorldClocksMapViewModel`, `CoreLocationController`; `WorldClockWidget.appex` (`WorldClockSingleProvider`, `WorldClockMultiProvider`).
- **Weather.app / ClimateProxy** — `MainViewModel`, `NextHourPrecipitationDetailViewModel`, `HumidityViewModel`, `ChartViewModel`, `SunriseSunsetChartBackgroundModelFactory`; faces: `WeatherFace.appex` (`FaceTwelveHourForecastViewModel`, `FaceDailyForecastViewModel`, `FaceAutomaticCycleViewModel`, `FaceNextHourPrecipitationViewModel`); widget `WeatherWidget.appex` (`LargePrecipitationViewAttributesFactory`, `MoonComplicationTimelineProvider`); `weather-material.materialrecipe`.
- **Home.app** — `DashboardViewDeepLinkHandler`, `CameraDetailsViewDeepLinkHandler`, `AccessoryControlDeepLinkHandler`, `RoomDeepLinkHandler`; faces `HomeFace.appex` (`HomePosterConfiguration`, `AnalogClockHandsView`, `CellSelectionModel`, `HomePosterExtensionRenderingController`, `HomePosterExtensionEditingController`) and `CameraFace.appex`; widget `HomeWidgetTV.appex`; `HomeAccessoryControlUI.framework/default.metallib` (gradient spectrum shader).
- **CalendarPebble.app** — `DayViewModel`, `DayScrubberModel`, `EventLoader`, `LocationViewModel`, `ParticipantViewModel`; `CalendarPosterExtension.appex`; `CalendarWidgetExtension.appex`.
- **Music / Podcasts / Soundscapes / NowCooking** — `SoundScapesApp.PlayerViewModel`, `SoundScapesWidget.NowPlayingDataProvider`; `NowCooking` live-activity view models; `MusicWidgets.NowPlayingDataProvider`, `TopChartsWidgetDataProvider`; `PebblePodcastsWidgetExtension`; `PebbleNowPlaying.framework` class surfaces in shared cache; `MusicUI`, `MediaCoreUI` animation archives.
- **Check In.app** (`com.apple.checkin`) — `CheckInManager`, `CheckInAppStateController`, `LiveActivityManager`.
- **Intercom.app** — `AnnounceController`, `AnnounceHelper`, `AnnouncePlaybackManager`, `AudioCaptureManager`, `AudioNormalizer`, `HomeKitController`, `MessageCaptureController`; localized failure states (`failureNoHomepod`, `failureRecipientsAnnouncementsDisabled`, …).
- **FindMy.app**, **Messages.app**, **MobileSafari.app**, **FaceTime.app**, **Sing.app**, **TVMirror.app** — all present as real apps in `/Applications`; the replica gives each a dedicated native controller.
- **Cerberus.app** — recognition/identity flow, with `PrivateMetalRenderer`, `SwirlRenderer`, `GlowPulseViewModel`, `PerceptionBrightnessMonitor`, `BrightnessRampingCoordinator`; localized strings cover dark-room illumination, profile picker, and personal-device confirmation.
- **ProximityControlUI.app** — `ShockwaveViewModel`, `ShockwavesContainerViewModel`, `HandoffUICoordinator`, `HandoffHintNoticePresentable`, `BannerPresentable`.
- **PumpkinSiriSystemUI.app** — `NoticeModel`, `ConnectionListener`, `SiriTTSSessionManager`, asset-download presenters.
- **SetupBackground.app** — `VideoManager`, `VideoPlayerLayerView`, `WindowReader.CallbackView`, `BlackOverlayListener` → aerial video wallpaper with boundary observers.
- **PebbleSettingsApp.app** — localization surface for the real Settings app: "Adaptive Display", "Add User", "AirPlay & Continuity", recognition limits ("Only six people can be set up…"), etc.

---

## 4. Liquid Glass & the CoreMaterial system

Apple's deployment on HomeView is **CoreMaterial** (`materialSettingsVersion: 2`) plus **QuartzCore**'s `CAMetalLayer` glass pipeline. 119 recipe/style files were extracted verbatim to `RE/data/materials.json`.

### 4.1 Recipe schema

`*.materialrecipe` is a binary plist with:

```
materialSettingsVersion = 2
baseMaterial.materialFiltering = {
    backdropScale, blurRadius, blurAtEnd, zoom,
    saturation, brightness,
    luminanceAmount, luminanceValues[4],
    colorMatrix { m11 m12 m13 m14 m15  m21 ... m45 },
    averageColorEnabled, variableBlurInputMaskName
}
baseMaterial.tinting = { tintAlpha, tintColor { red/green/blue/alpha or white } }
styles = { fill: "<visualstyleset>", stroke: "<visualstyleset>" }
```

`*.descendantrecipe` patches an `ancestorRecipe` via `descendantDescription.baseMaterial...` (e.g. `homeScreenOverlayLibrarySearch` sets `brightness = -0.025` over `homeScreenOverlay`; `activityAmbientBackground` sets `zoom = 0.10`).
`*.visualstyleset` / `*.descendantstyleset` define named style layers (`fill`, `stroke`, `moduleRuleOnDark`, `platterVibrantShadowLight`, …) using `vibrantColorMatrix`, `vibrantDark`, `plusD`/`plusL` compositing filters and tint colors.

### 4.2 Presets used by the replica and their exact recipes

| `HVGlassPreset` | Firmware recipe | blur | sat | brightness | luminance | notes |
|---|---|---|---|---|---|---|
| Clear | `CoreMaterial/platformContentGlass` | 45 | – | – | – | 3×4 matrix below; shader keeps LOD crisp for icons |
| Regular | `CoreMaterial/platformContentLight` | 30 | 1.5 | +0.10 | 0.75 · [0.90, 0.83, 0.925, 0.815] | `backdropScale 0.25`, `blurAtEnd` |
| Dark | `CoreMaterial/platformContentDark` | 30 | 1.5 | 0 | 0.75 · [0.16, 0.26, 0.10, 0.10] | |
| Tinted | `CoreMaterial/tintablePlatters` | 30 | 1.8 | 0 | – | |
| HomeTile | `CoreMaterial/platters` | 30 | 2.4 | 0 | 0.60 · [0.775, 0.85, 1.05, 0.94] | marketing "sculpted glass" tiles |
| ControlCenterTile | `Charcuterie/controlCenter` | 6 | – | – | – | dark matrix (see 4.3) |
| LiveActivityPill | `PebbleNowPlaying/nowPlayingPlatter` | 4 | 1.3 | +0.06 | – | `backdropScale 0.1` |
| HomeAffordance | `PosterUIFoundation/homeScreenLegibility` | 25 | – | – | – | 0.05 black tint |

Additional extracted recipes relevant to the shell: `appDrawerBackground` (30 / zoom 0.05 / contentGlass matrix), `appSwitcher` (12 / zoom 0.06), `homeScreenOverlay` (30 / zoom 0.05 / black tint α 0.25), `userPickerMenu` (15 / zoom 0.07), `dockDark` (30 / sat 1.6 / lum [0.29, −0.2, 0.375, 0.65]), `dockLight` (30 / sat 1.8 / +0.08), `folderDark`/`folderLight`, `knowledgePlatters`, `platformChromeDark/Light`, `platformContentGlassDarker/Lighter/UltraDarker`, `platformPinched`, `previewBackground`, `editingButtonLight/Dark`, `widgetGalleryPlatter*`, `platterFill*/platterStroke*`, `platformFill*/platformStroke*`.

### 4.3 Recovered 3×4 color matrices

**`platformContentGlass`** (also GlassDarker / GlassLighter / UltraDarker / `platformSelected` / `appDrawerBackground` / `platformDisabled`):

```
[ 0.921  -0.265  -0.027 | 0.235 ]   R'
[-0.079   0.735  -0.027 | 0.235 ]   G'
[-0.079  -0.265   0.973 | 0.235 ]   B'
```

**`Charcuterie/controlCenter`**:

```
[ 0.391  -0.029  -0.003 | 0.04 ]
[-0.008   0.371  -0.003 | 0.04 ]
[-0.009  -0.029   0.397 | 0.04 ]
```

**`modules`**: `[0.924, -0.175, -0.018, -0.061; -0.052, 0.801, -0.018, -0.061; -0.052, -0.175, 0.958, -0.061]`
**`moduleSelectedBackground`**: `[0.266, -0.215, -0.022, 0.97; -0.064, 0.115, -0.022, 0.97; -0.064, -0.215, 0.308, 0.97]`
**`submoduleBackground`**: `[1.394, -0.358, -0.036, 0.12; -0.106, 1.142, -0.036, 0.12; -0.106, -0.358, 1.464, 0.12]`
**`knowledgePlatters`**: `[0.921, -0.451, -0.087, 0.659; -0.229, 0.700, -0.088, 0.659; -0.230, -0.450, 1.063, 0.659]`
**`knowledgePlattersDark`**: `[1.050, -0.084, -0.016, 0.095; -0.042, 1.009, -0.016, 0.095; -0.043, -0.083, 1.076, 0.095]`
**`modulesBackgroundSheer.descendant`** tint = RGB(0.518, 0.545, 0.584) at α 0.06; `blurRadius 10`, `saturation 1.45`, `zoom 0.01`.

`HVMaterialLibrary` loads all 119 recipes at launch from bundled `HVMaterials.json`; `HVMetalEngine` queries the preset's recipe for matrix/saturation/brightness/tint and applies them inside `hv_glass_background_sdf_all`.

### 4.4 QuartzCore glass Metal pipeline (from `QuartzCore.framework/default.metallib`)

Recovered entry points include:

```
glass_background_sdf_all_lpf/lph      glass_background_all_*       glass_background_re_*
glass_background_sdf_c/e/r/ce/cr/re/minimal_*   glass_background_minimal_*
glass_foreground_lpf/lph              glass_foreground_sdf_lpf/lph
backdrop_capture_compute_tile_lpf/lph downsample_blur_2/4_*      narrow_blur_11_compute(_final)
compute_simd_blur_{5,7,11,15,19,23,27}
chromatic_aberration_lpf/lph          chromatic_aberration_map_*
brim_init_lpf/lph  brim_jump_*  brim_outline_*  fc_backdrop_downsample  fc_backdrop_edge_clear
apply_apl_dimming_*  axial_shading_frag_*  asg_vert_*/asg_frag_*
```

Recovered uniform struct names: `GlassBackgroundUniforms`, `GlassBackgroundUniformsExt`, `GlassBackgroundUniformsSdf`, `GlassForegroundUniforms`, `GlassForegroundSdfUniforms`, `ChromaticAberrationUniforms`, `DownsampleBlurUniforms`, `NarrowBlurUniforms`, `ResolveBlurWeightUniforms`, `VariableBlurUniforms`, `BrimOutlineUniforms`, `SimpleRimUniforms`, `RimOutlineUniforms`, `SdfFragmentUniforms`, `BlurFillUniforms`.

Recovered field names include `blur_radius`, `max_blur`, `inner_refraction_amount`, `inner_refraction_inv_height`, `inv_refraction_height`, `aberration_amount`, `aberration_dir`, `aberration_offset`, `edge_bleed_blur_radius`, `bleed_cm0..2`, `bleed_darken`, `chroma_matrix`, `border_color`, `border_soft`, `border_width`, `alpha_threshold`, `alpha_smooth_threshold`, `blur_fill_{blur_radius,darken_opacity,enabled,lighten_opacity,normal_opacity}`, `dst_vertex_to_tex_offset/scale`.

The replica's `hv_glass_background_sdf_all` implements:
1. Continuous-curvature squircle SDF (quartic corner polynomial + circular blend).
2. Analytical Gaussian drop shadow via an ERFC minimax polynomial.
3. Dual-zone spherical dome lens refraction (`1 − sqrt(t(2−t))`), UV-space.
4. Adaptive mip-LOD Gaussian approximation (`log2(blurRadius)`), crisp near rim / soft in body.
5. 7-tap spectral chromatic aberration (3 positive + 4 negative spectral taps), plus pressed-lens chromatic boost.
6. Internal edge-bleed caustic sample (higher mip level, tinted + lifted).
7. CoreMaterial vibrancy/brightness filter, 3×4 color matrix, tint overlay.
8. Ring-shadow inner bezel depth.
9. Opposing Key + Fill specular rim highlights using the rational curve `r / (1 + amount(1−r))`, hairline Fresnel stroke, top dome gradient.
10. Interactive pressed-lens refraction + meniscus ring + touch glow (`pressAmount`, `touchUV`).
11. RedMode optical transform.
12. Preferred-preset parameterization (matrix, saturation, brightness, tint) from the 119-recipe library.

### 4.5 Other recovered Metal libraries

| Library | Recovered entry points / uniforms | Replica shader |
|---|---|---|
| `DesignLibrary/default.metallib` + `SiriWaveArchive.metallib` | `siriEffect`, `siriEffect_wave`, `siriEffect_fluidDots`, `wave`, `fluidDots`; structs `SiriEffectUniforms`, `SiriWaveUniforms`, `GlassGlowUniforms`, `FluidDotsUniforms`, `WaveUniforms`; fields `ringPositions`, `ringRadius`, `spectralRings`, `redChannelShift`, `greenChannelShift`, `pairOffset`, `pairSmoothness`, `highAberration/mid/low*`, `waveSaturation`, `bloom*`, `dotRadius`, `progress0..5` | `hv_siri_effect_fragment` (perimeter wave + orb) |
| `MaterialTimeKit/default.metallib` | `glassMaterialEmboss`, `glassMaterialSheen`, `glassMaterialSheenGradient`; fields `bevelWidth`, `bevelAlphaInnerProportion`, `specularEdgeHightlightBoxSearch`, `softenRadius`, `samplingVectors`, `springEnabled`, `positions`, `strength`, `showDebug`, `viewSize` | `hv_material_time_glass` (Photos face glass numerals) |
| `ClockFacePosters/DimensionalAnalogPosterExtension` | vertex `meshVertex`, fragment `meshFragment`; structs `FrameData`, `HandGeometryInfo`, `LightingInfo`, `ParallaxDepthInfo`, `ShadowData`, `BlendData`; fields `deboss*`, `handGlowColor1..3`, `handShadow{Start,End,Radius,Height}1..3`, `armWidth`, `ambientIBLCube`, `grainNormalMap`, `heightMap`, `handGeometryInfo` | `hv_fade_heightfield_fragment` + GPU heightfield dial texture |
| `ClockFacePosters/ResponsiveArtPosterExtension` | `fluidSimAdvect`, `fluidSimBoundaryVelocity`, `fluidSimBoundaryPressure`, `fluidSimDivergence`, `fluidSimVorticity`, `fluidSimVorticityConfinement`, `fluidSimJacobi`, `fluidSimJacobiPressure`, `fluidSimGradient`, `fluidSimTextureBoundaryGenerator`; arguments `ResponsiveArtDyeArguments`, `RampArguments`, `LimitArguments`, `ColorMatrixNodeShaderArgument` | 8-pass GPU Navier–Stokes in `HVFlowFaceVC` + `hv_flow_*` |
| `WeatherUI/ForegroundEffectShaders.metallib` | `droplets_fragment`, `frost_fragment`, `weather_material_match_fragment`, `simple_image_vertex`, `vertex_main`; struct `ForegroundEffectShaderParameters`; fields `dropletsRefractionStrength`, `dropletsStillDensity`, `dropletsMovingDensity`, `frostLayer1/2*`, `frostSpriteTexture`, `backgroundBlurTexture` | `hv_weather_atmosphere_fragment` |
| `WeatherUI/default.metallib` | `aegir_*` star/planet renderers, `aegir_saturn_*`, `NUNIAegir*`, `REVFX*` | used as weather-fragment reference |
| `HomeAccessoryControlUI/default.metallib` | vertex `vertexShader`/`vertexArray`, fragment `fragmentShader`; `FragmentShaderArguments` (`startColor`, `endColor`, `normalPos`, `fragmentShaderArgs`) — the `Spectrum::colorRGBAtPosition` gradient | spectrum gradient in accessory/tile detail views (legacy host) |

---

## 5. Animations: exact spring constants from `.caar` / `.ca`

166 archive files, 10,308 entries. The five most frequent spring tuples across the image:

| mass | stiffness | damping | occurrences | typical use |
|---|---|---|---|---|
| 2.0 | 300 | 50 | 2,598 | default UI spring (suggestion icon, drawer, widgets, NowPlaying) |
| 1.0 | 85 | 35 | 234 | gentle content transitions |
| 2.0 | 300 | 36 | 226 | CupBoard brightness/volume sliders, NowPlaying controls |
| 3.0 | 500 | 1000 | 192 | critically damped transitions |
| 2.0 | 300 | 35 | 188 | |

Key archives decoded in detail (`RE/data/animations.json → key_animations`):

| Archive | Observed animations |
|---|---|
| `CupBoard.app/Brightness.caar` | `bounds.size.height`, `bounds.size.width`, `position.x`, `cornerRadius`, `transform.scale.xy` — **m2 k300 d36, dur 1.0**; `position.y`, backgroundColor, vibrantColorMatrix — **m2 k300 d50, dur 0.8**; glyph scale **m2 k200 d20**; cubic ease `(0.25, 0.1, 0.25, 1)` 0.275s |
| `CupBoard.app/Volume.caar` | same m2 k300 d36 and d50 families; `bounds.size.height` peak **m2 k400 d39** |
| `CupBoard.app/Mute.caar` | bell/glyph shake springs **m2 k300 d25**, **m1 k800 d8**, **m1.6 k800 d5**, **m1.25 k300 d15** (dur 3.0 envelopes), 0.215s / 0.25s / 0.046s eased fades |
| `PebbleNowPlaying/PlayPauseStop.caar` | icon swap **m1 k845.74 d58.1632, dur 0.3175**; fade/scale **m2 k300 d30, dur 0.9975**; **m2 k300 d50, dur 0.8** |
| `PebbleNowPlaying/Skip.caar` | **m1 k617.051 d49.681, dur 0.3717**, **m1 k1574.62 d79.363**, **m1 k209.146 d13.785, dur 1.065**, rotation **m1 k114.887 d16.605**, strokeEnd 0.236s, **m2 k270 d36** |
| `PebbleNowPlaying/FFWD RWND.caar` | **m1 k845.74 d58.1632**, **m1 k1311.13 d72.4189, dur 0.255**, slide/opacity m2 k300 d30 / d50 |
| `PosterKit/Compact Time Toggle.ca` (CAML) | `Big`/`Small`/`Fill` layers; state `large`: `Fill.position.y`, `bounds.size.height`, `cornerRadius`, `Small.opacity=1`, `Big.opacity=0`; **CASpringAnimation m1 k300 d24 dur 0.6**; opacity fades 0.029 / 0.0248s |
| `SpringBoardHome/Icon Size Toggle.ca` | grid toggle spring **m1 k300 d24 dur 0.6**, opacity 0.029/0.025/0.027s |
| `SpringBoardHome/Dim Icon Asset.ca` | **m1 k343.985 d37.0937, dur 0.497843** on position, cornerRadius, bounds, rotation |
| `SpringBoardHome/suggestion-icon.ca` | **m2 k300 d50 dur 0.8**; tiny critical micro-springs **m1 k852559 d1846.68 dur 0.01** |
| `SpringBoardHome/ranking-icon.ca` | **m1 k124.3 d12.61 dur 1.179**, **m1 k157 d10 dur 1.454**, **m1 k1145.1 d67.68** |
| `PhotosPosterProvider/CreateAFaceShuffle.ca` | hue rotate + zPosition **m2 k300 d50, dur 4.0** |
| `SiriSetup/DisplayOverlay.ca` | 83 entries; dominant **m2 k300 d50 dur 0.8**; additional m2 k50 d20, m2 k35 d50, m2 k100 d24.04 |
| `SiriSetup/Press and hold.ca`, `Double Tap.ca` | **m2 k300 d50 dur 0.8**, tap pulse **m2 k3509.2 d167.55/171.59** |
| `MediaCoreUI/BouncyBars.caar` | 15 keyframe animations, 2.66s loop (equalizer bars) |

These exact tuples now drive `HVDesignTokens` (see `rushmoreZoomInSpring`, `playPauseSpring`, `skipSpring`, `sliderTrackSpring`, `sliderThumbSpring`, `sliderPeakSpring`, …).

---

## 6. Ambient faces (`PRPosterRoleAmbient`)

Extracted from `Info.plist` `PRStaticDescriptors` and extension resources (`RE/data/faces.json`):

| Provider (bundle) | Firmware display name | Styles / descriptors | Looks | Replica face |
|---|---|---|---|---|
| `com.apple.Home.HomeFace` | Home Modular | 5 static installers, all `style: threeColumnSixItems`, `background: material1..4`, `colorLook.glass`, 9 placeholder items each; cell count options documented as 4-tile 2×2, 6-tile hero (1 large + 5 small), 9-tile 3×3 | 5 material backgrounds | `HVHomeModularFaceVC` (4 / 6-hero / 9) |
| `com.apple.Home.CameraFace` | Home Cameras | 1-up / 2-up / 4-up; strings "Backyard", "LIVE", "Select Cameras", "No Cameras" | camera sets | `HVHomeCamerasFaceVC` |
| `com.apple.weather.face` | Weather | `Daily Details`, `Hourly Forecast` ("Conditions for the next 12 hours"), `Daily Forecast` ("Conditions for the next four days"), Complication; Data points: Feels Like, Humidity, Air Quality/AQI, UV Index/UVI, Sunrise, Sunset, High/Low, precipitation chance | live condition + Sunny / Partly Cloudy / Rain / Frost-Snow / Clear Night | `HVWeatherFaceVC` |
| `com.apple.CalendarPebble.CalendarPosterExtension` | Calendar | 4 default descriptors: `style: month`, `background: dynamic`, header `dateFormat: E h:mm`, typefaces `newYork`, `soft`, `stencil`; colors Red-Blue, Neon-Blue, Blue-Orange, Orange-Purple | matches + `Obsidian & Coral`, `Cobalt Paper` | `HVCalendarFaceVC` |
| `com.apple.WatchFacesWallpaperSupport.SnoopyPoster` | Snoopy | 14 looks (`LOOK_NEWSPAPER`, `MIDNIGHT INK`, `DOG HOUSE RED`, `BLANKET BLUE`, `WOODSTOCK YELLOW`, `BEACH TEAL`, `CAMPFIRE ORANGE`, `GREAT PUMPKIN`, `LUCY BLUE`, `LUNAR LAVENDER`, `PEPPERMINT PATTY`, `SCOUT GREEN`, `SUNSET PINK`, `VIOLET GRAY`, + `SUNDAY SURPRISE`); 100+ pepto `suppertime_*.plist` scene scripts with localized VO descriptions | 14 looks, scene gag library | `HVSnoopyFaceVC` |
| `com.apple.ClockFacePosters.DimensionalAnalogPosterExtension` | Fade | Style/Dial/Color edit modes; 3D `.obj` hands (`HourHandNew.obj`, `MinuteHandNew.obj`, `SecondHandNew.obj`, `CenterPost.obj`) | 65 localized look options across 13+ color pairs, each Light/Dark | `HVFadeFaceVC` (GPU heightfield) |
| `com.apple.ClockFacePosters.SimpleClockPosterExtension` | Analog | Styles: Ticks, Modern, etc.; 76 look options | 8 curated in replica | `HVAnalogFaceVC` |
| `com.apple.ClockFacePosters.SimpleDigitalPosterExtension` | Digital | Styles Stacked / Inline / Top / Middle / Bottom; typefaces Classic/Modern/Rounded; 31 look options | 8 curated in replica | `HVDigitalFaceVC` |
| `com.apple.ClockFacePosters.ResponsiveArtPosterExtension` | Flow | `face.json` Hermite color ramps; PatchworkScenes Navier–Stokes kernels; `gallery_placeholder.heic` | 6 curated ramps (Pink & Blue, Purple & Aqua, Silver, Space Gray Dark, Rose Dark, Starlight) | `HVFlowFaceVC` (8-pass GPU sim) |
| `com.apple.ContactsUI.MonogramPosterExtension` | Monogram | contact monogram face | – | placeholder/monogram look not separately exposed |
| `WidgetFaceExtension` (ExtensionKit) | Modular | 2×2 interactive Smart Stacks; strings document widget gallery, editing, Suggested Widgets | 8 modular themes | `HVModularFaceVC` |
| `PhotosClockPoster` (ExtensionKit) | Photos | Depth-effect glass numerals over photos, shuffle (`CreateAFaceShuffle.ca`, 4.0s spring), Memories | 4 procedural photo looks | `HVPhotosFaceVC` (MaterialTimeKit glass numerals) |

---

## 7. Widgets (`com.apple.widgetkit-extension`)

### 7.1 Exact widget extensions on disk (`RE/data/widgets.json`)

| Extension | Bundle identifier | Host app | Notable class surface / strings |
|---|---|---|---|
| `AlarmWidget` | `com.apple.mobiletimer.Alarms.AlarmWidget` | Alarms.app | `AlarmDataProvider`, `DateTimeProvider`, `WidgetUtilities`; styles `CAPSULE`, `FULLSCREEN`; strings Add/Edit/Delete Alarm, Repeat days, "No Alarms Set" |
| `TimersWidgetExtension` | `com.apple.mobiletimer.TimersWidget` | Timers.app | `WidgetTimerManager`, `StylingModel`, `Formatter`; `ROUND`, `PLATTER`, `CAPSULE`, `FULLSCREEN`; Pause/Resume, All Timers, auto-pause media option |
| `WeatherWidget` | `com.apple.weather.nonPersonal.widget` | ClimateProxy.app | `LargePrecipitationViewAttributesFactory`, `MoonComplicationTimelineProvider`, `CurrentObservationViewAttributesFactory`, `RefreshPolicyProvider` |
| `CalendarWidgetExtension` | `com.apple.CalendarPebble.nonPersonal.CalendarWidgetExtension` | CalendarPebbleNonPersonal.app | calendar widgets |
| `HomeWidgetTV` | `com.apple.Home.HomeWidgetTV` | Home.app | accessories/scenes/cameras |
| `MusicWidgets` | `com.apple.Music.nonPersonal.MusicWidgets` | MusicNonPersonal.app | `NowPlayingDataProvider`, `TopChartsWidgetDataProvider` |
| `PebblePodcastsWidgetExtension` | `com.apple.podcasts.nonPersonal.widget` | PodcastsPebbleNonPersonal.app | now playing + queue |
| `SoundScapesWidget` | `com.apple.SoundScapesApp.SoundScapesWidget` | SoundScapesApp.app | `NowPlayingDataProvider` |
| `StocksWidget` | `com.apple.stocks.widget` | SymbolProxy.app | `LocalWatchlistViewModelService`, `HeadlineViewModelService`, `DemoTimelineManager`, watchlist symbols, sparklines |
| `WorldClockWidget` | `com.apple.mobiletimer.WorldClocks.WorldClockWidget` | World Clock.app | `WorldClockSingleProvider`, `WorldClockMultiProvider`, `WorldClockBaseProvider` |

### 7.2 Replica widget inventory — 21 live `HVWidgetView` kinds

`widgets.json` only lists extensions; app-level Chrono sources also exist (`WeatherFace` complication data, `HomeWidgetTV`, `NowCooking` / Check In live activities, `Reminders`, `CalendarWidget`). The replica implements every extension family plus adjacent system surfaces:

| # | Kind | Extension origin | Interactive action |
|---|---|---|---|
| 1 | Calendar Date | CalendarWidget / CalendarPoster | deep link to Calendar |
| 2 | Calendar Month | CalendarWidget | month grid, deep link |
| 3 | Analog Clock | World Clock / HomeFace clock | live ticking dial |
| 4 | Digital Clock | World Clock / Clock faces | live seconds |
| 5 | World Clock | WorldClockWidget | timezone-aware analog dial |
| 6 | Weather Forecast | WeatherWidget | current temp + hi/lo |
| 7 | Weather Details | WeatherWidget | AQI, humidity, UV, wind |
| 8 | Sunrise & Sunset | WeatherWidget / WeatherFace | sunrise, sunset, moon phase |
| 9 | Home Accessory | HomeWidgetTV | inline toggle accessory |
| 10 | Timers | TimersWidgetExtension | color ring, Start/Pause inline |
| 11 | Alarms | AlarmWidget | next alarm, Enable/Disable inline |
| 12 | Music Now Playing | MusicWidgets | Play/Pause inline |
| 13 | Podcasts | PebblePodcastsWidgetExtension | Play/Pause inline |
| 14 | Soundscapes | SoundScapesWidget | Play/Pause ambient scene |
| 15 | Stocks | StocksWidget | sparkline, symbol, price, % change |
| 16 | Reminders | Reminders / Chrono | Complete/Undo inline |
| 17 | Check In | Check In.app LiveActivityManager | Start/Cancel live countdown |
| 18 | Intercom | Intercom.app AnnounceController | broadcast quick announcement |
| 19 | Home Scene | HomeWidgetTV scenes | Run/Turn off scene |
| 20 | Precipitation | WeatherWidget `LargePrecipitationView` | 6-column next-hour chance bars |
| 21 | Camera | HomeWidgetTV / CameraFace | live gradient preview + timestamp |

Organized into **4 Smart Stacks** on the Modular face (swipe vertically) and **2 Smart Stacks + 25 app icons** in the Charcuterie drawer. Long-press empty Modular face space or tap `Widgets` in Rushmore/drawer opens `HVWidgetGalleryViewController`: category filter (All / Home / Time / Weather / Media / Info), 21 live previews, full-size Liquid Glass preview, `Add Widget` (prepends to Modular stack or drawer stack) and `Open App`.

---

## 8. Localization evidence highlights

`RE/data/localization.json` holds full English tables for 24 bundles. Useful verbatim product behavior:

- **CupBoard**: "Silent Mode", "Wi-Fi", "Intercom", "Center Stage", "Mic Mode" (Automatic / Voice Isolation / Wide Spectrum), "Video Effects" (Portrait / Studio Lighting / Reactions / None), "Lock Sensitive UI", "Ping companion", "Open Settings".
- **Cerberus**: "Recognition Required", "Who is using %@?", "Too Dark" → "will temporarily increase the brightness of the screen to help illuminate your face", "Use Personal Device", "Confirm Your Identity to Open %@", "No profiles found".
- **WeatherFace**: "Conditions for the next 12 hours", "Conditions for the next four days", "Suggested Details", "Info customization not available for this style."
- **HomeFace**: layout help text ("6-tile layout. One large tile is in the top-left corner, and five smaller tiles are arranged along the bottom and right…"), "Backgrounds are not available when modules are in color.", scenes ("Good Morning", "Good Night"), accessory kinds (Lock, Garage Door, Fan, Thermostat, Cameras, Intercom).
- **PebbleSettingsApp**: "Adaptive Display" ("Adjust display text based on how near people are, and allow display faces to subtly react to motion, gaze, and lighting."), user limit six, AirPlay modes Never / Ask / Everyone / Only Home Members.
- **NowCooking**: "Continue Step %lld of %lld", "This is the Now Cooking app, not the Live Activity."

---

## 9. Reimplementation mapping (iOS 17, Objective-C + Metal)

| Firmware concept | Clean-room iOS 17 implementation |
|---|---|
| BreadBoard + Charcuterie slice compositor | `Shell/HVSandwichShellViewController.m` |
| Rushmore switcher | `HVRushmoreViewController` (`Shell/HVShellOverlays.m`) |
| App/Widget drawer | `HVAppDrawerViewController` (`Shell/HVShellOverlays.m`) |
| CupBoard Control Center | `HVCupBoardViewController` + `HVVerticalGlassSlider` |
| Chrono widgets + Smart Stacks | `Widgets/HVWidgetSystem.m` (21 kinds), `Widgets/HVWidgetGalleryViewController.m` |
| Poster faces | `Faces/HVPrimaryFaces.m`, `Faces/HVShaderClockFaces.m`, base in `Faces/HVFaceBase.m` |
| CoreMaterial recipes | `Core/HVMaterialLibrary.{h,m}` + bundled `HVMaterials.json` (119 files) |
| QuartzCore glass pipeline | `Shaders/HVShaders.metal` → `hv_glass_background_sdf_all` driven by `Core/HVLiquidGlassView.m` / `Core/HVMetalEngine.m` |
| CA spring animations | `Core/HVDesignTokens.{h,m}` exact tuples |
| Native apps (Intercom, Check In, FaceTime, Find My, Messages, Photos, Cameras, Sing, TV, Mirror, Safari) | `Shell/HVNativeApps.{h,m}` + `HVAppHostViewController` routing |
| Legacy host apps (Timers, Alarms, World Clock, Weather, Home, Calendar, Reminders, Stocks, Music, Podcasts, Soundscapes, Now Cooking, Settings) | `HVAppHostViewController` (`Shell/HVOverlaysAndApps.m`) |
| Check In + Intercom + scenes/camera/precip data | `Core/HVDataEngine.{h,m}` |
| Live Activities, Siri, Cerberus, Handoff/banner, privacy dot, RedMode, home affordance | `Shell/HVOverlaysAndApps.m` + shell |
| Metal library verification | `build.sh` compiles `HVShaders.metal` on the Apple GPU; `Tools/shader_preview.m` renders 8+ offscreen shader previews |

### Build & verify

```bash
cd HomeViewOS17
./build.sh                       # arm64-apple-ios17.0, ARC, codesign, Metal GPU compile check
clang -fobjc-arc -framework Foundation -framework Metal -framework CoreGraphics -framework ImageIO \
      -framework UniformTypeIdentifiers Tools/shader_preview.m -o build/shader_preview
./build/shader_preview Shaders/HVShaders.metal build/previews
python3 RE/tools/extract_firmware.py --firmware <mounted_image> --metadata ../homeview-firmware --out RE/data
python3 RE/tools/extract_objc_classes.py --firmware <mounted_image> --out RE/data/objc_classes.json
```

### iOS 17 fidelity boundaries

- iOS 17 has no public API for arbitrary CoreMaterial matrices or variable-radius backdrop blur. `HVLiquidGlassView` therefore renders its own Metal glass over a shared live mipmapped stage texture instead of using `UIVisualEffectView`; it reads real recipe values for matrix/saturation/brightness/tint.
- HomeKit / WeatherKit data is live where possible (HomeKit bridge opt-in in legacy Settings; Open-Meteo weather fetch with graceful offline seed) and richly mocked otherwise.
- Home Modular wallpapers, reticles, clock art, the garden camera still, and 105 UI/Intercom sounds are **original firmware resources** bundled from `App/Resources` (`Core/HVFirmwareAssets`, `Core/HVFirmwareSound`). Camera motion, Photos memories, and Snoopy scenes remain procedural Metal/CoreGraphics.
- CupBoard brightness, volume and mute vector glyphs are rebuilt from the `Brightness.caar`, `Volume.caar`, `Mute.caar` state machines (`Core/HVControlGlyphs`), including the exact mass/stiffness/damping tuples per state transition.
- Original app icons (`Icons/`), SnoopyPoster animation frames + date masks (`SnoopyPoster/`, 308 files), WeatherFace stills and condition glyphs (`Weather/`, 21 files), firmware fonts and HomeFace glass press/release samples are bundled under `App/Resources` (658 files, 152 MB). The app icons are painted by `HVLiquidGlassView.iconImageResource`; WeatherFace renders and Snoopy frame state machine are live in their faces; glass button sounds, notification/timer sounds and SoundScapes recordings are live; firmware fonts remain staged for future typography passes.
- Firmware binaries are stripped/shared-cache hosted; no source code from Apple is reused.

---

# ADDENDUM (second reverse-engineering pass)

A deeper pass extracted the shared dyld cache with symbols (`ipsw dyld extract --slide --objc`), decoded every
`NSKeyedArchiver` `.caar` and XML CAML archive into full layer/state/transition graphs, extracted the Apple AIR
bitcode from `.metallib` files and disassembled it to LLVM IR with `llvmlite`, and extracted all HomeView-relevant
`Assets.car` catalogs, audio, video, fonts and animation packages. The detailed, evidence-cited reports are:

- `RE/analysis/FRAMEWORKS.md` — CAAR/CAML layer geometry + states + transitions (CupBoard Brightness/Volume/Mute, NowPlaying, SpringBoardHome, PosterKit, Cerberus, ProximityControl shockwave 1088×1088), CoreMaterial disassembly (filter order, recipe parsing, interpolation math), CupBoard/Charcuterie/Rushmore/PosterBoard/PosterKit/PebbleUI class surfaces, standalone app binary analysis.
- `RE/analysis/SHADERS.md` + `RE/analysis/shaders/` — recovered AIR `*.ll` (116 modules), pseudo-code, exact uniform structs/offsets from `!air.struct_type_info`, and recovered Metal (`recovered_quartzcore_glass.metal`, `recovered_materialtimekit.metal`, `recovered_misc.metal`).
- `RE/analysis/BEHAVIOR.md` — verified display/canvas facts, poster descriptors, widget kinds, 111 English string tables, launchd plists, Setup flow, and corrections to first-pass claims.
- `RE/analysis/ASSETS.md` + `RE/assets/firmware/` — 65 `Assets.car` catalogs, 3,585 files (HomeFace wallpapers/thumbnails/reticles/clock masks/48 WAV sounds, CameraFace Backyard, Weather face art/glyphs, Snoopy 187 scene scripts + real sprite frame sequences, SoundScapes audio, HomeUICommon icons, app icons, fonts, J490 setup media, CA packages).
- `RE/analysis/caar/` — 95 decoded `.caar`/`.ca` JSON graphs + 78 CAML bundles + decoders.
- `RE/analysis/screenshots/` — simulator captures after integrating the recovered evidence.

### Corrections to first-pass statements

| First-pass claim | Correction (evidence in BEHAVIOR.md §8) |
|---|---|
| 161 app extensions | **259** `.appex` directories (37 under Applications, 222 under System/Library) |
| 10 ambient poster providers (with "Fade" and "Dimensional Analog" separate) | 16 `posterkit.provider` providers, **12** declaring `PRPosterRoleAmbient`; Fade = display name of `DimensionalAnalogPosterExtension`; Monogram/Avatar are IncomingCall-only; CameraFace is Ambient-capable but absent from `AmbientHostConfigurationProvider`'s 10-extension host list |
| Corner radius 86 pt / fixed logical square | **No numeric corner radius exists anywhere in resources** (only generic continuous-corner APIs); 1088×1088 px and 544×544 pt are verified |
| 10,308 animation entries across 166 files; springs | Verified; full layer trees/states/transitions now decoded (caar JSON) |
| Snoopy 14 looks incl. "Midnight Ink" | **No "MIDNIGHT INK"**; real keys: `LOOK_NEWSPAPER, LOOK_BLANKETBLUE, LOOK_DOGHOUSERED, LOOK_WOODSTOCKYELLOW, LOOK_BEACHTEAL, LOOK_CAMPFIREORANGE, LOOK_GREATPUMPKIN, LOOK_LUCYBLUE, LOOK_LUNARLAVENDER, LOOK_PEPPERMINTPATTY, LOOK_SCOUTGREEN, LOOK_SUNDAYSURPRISE, LOOK_SUNSETPINK, LOOK_VIOLETGRAY`; 187 `suppertime_*.plist` (not 100+) |
| Calendar looks "Obsidian & Coral", "Cobalt Paper" | Unsupported; 12 palettes in `CalendarPosterExtension/colors.json` (`Blue-Orange, Mauve, Mocha, Neon-Blue, Orange-Purple, Red-Blue, Rose, Sage, Silver, Slate, SpaceGray, Starlight`) |
| CameraFace 1-up / 2-up / 4-up | Unsupported layout enum; only `layoutStyle`, `Backyard` art, `LIVE` strings |
| Digital "Stacked/Inline/Top/Middle/Bottom"; 31 looks | Layouts `largeStacked` (Stacked), `mediumTop`, `mediumMiddle`, `mediumBottom`; 24 look strings; fonts Classic/Modern/Rounded |
| Fade 65 looks / Analog 76 looks / Flow 6 ramps | Fade 63 `EDIT_OPTION_LOOK_*` strings across 21 `colors.json` looks; Analog 70 look strings across 8 color groups; Flow `face.json` has 90 `colorDefinitions` + cycles |
| Modular face "2×2 Smart Stacks, 8 themes" | Default descriptors = 4 widgets family 1 (Calendar Date, clock `com.apple.mobiletimer.datetime`, Calendar Month, Weather) = `fourUp`; 32 theme folders in `Colors` |
| Spoken shell layout/dimensions (544pt corner radius etc.) | 544×544 pt stage is evidenced; specific corner radius/paddings were clean-room choices; now Home Modular layout comes from `home_reticle_{4,6,9}slot.png` (margin 2/108, gap 4/108, radius 5/108) |

### What changed in the app as a result

- `Shaders/HVShaders.metal` gained the recovered QuartzCore pipeline (`hv_glass_qc_sdf_all`, structs `HVQCGlassParams`) and `HVLiquidGlassView` now renders through it; the Home Modular face feeds the real HomeFace wallpaper into the shared backdrop texture so glass refracts the actual displayed image.
- `Core/HVControlGlyphs.{h,m}` implements the decoded `Brightness.caar`, `Volume.caar`, `Mute.caar` rigs/state machines with exact spring tuples.
- `Core/HVFirmwareAssets.{h,m}`, `Core/HVFirmwareSound.{h,m}` + `App/Resources/` bundle original wallpapers, camera still, Snoopy frames/date masks, Weather art, app icons, HomeKit icons, fonts, UISounds, Intercom/SoundScapes/J490 setup audio.
- `Faces/*` now use real HomeFace wallpapers/reticle geometry/clock mask/HomeUICommon icons, real Snoopy frame animation + date masks + colors, real weather StandBy art, real photos, and palette/name data generated from firmware `colors.json`.
- `Shell/HVSetupViewController.{h,m}` adds a J490 Setup/onboarding flow using the original J490 product video, sounds and verbatim Setup strings.
- `Core/HVDesignTokens.{h,m}` contains firmware-derived palettes; `animateLayer:` applies real `CASpringAnimation` specs from decoded archives.

### Addendum 2 — function-level decompilation (Ghidra headless)

Two decompilation passes recovered the numeric layout/transition constants that exist only as immediates in
compiled arm64e Swift: `RE/analysis/decompiled/CONTROL_CENTER.md` (CupBoard `Metrics`, grid geometry, slider
style, state threshold tables, presentation state machine, rubber band/stretch/bounce formulas) and
`RE/analysis/decompiled/APP_DRAWER_RUSHMORE.md` (Charcuterie `AppDrawerGrid.Metrics`, transition thresholds and
springs, style-editor metrics; RushmoreFramework `FaceSwitcherZoomMode` scales, zoom/swipe/peek defaults, UI
button geometry). Raw decompiled C for the CupBoard binary (4,126 functions) is in
`RE/analysis/decompiled/cupboard/`. The Control Center, App Drawer, Style Editor, Rushmore face switcher and Add
a New Face gallery were rebuilt against those constants and the user-guide screenshots in
`../homeview-references/apple-screenshots/ug_*.png` (captures in `RE/analysis/screenshots/`).
