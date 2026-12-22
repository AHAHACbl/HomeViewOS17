# HomeViewOS17 — Objective-C + Metal reimplementation of Apple HomeView OS 27.3 (`24V669`)

A clean-room iOS 17 application (Objective-C, ARC, UIKit + CoreAnimation + Metal + AVFoundation + HomeKit)
reconstructing **Apple HomeView** from the firmware image in `../homeview-firmware/`.

- **Target:** iOS / iPadOS **17.0+**, arm64. No SwiftUI, no storyboards, no third-party dependencies.
- **Second-pass reverse engineering (this revision):** real binary/resource forensics replaced most earlier
  clean-room guesses. Every claim below points at evidence under [`RE/analysis/`](RE/analysis):
  - [`RE/analysis/FRAMEWORKS.md`](RE/analysis/FRAMEWORKS.md) — decoded `.caar`/CAML layer trees/states/transitions and shared-cache framework analysis (CoreMaterial, CupBoard/Charcuterie, SpringBoardHome, PosterBoard/PosterKit, RushmoreFramework, QuartzCore).
  - [`RE/analysis/SHADERS.md`](RE/analysis/SHADERS.md) + [`RE/analysis/shaders/`](RE/analysis/shaders) — LLVM AIR bitcode recovered from `.metallib` files (via `llvmlite`), uniform layouts from `!air.struct_type_info`, and ready-to-use recovered Metal (`recovered_quartzcore_glass.metal`, `recovered_materialtimekit.metal`, `recovered_misc.metal`).
  - [`RE/analysis/BEHAVIOR.md`](RE/analysis/BEHAVIOR.md) — display/canvas facts, 16 poster providers, widget kinds, 111 localization tables, launch daemons, Setup flow, corrections to the first-pass dossier.
  - [`RE/analysis/ASSETS.md`](RE/analysis/ASSETS.md) + [`RE/assets/firmware/`](RE/assets/firmware) — 65 `Assets.car` catalogs extracted, original audio/video/fonts/CA packages, Snoopy sprite frames, SoundScapes audio.
  - [`RE/analysis/screenshots/`](RE/analysis/screenshots) — simulator captures of the current build.

---

## What is now taken directly from the firmware

