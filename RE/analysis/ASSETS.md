# Apple HomeView OS 27.3 (`24V669`) — Extracted Original Assets

Source: read-only mounted HomeView firmware image (`hv-os`, the same image catalogued in `RE/REVERSE_ENGINEERING.md`).
Extracted tree: `RE/assets/firmware/` — **≈ 541 MB, 3,585 files, 75 bundle folders** plus `sounds/`, `fonts/`, `videos/`, `Setup-J490/`, `SoundScapesVFXScenes/`, `AppIcons/`, `SFSymbols/`.
Machine-readable master manifest: `RE/assets/firmware/manifest.json` (per-bundle counts, byte sizes, sound/font lists).
Per-bundle metadata kept next to every extracted catalog:

| File in each bundle folder | Content |
|---|---|
| `assetutil_info.json` | Raw `assetutil --info Assets.car` JSON (every rendition, incl. Color components, SHA1, UTI, source encoding, fixes the unsupported Xcode-27 CAR format for other tools) |
| `assets_catalog.json` | Condensed catalog: images with dimensions / appearance / scale / source encoding, data names, asset-type counts |
| `images_manifest.json` | Every PNG written: asset name → file, appearance, scale, pixel size |
| `data_manifest.json` | Every Data asset written (WAV, CA package) |
| `colors.json` | Every named Color asset, light (`UIAppearanceAny`) and dark (`UIAppearanceDark`) components + colourspace |
| `extras/` | Non-CAR loose resources of that bundle (`.obj`, `face.json`, `.heic`, `.ca`/`.caar`, metallibs, Info.plist, …) |

---

## 1. Method, naming conventions and caveats

* **Extractor.** `carextract` (provided) only renders `allImageNames` with `__0/__1` suffixes. I wrote an improved scratch tool (`…/T/opencode/scratch_assets/carextract2.m`, source in scratch dir) using the same `CUICatalog` private API:
  * enumerates `imagesWithName:` and reads each `CUINamedImage`'s real `appearance` string, so light/dark mapping is **verified, not guessed**;
  * names files `<asset name with / → __>[_light|_dark|_<appearance>][@2x].png`. A name gets `_light`/`_dark` only when it really has two renditions (`UIAppearanceAny` + `UIAppearanceDark`); catalogs with 4 appearances (DesignLibrary HIG controls) get `_light/_dark/_highcontrastany/_highcontrastdark`; `UIAppearanceLight` variants get `_light` (e.g. `Siri_light/_dark`, Siri has Any+Dark+Light).
  * also extracts **Icon Image** entries (1024×1024 `AppIcon`) that `allImageNames` omits (Xcode 26 Icon Composer apps), plus **Data** assets via `CUINamedData` (`data`, `utiType`).
  * For the rare asset with three appearances `Any/Dark/Light` (e.g. `Siri`, `icloud-logo`, `studio-logo`) `Any` and `Light` both map to `_light` (one overwrites the other); the two exported files are the light and dark variants.
  * PNG output is lossless from the decoded `CGImage` (source encodings: HEIF, deepmap2/lzfse, ARGB/JPEG, vector PDF/SVG). `Environment*` and some glyphs keep alpha (RGBA).
* **Colors** are taken from `assetutil --info` `Color components` (sRGB RGBA 0…1) into `colors.json` — no rendering needed.
* **HomeFace** is normalised into human-readable folders: `wallpapers/<name>_{light,dark}.png`, `wallpapers/thumbnails/<name>_{light,dark}.png`, `images/`, `data/sounds/{Glass,Regular}/*.wav`.
* **Space-saving measures (documented in the manifests):** `IdleScreenUI` JPEG-source images were re-encoded PNG → JPEG q90 (`jpg/`, 81 MB → 14 MB); 4 giant AppleCare QR codes (10 000² / 20 000² px, 30 MB) in `PebbleSettingsApp` were pruned (marked `"pruned": true`); big videos are kept as small transcodes with the full-size firmwares path noted.
* **Known limitation:** for multi-size symbol/variable images (SF Symbols, a few `WeatherUI`/`MediaCoreUI`/`Siri` symbols with several `Dimension2`/weight/size renditions) one file name per name+scale is written, so the **last rendered size wins** (manifests may list the same file more than once). This only affects icon-size variants, never wallpapers, face art, photos or app icons.
* **Layered Icon Composer vectors** (`AppIcon_Assets/*` SVG layers, `Vector`/`Vector Glyph` types) are not rasterised individually; the flattened 1024×1024 `AppIcon` is extracted for every app that defines one (`AppIcons/`, 23 apps).
* `PackedImage` atlases (`ZZZZPackedAsset-*`) are internal packed sprite pages and were not extracted.
* No app source files were touched.

---

## 2. Catalog per bundle (all extracted `Assets.car`)

Columns: folder · firmware path · CAR MB · assetutil entries · PNG files written · named colors · data files · folder MB.
(Entries include 1 header record + Color/Data/Vector/PackedImage/Texture renditions, so PNG file counts are usually lower.)

| Folder | Firmware path | CAR MB | Entries | PNGs | Colors | Data | Size MB |
|---|---|---|---|---|---|---|---|
| `AlarmWidget` | `Applications/Alarms.app/PlugIns/AlarmWidget.appex` | 0.43 | 49 | 43 | 2 | 0 | 0.9 |
| `Alarms` | `Applications/Alarms.app` | 0.35 | 35 | 1 | 10 | 0 | 0.4 |
| `Announce` | `System/Library/PrivateFrameworks/Announce.framework` | 0.02 | 7 | 0 | 3 | 0 | 0.0 |
| `CalendarPebble` | `Applications/CalendarPebble.app` | 0.14 | 35 | 1 | 12 | 0 | 0.1 |
| `CalendarPebbleNonPersonal` | `Applications/CalendarPebbleNonPersonal.app` | 0.03 | 4 | 2 | 0 | 0 | 0.0 |
| `CalendarPosterExtension` | `Applications/CalendarPebble.app/Extensions/CalendarPosterExtension.appex` | 0.06 | 101 | 0 | 50 | 0 | 0.1 |
| `CalendarWidgetExtension` | `Applications/CalendarPebbleNonPersonal.app/PlugIns/CalendarWidgetExtension.appex` | 0.02 | 5 | 0 | 2 | 0 | 0.0 |
| `CameraFace` | `Applications/Home.app/Extensions/CameraFace.appex` | 2.20 | 2 | 1 | 0 | 0 | 2.6 |
| `ClimateProxy` | `Applications/ClimateProxy.app` | 0.25 | 35 | 1 | 14 | 0 | 0.3 |
| `CookingKit` | `System/Library/PrivateFrameworks/CookingKit.framework` | 0.02 | 2 | 1 | 0 | 0 | 0.0 |
| `DesignLibrary` | `System/Library/PrivateFrameworks/DesignLibrary.framework` | 0.27 | 123 | 92 | 0 | 0 | 0.4 |
| `FaceTime` | `Applications/FaceTime.app` | 2.34 | 30 | 6 | 6 | 0 | 6.5 |
| `FindMy` | `Applications/FindMy.app` | 0.62 | 54 | 7 | 18 | 0 | 0.8 |
| `HomeAccessoryControlUI` | `System/Library/PrivateFrameworks/HomeAccessoryControlUI.framework` | 1.55 | 5 | 4 | 0 | 0 | 2.2 |
| `HomeApp` | `Applications/Home.app` | 0.24 | 43 | 2 | 16 | 0 | 0.3 |
| `HomeFace` | `Applications/Home.app/Extensions/HomeFace.appex` | 24.67 | 466 | 89 | 184 | 48 | 65.9 |
| `HomeUI2` | `System/Library/PrivateFrameworks/HomeUI2.framework` | 0.26 | 27 | 17 | 1 | 0 | 0.4 |
| `HomeUICommon` | `System/Library/PrivateFrameworks/HomeUICommon.framework` | 17.69 | 582 | 324 | 0 | 94 | 23.8 |
| `HomeWidgetTV` | `Applications/Home.app/PlugIns/HomeWidgetTV.appex` | 0.02 | 3 | 0 | 1 | 0 | 0.0 |
| `IdleScreenHost` | `System/Library/PrivateFrameworks/IdleScreenHost.framework` | 2.03 | 4 | 3 | 0 | 0 | 8.6 |
| `IdleScreenUI` | `System/Library/PrivateFrameworks/IdleScreenUI.framework` | 20.68 | 12 | 11 | 0 | 0 | 14.4 |
| `Intercom` | `Applications/Intercom.app` | 0.34 | 37 | 1 | 15 | 0 | 0.3 |
| `MaterialKit` | `System/Library/PrivateFrameworks/MaterialKit.framework` | 0.02 | 6 | 4 | 0 | 0 | 0.0 |
| `MediaCoreUI` | `System/Library/PrivateFrameworks/MediaCoreUI.framework` | 0.09 | 33 | 21 | 0 | 0 | 0.1 |
| `Messages` | `Applications/Messages.app` | 0.19 | 20 | 1 | 7 | 0 | 0.2 |
| `MusicUI` | `System/Library/PrivateFrameworks/MusicUI.framework` | 0.88 | 129 | 91 | 1 | 0 | 1.4 |
| `MusicWidgets` | `Applications/MusicNonPersonal.app/PlugIns/MusicWidgets.appex` | 0.02 | 2 | 1 | 0 | 0 | 0.0 |
| `NowCooking` | `Applications/NowCooking.app` | 0.02 | 3 | 1 | 1 | 0 | 0.0 |
| `PebbleNowPlaying` | `System/Library/PrivateFrameworks/PebbleNowPlaying.framework` | 0.11 | 35 | 22 | 0 | 0 | 0.5 |
| `PebblePodcastsWidgetExtension` | `Applications/PodcastsPebbleNonPersonal.app/PlugIns/PebblePodcastsWidgetExtension.appex` | 0.06 | 9 | 4 | 2 | 0 | 0.1 |
| `PebbleSettingsAccessibility` | `System/Library/PreferenceBundles/PebbleSettingsAccessibility.bundle` | 0.75 | 8 | 7 | 0 | 0 | 3.5 |
| `PebbleSettingsApp` | `Applications/PebbleSettingsApp.app` | 8.97 | 46 | 8 | 13 | 0 | 1.6 |
| `PebbleUI` | `System/Library/PrivateFrameworks/PebbleUI.framework` | 0.02 | 5 | 3 | 0 | 0 | 0.0 |
| `PhotosPosterProvider` | `System/Library/ExtensionKit/Extensions/PhotosPosterProvider.appex` | 0.03 | 6 | 4 | 0 | 0 | 0.2 |
| `PosterBoardFramework` | `System/Library/PrivateFrameworks/PosterBoard.framework` | 0.12 | 18 | 14 | 0 | 0 | 0.6 |
| `PosterKit` | `System/Library/PrivateFrameworks/PosterKit.framework` | 0.05 | 32 | 9 | 16 | 0 | 0.1 |
| `PosterUIFoundation` | `System/Library/PrivateFrameworks/PosterUIFoundation.framework` | 0.06 | 33 | 10 | 16 | 0 | 1.1 |
| `PumpkinSiriSystemUI` | `Applications/PumpkinSiriSystemUI.app` | 0.26 | 2 | 1 | 0 | 0 | 0.4 |
| `Reminders` | `Applications/Reminders.app` | 0.81 | 337 | 161 | 19 | 0 | 1.1 |
| `SafetyMonitorUI` | `System/Library/PrivateFrameworks/SafetyMonitorUI.framework` | 1.09 | 37 | 33 | 3 | 0 | 1.9 |
| `Setup` | `Applications/Setup.app` | 1.55 | 28 | 25 | 1 | 0 | 2.4 |
| `SimpleClockFacePosters` | `System/Library/PrivateFrameworks/SimpleClockFacePosters.framework` | 0.12 | 281 | 0 | 96 | 0 | 0.2 |
| `Sing` | `Applications/Sing.app` | 0.90 | 3 | 1 | 0 | 0 | 1.3 |
| `Siri` | `Applications/Siri.app` | 0.22 | 90 | 54 | 0 | 0 | 0.3 |
| `SiriAI` | `Applications/Siri AI.app` | 3.15 | 45 | 13 | 10 | 0 | 4.6 |
| `SiriSetup` | `System/Library/PrivateFrameworks/SiriSetup.framework` | 3.57 | 12 | 10 | 0 | 0 | 11.6 |
| `SnoopyPoster` | `System/Library/PrivateFrameworks/WatchFacesWallpaperSupport.framework/PlugIns/SnoopyPoster.appex` | 3.38 | 90 | 34 | 28 | 0 | 20.2 |
| `SoundScapesApp` | `Applications/SoundScapesApp.app` | 3.01 | 77 | 39 | 14 | 0 | 4.0 |
| `SoundScapesWidget` | `Applications/SoundScapesApp.app/PlugIns/SoundScapesWidget.appex` | 0.26 | 37 | 36 | 0 | 0 | 2.5 |
| `SpeakerGroupSetupKit` | `System/Library/PrivateFrameworks/SpeakerGroupSetupKit.framework` | 1.99 | 4 | 3 | 0 | 0 | 2.6 |
| `StocksWidget` | `Applications/SymbolProxy.app/PlugIns/StocksWidget.appex` | 0.22 | 8 | 2 | 2 | 0 | 1.3 |
| `TVHomeUI` | `System/Library/PrivateFrameworks/TVHomeUI.framework` | 5.09 | 180 | 6 | 0 | 169 | 5.1 |
| `TVMirror` | `Applications/TVMirror.app` | 0.02 | 2 | 0 | 1 | 0 | 0.0 |
| `TVSystemUI` | `System/Library/PrivateFrameworks/TVSystemUI.framework` | 6.74 | 16 | 12 | 0 | 0 | 4.5 |
| `Timers` | `Applications/Timers.app` | 0.33 | 43 | 1 | 16 | 0 | 0.5 |
| `UnifiedMessagingKit` | `System/Library/PrivateFrameworks/UnifiedMessagingKit.framework` | 4.92 | 108 | 54 | 0 | 0 | 0.6 |
| `WeatherApp` | `Applications/Weather.app` | 0.26 | 44 | 7 | 13 | 0 | 0.3 |
| `WeatherAppSupport` | `System/Library/PrivateFrameworks/WeatherAppSupport.framework` | 0.04 | 21 | 12 | 0 | 0 | 0.0 |
| `WeatherFace` | `Applications/Weather.app/PlugIns/WeatherFace.appex` | 0.20 | 14 | 8 | 0 | 0 | 0.3 |
| `WeatherFramework` | `System/Library/PrivateFrameworks/Weather.framework` | 0.48 | 343 | 216 | 0 | 0 | 1.1 |
| `WeatherUI` | `System/Library/PrivateFrameworks/WeatherUI.framework` | 2.00 | 423 | 160 | 0 | 0 | 63.2 |
| `WeatherWidget` | `Applications/ClimateProxy.app/PlugIns/WeatherWidget.appex` | 0.02 | 7 | 0 | 4 | 0 | 0.0 |
| `WidgetFaceExtension` | `System/Library/ExtensionKit/Extensions/WidgetFaceExtension.appex` | 0.15 | 367 | 0 | 126 | 0 | 0.3 |
| `WorldClock` | `Applications/World Clock.app` | 0.90 | 29 | 3 | 9 | 0 | 2.0 |
| `WorldClockWidget` | `Applications/World Clock.app/PlugIns/WorldClockWidget.appex` | 0.43 | 49 | 43 | 2 | 0 | 0.9 |