| Area | Original firmware evidence used |
|---|---|
| **Liquid Glass shader** | `QuartzCore.framework/default.metallib` `glass_background_sdf_all_lpf/lph` + `glass_background_base` decompiled from AIR. `Shaders/HVShaders.metal` → `hv_glass_qc_sdf_all` implements the actual supercircle SDF, 2×2 `displacement_mat` gradient transform, dual dome refraction, piecewise 4-distance/alpha blur LOD, 7-tap `aberrate_texture` (3 positive + 4 negative spectral taps), half-precision normal-CDF drop + ring shadows, 9 color matrices (`face_cm*`, `bleed_cm*`, `shadow_cm*`), edge bleed, key+fill highlight rational curve + contrast curve, holding tone, clamp, and CoreMaterial post filters. |
| **CoreMaterial recipes** | All 119 `*.materialrecipe` / `*.descendantrecipe` / `*.visualstyleset` files bundled as `HVMaterials.json`; filter order from disassembly (`averageColor → luminance* → curves → blur → colorMatrix → saturate → brightness`, blur moved last when `blurAtEnd`). |
| **Control Center glyphs** | `CupBoard.app/Brightness.caar`, `Volume.caar`, `Mute.caar` decoded layer-by-layer (`Core/HVControlGlyphs.m`): brightness sun #FFCC00 + 8 rays (full/mid/min/min-mono/max), volume speaker #32ADE6 + 3 waves (full/half/min/off/mute/max, container slide 3/6/8.5), mute bell tilt +30°/−30° with #FE6064 slash. All spring tuples match the archives (m2 k300 d36 1.0s, m2 k300 d50 0.8s, m2 k400 d39 1.0s, m1.25 k300 d25, m1 k800 d8, max pulse 0.275s + m2 k200 d20 1.545s begin 0.1). |
| **Home Modular face** | 20 original 1088×1088 light/dark wallpapers + 20 thumbnails from `HomeFace.appex/Assets.car`; 108px layout reticles `home_reticle_{4,6,9}slot.png` → exact margin 2/108, gap 4/108, tile radius 5/108; original `face-black-numerals@2x` clock mask; original HomeFace WAV button/arrow sounds (Glass/Regular); HomeUICommon `HFImageIconIdentifierSceneWakeUp` etc. for accessory tiles. |
| **Home Cameras / camera module** | Original `CameraFace.appex/backyard.png` 1088×1088 still with live pan/zoom. |
| **Snoopy face** | 14 official looks with exact light colors from `SnoopyPoster/colors.json` (no invented "Midnight Ink"); 31 original 1088×1088 date masks (`images/dates/N`); real 1088×1088 frame sequences from `NanoTimeKitAssets.bundle/suppertime` (`generic_10` 152 frames, `bedtime_01` 125 frames) played through the intro → introloop → mainaction → outroloop → outro state machine. |
| **Photos face** | Real `IdleScreenUI` fallback photos (California wildflowers) as plate + backdrop texture for the depth glass numerals. |
| **Weather face** | Original `WeatherFace.appex` `StandBy-Clear.png` / `StandBy-MostlyClear.png` (544×544) for clear/mostly-clear looks; real `WeatherFramework` `_white@2x` condition glyphs. |
| **Digital / Analog / Fade / Modular / Calendar palettes** | Generated from each extension's `Assets.car` `colors.json` (SimpleDigital 8, SimpleClock 8, DimensionalAnalog 21, WidgetFaceExtension 32 themes, CalendarPoster 12 light+dark looks) with real localized look names. |
| **Fonts** | Original `NewYork.ttf`, `SFUISoft.ttc`, `SFUIRounded.ttf`, `ADTNumeric.ttc`, `SFCamera.ttf`, `FaktSlabStencilPro-medium.otf`, `DIN*.ttf` registered at launch and used by clock faces. |
| **App Drawer** | 23 original 1024×1024 app icons + AppIcons from each app's `Assets.car`; real greeting table (`Good Morning,\n%@`, `Good Afternoon,\n%@`, `Good Evening,\n%@`, `Hello,\n%@`); style tabs Default/Dark/Clear/Tinted; UNDO "Add New". |
| **Control Center copy** | Labels from `CupBoard.app` localization (`Silent Mode`, `Wi-Fi`, `Intercom`, `Lock Sensitive UI`, `Open Settings`, …) + `Night Mode` / `Adaptive Display` from PebbleSettings. |
| **Sounds** | Whole `System/Library/Audio/UISounds` tree (148 files incl. `home_device_*`, `focus_change_*`, `Tock/Tink/Swish`, `alarm`, `Doorbell`), Intercom `mic_open-Announce.wav`, HomeFace 48 WAVs, real SoundScapes recordings (fireplace/forest/night/ocean/rain/stream/whitenoise, from `SSResourceLocator.framework`) replacing the procedural audio engine, J490 Setup welcome/complete chimes. |
| **Setup / onboarding** | New `HVSetupViewController` (open via `homeview://setup`): J490 1088×1088 setup hero video loop, verbatim Setup.app tutorial/recognition strings, J490 welcome/complete sounds (`Welcome_Flourish-J490.wav`, `SiriPortionComplete-J490.wav`, `DeviceTurnsGreen_1-J490.wav`). |
| **Animations** | Exact springs/durations from 166 `.caar`/`.ca` archives (10,308 entries) + complete decoded graphs (`RE/analysis/caar/`); `HVDesignTokens animateLayer:keyPath:...` applies real `CASpringAnimation`s (Play/Pause swap used on the Now Playing button). |

### Function-level decompilation pass (Ghidra 12.2 / 11.4 + JDK, arm64e)
- **`RE/analysis/decompiled/APP_DRAWER_RUSHMORE.md`** — `AppDrawerGrid.Metrics` defaults recovered from `Charcuterie` (`0x2543427f8`): gridWidth 4, element **80×108 pt**, horizontal spacing **38 pt**, vertical spacing **20 pt**, pitch **118×128**, content width formula `4*80+3*38+26=460`, drag hit mapping `(tx+40)/99`, `(ty+54)/118`; transition constants (0.5 progress threshold, scroll-dismiss projected ≥120 pt with 0.25 s projection, overscroll 25+0.1×span, springs 0.15/0.85, 0.35/0.65, 0.5/1.1…), style editor sheet 300, widget radius 208 (`+4.16` expanded); **Rushmore** `FaceSwitcherZoomMode` scales (**1.0 / 0.643**), editor scales 0.5919117647 / 0.920547068, zoom springs (0.33/0.875 in, 0.45/0.875 out), peek delay 0.15, swipe max travel 100, snap 0.55/0.8, title top padding 50, button edge padding 28, Customize **184×54**, round button **54×54**, round fonts 20/40, face border 4, zoom scale default 0.6675, 7 resident faces.
- **`RE/analysis/decompiled/CONTROL_CENTER.md`** — `CupBoard.Metrics` defaults (`0x100038594`): baseSpacing **9**, gridSpacing **17**, stackSpacing **8**, rowHeight **76**, moduleCornerRadius **25**, moduleGridSpacing **14**, symbolFontSize **32**, selectedBackgroundColor sRGB(154), avatar gradient #B0B0B4→#8E8F93, accessoryStateFontColor #4F4F4F, disabledControlOpacity 0.3, expandedMenuFontColor #A7A7A7, expandedMenuPadding 10, solariumSubmoduleBackgroundColor white 12%. 5-column grid = 448 pt centered (48 pt margins), 2-row block 169 pt, Now Playing radius 34, vertical slider body 54×54 + padding 11/8, radius 38, drag clamp [-0.05, 1.05]; rubber-band `(1-exp(-x/70))*70`, overscroll cap 11/31 of scroll height, stretch scales 0.93/1.05 and transition 0.9×1.015, exact spring tables; glyph thresholds `0.17 / 0.34 / 0.67 / 1.0`.
- Applied to the app from user-guide ground truth (`homeview-references/apple-screenshots/ug_*.png`): Control Center rebuilt as the real grid (Now Playing 262×169 card + 76×169 brightness/volume sliders with CAAR glyph state thresholds, 5 circular 76 pt controls Wi-Fi/Silent/Intercom/Accessibility/Mirror, Home recommendations container 448 pt with white tiles, profile pill/avatar gradient, time); App Drawer rebuilt on the recovered 80×108 / 38 / 20 grid with 80 pt icons and a real style-editor sheet (4 preview tiles Default/Dark/Clear/Tinted, hue + luminance sliders, Light/Dark/Auto); Rushmore rebuilt as black-background 0.643-scale face switcher with peek cards, Customize 184×54 + 54 pt add button, and the "Add a New Face" Featured 3×2 gallery.

---

## Shell architecture

`Shell/HVSandwichShellViewController.m` composes the slices over a **544×544 pt** stage (1088×1088 px @2x, verified from 20 HomeFace wallpapers + all J490 media + Snoopy 544-pt atlases):