### Nested / extra folders (no CAR or grouped)

| Folder | Content |
|---|---|
| `ClockFacePosters/ResponsiveArtPosterExtension` | CAR: 3 swatches (80×80); extras: `face.json` (32 KB, JSON5 with comments/trailing commas: 51 `colorDefinitions` with Hermite `colorRamp`s + 40 keyframes, e.g. `faceHardwareSilverLight`, `faceRainbowUniquePinkBlueLight`, `faceRainbowMonoYellowLight`), `gallery_placeholder.heic`, `ResponsiveArt.binary.metallib`, `Patchwork_Patchwork.bundle/`, `PatchworkScenes_PatchworkScenes.bundle/` (both `default.metallib`), `Info.plist` |
| `ClockFacePosters/DimensionalAnalogPosterExtension` | CAR: 6 swatches, 189 Color entries; extras: `HourHandNew.obj` (134 KB), `MinuteHandNew.obj` (285 KB), `SecondHandNew.obj` (140 KB), `CenterPost.obj` (43 KB), `default.metallib`, `Info.plist` |
| `ClockFacePosters/SimpleClockPosterExtension` | CAR: 97 entries, colours only (32 names) + textures; extras: `Info.plist` |
| `ClockFacePosters/SimpleDigitalPosterExtension` | CAR: 73 entries, colours only (24 names) + textures; extras: `Info.plist` |
| `PhotosClockPoster`, `PhotosMemoriesPoster` | `extras/Info.plist` only (extensions ship no resources of their own; photos face art is live Photos data + `PosterBoardFramework` / `PhotosPosterProvider` art) |
| `AppIcons/` | 23 flattened 1024×1024 app icons (see §3.10) |
| `SFSymbols/` | Extracted HomeView-specific SF Symbols from `CoreGlyphs.bundle` + `CoreGlyphsPrivate.bundle` (see §7) |
| `sounds/` | `UISounds/` (148 files), `SoundScapes/` (22 M4A + plist/json), `Setup-J490/`, `Intercom/`, `Home.framework/`, `Announce/`, `DropIn/`, `KronoServices/`, `SafetyMonitor/`, `HomeDeviceSetup/`, `HomeKitDaemon/`, `IdleScreenHost/`, `HomeUI2/`, `FaceTime/`, `SpeakerGroupSetup/`, `SpeakerRecognition/` |
| `videos/` | `IdleScreenUI/DefaultNew_SDR_720p_preview.mp4` + `poster_frame.jpg`; `SiriSetup/` 9 videos |
| `Setup-J490/` | 16 `J490_CL-*` HEVC setup videos (1088×1088) + `particles-J490_544_preview.mp4`, `caar/` 11 J490 CA archives, TV-setup `VideoScreen_*.mp4` / `Remote_Remote-Pairing_Loop.mov` |
| `SoundScapesVFXScenes/` | Metal VFX scene bundles (`rain.vfx`, `night.vfx`, `ocean.vfx`, …) + `*_placeholder.heic` + `noiseHardwareColors.plist` |
| `fonts/` | 17 copied firmware fonts + `fonts_index.json` (see §5) |
| `CupBoard/extras`, `Cerberus/extras`, `Timers/extras`, `Alarms/extras`, `FindMy/extras`, `FaceTime/extras`, `TVSystemUI/extras`, `PosterKit/extras`, `PosterUIFoundation/extras`, `PosterBoardFramework/extras`, `WeatherUI/extras` | Loose resources copied alongside the CAR output (CA archives, material recipes, metallibs, videos) |

---

## 3. Notable asset details per bundle

### 3.1 `HomeFace` — **the Home Modular face wallpapers** (top priority, verified)

`Applications/Home.app/Extensions/HomeFace.appex` — 24.67 MB CAR, 466 entries → **40 full-res wallpapers + 40 thumbnails + 9 misc PNGs + 48 WAV + 184 colors**. Extras: `Info.plist` (PRStaticDescriptors, 5 styles `material1..4` + glass).

* **`wallpapers/<name>_light.png` / `<name>_dark.png` — 1088×1088 (exact 2× HomeView canvas), 20 names × 2 appearances:**

| Family | Names | What they show |
|---|---|---|
| `environment1..4` | 4 | 3D architectural abstract structures: `environment1` orange ironwork, `environment2` periwinkle/violet columns, `environment3` teal folded forms, `environment4` olive/khaki geometric reliefs. Dark variants are deeper, more contrasty. CAR encoding HEIF, PNG RGBA. |
| `gradient1..8` | 8 | Smooth abstract gradient folds/blobs. Light→Dark hue shifts are real, not just dimming: e.g. `gradient6` light = gold/amber waves → dark = crimson/red glow; `gradient8` light = cream/ivory folds → dark = graphite/charcoal; `gradient5` periwinkle→cobalt; `gradient7` magenta/purple stays saturated; `gradient1..4` are muted pastel/sea/olive/rose/blush. `gradient6/7` are the biggest renditions (~1.5 MB HEIF each). |
| `illustrative1..4` | 4 | 3D rendered fish artworks (ARGB deepmap2 in CAR): `illustrative1` pink/magenta finned fish with small blue fish on blue → dark: deep-blue fish on royal blue; `illustrative2` golden-orange frilled fish + violet fish on purple → dark: pink/lilac fish on violet; `illustrative3` teal/blue curled fish on sky blue → dark: on dark teal-green; `illustrative4` white/silver stone fish on grey → dark: on near-black. |
| `material1..4` | 4 | The "material" originals — polished pebble/oval swirl reliefs: `material1` silver-white (light) / graphite (dark); `material2` pewter / near-black with warm rim; `material3` warm rose-bronze / dark rosewood; `material4` champagne-pearl / dark bronze. |