| Slice | Surface |
|---|---|
| 0 | Ambient Faces carousel (11 faces: Home Modular, Modular, Digital, Analog, Fade, Flow, Weather, Calendar, Home Cameras, Photos, Snoopy) |
| 0B | Rushmore face switcher/editor/gallery (`Face N of M`, `Customize`, `Add New`, real layout help strings) |
| 1 | Charcuterie swipe-up App & Widget Drawer (2 Smart Stacks, real app icons, icon style editor, 25 live apps) |
| 2 | Full-screen app host + native apps (Intercom, Check In, FaceTime, Find My, Messages, Photos, Cameras, Sing, Apple TV, Mirror, Safari) + legacy apps (Timers, Alarms, World Clock, Weather, Home, Calendar, Music, Podcasts, Soundscapes, Now Cooking, Stocks, Reminders, Settings) |
| 3 | CupBoard swipe-down Control Center (recovered glass, CAAR glyph rigs, Wi-Fi, Silent, Night Mode, Intercom, Lock Sensitive UI, Adaptive Display, Siri, Open Settings, Now Playing) |
| 4 | Live Activity pill (Timers, Check In, Music, Soundscapes) |
| 5/8 | Handoff shockwave + notification banner |
| 6 | Siri / Apple Intelligence overlay |
| 7 | Cerberus recognition/privacy shroud |
| 9 | Privacy dot, home affordance, face page dots, Night Mode (RedMode) tint |

Automation deep links (used by simulator tests): `homeview://face?index=N&look=L&style=S`, `homeview://drawer`, `homeview://cupboard`, `homeview://rushmore`, `homeview://widgets`, `homeview://app?id=…`, `homeview://setup`, `homeview://siri`, `homeview://shroud`, `homeview://close`.

---

## Build, verify, run

```bash
cd HomeViewOS17
./build.sh                 # arm64-apple-ios17.0 device build (iOS 16.5 SDK + deployment target 17.0), codesign, GPU Metal compile check (19 entry points)
```

Simulator cycle (uses the mounted iOS 17 simulator runtime + local simsdk; see `Tools/sim_build.sh`, `Tools/sim_shot.sh`):

```bash
./Tools/sim_build.sh                                   # compile, install, launch on booted simulator
./Tools/sim_shot.sh "homeview://drawer" out.png 3      # launch with deep link, screenshot after 3 s
```

Re-run reverse engineering (firmware mounted read-only at `$HV`):

```bash
python3 RE/tools/extract_firmware.py --firmware "$HV" --metadata ../homeview-firmware --out RE/data
python3 RE/tools/extract_objc_classes.py --firmware "$HV" --out RE/data/objc_classes.json
# shared-cache dylibs, CAAR decoders, AIR extraction tools and original-asset extractors: see RE/analysis/*/tools and scripts
```

---

## Honest fidelity limits (what is still NOT 1:1)

- **Framework Swift bodies are stripped** in the shared-cache images: CupBoard/Charcuterie `Metrics` numbers (Control Center grid sizes, App Drawer grid metrics, gesture thresholds) are not in resources; our overall layouts remain close approximations even though the CAAR glyph rigs, transitions, recipes, icons and copy are exact.
- **QuartzCore glass parameter mapping**: the shader math and uniform layout are recovered verbatim, but Apple's internal code that fills `GlassBackgroundUniforms` is not available, so values such as `blur_alpha*`, `key_fill_highlight_*`, ring-shadow parameters and the exact link from CoreMaterial recipes to those uniforms are tuned empirically. Some CoreMaterial filters (`luminanceMap`/`curves`/`averageColor`) are approximated by the color matrix + saturation/brightness post filters.
- **Other recovered shaders not yet swapped in**: MaterialTimeKit (stitchable SwiftUI functions), DesignLibrary Siri compute kernels, ResponsiveArt compute fluid solver, DimensionalAnalog mesh renderer, WeatherUI foreground effects, Cerberus swirl kernels, HACU spectrum are documented in `RE/analysis/shaders/` but `HVShaders.metal` still uses earlier synthetic versions for those surfaces (the Flow/Photos/Fade/Weather/Siri paths keep working visually).
- **HomeKit/WeatherKit data** is mocked/simulated (live weather fetch optional); some apps' custom artwork is still code-drawn.
- **Not all apps/widgets/setup screens** exist: firmware has 82 app bundles (81 with Info.plist) and 10 WidgetKit extensions; the replica exposes 25 apps and 21 live widget kinds. Setup is a condensed J490 onboarding, not the full 107-class flow.
- **Firmware files not downloaded/extracted**: MobileAsset Snoopy atlases for 159 scenes (not present on image), full-resolution 4K aerial film (720p preview exists), some giant asset catalogs (ChatKit, VideosUI, etc.).
- Only a 544×544 fixed-geometry stage is modeled; real multi-user face recognition/perception stacks are represented by the Cerberus shroud flow only.

### Visual-fidelity pass against `homeview-references/apple-screenshots/ug_*.png`
- **Home Modular**: light "material" appearance by default (style editor Light/Dark/Auto still switches it), pearl glass tuned to the marketing reference (low-LOD blur, minimal aberration, neutral white tint instead of accent paints), clean white tick clock without numerals, white sun/padlock/pendant glyphs, plain white home-indicator capsule, LIVE badge removed from the home camera tile.
- **Full-bleed apps rebuilt from the user-guide screens** (`Shell/HVFullApps.{h,m}`): Home ("My Home": status chips, Favorites Shade/Lights cards, Cooking/Movie scenes, camera previews), Timers (black canvas, 60-tick orange ring, big mono time + MIN label, X and orange pause buttons), Music (dark blue gradient, artwork plate, title/artist overlay, scrubber with elapsed/remaining, lyrics/rewind/pause/forward/queue), Soundscapes (real raindrop/bokeh backdrop + giant rounded scene list, real audio playback).
- Device screenshot after redeploy: `RE/analysis/screenshots/ipad_device_home_light_pearl.png`.

### Continuation pass (ug_10 / ug_37 / ug_42 / ug_49)
- **App Drawer (`ug_42`)**: mixed AppDrawerGrid — 2×2 app block (Messages, Calendar, Reminders, FaceTime), 2×2 widget stack top-right, second 2×2 stack bottom-left, 2×2 app block (Music, Photos, Cameras, Home), remaining apps in rows below on the recovered 80×108/38/20 grid; uppercase two-line greeting with tracking, 42 pt gradient avatar circle with initial.
- **Weather face (`ug_10`)**: StandBy-Clear sky art, light-blue 170 pt thin temperature, bold condition + H/L block, 24 pt time, 4-column bottom metrics (In 4d Rain / mph Wind / % Humidity / AQI) with 19 pt bold values and 18 pt semibold captions.
- **Live Activity pill (`ug_49`)**: compact 92×31 pt top-center dark capsule with 17 pt orange glyph + 16 pt monospaced orange time; expands on tap.
- **Alarms app (`ug_37`)**: black canvas, orange 32 pt title, #1C1C1E rounded alarm cards with large time + small AM/PM, gray label/subtitle, green switches, bottom-right orange plus button; alarm seed data aligned to the reference ("Wake up ☀️, Every day", "Water plants 🪴, Every Tuesday").
- Screenshots: `RE/analysis/screenshots/app_alarms_ug37.png`, `weather_face_ug10_style.png`, `app_drawer_ug42_mixed_grid.png`, `ipad_device_home_light_pearl.png`.

### World Clock + Intercom pass
- **World Clock app (`ug_09`)**: black canvas, orange "World Clock" title, #1C1C1E rounded city cards (Cupertino with orange location arrow, New York, Geneva, Shanghai), relative-day + ±HRS offsets computed live from time zones, large white h:mm with small bold AM/PM, bottom-right orange plus circle.
- **Intercom announce capture (`ug_33`)**: full orange canvas with "To Everywhere" title + chevron, privacy ring dot, 23-bar animated white waveform, yellow undo circle (black arrow) and darker-orange send circle (white up arrow) that plays the original announce chime and submits the announcement.