* **`wallpapers/thumbnails/<name>_{light,dark}.png`** — same 20 names: 120×120 for `environment*`, `gradient*`, `material*` (16 names); **250×250** for `illustrative1..4`.
* **`images/`** (9): `face-grey@2x.png` (572×572 tick ring), `face-black-numerals@2x.png` (572×572 numerals 1–12), `face-nonumerals-black@2x.png` (572×572 hour bars), `hour-ticks@2x.png` (572×572 hour ticks), `glass-swatch-overlay.png` (80×80 glass sphere swatch), `home_reticle_4slot.png` / `home_reticle_6slot.png` / `home_reticle_9slot.png` (108×108 slot-layout masks: 2×2, hero+5, 3×3), `homeface_camera.png` (352×352 Backyard camera still used by camera modules).
* **`data/sounds/Glass/*.wav`** (24) and **`data/sounds/Regular/*.wav`** (24) — PCM s24le 48 kHz stereo UI sounds: `(glass_)arrow_up/down_{press,release}`, `(glass_)button_large_{press,release}`, `(glass_)button_small_press_01..09`, `(glass_)button_small_release_01..09` (asset names `Sounds/Glass/…`, `Sounds/Regular/…`).
* **`colors.json`** — 184 names in 20 groups: `Curated/1..8` (each backgroundOff/On/OnLowLight, clockSeconds, clockTicks, faceBackground, largeTextOn/Off, primaryLabelOn/Off, secondaryLabelOn/Off, offTintColor), `SingleColor/{black,blue,green,orange,pink,purple,yellow}`, `Glass`, `NoResponse`, `OffState`, `Clock/{clockSeconds,clockTicks}`, `backgroundOnRedMode`. Every entry has `UIAppearanceAny` (light) + `UIAppearanceDark` values.

### 3.2 `CameraFace`

* `backyard.png` — **1088×1088** photo of a real backyard (lawn, fence, trees), ARGB deepmap2 2.18 MB in CAR → 2.6 MB PNG. Single asset; the full-canvas camera face demo image.

### 3.3 Weather face & weather assets

* `WeatherFace`: `StandBy-Clear.png`, `StandBy-MostlyClear.png` (544×544 clear-sky / partly-cloudy gradient art), `cloud.sun.moon.fill@2x.png` (vector glyph), packed assets. `extras/Info.plist` describes 4 descriptors (Daily Details, Hourly Forecast, Daily Forecast, Complication).
* `WeatherFramework` (`Weather.framework`): **216 PNGs** — condition glyphs 30×30 and 60×60 across **43 conditions** (`blizzard-day/night`, `blowingsnow`, `breezy`, `clear-night`, `drizzle-day/night`, `dust`, `flurry`, `flurry-snow-shower`, `fog-day/night`, `hail-day/night`, `haze`, `heavy-rain-day/night`, `hot`, `hurricane`, `ice`, `mix-rainfall-day/night`, `mostly-cloudy-day/night`, `mostly-sunny`, `no-report`, `partly-cloudy-day/night`, `rain-day/night`, `scattered-showers(-night)`, `scattered-thunderstorm-day/night`, `severe-thunderstorm-day/night`, `sleet-day/night`, `smoke`, `sunrise`, `sunset`, `tornado`, `tropical-storm`) in variants `_white`, `_stroke`, `_blue`, `_yellow`, `_red`, plus plain.
* `WeatherUI`: **160 PNGs** including `moon.phase.0..19` + `moon.phase.small.0..19` (photographic moon phases), `SunriseSunsetDay/Night/HorizonGlow`, `TWCMask` ("The Weather Channel" attribution tile), `WindCompassArrow(Filled/NorthArrow)`, `location.*.fill` arrows, `cloud.drop(.fill)`, `cloud.flake(.fill)`, `cloud.moon.*`, `cloud.sun.*` symbols. `extras/`: **263 `.ktx` cloud textures** (`Altostratus_Blanket/SingleL/SingleS`, `Cirrus_Blanket/SingleL/SingleS`, `Cirrostratus_*`, `Cumulus_SingleL/SingleM`, `Cumulonimbus_BlanketL/BlanketS`, `Nimbostratus_SingleL`, `Stratus_Blanket/SingleL`, `Wispy_Single`, each `_NNN_POS/_NEG` frames), `WeatherV136_Default_Background.vfx`, `WeatherV136_Default_Collision.vfx`, `FrostImageAlphaSpriteSheet.png` (399 KB), `ForegroundEffectShaders.metallib`.
* `WeatherApp`: `AppIcon.png` (1024), `cloud.sun.moon.fill` sizes, 13 colors.
* `WeatherWidget` (ClimateProxy.appex) & `WeatherAppSupport`: colors / small symbols (`drop.snowflake`, `snowflake.drop`).

### 3.4 Other poster faces & `WidgetFaceExtension`

* `WidgetFaceExtension` (Modular face): **no images; 126 named colors** (366 renditions) in 32 look groups: `blue_1..3`, `green_1..3`, `orange_1..3`, `pink_1..3`, `purple_1..3`, `yellow_1..3`, `curated_1..4`, `hardware_1..4`, `linen`, `mauve`, `mocha`, `sage`, `slate` (each `background/primary/secondary/swatch`) + `fullColor/{background,secondary}`, with Any/Dark/Light components.
* `SnoopyPoster` (see §3.5) — CAR has **31 date numerals** `images/dates/1..31` (1088×1088, transparent black digits used for date overlay) + `images/dots` (gradient, PDF vector + PNG) + 28 look colors (14 looks: `beachTeal`, `blanketBlue`, `campfireOrange`, `doghouseRed`, `greatPumpkin`, `lucyBlue`, `lunarLavender`, `newspaper`, `nightMode`, `peppermintPatty`, `scoutGreen`, `sunsetPink`, `violetGray`, `woodstockYellow`; each `background`/`foreground` light+dark).
* `CalendarPosterExtension`: **colors only** — 12 looks × `{accent, background, numerals, secondary}` (`Blue-Orange`, `Mauve`, `Mocha`, `Neon-Blue`, `Orange-Purple`, `Red-Blue`, `Rose`, `Sage`, `Silver`, `Slate`, `SpaceGray`, `Starlight`) + `Colors/yellow/primary`, `Colors/yellow-0/secondary`. Typefaces in binary: `newYork`, `soft`, `stencil` (see §5).
* `SimpleClockFacePosters.framework`: **colors only** — 23 palettes × `{accent, background, primary, secondary}`: `beige-neutral`, `blue`, `blue-0`, `blue-1`, `blue-neutral`, `cream`, `green`, `green-0`, `green-1`, `green-neutral`, `orange`, `orange-0`, `orange-1`, `pink`, `pink-0`, `pink-1`, `pink-neutral`, `purple`, `purple-0`, `purple-1`, `yellow`, `yellow-0`, `yellow-1` + `Looks/swatch/*`.
* `ClockFacePosters/SimpleClockPosterExtension` (Analog): 32 colors `color-0..7/{accent,background,primary,secondary}` + 4 texture renditions. Binary `FontIdentifier`: `softNumericRegular`, `softNumericSemibold`, `newYorkSoftNumericBold`, `newYorkSoftNumericRegular`.
* `ClockFacePosters/SimpleDigitalPosterExtension` (Digital): 24 colors `color-0..7/{background,numerals,widgets}` + 4 textures. Typefaces Classic/Modern/Rounded (soft / newYork).
* `ClockFacePosters/DimensionalAnalogPosterExtension` (Fade): 6 swatches (`Swatches/FullDepth` 120², `HourHandDepth` 120², `MinuteHandDepth` 120², `NumeralsDial` 120², `SecondsHandDepth` 120², `TicksDial` 544²), 21 looks × `{background, hands, secondHand}`: `blue, color1..4, gold, gray, green, lightblue, lightgreen, lightorange, lightpurple, lightred, lightyellow, orange, purple, red, rosegold, silver, white, yellow`; extras `.obj` hand meshes + `default.metallib`.
* `ClockFacePosters/ResponsiveArtPosterExtension` (Flow): swatches `Swatch/hardwareCycle`, `Swatch/rainbowMonoCycle`, `Swatch/rainbowUniqueCycle` (80×80), `extras/face.json`, `gallery_placeholder.heic`, Patchwork metallibs.
* `PhotosPosterProvider`: `CreateAFaceLivePhoto`, `CreateAFacePeople`, `CreateAFacePhotos` (216×216), `CreateAFaceShuffle` (128×128) + `extras/CreateAFacePhotos.ca` and `CreateAFaceShuffle.ca` (CA packages with `assets/*.png` artboards).
* `PosterBoardFramework`: poster-provider hero icons (`com.apple.PhotosUIPrivate.PhotosPosterProvider_CreateAFacePhotos` 216², `…_CreateAFaceShuffle` 128², `…_CreateAFacePortrait`, `com.apple.weather.poster_weather-poster-blank`, `com.apple.EmojiPoster…`, `com.apple.GradientPoster…`, `com.apple.NanoUniverse.AegirPoster_Top-Row`), `shuffle-top-1..6` (640×113); `extras/WeatherOrb.ca`, `com.apple.PosterBoard.plist`.
* `PosterKit` / `PosterUIFoundation`: `WidgetEducationLandscape/Portrait`, `material` (102×102), `NightModeLUT` (32×1024), 16 editing/platter colors each, symbol `textformat.12`; `extras/`: `Compact Time Toggle.ca`, `choice-0..3.ca`, editing button recipes, `WallpaperLuminanceMap.png`.

### 3.5 `SnoopyPoster` — scene scripts, almanac, real sprite frames

Folder `SnoopyPoster/` (20.2 MB):