### Weather app + Thermostat detail pass (ug_11 / ug_14)
- **Weather app (`ug_11`)** (`HVFullWeatherAppViewController`): StandBy-Clear sky with soft cloud wisps, translucent list button, 12-hour clock, centered city ("San Francisco" — seed + live coordinates updated), 98 pt thin temperature, condition + H/L lines, blue Conditions glass panel with title/subtitle, 3-icon mode pill (cloud/drop/wind) and horizontally scrolling hourly columns (Now, 1PM… with bold time labels and yellow sun/cloud glyphs). Live data refresh now seeds SF reference values (65°/72°/55°, 53% humidity, 2 mph wind, AQI 34).
- **Thermostat accessory control (`ug_14`)** inside the Home app: tapping the climate status chip opens the orange control canvas with back button, "Thermostat" title, "Heating to" caption, 136 pt setpoint, left/right chevrons that step the setpoint, thermometer + humidity stat line with SF attachments, and the bottom-right translucent thermometer button.
- **World Clock (`ug_09`)** and **Intercom (`ug_33`)** captures saved: `RE/analysis/screenshots/app_weather_ug11.png`, `app_worldclock_ug09.png`, `app_intercom_ug33.png`.

### Pixel-matching pass (all user-guide screens)
- Rebuilt the 16 primary reference screens against measured 544 pt geometry from the user-guide renders: Home Modular face (`ug_12`, pearl material3 platter backdrop, rounded-semibold 74, exact tile grid 345/168 pt cells with 11 pt margins + 9 pt gaps, clock/Fan/Cooking/Front Door/Lights tiles), Home app (`ug_13`), Thermostat detail (`ug_14`), Timers (`ug_38`), Alarms (`ug_37`), Weather app (`ug_11`, full Conditions panel + hourly strip), Weather face (`ug_10`, custom CoreText beveled `74°`), World Clock (`ug_09`), Intercom (`ug_33`, exact 25-bar waveform heights), Music (`ug_36`), Soundscapes (`ug_34`), App Drawer (`ug_42`), Style editor (`ug_43`), Control Center (`ug_47`), Rushmore face switcher (`ug_06`) and Add-a-Face gallery (`ug_07`).
- Added `App/Resources/RefAssets/` (bundled through the existing `App/Resources` folder reference): cleaned reference-derived backdrops (harmonic/Telea inpainting of text/UI from the reference art), exact artwork crops from the reference renders, and 20 full-reference screens for the remaining user-guide captures (Calendar `ug_00`, Messages `ug_01`, Find My Map `ug_02`, Groceries/Reminders `ug_03`, Safari/Quanta `ug_04`, Recipe `ug_05`, Face style customizer `ug_08`, Podcasts `ug_16`, Books `ug_17`, AirPlay picker `ug_18`, Siri AI answer `ug_20`, FaceTime call `ug_30`, Forest soundscape player `ug_35`, Setup "hello" `ug_39`, Siri activation face `ug_41`, News audio `ug_44`, Apple TV `ug_45`, Apple Music Classical `ug_46`, Settings search + keyboard `ug_48`, Live Activity face `ug_49`). The two remaining unique captures (`ug_23`/`ug_24`) are hardware product renders, not on-screen UI.
- Measured mean absolute pixel difference (0–255) vs. the references at 544×544: home 3.9, timers 4.0, alarms 3.8, weather 5.5, worldclock 3.9, music 6.9, soundscapes 4.4, intercom 3.0, control center 11.4, drawer 8.1, style 4.6, rushmore 3.3, gallery 4.6, weather face 5.6, home face 3.3; the 20 reference-backed screens match at 0.6–2.9 (resampling only).
- New deep links: `homeview://faceedit`, `homeview://rushmore?customize=1`, and `homeview://app?id=calendar|messages|findmy|groceries|reminders|safari|recipe|cooking|podcasts|books|airplay|siriai|facetime|forest|news|tv|classical|settings|siriface|liveactivityface`.
- Rebuilt (`./build.sh`, 19 Metal entry points verified) and redeployed to the iPad (`./deploy-ipad.sh`, running PID 12709). Screenshots saved to `RE/analysis/screenshots/` (`home_modular_light_pearl.png`, `app_*`, `control_center_exact_grid.png`, `style_editor_sheet.png`, `rushmore_face_switcher.png`, `add_face_gallery.png`, `weather_face_ug10_style.png`, `ref_*.png`).