* `suppertime_*.plist` — **187 original scene scripts** (binary plists; keyed with `name`, `description`, `timeline.frames`, `sprites[].atlas.assetBaseName/assetSize`, `timing.start/end/endBehavior`, `placement`, `dayRule`, `timeRules`, `info` routine/calendar/weather/season triggers). Families: `bedtime_01..05`, `birthday_01..03`, `calendar_{americanfootball,aprilfools,baseball,basketball,christmas,college_basketball,football,golf,halloween,holiday_season,newyear,redcarpet,tennis,thanksgiving,valentines}`, `date_00..09` (+ `_01..05` variants), `evening_01..05`, `generic_01..15`, `home`, `idealized`, `inactive`, `monday`/`friday`/`wednesday`/`weekend`, `morning_01..05`, `music`, `nightmode_01..20`, `noisy`, `school_work`, `season_{autumn,spring,summer,winter}`, `telephony`, `timer`, `wakeup_01..05`, `weather_{icy,rainy,snowy,stormy,sunny,windy}_01..05`. Each references 5 sprite phases (`_intro`, `_introloop`, `_mainaction`, `_outroloop`, `_outro`) at `544×544` pt (1088×1088 px @2x).
* `season_almanac.json` (69 KB, astronomical phenom: Perihelion/Equinox/Solstice/Aphelion per year/tz) and `DefaultDynamicDates.plist` (sports/awards calendar windows mapped to `calendarEvents`, e.g. Australian Open → `tennis`, Academy Awards → `redcarpet`), `Info.plist`, `en.lproj/` localisation, `colors.json` (14 looks), 34 CAR PNGs.
* **Sprite atlases discovered in another bundle:** `/System/Library/PrivateFrameworks/NanoTimeKitAssets.bundle/suppertime/` holds the actual animation frames — **5,064 PNGs, 28 scene folders, 178 MB** (`suppertime_bedtime_01`, `date_00_01…date_09_01`, `evening_03`, `generic_01..04,07..12`, `idealized_01`, `morning_04`, `nightmode_14,16,18`, `wakeup_04`; 1–364 frames per scene, 1088×1088 palette PNGs with alpha; some scenes have `bg_*`/`fg_*` parallax layers). Because of the 800 MB budget only:
  * `SnoopyPoster/scene_strips/<scene>.jpg` — 12-frame contact strip for each of the 28 available scenes (viewable overview);
  * `SnoopyPoster/scene_frames/suppertime_generic_10/` (152 frames, Snoopy + Woodstock dance, 9.4 MB) and `scene_frames/suppertime_bedtime_01/` (125 frames, 6.4 MB) — **complete raw frame sequences ready to animate**;
  * `SnoopyPoster/scene_sprites_index.json` — per-scene frame count, phase breakdown, first/last file, source bytes.
  * The other 159 scripts reference atlases not shipped on disk (downloaded via MobileAsset `CharacterFace`).

### 3.6 Home UI frameworks

* `HomeUICommon` (23.8 MB, 324 PNG + 94 CA): the richest Home kit.
  * `HFImageIconIdentifier*` — **137 HomeKit accessory/service/scene icons** (regular and `-vibrant`): `AppleTVRegular/Small`, `HomePod_Mini_Pair/Single`, `IPCamera`, `BlindsOpen/Closed`, `DecorationSwing`, `MapLocationHome/Marker`, `NaturalLightingRegular/Small`, `ProgrammableSwitch`, `RemoteControl`, `SiriOrbRegular/Small`, `SurroundMixed(Tile)`, scenes (`SceneArrivingHome`, `SceneBreakfast`, `SceneChillOut`, `SceneCoffee`, `SceneDinner`, `SceneLeavingHome`, `SceneMovie`, `SceneParty`, `SceneRomance`, `SceneSleep`, `SceneWakeUp`), `SecuritySystemOn/Off`, `Service2..6Sensors`, `ServiceAirPurifier/AirQuality/CarbonDioxide/CarbonMonoxide/CeilingFan/ContactSensor/Faucet/Humidifier/HumiditySensor/LeakSensor/LightSensor/MotionSensor/OccupancySensor/Outlet/SmokeSensor/Sprinkler/Television/TemperatureSensor/Window*`, `TriggerCharacteristic/Location/Sensor/Time`, `ValveGeneric/ShowerHead`, `WaterDroplet` (sizes 19–158 px).
  * `HU*` — **Home wallpapers / tile backdrops**: `HUArchitectural`, `HUWildflowers`, `HUSunrise` (+ `_Thumbnail`), `HUBaseColor{LightBlue,LightGreen,DarkBlue,DarkGreen,Orange,Red}_Blur` (+ `_Thumbnail`), `HUGradientColor{Blue,Green,Orange}_Blur` (+ `_Thumbnail`), each `_light`/`_dark`.
  * Component layers for animated lamps/fans: `bulb-base`, `bulb-top(-off)`, `ceiling-light-base/bulb(-off)`, `desk-lamp-*`, `floor-lamp-*`, `service-icon-fan-base/blades`, `automix`, `crossfade`.
  * **Data: 94 CA packages `data/HFCAPackageIconIdentifier*.ca`** (3.3 MB) — animated accessory tiles: AirCooler, AirPurifier, AirQualitySensor, Airport, CameraMicrophoneVoiceWave, CO₂/CO sensors, CeilingFan(WithLight), CeilingLight, Chandelier, ContactSensor, CylindricalLight, Dehumidifier, DeskFan/Lamp, Door/LeftHand, DoorLock, Faucet, FloorFan/Lamp, FrenchDoor, GarageDoor(DoubleBay), Gate, GenericSensor, Humidifier, HumiditySensor, IPCamera, IrrigationController, LeakSensor, LightBulb2, LightPanel, LightRibbon/Sensor/Strip, Lightbulb(LED/Wide), 4× LockKeyhole/Keypad variants, MotionSensor, OccupancySensor, Outlets A/B/C/G/I/K/N, PINEntryDoorLock, PowerStrip, ProgrammableSwitch, Receiver, RecessedLight(3), RemoteControl, SecuritySystem, SlidingDoor(RightHand), SmokeSensor, SpaceHeater, Sprinkler, Switch(2), TableLight, Television, SetTopBox, StreamingStick, TileToggleDark/Light, valves, VideoDoorbell, WiFiRouter, windows/coverings (awning, blinds, curtains, shades).
* `TVHomeUI`: **169 CA packages** `data/HFCAPackageIconIdentifier*.ca` (home-theater variant incl. `*_legacy`, 5.0 MB) + 6 PNGs: `AccessoriesGlyph` (64²), `FullScreenGradient` (1×1080 / 2×2160), `PlatterGradient` (1×247 / 2×494), `UnlockConfirmationIcon` (116×172).
* `HomeUI2`: `CameraEventMarker` (70²/140²), `CameraEventMarker_Animal/InsufficientAnalysis/Package/Person/Vehicle` (140², orange HomeKit detection badges), `CameraEventMarkerCameraOffline`, `WalletKeyUWB-ApproachAngle-{Both,Center-Only,Left,Right}(-dark)` (1284×460 UWB door-approach diagrams).
* `HomeAccessoryControlUI`: `RGBWheel` (228²), `cold-color-wheel`, `hot-color-wheel`, `hot-and-cold-color-wheel` (1023×1020 thermostat colour wheels).
* `HomeApp` (`Applications/Home.app`): `AppIcon.png` (1024), `dismiss-button-color-map.png` (256×1), 16 colors. `HomeWidgetTV`: only `AccentColor` (#FF8D28 → dark #FF9230).
* `PebbleUI`, `MaterialKit`, `DesignLibrary`: blur masks, luminance maps; `DesignLibrary` = macOS-style window controls (`WindowControlBodies/Close|Minimize|Expand|Sharing...`, 44²/36²/148×56, 4 appearances) + `WindowControls/*`.

### 3.7 "Pebble" (HomeView codename) apps & settings

* `PebbleSettingsApp`: `AppIcon.png` (Settings gear, 1024), **`AppearanceAuto@2x.png`, `AppearanceDark@2x.png`, `AppearanceLight@2x.png` (220² previews of the HomeView grid UI)**, **`GlassBackground_dark/light@2x.png` (992×400 abstract blue glass wallpaper)**, **`FinishSettingUp_dark/light@2x.png` (128² "hello" script wallpapers)**, 13 colors. (4 QR-code renditions pruned: 10 000²/20 000².)
* `PebbleSettingsAccessibility`: `clouds1..5@2x` (1136×700), `colorFilterPreview@2x` (1876×528), `coloredPencils@2x` (1128×700).
* `PebbleNowPlaying`: `PPT-artwork` (1088×1088), `motion-keyframe` (544×544), `autoMix`, `crossfade`, `nowplaying.dolby.*`, `pronunciation`, `translation`, symbols; extras CAARs in `PebbleNowPlaying`/`MediaCoreUI` not copied but in CAR.
* `Announce` / `Intercom` / `CookingKit` / `NowCooking`: colors + `AppIcon.png`; `NowCooking` `RecipeSourceThumbnail@2x` (137²), `CookingKit` `NewsAppIcon-Small@2x` (120²).

### 3.8 Siri / AI / FaceTime / System UI

* `SiriAI` (`Siri AI.app`): `AppIcon.png` + **12 Icon Composer layers 1024×1024**: `AppIcon_Assets/light-{black,caustic,rim,shadow,wave}`, `dark-{black,caustic,halo,rim,speculars,wave}`, `Gassian-Gray` — the Siri AI orb/glass look with caustics, halo, rim, speculars (reusable as orb shader reference).
* `PumpkinSiriSystemUI`: `AppleIntelligence_BG.png` (1024², deep-blue/indigo gradient backdrop).
* `Siri` (`Applications/Siri.app`): 53 PNGs — `Siri_light@2x.png` / `Siri_dark@2x.png` (80²; CAR has Any + Dark + Light renditions, Any and Light collapse into `_light`), `Chevron`, `Circle`, `VIP`, and 25 Siri-response glyphs (`add`, `call`, `cancel`, `change`, `confirm`, `message`, `newMessage`, `next`, `previous`, `reading`, … at 50/100 px).
* `FaceTime`: `AppIcon.png`, `facetime_app_icon@2x` (160²), `facetime_icon_splash` (370×222), `facetime_icon_splash_glass` (800×480), `mobilephone_app_icon@2x` (167²), `top-shelf/full-screen@2x` (**3840×2160**), `extras/confirmOnNearbyDevice*.caar`; 6 colors.
* `TVSystemUI`: `atv_homepod(+J255)_light/dark@2x` & `atv_homepodmini(+J255)` (1400², Apple TV + HomePod product shots), `RecognizeMyVoice-orb` (1400²/2800²), `RecognizeMyVoice-users`; `extras/`: `DefaultWallpaper.jpg` (1920×1080, 239 KB), `Pad_Static.caar`, `Circle_Count_Down.caar`.
* `IdleScreenUI`: 11 images → `jpg/`: `fallback 0..8` (**2560×1920 / 1920×2560** superbloom wildflower photos: yellow daisies, calla lilies, poppy fields, California coast), `music fallback` (2560×1440, woman with headphones photo), `placeholder` (3840×2160, collage of album/photo tiles). Source renditions were JPEG.
* `IdleScreenHost`: `shuffle-placeholder@2x.png` (3840×2160 collage), `reflection-mask.png` (1673×311), `chevron.up@2x.png` (112×32).
* `SiriSetup`: `Siri Is Ready - 480 x 250@2x`, `Speak to Siri - 480 x 250 (Dark/Light)@2x` (960×500), `HeroSiriIcon@2x`, `SiriIntroDeviceFrame` (1317×2716), `Visual Intelligence` (876×969), `VoiceCustomization` (615×930), `HomeIndicator` (2358×5112), `icon-gradient` (256²), `visionOS-buddy_get_started` (4065×4806).
* `SpeakerGroupSetupKit`: `home-theater-welcome-hero-all-{mini,regular,mixed}` (1480×1040 product shots: TV + HomePods).
* `Setup` (CAR): onboarding app-icon tiles 400×400 (`Calendar`, `FaceTime`, `Home`, `Messages`, `Music`, `Photos`, `Podcasts`, `Safari`, `iCloud`), `FFM-Intro@2x` (1480×928), device frames (`ipad-*`, `iphone-13-notch`, `iphone-duo`, `iphone-dynamic-island`, `iphone-home-button`, `iphone-notch`, `remote` 263×883), `SUBuildIcon` (160²). (Huge setup media copied separately — §6.)

### 3.9 Other apps / widgets / frameworks

* `SoundScapesApp`: 39 PNGs — `AppIcon` (1024) + `AppIcon_Assets/*`, **scene icons `{fireplace,forest,night,ocean,rain,stream,whitenoise}_*_icon@2x` (292×292)** in light/dark/night (+ whitenoise colour variants: default, rosepink, silver, spacegray, starlight), 14 colors. `SoundScapesWidget`: 36 PNGs — `{scene}_{light,dark,night}` 310×310 (+ whitenoise variants).
* `MusicUI`: `AppIcon`, `MissingArtworkMusicNote{96..1005}` light/dark, `Mic`, `MicPlus` (408²), `concerts_bubble`, symbols (`dolby`, `automix`, `concert.tickets`, …). `PebbleNowPlaying`: above. `MusicWidgets`: `Note@2x` (34×42).
* `Reminders`: 161 PNGs — 48+ list badges (`ListBadge{Bookmarks,Celebration,Concept,Default,Education,Finance,Fitness,Food,Health,Lifestyle,Location,Media,Nature,People,Pet,Shopping,Sport,Symbol,Transport,Vacation,Weather,Wine,Work}1..N`, 64² & 128²) + smart-list badges (`smartListToday/Scheduled/All/Flagged/Assigned/Completed/UrgentAlarm`). `CalendarWidgetExtension`: 2 colors.
* `AlarmWidget` & `WorldClockWidget` (identical 43-image bundle): `background` (568² @2x), `clocksmall` (80²), full watch-face dial plates 572×572 (`face-black-digital`, `face-black-nonumerals`, `face-grey-circle/square/nonumerals`, `face-ticks-circle-black-*` & `face-noticks-circle-black-*` in Arabic/Bangla/Devanagari/Gujarati/Gurmukhi/Kannada/Khmer/Latin/Malayalam/Meitei/… 30+ numeral systems). `Timers`: 16 colors (incl. `PlayPause_*.ca` in `extras/`). `Alarms`: 10 colors (`firing-alarm-*.ca` in `extras/`).
* `FindMy`: 7 PNGs (`iPhone17,1`, `iPad16,6`, `MacBookPro16,7` sourcelist device icons 120², `people_avatar_sample_01..03` 300², AppIcon), 18 colors.
* `WorldClock`: `World_Clock_Dotted_Map` (4422×2214, light/dark), AppIcon, 9 colors. `Sing`: `wide-image@2x` (4640×1440). `Messages`: `AppIcon` + 7 colors. `StocksWidget`: `yahoo-icon.png` + `yahoo-icon@2x.png` (3387×3011 / 6773×6021) + 2 colors (the Stocks app icon is in `AppIcons/SymbolProxy.png`). `PebblePodcastsWidgetExtension`: `defaultCoverImage` (1024², light/dark), `defaultCoverImageSmall` (102²). `WeatherWidget`: 4 colors. `TVMirror`: 1 color.
* `SafetyMonitorUI` (Check In): 33 PNGs — `Activity Light/Dark`, `Check In Light/Dark`, `Duo/Activity`, `Duo/Check In` (430×600 / 828×734 @2x), `Duo/Workout Config` (580×600), `Full Data-Light/Dark` (722×438), plus RTL variants. `FindMy`/`Announce`/`SafetyMonitor` sounds in `sounds/`.
* `UnifiedMessagingKit`: 54 PNGs — `app-store-logo`, `arcade-logo`, `fitness-plus-logo`, `icloud-logo`, `music-logo(-alt)`, `news-plus-logo`, `one-logo`, `studio-logo`, `tv-logo`, `tv-plus-logo`, `eclair_title/bullet` (multi-appearance). `DesignLibrary`: 92 PNGs of window control bodies. `MediaCoreUI`: `BackdropLUT` (32×1024), `dolby`, `immersive`, `lossless` badges, blur masks. `WeatherAppSupport`: snowflake symbols.
* `PosterBoard` app, `CupBoard`, `Rushmore`, `CheckIn`, `Cerberus`, `SetupBackground`, `WidgetRenderer_*`, `TVMirror` etc. ship **no `Assets.car`**; their loose resources were copied where relevant: `CupBoard/extras/` (8 CAAR volume/brightness/mute animations, `expandedMenu`/`passthroughMaterial` recipes), `Cerberus/extras/` (`FaceAnimationDark.ca`, `FaceAnimationLight.ca`, `default.metallib`), `FindMy/extras/PlaySoundDetails_AnimationBackground.ca`, `Timers/extras/PlayPause_*.ca` (7), `Alarms/extras/firing-alarm-*.ca` (2).

### 3.10 App icons (`AppIcons/`, 23 × 1024×1024 PNG)

`Alarms`, `CalendarPebble` ("Calendar"), `CalendarPebbleNonPersonal`, `ClimateProxy` (Weather), `FaceTime`, `FindMy`, `Home`, `Intercom`, `Messages`, `MobileSafari`, `Music`, `MusicNonPersonal`, `PBNowPlaying`, `PebbleSettingsApp`, `PodcastsPebble`, `PodcastsPebbleNonPersonal`, `Reminders`, `Siri AI`, `SoundScapesApp`, `SymbolProxy` (Stocks), `Timers`, `Weather`, `World Clock`.
(Extracted from the `Icon Image`/`MultiSized Image` "AppIcon" renditions that `CUICatalog allImageNames` hides; names/first sizes in `appicons_summary.json` in the scratch dir.) Apps without `Assets.car` (Check In, Cerberus, CupBoard, Rushmore, PosterBoard, WidgetRenderer…) define no icon image resource in firmware. `SoundScapesApp/AppIcon_Assets__*` and `SiriAI/AppIcon_Assets__*` keep alternative/layered 1024² icon art inside their folders.

---

## 4. Sounds (`RE/assets/firmware/sounds/`)

| Folder | Files | Size | Content |
|---|---|---|---|
| `UISounds/` | 148 | 37 MB | **Whole `/System/Library/Audio/UISounds` tree**: 104 root `.caf` + `nano/` 23 + `New/` 17 + `Modern/` 4 (see below) |
| `SoundScapes/` | 26 | 87 MB | Real SoundScapes source audio from `SSResourceLocator.framework` (see below) |
| `Setup-J490/` | 16 | 33 MB | HomeView (J490) setup audio: `hello-global-ambience-J490.wav` (10.7 MB, 36.8 s), `write-on-1/2/3-J490.wav` (10.7 MB total), `V2Part1_Hello_Appear-J490.caf` (4.7 MB, 16.3 s), `Part4_WelcomeSound_Optional-J490.caf` (2.4 MB), `Welcome_Flourish-J490.wav` (2.3 MB), `PairSound_1/3-J490.wav`, `SiriPortionComplete-J490.wav`, `DeviceTurnsGreen_1-J490.wav`, `HomePod{Passcode,ReadyToSetUp,SetupSource1,SetupSource2,SetupTarget}.m4a` |
| `KronoServices/` | 4 | 8 MB | Alarm/timer ringtones: `alarm1.wav` (8.7 s), `MultipleAlarms.wav` (8.7 s), `timer1.wav` (5.0 s), `MultiTimers.wav` (5.0 s) |
| `Intercom/` | 1 | 0.1 MB | **`mic_open-Announce.wav`** (PCM s16 48 kHz stereo, 0.56 s) from `Applications/Intercom.app` |
| `Home.framework/` | 2 | 0.4 MB | `mic_open-Announce.wav`, `mic_closed-Announce.wav` |
| `Announce/` | 3 | 1.0 MB | `AnnounceSent.wav`, `AnnounceNotification.wav`, `AnnounceInBetween.wav` |
| `DropIn/` | 3 | 1.6 MB | `DropInStartTone.wav`, `DropInOngoingTone.wav`, `DropInEndTone.wav` |
| `SafetyMonitor/` | 3 | 1.0 MB | `v4_level1..3_urgent_ML.wav` (Check In urgent alerts) |
| `HomeDeviceSetup/` | 5 | 0.4 MB | HomePod setup m4a (b238 variant) |
| `HomeKitDaemon/` | 2 | 0.7 MB | `being_viewed.caf`, `scan_initial.caf` |
| `IdleScreenHost/` | 1 | 0.3 MB | `BOOP.wav` (96 kHz) |
| `HomeUI2/` | 1 | 0.2 MB | `silence-CameraRefresh.m4a` |
| `FaceTime/` | 1 | 0.5 MB | `vc~ringing.aif` |
| `SpeakerGroupSetup/HomePod/` | 4 | 0.1 MB | `Select1..4.caf` |
| `SpeakerRecognition/` | 7 | 2.8 MB | Siri enrollment `SiriCheckmarks_01..05_ML.caf`, `Siri_Enrollment_Complete_ML.caf`, `Siri_Error_Tryagain.caf` |

**UISounds breakdown** (all original filenames):
* root (104): UI feedback `Tock.caf` (0.02 s), `Tink.caf`, `Swish.caf` (0.70 s), `key_press_click/delete/modifier.caf`, `keyboard_press_*.caf`, `focus_change_small/large/app_icon/keyboard.caf`, `navigation_push/pop.caf`, `PIN*`, `lock.caf`, `shake.caf`, `photoShutter.caf`, `camera_timer_*.caf`; alerts/timers `alarm.caf` (2.0 s), `Doorbell.caf` (2.65 s), `go_to_sleep_alert.caf`, `low_power.caf`, `health_notification.caf`, `RemoteAttentionRequest_Alert.caf`, `wheels_of_time.caf`; **Home device set**: `home_device_welcome.caf` (8.4 s), `home_device_boot.caf`, `home_device_notification.caf`, `home_device_critical_alert.caf`, `home_device_error.caf`, `home_device_hourly_chime.caf`, `home_device_user_switch.caf`; messaging `ReceivedMessage/SentMessage.caf`, `sms-received1..6.caf`, `new-mail.caf`, `mail-sent.caf`, `tweet_sent.caf`, `acknowledgment_sent/received.caf`; calls `ct-busy/congestion/error.caf`, `jbl_*.caf`; `begin_record/end_record`, `battery`? etc.
* `nano/` (23): `MicMute/MicUnmute/MicUnmuteFail`, `ScreenCapture`, `ScreenSharingStarted`, `MultiwayInvitation/Join/Leave`, call tones `vc~ringing`, `vc~ended`, `ringback_tone_*`, `busy_tone_*`, `call_waiting_tone_*`, `end_call_tone_cept`.
* `New/` (17, longer alert tones): `Anticipate`, `Bloom`, `Calypso`, `Choo_Choo`, `Descent`, `Fanfare`, `Ladder`, `Minuet`, `News_Flash`, `Noir`, `Sherwood_Forest`, `Spell`, `Suspense`, `Telegraph`, `Tiptoes`, `Typewriters`, `Update`.
* `Modern/` (4): `airdrop_invite`, `camera_shutter_burst`, `camera_shutter_burst_begin/end`.

**SoundScapes audio** (`sounds/SoundScapes/`, from `/System/Library/PrivateFrameworks/SSResourceLocator.framework` — AAC 48 kHz stereo, ~60–243 s each, with per-scene volume/loop layers):
`fireplace/A/Indian_Rock_Steady_{1,2,3}.m4a`, `forest/A/Ranch+Ridge_Birds_.{1,2,3}.m4a`, `night/A/Nighttime_Crickets_{1,2,3}.m4a`, `ocean/A/Drakes_Beach_Calm_Surf_{1,2,3}.m4a`, `stream/A/Cataract_Falls_Flowing_{1,2,3}.m4a`, `rain/A/190618_Kings_Mtn_Rain_{1,2}.m4a`, `rain/B/…_{4,5}.m4a`, `rain/C/…_{13,14}.m4a`, `whitenoise/PinkNoise.m4a`, plus `soundscapes_assets.plist` (mixing properties: PCMFloat32, 48 kHz, FadeDuration 1–3 s), `silence_48000.caf`, `SSImagesMetaDataInfo(V2).json`.
Related visual scenes copied to `SoundScapesVFXScenes/` (`rain.vfx`, `night.vfx`, `ocean.vfx`, … with `world.plist`, `info.json`, `scene.vfxbin`, `assets/*.png`, `*_placeholder.heic`, `noiseHardwareColors.plist`) and scene icons in `SoundScapesApp`/`SoundScapesWidget`.

Not copied (reported): `SpeakerGroupSetup.app/AppleTV/{intro_loop,idle_end_loop}.caf` (13 MB), `ToneLibrary` alert tones, TTS/voice previews (`SiriTTSService`, `VoiceServices`), `BluetoothServicesUI` personal-audio sample videos, `FlexAudio` photo memories.

---

## 5. Fonts

Firmware `/System/Library/Fonts` (223 files, 263 MB) has five subfolders:
* **`Core/` (227 MB, 90 files)** — `NewYork.ttf`, `NewYorkItalic.ttf`, `SFUI.ttf`, `SFUIItalic.ttf`, `SFUIMono.ttf`, `SFUIMonoItalic.ttf`, `SFCompact.ttf`, `SFCompactItalic.ttf`, `SFCompactRounded.ttf`, `SFCamera.ttf`, `SFIndia.ttc`, `SFArabic.ttf` + `SFArabicRounded.ttf` + Armenian/Georgian/Hebrew (+Rounded) variants, `SFUISymbols-Regular.otf`, `ADTNumeric.ttc`, `DINAlternate-bold.ttf`, `DINCondensed-bold.ttf`, `Avenir.ttc`, `AvenirNext.ttc`, `Futura.ttc`, `HelveticaNeue*.ttc`, `Helvetica.ttc`, `Galvji.ttc`, `EuphemiaCAS.ttc`, `ADTNumeric.ttc`, `AppleColorEmoji.ttc` (70 MB), `AppleSDGothicNeo.ttc`, `HiraginoKakuGothic.ttc`, `Kohinoor*.ttc`, `Noto*`, `TimesNewRoman*`, `CourierNew*`, `Symbol.ttf`, `ZapfDingbats.ttf`, `LastResort.otf`, `Fallback.ttf`, …
* **`CoreUI/` (29 MB, 30 files)** — **`SFUISoft.ttc`** (41 faces: `.SF UI Soft` Ultralight…Black + G1–G4 grades), `SFUIRounded.ttf`, `FaktSlabStencilPro-medium.otf`, `BalegaRegular.otf`, `AsphaltMedium.otf`, `SchemeBold.otf`, `JournalSansInline.otf`, `Druk.ttc`, `DearJoe-small-semibold.ttf`, `TheHandSerif-semibold.otf`, `SignPainter-Semibold.otf`, `BebasNeue.otf`, `Savoye.ttc`, `AmericanTypewriter.ttc`, `Baskerville.ttc`, `IowanOldStyle.ttc`, `Copperplate.ttc`, `Rockwell.ttc`, `Menlo.ttc`, `Keycaps.ttc`/`KeycapsPad.ttc`/`PhoneKeyCaps.ttf`, `HiraginoMaruGothProN.ttc`.
* `UnicodeSupport/` (3.5 MB — Noto historical scripts), `WebFonts/` (2.7 MB — Arial/Georgia/Verdana/Impact), `LanguageSupport/` (Kohinoor.ttc).

**Typefaces referenced by HomeView faces (verified in binaries):**
* `HomeFace` → `.SFSoftNumeric-Medium` (SF Soft numeric: `SFUISoft.ttc` / soft-numeric design).
* `ClockFacePosters` (`ClockFacePostersUI.FontIdentifier`) → `softNumericRegular`, `softNumericSemibold`, `newYorkSoftNumericBold`, `newYorkSoftNumericRegular`; SwiftUI typefaces `AnalogyTypeface`/`DigitalTypeface` with `.newYork` and `.soft`.
* `CalendarPosterExtension` descriptors → `newYork`, `soft`, `stencil` → best firmware matches: `NewYork.ttf`, `SFUISoft.ttc`, `FaktSlabStencilPro-medium.otf` (stencil slab).
* `SFCamera.ttf` (`.SF Camera`) for camera UI; `ADTNumeric.ttc` (`.ADT Slab Numeric`) for numerals; `DINAlternate/DINCondensed` widely used for timers/alarms clock faces in tvOS.

**Copied to `RE/assets/firmware/fonts/` (17 files, 20 MB, `fonts_index.json` has PS names & face counts):**
`NewYork.ttf` (.NewYork-Regular), `NewYorkItalic.ttf`, `SFUISoft.ttc` (41 faces, .SFUISoft-Ultralight…), `SFUIRounded.ttf` (.SFUIRounded-Regular), `SFUI.ttf` (.SFUI-Regular), `SFUIItalic.ttf`, `SFUIMono.ttf` (.SFUIMono-Light), `SFCompact.ttf`, `SFCompactRounded.ttf`, `SFCamera.ttf` (..SFCamera-Regular), `ADTNumeric.ttc` (13 faces, .ADTSlabNumeric-*), `DINAlternate-bold.ttf`, `DINCondensed-bold.ttf`, `FaktSlabStencilPro-medium.otf`, `BalegaRegular.otf`, `AsphaltMedium.otf`, `SchemeBold.otf`. (iOS-17-identical generic families AvenirNext/Futura/Keycaps/SFIndia were not copied.)
*Note:* iOS 17 has New York and SF Pro/Rounded natively; **SF Soft numeric (`.SFUISoft-*`, `.SFSoftNumeric-*`), `.ADT Slab Numeric`, `.SF Camera`, Fakt Slab Stencil Pro, Balega, Asphalt, Scheme** are tvOS-27/HomeView extras worth bundling or substituting.

---

## 6. Videos & large motion assets

| Asset | Firmware source | Specs | Copied here |
|---|---|---|---|
| **Default New idle-screen film** | `IdleScreenUI.framework/DefaultNew_SDR.mov` (95.4 MB) and `DefaultNew_HDR.mov` (98.4 MB) | HEVC 3840×2160, 29.97 fps, 120.2 s, 6.0 Mbps — slow snow-capped mountain ridge above clouds at blue hour (verified frames at 2 s / 60 s / 100 s) | `videos/IdleScreenUI/DefaultNew_SDR_720p_preview.mp4` (1280×720 H.264 CRF 28, 4.5 MB, no audio) + `poster_frame.jpg`. Full-res originals not copied (size); paths above. |
| **HomeView (J490) setup hero videos** | `Applications/Setup.app/J490_CL-{1_sv,2_sg,3_sl,4_rg}_{01..04}-HEVC.mov` (16 files, 35.5 MB) | HEVC **1088×1088**, 60 fps, 0.7–6.2 s per clip. Product renders of the square HomeView display on its speaker base (clock/widget face showing "72°") in 4 finishes (silver/space-gray/starlight?/rose-red), intercut with a person holding a ball/coloured portrait background | `Setup-J490/videos/J490_CL-*.mov` (all 16 original files) |
| **J490 Siri/AI particle burst** | `Applications/Setup.app/particles-J490.mov` (44.1 MB) | HEVC 1124×1124, 60 fps, 10.0 s, 35 Mbps — white particle sphere/nebula on black | `Setup-J490/videos/particles-J490_544_preview.mp4` (544×544 H.264 CRF 30, 2.5 MB). Original not copied. |
| Setup CA animations | `Applications/Setup.app/*J490.caar` (11 files: `Setup-J490.caar` 4.3 MB, `globe-{africa,americas,asia,australia}-J490.caar`, `language-J490.caar`, `Volume(-RTL)-J490.caar`, `NearbyPhone_{Large,Small}-J490.caar`, `sysdiagnose-heartbeat-J490.caar`) | CA archives for setup backgrounds (globe, language, volume) | `Setup-J490/caar/` |
| Apple TV / iPhone setup helper clips | `Setup.app/VideoScreen_*.mp4` (14 files, ~0.1–0.4 MB each: Siri, SiriLinwood, ClickWheel, ControlCenter; 2250×1266 60 fps H.264), `Remote_Remote-Pairing_Loop.mov` (295 KB) | tvOS/iPhone demo clips | `Setup-J490/videos/` |
| Siri setup videos | `SiriSetup.framework`: `Siri Is Ready - 480 x 250.mp4` (4.0 MB), `Speak to Siri - 480 x 250 (Dark).mp4` (2.17 MB), `(Light).mp4` (2.21 MB), `SiriEducationHomeAffordance{Light,Dark}.mov` (0.5 MB), `SiriEducationHomeButton{Light,Dark}.mov`, `SiriEducationHomeButton_3x_{Light,Dark}.mov` | Siri onboarding cards (480×250) + affordance demos | `videos/SiriSetup/` (9 files, 11 MB) |
| Speaker-group / HomePod setup videos | `SpeakerGroupSetupVisuals.framework/Videos/`: `Celebration.mov` 25.5 MB, `Idle_end.mov` 19.1 MB, `Calibration_pod_{red,green,yellow,blue}.mp4` ~5–6 MB each, `Calibration_tv.mp4` 1.1 MB, `Intro_{mini,mixed,regular}.mov` ~2.4 MB each (4K HEVC) | Home-theater/HomePod setup | **Not copied** (68 MB); list in §6 for optional pull |
| `BluetoothServicesUI` sample videos, `HeadphoneSettingsUI` `B*.mov` | not HomeView-specific | — | not copied |

Images in **`IdleScreenUI/jpg/`** (wildflower fallbacks 2560×1920/1920×2560, music fallback, collage placeholder) are the still-image half of idle-screen shuffle and are ready to use as wallpaper fallbacks.

---

## 7. SF Symbols

* `SFSymbols.framework/CoreGlyphs.bundle/Assets.car` is **78 MB**, 96,650 renditions, **8,722 image names**; `CoreGlyphsPrivate.bundle` is 17 MB, 18,956 renditions, 1,729 names. All standard SF Symbols exist natively on iOS 17 (app target), so nothing bulk was extracted.
* **Real HomeView-specific symbols exist in tvOS 27.3 CoreGlyphs** and were extracted to `SFSymbols/`:
  * `coreglyphs_homeview/` (38 names × 1×/2× = 76 PNG; CAR also holds intermediate weight/size renditions): `homeview`, `homeview.and.appletv`, `homeview.and.homepod(.fill)`, `homeview.and.homepod.mini(.fill)`, `homeview.and.homeview`, `homeview.and.speaker(.fill)`, `homeview.and.arrow.forward`, `homeview.wall.mounted`, `homeview.wall.mounted.and.arrow.forward`, `homeview.wall.mounted.and.homeview`, `homeview.wall.mounted.and.homeview.wall.mounted`, `homeview.badge.{checkmark,exclamationmark,minus,plus,questionmark,questionmark.ar,xmark}`, `homeview.wall.mounted.badge.{…}`, `homeview.slash`, `homeview.wall.mounted.slash`, `apps.homeview`, `apps.homeview.badge.paintbrush`, `apps.homeview.wall.mounted`, `apps.homeview.wall.mounted.badge.paintbrush`, `desktopcomputer.and.homeview`, `macbook.and.homeview`, `tv.and.homeview`, `homeview.and.appletv.rtl`.
  * `coreglyphs_private_homeview/` (3 names × 2 = 6 PNG): `homeview.wall.mounted.face`, `text.homeview.wall.mounted`, `text.homeview.wall.mounted.fill`.
  * Rendering: the glyph is a rounded square wall-mounted HomeView on a speaker/stand (SF Symbols variable weight/size renditions collapsed to the last-rendered size — see caveat).
* No Snoopy/Pebble-named SF Symbols exist. `HomeUICommon` carries its own HomeKit accessory icons (incl. `SiriOrbRegular/Small`, `SurroundMixedTile`).

---

## 8. Best assets to use for the replica (mapping real files → UI surfaces)

| Replica surface (HomeViewOS17 class) | Use these original files | Notes |
|---|---|---|
| **Home Modular face backgrounds** (`HVHomeModularFaceVC`, `HVMaterials`/`material1..4`) | `HomeFace/wallpapers/material{1..4}_{light,dark}.png` (1088²) | 1:1 match to the 5 static descriptors (`background: material1..4`, `colorLook.glass`); `material1..4_dark` for dark scheme. Thumbnails 120² in `HomeFace/wallpapers/thumbnails/` for gallery/picker. |
| Home face wallpaper picker / extra looks | `HomeFace/wallpapers/environment{1..4}_*`, `gradient{1..8}_*`, `illustrative{1..4}_*` + thumbnails | All 20 light/dark pairs are 1088×1088; ideal full-bleed backgrounds behind glass widgets (use dark variants for dark mode / night). |
| Home face slot layout reticles & module chrome | `HomeFace/images/home_reticle_{4slot,6slot,9slot}.png` (108×108 masks), `images/glass-swatch-overlay.png`, `images/face-grey@2x.png`, `images/face-black-numerals@2x.png`, `images/face-nonumerals-black@2x.png`, `images/hour-ticks@2x.png` | Reticles map to 4-tile 2×2, 6-tile hero+5, 9-tile 3×3 layouts; dial plates for HomeFace analog clock module/face. |
| Home face module colours (light/dark) | `HomeFace/colors.json`: `Curated/1..8/*`, `SingleColor/*`, `Glass/*`, `OffState/*`, `NoResponse/*`, `backgroundOnRedMode` | Replace procedural colour constants with exact sRGB values (e.g. Curated/1 faceBackground `#B4B6BB` light / `#000000` dark, clockTicks `#5A5D64` light / `#B4B6BB` dark). |
| Home face touch sounds (glass buttons) | `HomeFace/data/sounds/Glass/*.wav`, `HomeFace/data/sounds/Regular/*.wav` | 48 original 24-bit/48 kHz WAVs; `glass_button_small_press_01..09` / `release_01..09` for randomized taps, arrow up/down for drawer swipe. |
| **Home Cameras face** (`HVHomeCamerasFaceVC`) | `CameraFace/backyard.png` (1088², real backyard still); `HomeFace/images/homeface_camera.png` (352²) for camera module tile; `HomeUI2/CameraEventMarker*.png` (person/vehicle/animal/package markers, 140²) | Backyard.png fills the whole 544 pt canvas; event markers overlay detection badges. |
| **Weather face** (`HVWeatherFaceVC`) | `WeatherFace/StandBy-Clear.png`, `WeatherFace/StandBy-MostlyClear.png` (544², 1×/2× art); condition glyphs from `WeatherFramework/*_white@2x.png` (60², 43 conditions), `WeatherApp/cloud.sun.moon.fill*` | StandBy images are exact 544 pt face canvases for clear/partly-cloudy; pair with condition icons and colours from `WeatherApp/colors.json`. |
| Weather app / widgets backgrounds & details | `WeatherUI/` symbols (`moon.phase.0..19`, `SunriseSunset*`, `WindCompass*`, `cloud.*`, `location.*`), `WeatherUI/extras/VFX/*.ktx` cloud frame pairs (`Cumulus_SingleL_*`, `Cirrus_*`, `Stratus_*`), `FrostImageAlphaSpriteSheet.png`, `WeatherUI/extras/WeatherV136_Default_Background.vfx` | `moon.phase.*` are real moon photos for the moon widget; ktx clouds are the animated weather background source frames. |
| **Snoopy face** (`HVSnoopyFaceVC`) | `SnoopyPoster/scene_frames/suppertime_generic_10/` (152 frames, Snoopy + Woodstock dance) and `suppertime_bedtime_01/` (125 frames) — play as frame animation; `SnoopyPoster/scene_strips/*.jpg` for look thumbnails/storyboards; `SnoopyPoster/colors.json` (14 look backgrounds/foregrounds); `SnoopyPoster/images__dates__*/…` (31 date numerals 1088²) | Frame sequences are full 1088² RGBA sprites at original timing (5 phases: intro → introloop → mainaction → outroloop → outro, see plists + `scene_sprites_index.json`); other 26 scene folders exist in firmware `NanoTimeKitAssets.bundle/suppertime` if more are needed. |
| Snoopy scene scheduling / calendar gags | `SnoopyPoster/suppertime_*.plist` (187), `season_almanac.json`, `DefaultDynamicDates.plist` | Drive scene selection by routine/weather/date/season; `DefaultDynamicDates` gives sports/awards event windows mapped to calendar gags. |
| **Fade face** (`HVFadeFaceVC`) | `ClockFacePosters/DimensionalAnalogPosterExtension/Swatches__*.png` (120²/544²), `colors.json` (21 looks), `extras/{HourHandNew,MinuteHandNew,SecondHandNew,CenterPost}.obj`, `default.metallib` | Use OBJ hand meshes + look colours; `TicksDial.png` (544²) as dial reference. |
| **Analog / Digital faces** (`HVAnalogFaceVC`, `HVDigitalFaceVC`) | `ClockFacePosters/SimpleClockPosterExtension/colors.json` (32), `SimpleDigitalPosterExtension/colors.json` (24), `SimpleClockFacePosters/colors.json` (23 palettes × accent/background/primary/secondary), `AlarmWidget|WorldClockWidget/face-*.png` dial plates (572², 20+ numeral systems) | Fonts: `fonts/SFUISoft.ttc` (softNumeric), `fonts/NewYork.ttf` (newYorkSoftNumeric), `fonts/ADTNumeric.ttc`. |
| **Flow face** (`HVFlowFaceVC`) | `ClockFacePosters/ResponsiveArtPosterExtension/Swatch__*.png`, `extras/face.json` (Hermite ramps), `extras/gallery_placeholder.heic`, Patchwork metallibs | face.json holds the curated ramp colours/positions. |
| **Calendar face** (`HVCalendarFaceVC`) | `CalendarPosterExtension/colors.json` (12 looks × accent/background/numerals/secondary, light+dark), `AppIcons/CalendarPebble.png` | e.g. `Looks/Red-Blue/*`, `Neon-Blue`, `Orange-Purple`, `Mocha`, `Starlight`; fonts newYork/soft/stencil. |
| **Modular / Widget faces** (`HVModularFaceVC`, `HVWidgetGalleryViewController`) | `WidgetFaceExtension/colors.json` (32 looks × background/primary/secondary/swatch, Any/Dark/Light), `PosterKit/` + `PosterUIFoundation/` (WidgetEducation*, material, NightModeLUT, editing colors) | `curated_1..4`, `hardware_1..4`, `sage`, `slate`, `linen`, `mocha`, `mauve` are ready-made theme palettes. |
| **Photos face** (`HVPhotosFaceVC`) | `PhotosPosterProvider/` icons (216²/128²), `PhotosPosterProvider/extras/CreateAFacePhotos.ca` + `CreateAFaceShuffle.ca` (photos/shuffle icons + CA sprites), `PosterBoardFramework/shuffle-top-1..6` (640×113) | `PhotosClockPoster`/`PhotosMemoriesPoster` have no art of their own. |
| **Home app** (legacy host / widgets / tiles) | `HomeUICommon/HU*` wallpapers (`HUArchitectural`, `HUWildflowers`, `HUSunrise`, `HUBaseColor*_Blur_{light,dark}`, `HUGradientColor*_Blur_{light,dark}`), `HomeUICommon/HFImageIconIdentifier*.png` (137 accessory icons, incl. `-vibrant`), `HomeUICommon/data/HFCAPackageIconIdentifier*.ca` (94 animated icons), `HomeUI2/CameraEventMarker*`, `HomeAccessoryControlUI/*color-wheel*`, `AppIcons/Home.png` | `HU*` optionally from `HomeUICommon/HU*_Thumbnail.png`; accessory CA packages can be played via `CAStateController`/`CATiledLayer` or converted to sequences. `TVHomeUI` holds a `_legacy` superset of 169 CA icons. |
| **Home widget (HomeWidgetTV)** | `HomeWidgetTV/colors.json` (`AccentColor` #FF8D28 / dark #FF9230) + HomeUICommon icons | No dedicated images in HomeWidgetTV. |
| **Intercom / Announce / Drop-in** | `sounds/Intercom/mic_open-Announce.wav`, `sounds/Home.framework/mic_{open,closed}-Announce.wav`, `sounds/Announce/*.wav`, `sounds/DropIn/*.wav`, `AppIcons/Intercom.png` | exact original announce tones. |
| **Check In** | `SafetyMonitorUI/*.png` (Check In / Activity / Full Data / Duo layouts 430×600–828×734), `sounds/SafetyMonitor/v4_level{1,2,3}_urgent_ML.wav` | Light/Dark + RTL variants. |
| **Timers / Alarms / World Clock** | `AlarmWidget`/`WorldClockWidget` PNGs (`background@2x` 568², dial plates `face-*@2x` 572², `clocksmall@2x` 80²), `Timers/colors.json`, `Alarms/colors.json`, `Timers/extras/PlayPause_*.ca`, `Alarms/extras/firing-alarm-*.ca`, `sounds/KronoServices/{alarm1,MultipleAlarms,timer1,MultiTimers}.wav`, `AppIcons/{Timers,Alarms,WorldClock}.png`, `WorldClock/World_Clock_Dotted_Map_{light,dark}@2x.png` (4422×2214) | Ring tones + firing animations are original. |
| **SoundScapes app/widget** | `sounds/SoundScapes/<scene>/*.m4a` (real ambient audio), `SoundScapesVFXScenes/` (vfx + `*_placeholder.heic`), `SoundScapesApp/{scene}_*_icon@2x.png` (292²), `SoundScapesWidget/{scene}_*@2x.png` (310²), `SoundScapesApp/colors.json`, `AppIcons/SoundScapesApp.png` | 7 scenes: fireplace, forest, night, ocean, rain, stream, whitenoise (+ whitenoise colour variants). |
| **Siri AI / Siri** | `SiriAI/AppIcon_Assets__*.png` (12 layers 1024²: caustic, halo, rim, speculars, shadow, wave, black), `SiriAI/AppIcon.png`, `PumpkinSiriSystemUI/AppleIntelligence_BG.png`, `Siri/*.png` (54 response glyphs), `SiriSetup/*.png` + `videos/SiriSetup/*.mp4` | Layer the SiriAI caustic/rim/wave/halo over black for the orb; `AppleIntelligence_BG` = indigo backdrop. |
| **FaceTime / Messages / Find My / Sing / Mirror / Safari** | `AppIcons/{FaceTime,Messages,FindMy,Sing,TVMirror,MobileSafari}.png`, `FaceTime/facetime_icon_splash*.png`, `FaceTime/top-shelf__full-screen@2x.png` (3840×2160), `FindMy/people_avatar_sample_0{1,2,3}@2x.png` (300²) + device icons, `Sing/wide-image@2x.png` (4640×1440), `FaceTime/extras/confirmOnNearbyDevice*.caar` | App-host chrome assets; `Sounds/FaceTime/vc~ringing.aif`. |
| **Pebble Settings / Setup / Onboarding** | `PebbleSettingsApp/Appearance{Auto,Dark,Light}@2x.png` (220² HomeView UI previews), `GlassBackground_{light,dark}@2x.png` (992×400), `FinishSettingUp_{light,dark}@2x.png`, `PebbleSettingsAccessibility/clouds1..5@2x.png` (1136×700), `AppIcons/PebbleSettingsApp.png`, `Setup/*.png` (device frames, app tile icons), `sounds/Setup-J490/*`, `Setup-J490/videos/J490_CL-*.mov` (1088² product renders), `Setup-J490/caar/Setup-J490.caar` | These are actual J490 HomeView renders and setup sounds. |
| **Idle screen / ambient photo shuffle** | `IdleScreenUI/jpg/fallback 0..8@2x.jpg` (wildflower photos 2560×1920/1920×2560), `music fallback@2x.jpg`, `placeholder@2x.jpg`, `IdleScreenHost/shuffle-placeholder@2x.png`, `videos/IdleScreenUI/DefaultNew_SDR_720p_preview.mp4` + `poster_frame.jpg`, `IdleScreenHost/BOOP.wav`, `sounds/UISounds/home_device_*.caf` | Loop the 720p preview for the default ambient video; use fallback photos for photo shuffle tiles. |
| **Liquid Glass / materials / controls** | `MaterialKit/` (`lumaDodgePillMap`, `luminanceColorMap`, `lumaDodgePillCorners@2x`), `PebbleUI/blurMask-{66,89,102}.png`, `MaterialKit/legacyLuminanceColorMap`, `CoreMaterial`/`Charcuterie`/`PebbleUI` recipes (already in `RE/data/materials.json`), `DesignLibrary/WindowControl*` | Luminance ramps and blur masks for glass pill rendering. |
| **App drawer icons (Charcuterie / Smart Stacks)** | `AppIcons/*.png` (23), plus `SoundScapesApp`, `SiriAI` folders for alternate icon art; `Reminders/ListBadge*.png` for list badges; `UnifiedMessagingKit/*logo*.png` | 1024² PNGs downscale cleanly to 60–110 pt drawer tiles. |
| **System UI / banners / pairing** | `TVSystemUI/atv_homepod*.png` (1400²), `TVSystemUI/RecognizeMyVoice-*.png`, `TVSystemUI/extras/DefaultWallpaper.jpg`, `SpeakerGroupSetupKit/home-theater-welcome-hero-*.png`, `PosterBoardFramework/*_hero@2x.png`, `DesignLibrary/WindowControlBodies/*`, `HomeUI2/WalletKeyUWB-ApproachAngle-*.png` | Home theater / Apple TV / HomePod pairing and proximity art. |
| **HomeView device glyph** | `SFSymbols/coreglyphs_homeview/*.png` (38 symbols), `SFSymbols/coreglyphs_private_homeview/*.png` (3), `AppIcons/Home.png` | Use for Settings rows, onboarding, "Add HomeView" style illustrations; on iOS 17 render via bundled PNGs or custom vector (symbols are tvOS 27-only). |
| **UI click / feedback sounds** | `sounds/UISounds/Tock.caf`, `Tink.caf`, `Swish.caf`, `focus_change_{small,large}.caf`, `key_press_click.caf`, `navigation_push/pop.caf`, `alarm.caf`, `Doorbell.caf`, `ReceivedMessage.caf`/`SentMessage.caf`, `home_device_*.caf`, `New/*.caf` | `AVAudioPlayer` with `.caf` works on iOS 17; `Tock` 0.02 s for toggles, `Swish` 0.70 s for drawer/app transitions. |
| **Face / widget fonts** | `fonts/NewYork.ttf`, `fonts/SFUISoft.ttc`, `fonts/SFUIRounded.ttf`, `fonts/ADTNumeric.ttc`, `fonts/SFCamera.ttf`, `fonts/FaktSlabStencilPro-medium.otf`, `fonts/DIN*.ttf` | Register via `CTFontManagerRegisterFontsForURL` (check licensing before shipping) or substitute system New York/SF Rounded on iOS 17. |

---

## 9. Not extracted / limitations (honest list)

1. **Full-res videos** — `IdleScreenUI/DefaultNew_{SDR,HDR}.mov` (95/98 MB), `particles-J490.mov` (44 MB), `SpeakerGroupSetupVisuals/Videos/*` (68 MB), `Setup.app` J491 clips (~38 MB), `BluetoothServicesUI`/`HeadphoneSettingsUI` videos were left in the firmware to respect the 800 MB budget; small transcodes/previews and exact paths are given in §6.
2. **Snoopy sprite atlases** — 26 of the 28 on-disk `NanoTimeKitAssets.bundle/suppertime/*` folders are represented by 12-frame strips + frame index only (raw sequences not copied, 178 MB total). 159 of the 187 scene plists reference MobileAsset `CharacterFace` atlases that are **not present on the firmware image at all** (only downloadable).
3. **Vector layers of Icon Composer app icons** (`AppIcon_Assets/*` SVG inside CAR) are not rasterised; flattened 1024² `AppIcon` PNGs are provided (and SiriAI/SoundScapesApp exported their bitmaps).
4. **PackedImage atlases** (`ZZZZPackedAsset-*` pages in HomeFace/WeatherUI/HomeUICommon/Reminders/etc.) were skipped (internal packed sprite pages; public assets extracted separately).
5. **Multi-size symbol renditions** collapse to one file per name/scale (last size wins) — affects SF Symbols and a few `dolby`/`autoMix`/`Siri` glyphs; layout/colour data unaffected.
6. **WeatherUI `.ktx` clouds are not decoded** (kept as original KTX GPU textures); `WeatherV136_*.vfx` kept as original VFX binaries. `SoundScapesVFXScenes/*.vfxbin` kept as originals (not decoded).
7. **PebbleSettingsApp QR codes** (10000² / 20000² px) pruned; `IdleScreenUI` photos re-encoded PNG→JPEG q90 (source renditions were JPEG anyway).
8. **Framework binaries / dyld shared cache** were not extracted (per task scope; see `RE/REVERSE_ENGINEERING.md` and `RE/data/` for binary analysis).
9. **Catalogs skipped as irrelevant/giant** (present in firmware, not extracted): `ChatKit` (18.5 MB), `VideosUI` (5.4 MB), `SeymourUI` (3.9 MB), `PhotosUIPrivate`, `TVMLKit`, `MapKit`, `ShareSheet`, `PassKit*`, `GameCenter*`, `Fitness*`, `AvatarUI`, `SFSymbols` bulk (only HomeView symbols extracted), `MobileCoreTypes.bundle`, `UIKitCore/Artwork.bundle`, `StoreDemo*`, system preference bundles other than Pebble ones.
10. **Tools provenance** — `carextract2.m` and extraction/contact-sheet scripts live in the session scratch dir (`/private/var/…/T/opencode/scratch_assets/`), not in the project; the provided `tools/carextract` was not modified. `carextract2` occasionally exits with SIGTRAP (status 133) during CoreUI teardown *after* writing all files and manifests; outputs are complete.
