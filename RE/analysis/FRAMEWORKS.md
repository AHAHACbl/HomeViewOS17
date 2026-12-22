# HomeView OS 27.3 (24V669, HomeAccessory17,1 / j490ap) — Framework & Binary Analysis

**Scope.** This document records *what the actual binaries and resources in the mounted firmware contain*, with
addresses, symbol names and decoded data so every claim can be re-verified. Nothing in the app source tree was
modified. Artifacts referenced here live under `RE/analysis/` and `RE/dsc/`.

- Firmware mount (read-only): `HV=/private/var/folders/k8/m588kyfj1k1ggvqxtfdp9_1w0000gp/T/opencode/hv-os`
- Dyld shared cache: `$HV/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e` (2922 images, arm64e, tvOS 27.3)
- Extracted shared-cache dylibs (with `--slide --objc`, so `otool`/`llvm-objdump`/`llvm-nm` see local and ObjC symbols):
  `RE/dsc/` — Charcuterie, CoreMaterial, MaterialKit, MaterialTimeKit, DesignLibrary, PosterBoard, PosterKit,
  PosterUIFoundation, PosterFoundation, SpringBoardHome, PebbleUI, PebbleNowPlaying, QuartzCore, BannerKit,
  ChronoKit, ChronoCore, HomeUI2, HomeUICommon, HomeAccessoryControlUI, WeatherUI, BackBoardServices (75 MB on disk, 22 files).
- Decoded CA archives: `RE/analysis/caar/*.json` (95 NSKeyedArchiver `.caar`/`.ca` files decoded + 78 CAML `.ca` bundles).
- Evidence levels used below: **[DISASM]** = read from disassembly at the given address; **[OBJC]** = ObjC metadata /
  class-dump from the binary; **[SYM]** = symbol table / strings in the binary; **[DATA]** = decoded archive/resource
  (`.caar`, `.caml`, plist, materialrecipe, localization); **[INFER]** / **UNCERTAIN** = reasoning not directly proven.

Tools used: `ipsw dyld extract --slide --objc`, `otool -oV`, `llvm-nm`, `llvm-objdump -d`, `dyld_info -objc`,
plus two Python decoders written for this analysis (`caar_dump.py`, `caml_dump.py`; copies included in
`RE/analysis/caar/`). The shared-cache `ipsw dyld disass` annotator was tried but its symbol cache is 1.1 GB, so
it was not kept; local symbol-annotated `llvm-objdump` output is used instead.

---

## 1. CoreAnimation archives: exact Control Center / Now Playing / icon geometry

### 1.1 How `.caar` files are encoded (verified from the decoded graph)

All `.caar` files are `NSKeyedArchiver` binary plists (`$archiver = NSKeyedArchiver`, `$version = 100000`) whose
root is a dictionary with `documentWidth`, `documentHeight`, `rootDocument = "main.caml"`, `loopingEnabled`,
`geometryFlipped`, `touchesColor = "1 1 0 0.8"`, `timelineMarkers` and `rootLayer`.

The object graph uses these custom `CACodingProxy` classes (all confirmed in the decoded graphs of
`Brightness.caar`, `Volume.caar`, `Mute.caar`):

| Archive class | Encoding keys | Meaning |
|---|---|---|
| `LKCGColorCodingProxy` | `r g b a` (floats, extended-range; can be >1 or <0, e.g. BouncyBars `r=1.0702 g=-0.1630 b=0.1826`) | CGColor |
| `LKNSValueCodingProxy` | `kind=0` → `x,y` = CGPoint; `kind=2` → `x,y,width,height` = CGRect; `kind=3` → `m11..m44` = CATransform3D | NSValue |
| `LKNSArrayCodingProxy` / `LKNSDictionaryCodingProxy` | `array` / `dict` UID | containers |
| `CAFilter` | `CAFilterType`, `CAFilterName`, `CAFilterInputs` (dict) | CoreAnimation filter (e.g. `vibrantColorMatrix` with `inputColorMatrix`) |
| `LKState` | `name`, optional `basedOn`, `elements` (array of `LKStateSetValue`) | named layer state; states *inherit cumulatively* via `basedOn` |
| `LKStateSetValue` | `keyPath`, `target` (UID → layer), `value` | sets a KVC value on a layer in a state |
| `LKStateTransition` | `fromState` (`"*"` = any), `toState`, `elements` (array of `LKStateTransitionElement`) | transition table |
| `LKStateTransitionElement` | `target` (UID → layer), `key`, `animation` (UID → `CASpringAnimation` / `CABasicAnimation` / `CAKeyframeAnimation`) | one animated key |
| `CASpringAnimation` | `mass`, `stiffness`, `damping`, `duration`, `fillMode`, `keyPath`, `removedOnCompletion` (false), optional `beginTime`, `velocity`, `mica_autorecalculatesDuration` | spring animation; `derived`: ω₀=√(k/m), ζ=d/(2√(km)) |
| `CABasicAnimation` | `duration`, `beginTime`, `fillMode`, `keyPath`, `timingFunction` (`c1x=0.25, c1y=0.1, c2x=0.25, c2y=1` = `[[CAMediaTimingFunction alloc] initWithControlPoints:0.25:0.1:0.25:1]`, i.e. UIKit "ease-out-ish" curve, *not* standard ease-in-out) | eased fade/scale |
| `CAKeyframeAnimation` | `values`, `keyTimes`, `calculationMode` (`cubic`), `keyPath`, `duration`, `repeatCount="inf"`, `fillMode="both"` | loops (Skip ring stroke, BouncyBars equalizer) |

`CALayer` dictionaries carry `__CACodingContents` (the key list; redundant with the dict keys and ignored by the
decoder) and the documented CALayer KVC keys: `bounds` (CGRect), `position` (CGPoint, center in the parent's
coordinate space), optional `anchorPoint` (default 0.5,0.5), `cornerRadius`, `cornerCurve` (`circular` in all
CupBoard/NowPlaying archives; `continuous` in most CAML), `backgroundColor`, `opacity`, `hidden`, `transform`,
`sublayers`, `mask`, `filters`, plus class-specific keys (`instanceCount`/`instanceTransform` on
`CAReplicatorLayer`, `path`/`fillColor`/`strokeColor` on `CAShapeLayer`). Coordinates are in the *document's own
canvas* — 48×48 pt for the CupBoard glyphs, 84×84 pt for PebbleNowPlaying, 100×100 pt for BouncyBars.

Pixel frame computed by the decoder from `position` and `anchorPoint` (default 0.5): `frame.x = pos.x − ax·w`,
`frame.y = pos.y − ay·h`. For example Volume's full-size speaker has bounds 15.295×22.119 and position
(23.2049, 33.1176) → frame x=15.557, y=22.058. **Note:** the root `brightness` layer of `Brightness.caar` has
`geometryFlipped = true` (all other decoded roots have it false/absent); this flips y for its children in
CoreAnimation playback.

### 1.2 Decoded artifacts inventory (`RE/analysis/caar/`)

| File (under `RE/analysis/caar/`) | Format | Canvas | Notes |
|---|---|---|---|
| `Applications__CupBoard.app__Brightness.caar.json` | NSKeyedArchiver | 48×48 | 11 layer nodes (incl. mask subtree; 4 nesting levels), 5 states, 10 transitions |
| `...__Brightness_IncreasedContrast.caar.json` | NSKeyedArchiver | 48×48 | same graph, high-contrast color/effect variant |
| `...__Volume.caar.json` | NSKeyedArchiver | 48×48 | 26 layer nodes, 7 states, 14 transitions |
| `...__Volume_IncreasedContrast.caar.json` | NSKeyedArchiver | 48×48 | same graph, 19 layer nodes (fewer helper layers), 7 states, 14 transitions |
| `...__Volume_RTL.caar.json` / `...__Volume_RTL_IncreasedContrast.caar.json` | NSKeyedArchiver | 48×48 | mirrored variants |
| `...__Mute.caar.json` | NSKeyedArchiver | 48×48 | 24 layer nodes (incl. `REF`/`REF SLASH` artwork layers), 2 states (`ringer`, `silent`), 4 transitions |
| `...__Mute_IncreasedContrast.caar.json` | NSKeyedArchiver | 48×48 | high-contrast variant |
| `PebbleNowPlaying.framework__PlayPauseStop.caar.json` | NSKeyedArchiver | 84×84 | 3 states (`play`, `pause`, `stop`), 6 transitions |
| `PebbleNowPlaying.framework__Skip.caar.json` | NSKeyedArchiver | 84×84 | 2 states, 4 transitions, 136 layer nodes (glyph-mask/iteration rig) |
| `PebbleNowPlaying.framework__FFWD RWND.caar.json` | NSKeyedArchiver | 84×84 | 4 states, 8 transitions; MediaCoreUI `ForwardBackward.caar` is structurally the same file |
| `MediaCoreUI.framework__PlayPauseStop.caar.json`, `...__Skip.caar.json`, `...__ForwardBackward.caar.json`, `...__BouncyBars.caar.json` | NSKeyedArchiver | 84×84 / 100×100 | MediaCoreUI copies; `BouncyBars` has 3 variants × 5 bars, per-layer `CALayerAnimations` keyframe loops |
| `SpringBoardHome.framework__Icon Size Toggle.ca.json`, `Dim Icon Asset.ca.json`, `suggestion-icon.ca.json`, `ranking-icon.ca.json` | CAML | 80×80, 81×81, 48×48, 48×48 | XML CAML; decoded layer tree/states/transitions |
| `PosterKit.framework__Compact Time Toggle.ca.json` | CAML | 64×58.4062 | Big/Small/Fill toggle |
| `PosterUIFoundation.framework__choice-0..3.ca.json` | CAML | 54×54 | |
| `PosterBoard.framework__WeatherOrb.ca.json` | CAML | 60×60 | |
| `Cerberus.app__FaceAnimationLight.ca.json` / `FaceAnimationDark.ca.json` | CAML | 240×240 | 23 layer nodes each (Face rig) |
| `Alarms.app__firing-alarm-{orange,white}.ca.json` | CAML | 100×100 | firing alarm animation |
| `Timers.app__PlayPause_{black,increasedContrast,mintDark,mintLight,orangeDark,orangeLight}.ca.json` | CAML | 84×84 | 11 layer nodes each |
| `ProximityControlUI.app__shockwave-warp.ca.json` | CAML | **1088×1088** | 27 layer nodes — matches the panel's 1088×1088 px native display |
| `MediaCoreUI.framework__Volume_68-25pt_Semibold v3.ca.json` | CAML | 48×48 | 13 layer nodes |
| `NowPlayingControls.framework__Volume_68-25pt_Semibold{, v3, v3 dark, RTL v3, RTL v3 dark}.caar.json` | NSKeyedArchiver | 48×48 | Apple's newer Volume glyph design (16 layer nodes, 6 states) |
| `Setup.app__Volume-J490.caar.json`, `Volume_RTL-J490.caar.json`, `NearbyPhone_{Large,Small}-J490.caar.json`, `Home.caar.json` | NSKeyedArchiver | 48×48 / etc. | J490 = HomeView (HomeAccessory17,1) device-specific Setup assets |

(The full list is in `RE/analysis/caar/`, 30 + 78 + shared files; irrelevant Setup/PassKit archives were pruned to
save disk.)

### 1.3 CupBoard `Brightness.caar` — exact anatomy

Decoded from `Applications__CupBoard.app__Brightness.caar.json` (all values below are raw archive values).

**Document:** 48×48 pt, `rootDocument = "main.caml"`, `assetManifest = "assetManifest.caml"`, `loopingEnabled = true`,
`loopStart = 0.0`, `loopEnd = +inf`, `geometryFlipped = false` (document), `touchesColor = "1 1 0 0.8"`.

**Layer tree** (positions are centers; `frame` computed with default anchor 0.5,0.5):

| Path / name | Class | bounds (w×h) | position (x,y) | frame (x,y,w,h) | radius | fill | flags |
|---|---|---|---|---|---|---|---|
| `brightness` (root) | CALayer | 48×48 | 24,24 | 0,0,48,48 | – | `#000000` α0 | `geometryFlipped=true`, `allowsGroupOpacity=false`, `cornerCurve=circular`, `contentsFormat=RGBA8` |
| `guides` | CALayer | 68×68 | 24,24 | −10,−10,68,68 | 34 | `#FF0000` α1 | **hidden=true** (design guide only: circle Ø68 = 10 pt margin inside 48 canvas → scaled composition guides) |
| `guides/vertical` | CALayer | 1×68 | 34,34 | 33.5,0,1,68 | – | `#FFCC00` α1 | opacity 0.5 |
| `guides/horizonal` *(sic, typo in archive)* | CALayer | 1×68 | 34,34 | 33.5,0,1,68 | – | `#FFCC00` α1 | opacity 0.5, transform = 90° rotation matrix (m11=0,m12=1,m21=−1,m22=0) |
| `container` | CATransformLayer | 120×120 | 24,24 | −36,−36,120,120 | – | – | **transform scale 0.35** (m11=m22=0.35): 120 pt rig scaled down to 42 pt, centered in 48 canvas |
| `container/t1` | CATransformLayer | 120×120 | 60,60 | 0,0,120,120 | – | – | scale rig for "max" state |
| `container/t1/t2` | CATransformLayer | 120×120 | 60,60 | 0,0,120,120 | – | – | scale rig for "max" state |
| `…/t2/sun` | CALayer | 38×38 | 60,60 | 41,41,38,38 | **19** (circle) | **`#FFCC00`** (255,204,0) | the sun disc |
| `…/t2/Coloring and Vibrancy` | `CABackdropLayer` | 137×137 | 60,60 | −8.5,−8.5,137,137 | – | none | filters: `vibrantColorMatrix` with `inputColorMatrix` below; `mask` = `replicator` |
| `…/Coloring and Vibrancy/mask/replicator` | `CAReplicatorLayer` | 120×120 | 68.5,68.5 | 8.5,8.5,120,120 | – | none | `instanceCount = 8`, `instanceTransform` = rotation −45° about z (m11=0.7071, m12=−0.7071, m21=0.7071, m22=0.7071) → 8 rays around the sun |
| `…/replicator/ray` | CALayer | 8×18 | 60,85 | 56,85,8,18 | **4** | **`#FFCC00`** | `anchorPoint = (0.5, 0.0)` (top-center) so each ray radiates outward from center; hidden=false |

**Initial `vibrantColorMatrix` on `Coloring and Vibrancy`** (full 4×5, values in archive):
```
m11 0.525  m12 0.085  m13 0.009  m14 0  m15  0.381
m21 0.025  m22 0.585  m23 0.009  m24 0  m25  0.281
m31 0.025  m32 0.085  m33 0.509  m34 0  m35 -0.119
m41 0     m42 0      m43 0      m44 1  m45  0
```
This is the "full brightness" (yellow-tinted) vibrancy matrix. `min mono` swaps in a grayscale matrix with offsets
`m15=m25=m35=0.3`, `m41=-0.0017, m42=-0.00572, m43=-0.000577, m44=0`, `m45=1`.

**States** (cumulative via `basedOn`; values are target layer keyPath = value):

| State | basedOn | Values |
|---|---|---|
| `full` | – | (all layer defaults above) |
| `mid` | `full` | `ray.bounds.size.height = 12`; `sun.transform.scale.xy = 0.95` |
| `min` | `mid` | `ray.position.x = 60`; `ray.position.y = 83`; `ray.bounds.size.width = 8`; `ray.bounds.size.height = 8`; `ray.cornerRadius = 4`; `sun.transform.scale.xy = 0.8` |
| `min mono` | `min` | `Coloring and Vibrancy.filters.vibrantColorMatrix.inputColorMatrix` = mono matrix above; `sun.backgroundColor = #FFFFFF` |
| `max` | – | `t2.transform.scale.xy = 1.08`; `t1.transform.scale.xy = 0.925` (net container scale 0.35×0.925×1.08 = 0.34965 on the sun/rays, i.e. squash-and-stretch pulse) |

Semantics: in `full` the ray layer is 8×18 rounded rect anchored at top-center → rays stick out 18 pt from the
sun (radius 19 → outer radius 37 of 120 rig). `mid` shortens rays to 12; `min` collapses rays into an 8×8 dot at
y=83 (just outside the 19 pt sun) — the sun icon turns into a small sun/dot; `min mono` desaturates it to white.
`max` is a separate pulse state (scale t1 0.925, t2 1.08). The controller picks `full`/`mid`/`min` from brightness
level and `min mono` when the display is at minimum (UNCERTAIN whether mono is only for Reduce White Point / min
brightness; the name and matrix imply "minimum, monochrome").

**Transitions** (exact animation tuples):

| Transition | Target.keyPath | Animation |
|---|---|---|
| `* → full` / `full → *` | (none; 0 elements) | – |
| `* → mid` / `mid → *` | `ray.bounds.size.height`; `sun.transform.scale.xy` | CASpring **m=2, k=300, d=36, dur=1.0**, fillMode=backwards, removedOnCompletion=NO (ζ=0.735, ω₀=12.247) |
| `* → min` / `min → *` | `ray.bounds.size.height`; `ray.bounds.size.width`; `ray.cornerRadius`; `sun.transform.scale.xy`; `ray.position.x` | CASpring **m=2, k=300, d=36, dur=1.0** |
| `* → min` / `min → *` | `ray.position.y` | CASpring **m=2, k=300, d=50, dur=0.8** (ζ=1.0206, critically damped) |
| `* → max` | `t2.transform.scale.xy` | CABasicAnimation **dur 0.275**, tf (0.25,0.1,0.25,1.0), fillMode=backwards |
| `* → max` | `t1.transform.scale.xy` | CASpring **m=2, k=200, d=20, dur=1.545, beginTime=0.1**, ζ=0.5, ω₀=10 |
| `max → *` | `t2.transform.scale.xy`; `t1.transform.scale.xy` | CABasicAnimation **dur 0.25**, same timing function |
| `* → min mono` / `min mono → *` | `Coloring and Vibrancy.filters.vibrantColorMatrix.inputColorMatrix`; `sun.backgroundColor` | CASpring **m=2, k=300, d=50, dur=0.8** |

### 1.4 CupBoard `Volume.caar` — exact anatomy

Decoded from `Applications__CupBoard.app__Volume.caar.json`.

**Document:** 48×48 pt, assetManifest.caml, looping, inf, same document flags as Brightness (root name `volglyph`).

**Layer tree (main layers):**

| Path / name | Class | bounds | position | radius / colors | Notes |
|---|---|---|---|---|---|
| `volglyph` (root) | CALayer | 48×48 @ (24,24) | | bg #000000 α0 | |
| `guides` (+ `vertical`, `horizonal` rotated 90°) | CALayer/guides | 68×68 @ (24,24) | | r=34, #FF0000 hidden, lines #000000 α0.5 | **lines are black (not yellow as in Brightness)** |
| `container` | CATransformLayer | 48×48 @ (24,24) | | | no base scale |
| `container/t1` | CATransformLayer | 48×48 @ (24,24) | | | translated by state (`transform.translation.x`) |
| `container/t1/t2` | CATransformLayer | 48×48 @ (24,24) | | | "max" pulse scale |
| `t2/strike-container` | CATransformLayer | 48×48 @ (24,24) | | | |
| `strike-container/flipper` | CATransformLayer | 48×48 @ (24,24) | | | |
| `flipper/Coloring and Vibrancy` | CABackdropLayer | **66.6326×66.6326** @ (24,24) → frame −9.3163,−9.3163 | | `vibrantColorMatrix` default = grayscale (m11=m22=m33=1, m15=m25=m35=0.3, m41=−0.0017, m42=−0.00572, m43=−0.000577, m44=0, m45=1) | mask = `Group` layer (same 66.6326² bounds, pos 33.3163,33.3163, `masksToBounds=true`) |
| `…/mask/Group/speaker` | CAShapeLayer | **15.2954×22.1191** @ (23.2049, 33.1176) → frame (15.5572, 22.058) | | fillColor default #FFFFFF, hidden=true (this is the tentative-draw copy) | vector speaker body (pointing left) |
| `…/mask/Group/low-wave` | CAShapeLayer | 4.0853×11.7635 @ (36.5736, 33.1359) | | opacity 1 | inner wave arc |
| `…/mask/Group/mid-wave` | CAShapeLayer | 5.0293×18.4265 @ (42.2784, 33.1349) | | opacity 1 | middle wave arc |
| `…/mask/Group/high-wave` | CAShapeLayer | 5.9794×25.1485 @ (47.9557, 33.1125) | | opacity 1 | outer wave arc |
| `…/mask/Group/strike` | CALayer | 2×2 @ (13.5012, 44.1314), anchor (0.5,1.0) | | r=1, **#FFFFFF**, opacity **0** (hidden in default state) | diagonal strike (rotated 45°) |
| `t2/strike-container/destOut group` | CALayer | 48×48 @ (24,24) | | bg transparent | companion layer for the "strike hole" (destOut) |
| `destOut group/speaker` | CAShapeLayer | 15.2954×22.1191 @ (13.8886, 23.8013), frame (6.2409, 12.7417) | | **fillColor #FFFFFF in default state** (state `full` sets it) | visible speaker (offset copy: shifted left/up relative to the mask copy) |
| `destOut group/speaker/strike hole` | CALayer | 5.0643×5.5263 @ (−3.3991, 23.2583), anchor (0.5,1.0) | | r=2.5322, #FFFFFF, hidden=false | the cut-out hole for the slash; default bounds are small (see `mute` state) |
| `volglyph/REF` | CALayer | 48×48, hidden=true, masksToBounds | | glyph reference art (`bell.slash.fill` etc. copied in as hidden layers) |
| `REF SLASH` | CAShapeLayer | 31.4155×31.3995 @ (24.4884, 24.4835) | | hidden=true | reference slash shape (Path/Combined-Shape/Rectangle sublayers) |

**States:**

| State | basedOn | Values (target.keyPath = value) |
|---|---|---|
| `full` | – | `Coloring and Vibrancy.filters…inputColorMatrix` = **blue-tint matrix** `m11=0.525, m12=0.085, m13=0.009, m15=−0.021; m21=0.025, m22=0.585, m23=0.009, m25=0.221; m31=0.025, m32=0.085, m33=0.509, m35=0.332; m44=1` ; `speaker.fillColor = #32ADE6` (50,173,230 — system blue glyph) |
| `half` | `full` | `high-wave.transform.scale.xy = 0.6`; `high-wave.opacity = 0`; `t1.transform.translation.x = 3` |
| `min` | `half` | `mid-wave.transform.scale.xy = 0.6`; `mid-wave.opacity = 0`; `t1.transform.translation.x = 6` |
| `min mono` | `min` | `Coloring and Vibrancy.matrix` = mono matrix above; `speaker.fillColor = #FFFFFF` |
| `off` | `min` | `low-wave.transform.scale.xy = 0.6`; `low-wave.opacity = 0`; `t1.transform.translation.x = 8.5` |
| `mute` | `off` | `strike.bounds.size.height = 32.75`; `strike hole.bounds.size.height = 36.548`; `strike.opacity = 1`; matrix = mono; `speaker.fillColor = #FFFFFF` |
| `max` | `full` | `t2.transform.scale.xy = 1.08`; `t1.transform.scale.xy = 0.925` |

So the volume ramp is 0–3 waves: `full` (3 waves, blue `#32ADE6`), `half` (2 waves, container translated 3),
`min` (1 wave, translated 6), `off` (0 waves, translated 8.5; the speaker slides left as waves vanish), then
`mute` (strike through, height 32.75 with hole 36.548, white/mono), and `max` pulse. `min mono` is the monochrome
minimum variant.

**Transitions** (all in `Volume.caar.json`):
- `*→half` / `half→*`: `high-wave.transform.scale.xy`, `high-wave.opacity`, `t1.transform.translation.x` — CASpring **m=2, k=300, d=36, dur=1.0**
- `*→min` / `min→*`: `mid-wave.{transform.scale.xy,opacity}`, `t1.transform.translation.x` — same **m=2,k=300,d=36,dur=1.0**
- `*→off` / `off→*`: `low-wave.{transform.scale.xy,opacity}`, `t1.transform.translation.x` — same **m=2,k=300,d=36,dur=1.0**
- `*→mute`: `strike.bounds.size.height` and `strike hole.bounds.size.height` — CASpring **m=2, k=400, d=39, dur=1.0** (ζ=0.689); `strike.opacity` — CABasicAnimation **dur 0.0460093**, tf(0.25,0.1,0.25,1.0); `matrix` + `speaker.fillColor` — CASpring **m=2,k=300,d=50,dur=0.8**
- `mute→*`: same keys — `strike`/`strike hole` height and `opacity` **m=2,k=300,d=50,dur=0.8**; matrix/fillColor same 0.8
- `*→max`: `t2.transform.scale.xy` CABasic 0.275s tf(0.25,0.1,0.25,1.0); `t1.transform.scale.xy` CASpring **m=2,k=200,d=20,dur=1.545,beginTime=0.1**
- `max→*`: `t2` and `t1` both CABasic **dur 0.0** (!) in `Volume.caar` (whereas `max→*` in `Brightness.caar` is 0.25 s)
- `*→full`/`full→*`, `*→min mono`/`min mono→*`: matrix + speaker.fillColor, CASpring **m=2,k=300,d=50,dur=0.8**

(For `Volume_RTL.caar` the mirroring is in the shape coordinates/paths; layer names and animation tuples are the
same. `NowPlayingControls.framework/Volume_68-25pt_Semibold v3.caar` uses the same 48×48 doc and state names
`full/half/min/off/mute/max` but a different layer rig (16 layers): `t2/strike-container/destOut group/flipper/{speaker,
low-wave,mid-wave,high-wave}` with waves at opacity **0.5** in the base state, and no `min mono`; use it for the
Now Playing HUD volume glyph if matching that newer design.)

### 1.5 CupBoard `Mute.caar` (bell / ringer ↔ silent)

Decoded from `Applications__CupBoard.app__Mute.caar.json` (this archive is the **Ring/Silent toggle**, root
named `ringer`, NOT the volume mute state — it uses a bell with clapper).

**Document:** 48×48 pt. Root `ringer`: bounds 48×48 @ (24,24), `backgroundColor = #FA1150` (250,17,80) with
**alpha 0** (invisible in the base state; presumably becomes the pink silent-mode tint in the silent state via
the app, though the archive states set only the strike/bell colors — see below).

**Layer tree (names & key geometry):**

| Path / name | Class | bounds | position / anchor | radius / color | Notes |
|---|---|---|---|---|---|
| `br1` | CATransformLayer | 48×48 | pos (24, 38.7), anchor (0.5, 0.791667) | | transform scale **1.05**, rotates in silent state |
| `br1/br2` | CATransformLayer | 48×48 | pos (24, 38), anchor (0.5, 0.791667) | | rotates opposite direction in silent state |
| `br2/dynamic bell holder/dynamic bell` | CALayer | 48×48 @ (24,24) | | hidden=true | dynamic (animated) bell group |
| `…/dynamic bell/unmuted bell new` | CAShapeLayer | 81.4352×73.3369 @ (23.7, 27) | | **transform scale 0.3** → visual 24.43×22.00, frame −17.0176,−9.6685 | bell glyph vector, fillColor default #FFFFFF |
| `…/dynamic bell/strike hole` | CALayer | 2.531×2.531 (bounds y=−56.396, h=2.531) @ (11.6618, 36.8), anchor (0.5, 1.0000446) | | r=1.3, #FFFFFF, opacity 0, transform rotation 45° × scale 1.4057 | cut-out hole for the slash |
| `br2/strike` | CALayer | 2.07×2.07 (bounds y=−3302, i.e. moves in from offscreen) @ (12, 36.7), anchor (0.5, 1.0) | | r=1.035, **#FE6064** (254,96,100), opacity 0, rotation 45° | slash bar (long thin layer anchored at bottom, animating height) |
| `br2/cl1` | CATransformLayer | 25.8×4.40742 @ (24, 12) | | | clapper rig outer |
| `cl1/cl2` | CATransformLayer | 25.8×4.40742 @ (12.9, 2.20371) | | | clapper rig inner |
| `cl2/clanger/clanger vector new` | CAShapeLayer | 26.5453×11.4136 @ (4.2, 2.6) | | transform scale 0.3 | clapper vector, default fillColor #FFFFFF |
| `br2/static muted bell new` | CAShapeLayer | 84.0898×90.6211 @ (24.0449, 24.3105) | | scale 0.3, hidden=true | static silent bell |
| `br2/static unmuted bell new` | CAShapeLayer | 81.4352×73.3369 @ (23.7, 27) | | scale 0.3, hidden=false | static bell for ringer (mirrors dynamic bell) |
| `br2/static muted bell new2` | CAShapeLayer | 30.4449×33.4041 @ (23.6, 38.012), anchor (0.5,1.0) | | scale (0.796, 0.818), hidden=true | small static muted overlay |
| `REF` | CALayer | 48×48, hidden=true, masksToBounds | | | reference SF Symbol `bell.slash.fill` artwork: bounds 35×36 at frame (7,6)... nested `Page-1` (34.9684×35.0258), `timer-copy` (transform translation −7,−6), `bell.slash.fill` (34.9684×35.0258), `Rectangle`, `Combined-Shape` (30.4449×33.4041), `Path` (31.4155×31.3995) |
| `REF SLASH` | CAShapeLayer | 31.4155×31.3995 @ (24.4884,24.4835), hidden=true | | | slash reference shape |

**States:**

- `ringer` (base): clapper vector fill `#FFFFFF`; dynamic unmuted bell fill `#FFFFFF`; `static unmuted bell new.hidden = 0`.
- `silent`:
  - `strike hole.bounds.size.height = 18.131`; `strike.opacity = 1`; `strike hole.opacity = 1`;
  - `cl2.position.y = 2.2037`; `cl1.position.x = 19`; `cl2.position.x = 17.9`;
  - `br2.transform.rotation.z = −0.523599` (−30°); `br1.transform.rotation.z = +0.523599` (+30°);
  - `strike.backgroundColor = #FF6064` (255,96,100); `strike.position.x = 11.8`; `strike.position.y = 36.7`; `strike.bounds.size.width = 2.07001`; `strike.bounds.size.height = 34.8`; `strike.opacity = 0.5`;
  - `static unmuted bell new.hidden = 1`; `static muted bell new.fillColor = #FE6064`; `unmuted bell new.fillColor = #FE6064`; `clanger vector new.fillColor = #FE6064`.

**Transitions:**
- `ringer → silent` (13 elements):
  - `strike.bounds.size.height` & `strike hole.bounds.size.height`: CASpring **m=2, k=400, d=39, dur=1.0**
  - `strike.opacity`: CABasic **dur 0.0460093**, tf(0.25,0.1,0.25,1.0)
  - `cl2.position.x`: CASpring **m=1.25, k=300, d=15, dur=3.0**
  - `cl1.position.x`: CASpring **m=2, k=300, d=25, dur=3.0, beginTime=0.0125**
  - `br1.transform.rotation.z`: CASpring **m=1.25, k=300, d=25, dur=3.0**
  - `br2.transform.rotation.z`: CASpring **m=2, k=300, d=25, dur=3.0, beginTime=0.0475**
  - `cl2.position.y`: CABasic **dur 0.25**
  - `dynamic bell.hidden`, `strike hole.opacity`, `static unmuted bell new.hidden`: CABasic **dur 0.0**
  - `unmuted bell new.fillColor`, `clanger vector new.fillColor`: CABasic **dur 0.215497**
- `silent → ringer` (14 elements):
  - `strike.bounds.size.height`, `strike.opacity`, `strike hole.bounds.size.height`, `cl2.position.y`: CABasic **dur 0.25**
  - `br1.transform.rotation.z`: CASpring **m=2, k=300, d=400, dur=3.0** (overdamped ζ=8.165 — lock/return)
  - `br2.transform.rotation.z`: CASpring **m=1, k=800, d=8, dur=3.0, beginTime=0.155** (ζ=0.141 — springy wobble)
  - `cl2.position.x`: CASpring **m=1, k=800, d=8, dur=3.0, beginTime=0.195**
  - `cl1.position.x`: CASpring **m=1.6, k=800, d=5, dur=3.0, beginTime=0.0** (ζ=0.0699)
  - `dynamic bell.hidden` / `static unmuted bell new.hidden`: CABasic **dur 0.1232, beginTime=0.452415**
  - `strike hole.opacity`: CABasic **dur 0.25, beginTime=0.580372**
  - `clanger vector new.fillColor`, `unmuted bell new.fillColor` (listed twice): CABasic **dur 0.215497**
- `* → silent` / `silent → *`: `unmuted bell new.fillColor`, `clanger vector new.fillColor` — CASpring **m=2,k=300,d=50,dur=0.8** (or CABasic 0.215497 in reverse).

The `silent` state is therefore a springy *bell-tilt* (br1 +30°, br2 −30° with delayed (±) clapper swing)
transition with a diagonal slash growing across the bell over 1.0 s (spring k=400,d=39) while the bell turns
`#FE6064` over 0.215 s.

### 1.6 Now Playing glyphs (`PebbleNowPlaying.framework` and `MediaCoreUI.framework`)

Documents are **84×84 pt** (root `bounds` 84×84, `position` 42,42, opaque `#000000` background — i.e. the CA
content itself is a black-background square glyph rendered into the Now Playing button). All buttons include a
`ffwdHit` layer: **bounds 260×260 @ (0,0)** (hit-target expansion).

- **`PlayPauseStop.caar`**: states `play`, `pause`, `stop`. Sub-layers include `play shape/play` (79.86×89.19 @
  (4.7688,−1.2162)), `pause shape/pause` (contains `path-pause-tint-shape` 67.92×90.68 @ (94.5,94.16) in a
  189×189 rig), and `stop-tint-bg` (86×86, **cornerRadius 13**, `#FFFFFF`). Animations: pause/play icon swap
  **m=1, k=845.74, d=58.1632, dur=0.3175** on opacity & scale; pause-shape scale **m=2, k=300, d=30, dur=0.9975**;
  play→* **m=2, k=300, d=50, dur=0.8**.
- **`Skip.caar`**: 136 nodes. Rig: `origin/symbol` → `flip` → `scaleC-1` → `scaleC-2` → `outer/outer-iteration-0/{triangle,ring}`
  (triangle 18.28125×25.0986; ring 73×73), plus `scaleB-1/scaleB-2/glyphs-mask/0..3` (each 121×121, four glyph
  shapes ~18×29 / 38×30 / 37×29). Animations (from `*→State 1`): `scaleA-1` scale **m=1,k=617.051,d=49.681,dur=0.3717**;
  `scaleC-1` **m=1,k=1574.62,d=79.363,dur=0.3359**; `scaleA-2` **m=1,k=209.146,d=13.7851,dur=1.065,beginTime=0.1982**;
  `outer` rotation.z **m=1,k=114.887,d=16.6051,dur=0.8564**; `ring` strokeEnd CAKeyframeAnimation **dur 0.23625**
  (21 keyTimes 0→1 in 0.05 steps, values 0.9→…→0.1). Return: `scaleA-1` **m=2,k=300,d=50,dur=0.8 fillMode=forwards**,
  `outer` rot **m=2,k=300,d=50,dur=0.8**. State 2: `outer-iteration-0` rotation **m=2,k=270,d=36,dur=0.8564**.
- **`FFWD RWND.caar`** (= MediaCoreUI `ForwardBackward.caar`): four stacked arrow shapes
  `ffwd0..ffwd3 shape` (each 47.9×55.04 with `arrowN-tint-shape`), positions x = −26, +20, −60, −30;
  `ffwdHit` 260×260. Animations: **m=1,k=845.74,d=58.1632,dur=0.3175** (opacity/scale), **m=2,k=300,d=30,dur=0.9975**
  (position/scale), **m=1,k=1311.13,d=72.4189,dur=0.255**; return **m=2,k=300,d=50,dur=0.8**.
- **`BouncyBars.caar`** (MediaCoreUI): document **100×100**, three variants `VariantA/B/C`, each 5 bars
  `Layer 1..5` with bounds **12.5×100**, positions x = 6.2, 28.1, 50.0, 71.9, 93.8, y=50, cornerRadius **6.5**,
  backgroundColor decoded as extended-range `r=1.0702, g=−0.1630, b=0.1826` (≈ vivid pink/red `#FF002F` after
  clamping). Each bar has two `CAKeyframeAnimation`s in `CALayerAnimations`: `bounds.size.height` and
  `position.y`, **duration 2.66 s, repeatCount = +inf, calculationMode = cubic, fillMode = both, removedOnCompletion = false**,
  with 12 values at keyTimes `[0, 0.091, 0.1818, 0.273, 0.3636, 0.4545, 0.5454, 0.6363, 0.7272, 0.8181, 0.909, 1.0]`
  (VariantA bars have different height sequences, e.g. Layer 1: `49, 51, 42.9, 78.9, 65.5, 31, 47.3, 51, …`).

### 1.7 CAML (`.ca` bundle) evidence: SpringBoardHome, PosterKit, Cerberus, others

CAML bundles consist of `index.xml` (binary/XML plist with `documentWidth`, `documentHeight`, `loopStart/loopEnd`),
`main.caml` (XML under `xmlns="http://www.apple.com/CoreAnimation/1.0"`) and optional `assetManifest.caml`.
The decoder (`RE/analysis/caar/caml_dump.py`) preserved attributes as strings; values are exact.

- **SpringBoardHome `Icon Size Toggle.ca`** — CANVAS **80×80**, root position 40,40; layer `origin` at 40,40 with
  children `fill` (30×30, r=10, `cornerCurve=continuous`, bg `0 0.4784 1` = #007AFF α0, pos −29.6,−12) with id
  `#1`, `small` (id `#3`, 30×30 r=10 bg #007AFF α0 opacity 0, same pos), `big` (id `#2`, **54×54, r=16**,
  borderWidth 5.1857, opacity 1, pos 19,1, bg #007AFF α0). State `on`: `#1` position → (21,1), bounds 54×54,
  cornerRadius 16; `#2.opacity=0`; `#3.opacity=1`. State `off` (base). Transitions `*↔on`:
  **CASpringAnimation mass=1, stiffness=300, damping=24, velocity=0, duration=0.6, fillMode=backwards** on
  position.x, position.y, bounds.size.width/height, cornerRadius, opacity (`#1` to `#3`/`#2`). This is the
  icon-size morph (small icon → big icon: 30 pt r10 → 54 pt r16, 0.6 s, m1 k300 d24).
- **`Dim Icon Asset.ca`** — CANVAS 81×81; layers `dim` → `dimcontrol` → `Replicator Layer 1` (CAReplicatorLayer)
  → `ray 0` → `pill` (6×13, r=3, pos 0,27.5) plus `border` (31×31 r=15.5) → `background` (30×30) → `ring 1` (21×21
  r=10.5) and rays. States `dim` (7 values) / `not dim`; transitions `*↔dim` (6 springs).
- **`suggestion-icon.ca`** — CANVAS 48×48; `drect` **56×56, cornerRadius 11** (the suggestion squircle), circles
  `dcircle1`/`dcircle2` 40×40 r=20 in 56-pt rect; `subo1`/`subo2` with minus bars `18×4 r=2` and `4×18 r=2`
  (plus/minus glyphs); 4 states (`State 1..4`), transitions with m2 k300 d50 dur 0.8 and micro springs.
- **PosterKit `Compact Time Toggle.ca`** — CANVAS **64×58.4062**; `origin` children `Small` (64×16.406 r=9.6624,
  pos 32,50.203, bg 0.993,0.993,0.993 α0, opacity 0), `Big` (64×34, pos 32,17, r=10, opacity 1), `Fill`
  (64×14.406 r=7.2031, pos 32,51.203). States `small` (base) / `large` (5 values), transitions m1 k300 d24 dur 0.6.
- **PosterUIFoundation `choice-0..3.ca`** — CANVAS 54×54 (the poster look-choice swatch shape).
- **PosterBoard `WeatherOrb.ca`** — CANVAS 60×60 (6 layers).
- **Cerberus `FaceAnimationLight.ca` / `FaceAnimationDark.ca`** — CANVAS **240×240**, loopEnd 100, loopStart
  0.28816371596715745, `duration="100"` on root; 23 layer nodes: `Face-Containter` (sic) → `Face` (240×240,
  `cornerCurve=continuous`, `#000`) → `Face-Wrapper` (borderWidth 16, cornerRadius nan) containing
  `Eyes-Nose-Container` (110×110 at (120,113), `gaussianBlur` filter `inputRadius=0`) → `Look-At-Container`
  (CATransformLayer 240×240 at 55,55) → `Eyes-Container-Saccades` (110×40 at (120,150), zPosition 20) with
  `CAShapeLayer` eye paths, etc. Use the decoded JSON for the complete geometry.
- **ProximityControlUI `shockwave-warp.ca`** — CANVAS **1088×1088** (native pixel size of the HomeView display!),
  27 layers — strong evidence the panel's native framebuffer is 1088×1088 (544 pt @2x).
- **Timers `PlayPause_{black,mintDark,mintLight,orangeDark,orangeLight,increasedContrast}.ca`** — CANVAS 84×84,
  11 layer nodes; `Alarms firing-alarm-{orange,white}.ca` — CANVAS 100×100, 8 layers.

---

(continues below)

## 2. CoreMaterial (`RE/dsc/CoreMaterial`, 307,864 bytes, `Materials-1`)

CoreMaterial is the engine that turns `*.materialrecipe` / `*.descendantrecipe` / `*.visualstyleset` into
`CALayer` backdrop filters. The HomeView uses it for every glass/platter surface (`MTMaterialLayer` subclasses /
`CAFilter` chains).

### 2.1 Class surface (from `otool -oV RE/dsc/CoreMaterial` and `llvm-nm`)

Classes: `MTMaterialLayer : CALayer` (main class; `_attributeKeys` = `{configuration, recipe}`; private animatable
keys `{weighting, configuration, recipeName, recipe}` — verified in `___45+[MTMaterialLayer(Private) mt_animatableKeys]_block_invoke`
at `0x1d7b12b98`, CFStrings `"weighting"`, `"configuration"`, `"recipeName"`, `"recipe"`), `MTRecipeMaterialSettings`
(ivars `_materialSettingsVersion@8`, `_recipeName@16`, `_styles@24`, `_baseMaterialSettings@32`),
`MTMaterialSettingsInterpolator` (weighting/initialSettings/finalSettings interpolation), `MTTintingMaterialSettings`
(ivars `_tintColorDescription@8`, `_tintColor@16`, `_tintAlpha@24`, `_tintColorName@32`, `_tintColorUIStyle@40`),
`MTTintingFilteringMaterialSettings : MTTintingMaterialSettings` (ivars, from otool ivar offsets: `_variableBlurInputMask@48`,
`_averageColorEnabled@56` (BOOL), `_blurAtEnd@57` (BOOL), `_luminanceAmount@64`, `_luminanceValues@72`,
`_blurRadius@80`, `_saturation@88`, `_brightness@96`, `_zoom@104`, `_backdropScale@112`, `_blurInputQuality@120`,
`_variableBlurInputMaskName@128`, `_curvesValues@136`, `_userInfo@144`, `_colorMatrix@152`), `MTColor`, `MTRGBColor`,
`MTWhiteColor`, `MTVisualStyleSet` (ivars `_visualStylesToStyleNames@8`, `_styleNamesToVisualStylings@16`,
`_visualStyleSetVersion@24`, `_visualStyleSetName@32`), `MTStylingProvidingSolidColorLayer : CALayer`
(`_cmStylingProviders@48`), `MTCoreMaterialDefaultPlatformConfiguration` (`_overrideRecipeBundleURL@8`),
`MTCoreMaterialVisualStyling`, `MTCoreMaterialVisualStylingProvider` (`_visualStyleSet@8`, `_observers@16`),
`MTPrunePromise`; categories on `CABackdropLayer`, `CALayer`, `CAShapeLayer`, `CATextLayer`, `NSBundle`, `NSString`,
`NSValue`, `CATransaction`.

### 2.2 Recipe keys and how they are parsed

`-[MTTintingFilteringMaterialSettings _processMaterialFilteringDescription:defaultingToIdentity:bundle:]` at
`0x1d7b16860` was disassembled instruction-by-instruction. It reads, in this exact order, the keys (CFString
addresses from `__AUTH_CONST.__cfstring`): `luminanceAmount` (0x1e771a920 → stored as double at ivar offset `0x40` = 64),
`luminanceValues` (0x1e771a940 → offset 0x48 = 72), `blurRadius` (0x1e771a960 → 0x50 = 80), `averageColorEnabled`
(0x1e771a980 → byte 0x38 = 56), `saturation` (0x1e771a9a0 → 0x58 = 88), `brightness` (0x1e771a9c0 → 0x60 = 96),
`colorMatrix` (0x1e771a9e0 → 0x98 = 152), `zoom` (0x1e771a4e0 → 0x68 = 104), `backdropScale` (0x1e771a3c0 → 0x70 = 112),
`blurInputQuality` (0x1e771aa00 → 0x78 = 120; default CFString `"default"` at 0x1e771aa20), `blurAtEnd`
(0x1e771aa40 → byte 0x39 = 57), `variableBlurInputMaskName` (0x1e771aa60 → 0x80 = 128), `curvesValues`
(0x1e771aa80 → 0x88 = 136). When `defaultingToIdentity` is true, missing values default to identity values from
class constants (`NSNumber` + `floatValue`; e.g. at `0x1d7b1696c`–`0x1d7b16994` the code loads a default
`NSNumber` through `objc_msgSend` and stores `[number floatValue]` as double). **[DISASM]**

`-[MTTintingMaterialSettings _processTintingDescription:defaultingToIdentity:]` (0x1d7b16320) parses
`tintColor` / `tintAlpha` / `tintColorName` / `tintColorUIStyle` from the recipe `tinting` dictionary
(strings `tintAlpha`, `tintColor`, `tintColorName`, `tintColorUIStyle` in the cstring table). Colors are
parsed by `MTColor`/`MTRGBColor` (`_initWithDescription:` accepts either `{red,green,blue,alpha}` or
`{white,alpha}` dicts and validates `0 ≤ component ≤ 1` — see assertion strings `(0 <= red) && (red <= 1.0)`
etc. and `<MTColor: %p; red: %f; green: %f; blue: %f; alpha: %f>` / `<MTColor: %p; white: %f; alpha: %f>`).
`MTRecipeMaterialSettings initWithRecipeName:andDescription:descendantDescriptions:bundle:` (0x1d7b17014)
loads baseMaterial + descendantRecipe descriptions; recipe plist names are `<name>.materialrecipe`,
`<name>.descendantrecipe`, `<name>.visualstyleset`, `<name>.descendantstyleset` (log strings in the cstring
table: "Loaded base material recipe plist at URL…", "Loaded descendant material recipe plist at URL…",
"Failed to load descendant material recipe plist at URL…"). `MTVisualStyleSet initWithName:visualStyleSetDescription:andDescendantDescriptions:`
(0x1d7b1ce2c) parses style sets (`visualStyleSetVersion`, `visualstyleset`, `styles`, `primary`). **[DISASM]**

### 2.3 Ordered CoreAnimation filter types (exact, from decoded GOT constants)

`+[CABackdropLayer(CoreMaterial) mt_orderedFilterTypes]` builds a 9-element NSArray in its block
`___54+[CABackdropLayer(CoreMaterial) mt_orderedFilterTypes]_block_invoke` at `0x1d7b17dbc`. The block loads
nine ObjC string constants from GOT slots; decoding the dyld-data pointer chain (GOT → pointer variable → CFString,
using the shared-cache base 0x180000000 + 32-bit cstr offset) yields, **in array order**:

| # | GOT slot (`__DATA_CONST` in `.25.dylddata`) | Filter type string |
|---|---|---|
| 1 | `0x1e00e3c78` | `averageColor` |
| 2 | `0x1e00e41d8` | `luminanceMap` |
| 3 | `0x1e00e41d0` | `luminanceCurveMap` |
| 4 | `0x1e00e3d20` | `curves` |
| 5 | `0x1e00e3d88` | `gaussianBlur` |
| 6 | `0x1e00e42d8` | `variableBlur` |
| 7 | `0x1e00e3ce8` | `colorMatrix` |
| 8 | `0x1e00e3cf8` | `colorSaturate` |
| 9 | `0x1e00e3cb0` | `colorBrightness` |

(The same nine names are also present verbatim in CoreMaterial's `__cstring`.) **[DATA+DISASM]**

`+[CABackdropLayer(CoreMaterial) mt_orderedFilterTypesBlurAtEnd]` (0x1d7b17eac + block `0x1d7b17f4c`) starts from
that 9-element array and moves the two blur filters (`gaussianBlur` = GOT `0x1e00e3d88`, `variableBlur` = GOT
`0x1e00e42d8`) to the end (block loads exactly those two constants and calls two mutating array methods on the
mutable copy). So for `blurAtEnd = true` recipes the effective order is:
`averageColor, luminanceMap, luminanceCurveMap, curves, colorMatrix, colorSaturate, colorBrightness, gaussianBlur, variableBlur`
(**[INFER]** from the two constants + method names; filter *application* order is the ordered type array). **[DISASM]**

### 2.4 How a material description is applied to a `CABackdropLayer`

`-[CABackdropLayer(CoreMaterial) mt_applyMaterialDescription:removingIfIdentity:]` at `0x1d7b17ff0`:

1. Iterates the material description dictionary (`NSDictionary` fast enumeration, `countByEnumeratingWithState:objects:count:` at 0x1d7b1808c).
2. If key == `"filters"` (CFString `0x1e771a320`): gets the `filters` array, and for each filter dict takes
   `filter[@"type"]` (CFString `"type"` at `0x1e1a7bf08`); if the type is *not* in the ordered array it calls a
   fallback method; if it *is*, it iterates the ordered array (`mt_orderedFilterTypes` or BlurAtEnd variant) and
   calls `_mt_applyFilterDescription:…` for the matching type (call at 0x1d7b18188 with filter description,
   type string, remaining-existing-filters flag, removingIfIdentity flag). Inside
   `_mt_applyFilterDescription:` (0x1d7b18a04) the filter's `"type"` and its name are read; the filter's CAFilter
   *name* is `type` or `type.<component>` (`"%@.%@"` / `".%@"` format strings at `0x1e771a480`).
3. Keys `"opacityColorMatrix"` (0x1e771a4a0) and `"inoperativeColorMatrix"` (0x1e771a4c0) are handled
   specially (color-matrix driven opacity for crossfades / reduced-transparency); they call
   `_mt_setColorMatrix:withName:filterOrder:removingIfIdentity:` with the matrix name. **[DISASM]**
4. `_mt_setColorMatrix:withName:filterOrder:removingIfIdentity:` at `0x1d7b1908c` wraps the 4×5 `CAColorMatrix`
   (value type `"{CAColorMatrix=ffffffffffffffffffff}"` at 0x1d7b26dbb) into the filter input key
   **`inputColorMatrix`** (CFString at `0x1e1a7bf40`), calls `_mt_configureFilterOfType:ifNecessaryWithName:andFilterOrder:`
   and sets `.inputColorMatrix` via `setValue:forKeyPath:` (uses format `".%@"` for the name suffix). **[DISASM]**
5. `_mt_setValue:forFilterOfType:valueKey:filterOrder:removingIfIdentity:` at `0x1d7b18d20` sets a scalar/value
   under key path `<filterName>.<valueKey>` (format `".%@"`), configuring the filter if needed. **[DISASM]**
6. Unknown filter types are applied by `_mt_applyFilterDescription`'s fallback branch (`retain` + call at
   0x1d7b1830c) — i.e. names of CAFilter types not in the ordered list are passed through to the layer's
   `filters` array directly.

The concrete CAFilter input keys seen in CoreMaterial's cstring table and in `mt_implicitlyAnimatableKeys`
(block at `0x1d7b12c4c`, which constructs the list of implicitly animatable layer key paths) are:
`inputColorMatrix`, `inputAmount`, `inputValues`, `inputRadius`, `inputQuality`, `inputHardEdges`,
`inputNormalizeEdges`, `inputColor0`, `inputColor1`, `inputColorMap`, `inputMaskImage`, `inputReversed`,
`inputDither`; plus CoreMaterial's own `opacityColorMatrix`, `inoperativeColorMatrix`, `zoom`.
The implicitly-animatable paths are composed as `"<type>.<inputKey>"` / `"%@.%@“` with the above strings; this is
why CAAR/CAML animation key paths look like `filters.vibrantColorMatrix.inputColorMatrix`. **[DISASM+SYM]**

### 2.5 Interpolation semantics (`MTMaterialSettingsInterpolator`)

- **Generic numeric property interpolation** — `-[MTMaterialSettingsInterpolator _floatPropertyValueForProperty:withTransformer:]`
  at `0x1d7b1c068`; its block `0x1d7b1c15c` computes:
  - with a transformer block: `transformer(weighting, initialValue, finalValue)` (call through `blraa x9, x8`
    at 0x1d7b1c1fc);
  - without transformer: **`result = initial + weighting * (final − initial)`**
    (`fsub s0, s9, s0` / `fcvt d0, s0` / `fmadd d0, d8, d0, d10` at 0x1d7b1c220–0x1d7b1c228), then wrapped in
    `NSNumber numberWithFloat:`. Initial = `_initialSettings`, final = `_finalSettings`; if one setting is absent
    it returns the other. **[DISASM]**
- **Luminance values** — `-[MTMaterialSettingsInterpolator _luminanceInputValues]` at `0x1d7b1c450`: if either
  settings' `luminanceValues` is missing returns `nil`; validates both arrays have count == 4 (else asserts
  "Either 'initialValues' (%@) or 'finalValues' (%@) doesn't have the required number of objects (4)"); if
  weighting is zero returns initial array, if one returns final array, otherwise linearly interpolates each of
  the 4 entries (`fmadd d8, d10, d0, d9` = initial[i] + weighting*(final[i]−initial[i])) and returns a 4-element
  NSArray. **[DISASM]**
- **backdropScale** — getter at `0x1d7b1b7fc` calls `_floatPropertyValueForProperty:@"backdropScale" withTransformer:`
  with block `0x1d7b1b810`: the block returns the **non-zero** value if exactly one of initial/final is 0,
  otherwise the **minimum** of initial/final (logic at 0x1d7b1b810–0x1d7b1b834: `(d1<d2) XOR ((d1==0)+(d2==0))`
  selects d1 else d2). This prevents backdrop scale from shrinking to zero while the weighting animates from an
  identity recipe. **[DISASM]**
- **Property enablement** — `_isPropertyEnabled:consideringWeighting:` at `0x1d7b1be14`: dynamically builds the
  getter selector `_<property>WithSettings:` (CFString `"_%@WithSettings:"` at 0x1e771b2c0), checks
  `respondsToSelector:` on the interpolator, reads initial/final settings via `valueForKey:` (respondsToSelector
  checks at 0x1d7b1be7c/0x1d7b1bea4); weighting 0 → initial-only, weighting 1 → final-only, otherwise both (with
  boolean overrides for specific properties). **[DISASM]**
- **Tint** — `tintColor` uses block `___43-[MTMaterialSettingsInterpolator tintColor]_block_invoke` at 0x1d7b1b9a4
  (blend between initial/final `MTColor`s via `colorBlendedWithColor:` / `colorWithAdditionalAlphaComponent:`);
  `tintAlpha` is interpolated with the same linear formula; `_isTintEnabledWithSettings:` checks whether tint is
  applied for a given settings side. **[DISASM+SYM]**
- **Color matrix** — `colorMatrix` block at 0x1d7b1b6fc selects the appropriate matrix and blends
  (`MTCAColorMatrixInterpolate`, exported `_MTCAColorMatrixInterpolate` at 0x1d7b13a40; identity check
  `_MTCAColorMatrixIsIdentity` 0x1d7b13a34; dictionary conversion `_MTCAColorMatrixMakeWithDictionaryRepresentation`
  0x1d7b143a8). **[SYM]**
- **`MTMaterialLayer` behavior** — ivars include `_recipeName`, `_configuration`, `_weighting`, `_backdropLayer`,
  `_shouldCrossfade`, `_reduceTransparencyEnabled`, `_reduceMotionEnabled`, `_blurEnabled`, `_zoomEnabled`,
  `_allowsInPlaceFiltering`, `_backdropScaleAdjustment`, `_blurRadiusTransformer`, `_contentReplacedWithSnapshot`.
  `-[MTMaterialLayer _configureBackdropLayer:withSettingsInterpolator:preservingFiltersIfIdentity:]` at
  `0x1d7b11854` builds a settings dictionary from the interpolator and calls `mt_applyMaterialDescription:` on the
  backdrop layer; `_adjustScaleOfBackdropLayer:ifNecessaryWithSettingsInterpolator:` at `0x1d7b12068` sets the
  backdrop layer's scale (with a special case when the interpolator's `backdropScale` is zero) and calls
  `_MTDynamicBlurRadiusGraphicsQuality` (0x1d7b1da10) to pick blur quality (value 0x64 = 100 appears as a
  sentinel in this function). `-[MTMaterialLayer layoutSublayers]` (0x1d7b11048) recomputes backdrop frame/scale.
  Log strings in the cstring table document runtime behavior verbatim:
  - `"Reduced transparency enabled, so replacing blur with average color"`
  - `"Updated blur radius: %{public}f"`, `"Updated brightness: %{public}f"`, `"Updated saturation: %{public}f"`,
    `"Updated zoom: %{public}f"`, `"Updated luminance alpha: %{public}f"`, `"Updated color matrix color: %{public}@"`,
    `"Updated curves values: %{public}@"`
  - `"Performing crossfade with weighting: %{public}f; alpha: %{public}f"`,
    `"Performing necessary crossfade with weighting: %{public}f; alpha: %{public}f"`
  - `"applying backdrop settings (%@removing if identity): %{public}@"`
  - `"weighting: %{public}f; backdrop scale: %{public}f"`. **[DISASM+SYM]**
  `+[CABackdropLayer(CoreMaterial_Internal) mt_colorMatrixForOpacity:]` (0x1d7b192ac),
  `mt_keyPathForColorMatrixDrivenOpacity` (0x1d7b191c4) and `…InoperativeOpacity` (0x1d7b19238) implement the
  color-matrix-driven opacity trick (encoding opacity into the alpha row of the matrix so CoreAnimation can
  animate it within a single backdrop filter). **[SYM]**

### 2.6 MaterialKit / DesignLibrary / recipes

- `MaterialKit` (265 KB, `RE/dsc/MaterialKit`) contains the `platterVibrantShadowDark/Light.visualstyleset`
  resources; its ObjC surface (see `otool -oV` dump saved during analysis) is small and primarily visual style
  helpers. `DesignLibrary` (3.98 MB) contains Siri/Apple-Intelligence shader/effect code and
  `SiriWaveArchive.metallib` (see REVERSE_ENGINEERING.md §4.5).
- Material recipe JSON: `RE/data/materials.json` has all 119 decoded recipes. The CupBoard-relevant ones:
  - `Charcuterie/controlCenter.materialrecipe`: **blurRadius 6.0**, 3×4 `colorMatrix`
    `[0.391,-0.029,-0.003,0.0,0.04; -0.008,0.371,-0.003,0.0,0.04; -0.009,-0.029,0.397,0.0,0.04; 0,0,0,1,0]`,
    no tint, no luminance, no saturation. (So the Control Center background is a *darkening* 6-pt blur:
    matrix rows sum to ≈0.359 + 0.04 offset → roughly 36 % of backdrop plus 4 % lift.)
  - `Charcuterie/appDrawerBackground.materialrecipe`: blur **30**, `backdropScale 1`, `blurAtEnd true`,
    `zoom 0.05`, `platformContentGlass` matrix `[0.921,-0.265,-0.027,0,0.235; -0.079,0.735,-0.027,0,0.235; -0.079,-0.265,0.973,0,0.235; 0,0,0,1,0]`.
  - `Charcuterie/userPickerMenu.materialrecipe`: blur **15**, backdropScale 1, blurAtEnd true, zoom 0.07, no matrix.
  - `Charcuterie/appSwitcher.materialrecipe`: blur **12**, zoom 0.06, tint black α1 at `tintAlpha 0.5`.
  - `Charcuterie/labelVisibility.materialrecipe`: `averageColorEnabled true`, `luminanceAmount 0.75`,
    `luminanceValues [1000, 1000, -1000, 1]` (used for text legibility over changing material).
  - `CupBoard/expandedMenu.materialrecipe` & `PebbleUI/expandedMenu.materialrecipe`: blur **2.0**, backdropScale 1,
    blurAtEnd true, zoom 0.02.
  - `CupBoard/passthroughMaterial.materialrecipe` & `PebbleUI/passthrough.materialrecipe`: identity color matrix
    (`m11=1.0000001, m22=m33=m44=1`, rest 0) — no visual effect, used as animation baseline.
  - `PosterUIFoundation/homeScreenLegibility.materialrecipe`: blur 25, backdropScale 0.25, blurAtEnd true,
    tint black α 0.05.
  - `PebbleNowPlaying/nowPlayingPlatter.materialrecipe`: blur 4, backdropScale 0.1, brightness +0.06, saturation 1.3.

---


## 3. Display geometry and the Home Modular face

### 3.1 Panel native size = 1088×1088 px (544×544 pt @2x)

Direct binary/resource evidence for the square 1088×1088 native canvas:

- `ProximityControlUI.app/shockwave-warp.ca` (CAML, decoded in
  `RE/analysis/caar/Applications__ProximityControlUI.app__shockwave-warp.ca.json`): `documentWidth = documentHeight = 1088`.
- `System/Library/PrivateFrameworks/FaceEnrollmentUI.framework/faceAnimation_03.ca` (CAML): 1088×1088.
- `HomeFace.appex/Assets.car` — `xcrun assetutil --info`: every `Wallpapers/*` image is **1088×1088** at scale 1
  (`environment1..4`, `gradient1..8`, `illustrative1..4`, `material1..4`; thumbnails `WallpaperThumbnails/*` are
  120×120 or 250×250). `CameraFace.appex/Assets.car` contains `backyard` at **1088×1088** scale 1.
- `NowPlayingControls.framework/Volume_68-25pt_Semibold v3.caar` is authored at 48×48 with a 68-pt glyph in its
  name; CupBoard's `Brightness/Volume/Mute.caar` are also authored on a **48×48 pt** square canvas with a
  `guides` circle of diameter 68 (`guides` bounds 68×68 centered at 24,24 = 10 pt bleed on each side of the 48-pt
  canvas), which matches a 48-pt icon cell drawn with a 68-pt design guide. (The 48→on-screen scale factor is set
  at runtime by the SwiftUI component; the archive itself only carries the 48-pt document.)
- Logical point size 544 is inferred from 1088 px / 2× scale; the `HomeFace`/`CupBoard` Swift code uses
  SwiftUI environment `displayScale` and dynamic geometry rather than hardcoded 544 strings (no literal `"544"`
  or `"1088"` text string appears in the extracted framework string tables). **UNCERTAIN:** the 2× scale itself
  is not stored as a string; it is consistent with asset sizes (1088-px full-screen assets, 120-px thumbnails,
  250-px illustrative thumbnails) and with the CAAR guide math (48 + 2×10 = 68 synthetic 2× artboard convention).
- Device-specific asset naming confirms `j490` = HomeView: `PosterKit.framework/en.lproj/PosterKit-J490.strings`,
  `Setup.app/Volume-J490.caar`, `Setup.app/Volume_RTL-J490.caar`, `Setup.app/NearbyPhone_Large-J490.caar`,
  `Setup.app/NearbyPhone_Small-J490.caar`, plus many `*-J490.caar` Setup animations.
- `HomeFace.appex` Info.plist (`PRStaticDescriptors.default-installer-color-0..4`): posterData JSON decodes
  (in `RE/data/faces.json`) to `{ "background": "material1..4", "colorLook": { "glass": {} },
  "overrideColorScheme": "automatic", "style": "threeColumnSixItems", "version": 1.2, "items": [9 ×
  {"identifier": <UUID>, "type": {"placeholder": {}}}] }`, role `PRPosterRoleAmbient`, gallery display
  behavior `hidden`. So the default Home Modular face is the **6-tile** three-column layout with 9 serialized
  placeholder items (the large 2×2 tile occupies 4 grid cells).

### 3.2 Home Modular layout & labels (from `HomeFace.appex` localization + Swift type dump)

Localization strings in `HomeFace.appex/Localizable.strings` give the exact documented layouts:

- 4-tile: `"4-tile layout. Four tiles are equally arranged in a 2x2 grid."` — Widget 1/2 top-left/right, Widget 3/4
  bottom-left/right.
- 6-tile: `"6-tile layout. One large tile is in the top-left corner, and five smaller tiles are arranged along
  the bottom and right side of the display."` — Widget 1 "Large tile in top-left corner"; Widget 2 "Small, top row,
  right corner tile"; Widget 3 "Small, middle row, right-side tile"; Widget 4 "Small, bottom row, left corner tile";
  Widget 5 "Small, bottom row, middle tile"; Widget 6 "Small, bottom row, right corner tile". This is a 3×3 logical
  grid where Widget 1 spans columns 0–1 / rows 0–1 (2×2), Widgets 2–3 occupy col 2 rows 0–1, Widgets 4–6 occupy
  row 2 cols 0–2. (Confirmed by the per-widget accessibility label strings.)
- 9-tile: `"9-tile layout. Nine tiles are equally arranged in a 3x3 grid."` — Widget 1..9 named by
  top/middle/bottom row × left/middle/right column.
- Gradient/color names exposed in the picker: Blue, Celadon, Fog, Linen, Orange, Pink, Purple, Quartz, Rose,
  Sandstone, Silver, Space Gray, Starlight, Yellow, Green, Dark; background names `material1..4`; appearance
  "Light"/"Dark"/"Automatic"; help text `"Backgrounds are not available when modules are in color."`
- `HomeFace.appex` Swift type surface (from `ipsw swift-dump --demangle`, 3901 symbols, saved only during
  analysis) names the exact constants struct:
  `HomeFace.HomeFaceGridCellConstants.Resolved` with fields: `cellClockIconLikeStringSize`,
  `cellIconLikeTextFont`, `cellIconLikeFahrenheitFont`, `cellIconLikeCelsiusFont`, `cellIconLikeFahrenheitRangeFont`,
  `cellIconLikeCelsiusRangeFont`, `cellIconLikeRangeKerning`, `cellIconLikeTrailingPercentSignFont`,
  `cellIconLikeTrailingPercentSignKerning`, `cellIconLikeStringLineHeight`, `cellSymbolIconSize`,
  `cellSymbolIconMaximumFrameSize`, `cellButtonFontSize`, `cellTitleSize`, `cellTitleLineHeight`,
  `cellSubtitleSize`, `cellSubtitleLineHeight`, `cellTitleToSubtitleSpacing`, **`cellActualSize: CGSize`**,
  `cellIconLikeStringVerticalOffset`, `cellIconVerticalOffset`, `cellIconLikeStringToTitleSpacing`,
  `cellIconToTitleSpacing`, `cellLabelSidePadding`, `cellLabelToButtonsPadding`, `cellLabelToBottomPadding`,
  `cellLabelWithRangeBottomPadding`, `cellChevronBottomPadding`, **`cellInnerModuleCornerRadius: Double`**.
  It is resolved from `CellSize` enum `{xtraSmall, small, medium, large}` and `FacePadding` enum `{inset, none}`
  (`HomeFaceGridCellConstants { cellSizing, paddingLevel, buttonFontSize }`). `HomeFaceGridLayoutHelper` holds
  `layoutStyle: ControlFaceStyle`, `gridItems: [HomeFaceGridItem]`, `paddingLevel: FacePadding`,
  `supportedGridColumns: ClosedRange<Int>`. `ControlFaceStyle` cases include `threeColumnNineUp` (seen in
  `HomeFace.swift.txt` line ~690). **UNCERTAIN / NOT RECOVERED:** the numeric values of `cellActualSize`,
  spacing and corner radius: these are computed inside stripped Swift functions of `HomeFace` (no local symbol
  names for the constants resolver; Swift metadata only exposes field names). Do not trust guessed numbers —
  they need runtime/disassembly of `HomeFace` to pin down.
- `HomeFace.appex/Assets.car` color names (184 Color assets, values in the asset catalog): `Curated/1..8/*`
  (per-theme `backgroundOn`, `backgroundOnLowLight`, `backgroundOff`, `clockTicks`, `clockSeconds`, `faceBackground`,
  `largeTextOn/Off`, `primaryLabelOn/Off`, `secondaryLabelOn/Off`, and `offTintColor` on themes 5–8),
  `Glass/*` (`backgroundOn`, `backgroundOnLowLight`, `clockTicks`, `largeTextOn/Off`, `primaryLabelOn/Off`,
  `secondaryLabelOn/Off`), `OffState/*` (+`platterStrokeOffLowLight`), `NoResponse/*` (+`backgroundNoResponse`,
  `largeTextNoResponse`, ...), `Clock/clockSeconds`, `Clock/clockTicks`, `SingleColor/{black,blue,green,orange,
  pink,purple,yellow}/*`, and `backgroundOnRedMode`. Example decoded color: `Curated/1/backgroundOn =
  (0.9137, 0.9137, 0.9216, 1.0)` sRGB. `HomeFaceGridCellConstants` also exposes `cellSymbolIconSize` etc. for
  SF Symbol sizing inside tiles.
- Sounds embedded as Data in `HomeFace.appex/Assets.car`: `Sounds/Glass/glass_arrow_{up,down}_{press,release}`,
  `glass_button_{large,small}_{press,release}` (small has 01–09 variants), and `Sounds/Regular/arrow_{up,down}_{press,release}`,
  `button_{large,small}_{press,release}` (small 01–09). These are the tile tap/button sound effects; no separate
  audio files exist in the app bundle.

---

## 4. Control Center — `CupBoard.app` + Charcuterie host

### 4.1 Process/architecture

`CupBoard.app` (bundle id `com.apple.CupBoard`, version 187.2.5, `SBAppTags = [hidden]`, `BBUsePebbleUI = 1`,
Swift, 1.2 MB binary) is hosted inside the Charcuterie sandwich scene. Evidence from `Charcuterie.swift.all.txt`:

- `Charcuterie.ControlCenterSandwichSliceViewModel` has `contentViewModel: ControlCenterContentViewModel`,
  `dismissControlCenterPublisher: DismissAction`, gesture/presentation state (`_showGestureInProgress`,
  `_dismissGestureInProgress`, `_backgroundTransitionProgress`, `_contentDismissalOpacity`, `_debugGestureProgress`,
  `_debugGestureVelocityY`, `_transitionState: TransitionState {dismissed, dismissing, presented, presenting}`,
  `_pendingDismissalReason`, `_dismissalGeneration`, `_useShowContentTransition`).
- `Charcuterie.ControlCenterContentViewModel` holds `sceneViewModel: SandwichSceneViewModel`,
  `cupBoardCoordinator: BreadBoardUIServices.CupBoardPublisher`, `globalCoordinateSpaceProvider`,
  `_disableControlCenterForActiveSiri: Bool`, `_visibilityIntent: ContentVisibility`.
- `Charcuterie.ControlCenterContentView { model: ControlCenterContentViewModel }`; view environment includes
  `_contentTransitionProgress: Double`, `_backgroundContentVisibilityOverride`, `_layoutDirection`,
  `_accessibilityReduceMotion`.
- `CupBoard.ControlCenterSandwichSliceUserDefaults` has `_presentationGestureThreshold: UserDefault<Double>`
  (a tunable threshold stored in UserDefaults; numeric default is not in a plist and was not disassembled —
  **UNCERTAIN**).
- CupBoard resources: `Brightness.caar`, `Volume.caar`, `Mute.caar`, each plus `_IncreasedContrast` and
  `Volume_RTL` variants; `expandedMenu.materialrecipe` (blur 2, backdropScale 1, blurAtEnd, zoom 0.02);
  `passthroughMaterial.materialrecipe` (identity matrix); `en.lproj/Localizable.strings` (32 keys).

### 4.2 Swift class/type surface of CupBoard (390 types; `ipsw swift-dump --demangle`)

Key classes:
- `ControlCenterModel` fields: `specs: ControlCenterModel.ViewSpec`, `minimumRecommendationCount: Int`,
  `_dismissalOffset: Double`, `isInstallingDismissalHandler`, `_presentationOpacity: Double`,
  `profilePillViewModel` (`SystemProfilePillViewModel`), lazy `expandedMenuStateModel`, `brightnessModel`,
  `volumeModel`, `silentModeModel`, `wiFiStateModel`, `homeRecommendationsModel`
  (`ControlCenterRecommendationModel`), `accessibilityControlViewModel`, `privacyIndicatorViewModel`,
  `videoEffectsModuleViewModel`, `micModeModuleViewModel`, `systemStatusProvider`.
- `ExpandedMenuStateModel.State` cases: `accessibilityShortcuts`, `micMode`, `userPicker`, `videoEffects`
  (the four expanded-menu panels). `_isExpandedMenuVisible: Bool`.
- `Metrics` (environment value via `MetricsKey`): `baseSpacing`, `gridSpacing`, `stackSpacing`, `rowHeight`,
  `moduleCornerRadius`, `moduleGridSpacing`, `symbolFontSize`, `textFontColor`, `selectedBackgroundColor`,
  `avatarGradientBackground: LinearGradient`, `accessoryStateFontColor`, `disabledControlOpacity`,
  `accessibilityFontSize`, `expandedMenuFontColor`, `expandedMenuPadding`, `solariumSubmoduleBackgroundColor`.
  (**Numeric values of these metrics are not in resources; they are computed in stripped Swift code → UNCERTAIN.**)
- `ControlCenterView` fields: `model`, `_metrics`, `_presentationState`, `_presentationVisibility`,
  `__position: ScrollPosition`, `__rowHeights: RowHeights`, `_rowScaleOffsets: [CGFloat]`.
  `ControlCenterView.RowHeights` = `{dynamicControlsRowHeight, homeRecommendationsRowHeight, homeButtonRowHeight}`
  (dynamic rows are measured; row heights are runtime SwiftUI geometry, not constants in the bundle).
- `CCPresentationState` fields: `_showControlCenter`, `_rawPresentationProgress`, `_overscroll`, `rawOverscroll`,
  `_isDematerializing`, `_isPresentationGestureActive`, `_controlBouncePulse`, `_controlBounceYOffset`,
  `_controlBounceTask`, `_pullDownReleaseBand`, `_pullDownReturnProgress`, `_isReturningFromPullDown`,
  `_stretchSettleSource: StretchSettleSource`, `_panelWasParked`, `_didTrackPresentationTravel`,
  `_scrollViewHeight`, `scrollPhase`, `_scrollViewIsInteracting`, `_scrollViewIsPresenting`,
  `_isInteractivelyDriven`.
- Presentation/transition modifiers/types: `CCContentRevealTransition`, `CCStretchTransition(anchor: UnitPoint,
  interactive: Bool)`, `ContainerTransition`, `_ContainerRelativeTransition`, `CCRubberBandCapViewModifier`,
  `CCDismissalOffsetViewModifier`, `CCPullDownOffsetViewModifier`, `CCRowOffsetViewModifier`,
  `CCRowOffsetTransition(yOffset: Double)`, `ControlCenterGlassViewModifier`, `ControlCenterStretchEffect`
  (`progress`, `shape`, `glass`, `reduceMotion`), `SubmoduleBackground(cornerRadius)`, `CCScaledShape`,
  `PresentationVisibilityTaskViewModifier`, `GlassGroupViewModifier`, `MaterializeTransitionViewModifier`,
  `PanelChangeViewModifier`.
- Controls/modules (all SwiftUI Views in the same binary):
  - **Brightness**: `BrightnessSlider { _model: Bindable<BrightnessModel>, _colorSchemeContrast, _sceneSession }`,
    `BrightnessModel { specs: ViewSpec, __brightness: Float, brightnessController, ... }`,
    `BrightnessController { transaction: CupBoardBrightnessTransaction?, notificationCenter,
    brightnessObserver, brightnessPublisher: CurrentValuePublisher<Float> }` (strings: "Setting brightness: %f",
    "Received brightnessDidChangeNotification: %f"; `CupBoardBrightnessTransaction` wraps a
    `BKSDisplayBrightnessTransaction`; accessibility id `"brightness-slider"` and label "Brightness").
  - **Volume**: `VolumeSlider { _model: Bindable<VolumeModel>, __dragging: LazyState<Bool>, _layoutDirection, _colorSchemeContrast }`,
    `VolumeModel { specs, _shouldDisplayVolumeHUD: Bool, __volume: Float, _volumeController }`,
    `VolumeController : NSObject <MPVolumeDisplaying, MPVolumeControllerDelegate>` wrapping
    `MPVolumeController`; strings "Setting volume from CupBoard, volume=%f.", "Received volume did change,
    volume=%f.", "Setting shouldDisplayVolumeHUD=%{bool}d", "volumeController:...". Volume HUD is shown via
    system `MPVolumeDisplaying` callbacks (`addVolumeDisplay:`, `windowSceneForVolumeDisplay`).
  - **Silent Mode**: `SilentModeControl`, `SilentModeModel { __silentMode, _silentModeController, ViewSpec{padding: Double} }`,
    `SilentModeController` publishing Bool via `CurrentValuePublisher<Bool>` (strings "Received mute did change,
    isMuted=%{bool}d", localization "Silent Mode").
  - **Wi-Fi**: `WiFiControl`, `WiFiStateModel` (`_isOn`, `_wiFiStrength`, `_image`, `_imageTint`,
    `_contrastImageTint`, `_wiFiState`, `_linkQualityScaledRSSI`, spec includes `symbolColor`,
    `symbolIncreaseContrastColor`, `accessibilityIdentifier`), `WiFiMonitor` using `CWFInterface`,
    `WiFiState {unavailable, associated, noBackhaul}`; symbol `wifi.exclamationmark` for error, localized "Wi-Fi"
    / "WLAN"; opens Settings via URL `prefs:root=Network&path=WifiPicker&activate=true`.
  - **Other controls/views**: `HomeButton`, `HomeRecommendationsView`, `IntercomControl`, `NowPlayingView`,
    `ProfilePillView`, `StatusBarView`, `DateTimeView` (with `PebbleCCDateTimeBuildNumberGesture`),
    `PrivacyIndicatorDotView`/`PrivacyIndicatorView` (location/microphone/camera attribution symbols:
    `location.circle.fill`, `microphone.circle.fill`, `video.circle.fill`), `AccessibilityShortcutsView`,
    `AccessibilityControl` (Accessibility shortcut), `CompanionConnectivityControl` (Ping companion),
    `SensitiveUILockControl` ("Lock Sensitive UI"), `SwitchingNoticesControl` ("Prevent/Allow User Switch Notices"),
    `MirrorControl`, `TapToRadarControl`, `MicModeModuleView`/`MicModeMenuView`, `VideoEffectsModuleView`/
    `VideoEffectsMenuView`.
  - Mic modes enum: `default`, `music`, `voiceIsolation`, `automatic`; audio/video effect enums:
    `centerStage`, `backgroundBlur`, `studioLighting`, `reactions`, `backgroundReplacement`
    (localized: Center Stage, Background, Portrait, Studio Lighting, Reactions, None, Automatic, Voice Isolation,
    Wide Spectrum, Mic Mode, Video Effects, Intercom, Home, Mirror, Accessibility, Open Settings, Ping companion,
    Pinging companion, Lock Sensitive UI).
  - Other SF Symbol strings in the binary: `dot.radiowaves.left.and.right`, `iphone.radiowaves.left.and.right`,
    `person.2.slash.fill`, `person.fill.viewfinder`, `plus.bubble.tapback.fill`, `waveform.arrow.left.and.right`,
    `person.and.background.dotted`.
  - Press/animation style types: `PebbleCCPressStateAnimation`, `PebbleCCButtonAnimationSpecs { blurRadius,
    scale, pressOpacity, pressAnimation, releaseAnimation }`, `PebbleCCButtonStyle`, `PebbleCCButtonToggleStyle`,
    `PebbleCCDeselectedButton {module, submodule}` (background material for deselected state),
    `PebbleCCVerticalSliderStyle`/`...StyleBody { _dragPercent: CGFloat, _dragLocation: CGPoint?, __scrollHeight,
    configuration: SliderStyleConfiguration }`, `PebbleCCHomeButtonStyle`, `PebbleCCHomeKitAccessoryButtonStyle`,
    `PebbleCCNowPlayingLabelStyle`, `PebbleCCModifier`, `PebbleCCControlSymbolModifier` — the actual numeric
    specs are in code, not resources (UNCERTAIN values; names allow targeted disassembly later).
  - Strings mention `comfortSoundsEnabled` (UserDefaults/preference key; likely whether UI press sounds play).
  - No audio/haptic resource files exist in `CupBoard.app`; the CAARs are the animated glyphs.

### 4.3 Control Center brightness/volume/mute glyph rendering — exact CAAR facts

See §1.3–1.5 for the complete layer trees, colors, states and transitions. Actionable summary:
- All three are **48×48 pt documents** (the SwiftUI `PebbleCCVerticalSlider` sizes/scales the package).
- Brightness: `#FFCC00` sun disc radius 19 at rig center (120×120 rig in a `container` scaled 0.35 → effective
  radius 6.65 pt in 48 canvas), 8 rounded rays 8×18 r4 replicated at 45° around it; states
  full→mid→min change ray length/scale/sun scale; `min mono` turns matrix grayscale and sun white; `max` pulse
  scale 0.925/1.08; spring m2 k300 d36 1.0 s for all shape changes, m2 k300 d50 0.8 s for position.y and mono
  matrix, max uses CABasic 0.275 s + delayed spring m2 k200 d20 1.545 s (begin 0.1).
- Volume: blue `#32ADE6` speaker+waves (speaker shape 15.295×22.119 at frame 15.557,22.058; wave arcs
  4.085×11.764, 5.029×18.427, 5.979×25.149 at x centers 36.574/42.278/47.956, y 33.135/33.135/33.112);
  wave count falls with level (`full` 3 → `half` 2 → `min` 1 → `off` 0), container slides left by
  translation.x 3/6/8.5, `mute` draws white slash growing to 32.75 with a 36.548 destOut hole and mono matrix,
  `max` pulses. Colors/state matrices as in §1.4.
- Mute/Ringer: bell vector drawn at 0.3 scale inside 48 canvas; `silent` rotates br1 +30°, br2 −30°,
  shifts clapper, strikes a `#FF6064` diagonal slash (strike bounds 2×2 → height 34.8, hole 18.131,
  strike opacity 0.5), turns bell/clapper `#FE6064`. Use its exact springs in §1.5 for bell shake feel.
- `NowPlayingControls/Volume_68-25pt_Semibold v3.caar` (and dark/RTL) is the 16-node newer HUD variant with
  waves at opacity 0.5; `Setup/Volume-J490.caar` is byte-for-byte the same structure (16 layers) — for j490 HomeView.

---

## 5. App Drawer (`Charcuterie.framework`, 7.39 MB binary) — swipe-up drawer

### 5.1 Resources

- `Charcuterie.framework` recipes (decoded in `RE/data/materials.json`): `appDrawerBackground` (blur 30,
  backdropScale 1, blurAtEnd, zoom 0.05, platformContentGlass matrix), `userPickerMenu` (blur 15, zoom 0.07),
  `appSwitcher` (blur 12, zoom 0.06, black tint α0.5), `controlCenter` (blur 6, darkening matrix), `labelVisibility`
  (averageColorEnabled, luminanceAmount 0.75, luminanceValues [1000,1000,-1000,1]). Resource dir has no Assets.car
  (icons come from IconServices / system apps); `en.lproj/Localizable.strings` has 43 keys.
- Localization keys verbatim: greetings `MORNING1_GREETING_%@` / `MORNING2_...` = `"Good Morning,\n%@"`,
  `AFTERNOON1/2` = `"Good Afternoon,\n%@"`, `EVENING1/2`, `NIGHT1/2`, `MIDNIGHT_GREETING_%@` = `"Good Evening,\n%@"`,
  `UNKNOWN_GREETING_%@` = `"Hello,\n%@"`; `"Swipe up to begin"`; `USER_PROFILE = "User Profile"`;
  `DRAWER_VIEW_EDIT/CUSTOMIZE/DONE/ADD_WIDGET`; style editor tabs `DRAWER_STYLE_EDITOR_TAB_{DEFAULT,DARK,CLEAR,TINTED}`
  and colorschemes `{AUTO,LIGHT,DARK,ALWAYS}` (`Auto/Light/Dark/Always`); widget grid strings
  `WIDGET_GRID_VIEW_ADD_WIDGET = "Touch and Hold to Add Widgets"`, `..._REMOVE`, `..._REMOVE_%@_APP`,
  `..._REMOVE_%@_WIDGET`, `..._REMOVE_APP_MESSAGE`, `..._REMOVE_WIDGET_MESSAGE`, `..._REMOVE_WIDGET_STACK = "Remove Stack?"`,
  `WIDGET_STACK_SMART_ROTATE = "Smart Rotate"`, `HOME_SCREEN_EDITING_IDENTIFICATION_REQUIRED/USER`.

### 5.2 Swift type surface (19331-line `ipsw swift-dump` of `Charcuterie` image; no source code)

- **Grid model**: `AppDrawerGrid.Metrics { gridWidth: Int, gridHeight: Int, elementWidth: Double,
  elementHeight: Double, elementHorizontalSpacing: Double, elementVerticalSpacing: Double }`.
  `AppDrawerGrid.Location { x: Int, y: Int }`, `AppDrawerGrid.Dimensions { width, height }` (grid cells),
  `AppDrawerGrid.Element { id: Identifier, dimensions, _origin: Location?, previousOrigin }`.
  `Element.Identifier` variants: `application(bundleID)` (TypedIdentifier<Bundle>),
  `customWidget(posterKitID: UUID, widgetInfo: AppDrawerWidgetInfo)`,
  `defaultWidget(posterKitID: UUID, defaultWidgetID: DefaultWidgetIdentifier)`, `widgetStack(stackID: UUID)`.
  `DefaultWidgetIdentifier` cases: `stackStandin, widget1, weather, calendarMonth, sunriseSunset, music`.
  `AppDrawerWidgetInfo { extensionBundleIdentifier, containerBundleIdentifier?, deviceIdentifier, kind,
  intentStableHash: Int64? }`. `AppDrawerWidget` enum: `defaultWidget(defaultWidgetID: PosterKit.Widget)` |
  `customWidget(PosterKit.Widget)`. `AppDrawerGrid.ElementViewModel.Content` enum: `app(LaunchingAppIconViewModel)`,
  `widget(AppDrawerWidgetViewModel)`, `widgetStack(AppDrawerWidgetStackViewModel)`, `empty`.
  `AppDrawerGrid.Element { id, dimensions }` supports multi-cell widgets and stacks in the same grid as apps.
  **Numeric `Metrics` defaults (gridWidth/gridHeight/element sizes/spacings) are NOT in resources and were not
  disassembled → UNCERTAIN; do not fabricate.**
- **Arrangement/drag**: `AppDrawerGrid.Arrangement` (`.ArrangingState` has `metrics`, `initialElements`,
  `fixedElements`, `initialRow`, `initialPass`, `currentLocation`, `placedFixedElements`, `placedElements`);
  `AppDrawerGrid.DefaultElements` (with `Constants`, `GridState {newPersona, neverEdited, userConfigured}`),
  `DraggableModifier { model, enabled, liftDelay: Double, onLift, dragItemGenerator }`, `DragItem`,
  `DragTranslation { visible: CGSize, content: CGSize }`, `GridFrames { global: CGRect, content: CGRect }`,
  `EditingState { active(jiggle: Bool), inactive }`, `PreviewTransition`.
  Log strings in the binary: `"A suspiciously high row count was reached while editing the App Drawer."`,
  `"Suspiciously high row count in arrangement: %ld"`, `"Stack element parity failed ..."`,
  `"Elements write requested {comp=grid ... count=%ld stacks=%ld}"`, `"Stale elements removed ..."`,
  `"Dropped unresolvable stack widgets ..."`, `"Found large elements that must be placed in this row: '%s'"`.
- **View hierarchy types** (from Swift dump): `AppDrawerView` (environments `colorScheme`, `reduceMotion`,
  `globalCoordinateSpace`, `dismissMenu`, `Bindable<AppDrawerViewModel>`), `AppDrawerContentView<A>`,
  `AppDrawerSandwichSliceView`, `AppDrawerHeaderView`, `AppDrawerGreetingView`, `AppDrawerSheetContent`,
  `AppDrawerWidgetGallerySheet`, `AppDrawerWidgetConfigurationSheet`, `AppDrawerStyleEditorView`,
  `AppDrawerEditToolbarView`, `AppDrawerEditButton`, `AppDrawerBackground`, `AppDrawerGlassModifier`,
  `AppDrawerGlassMaterialProvider { frost: FrostConfiguration{blurRadius, distances{d1,d2}}, progress }`,
  `AppDrawerGrid.GridView`, `AppDrawerGrid.LayerView`, `AppDrawerGrid.Layer { icon, widget }`,
  `AppDrawerGrid.Layout { metrics }`, `AppDrawerGrid.GridConfigurationModifier`, `AppIconView`,
  `AppIconSpec`, `LaunchingAppIconViewModel`, `NonLaunchingAppIconViewModel`, `ExampleAppIconViewModelStore`,
  `AppDrawerWidgetStackViewModel { stackViewModel, widgetViewModelStore, widgetStore, _frame: CGRect, _editing }`,
  `WidgetStackViewModel { stackStore, id, widgetRadius: CGFloat, expandedPlatterRadius: CGFloat, _peekPageDots,
  _scrollPhase, _gridEditingState, ... }`, `WidgetViewModelState`, `WidgetView { ..., radius: CGFloat,
  isIntrinsicallyTransparent }`, `WidgetHostManager` (uses `CHSWidgetMetricsSpecification` and `CHSWidgetHost`;
  has gallerySuggestedWidgetsSnapshotsHost and galleryCarouselWidgetsSnapshotsHost).
- **Rendering parameters / style editor**: `AppDrawerElementRenderingParameters { colorScheme:
  ColorSchemePreference{auto,light,dark}, appearanceVariant: AppearanceVariantPreference{default,clear,tintable},
  tint: TintConfiguration?{hue,saturation,luminance,alpha} }`; `RenderingParametersPreference { _selectedParametersByTab:
  [Tab: AppDrawerElementRenderingParameters], _selectedTab }` (`Tab` maps to Default/Dark/Clear/Tinted style
  editor tabs). The "tintable" variant = Tinted, "clear" = Clear, "default" = Default (plus Dark via colorScheme).
  `AppDrawerElementRenderingParameters` is `Observable`, persisted via `ConcreteRenderingParametersStore`
  (UserDefaults keys visible in `Charcuterie.UserDefaults`: `_appDrawerGridElementsData`, `_appDrawerWidgetsData`,
  `_appDrawerStacksData`, `_appDrawerRenderingParametersData`, `_appDrawerOrphanedStacksMigrated`).
- **View model state machines**: `AppDrawerViewModel.State { dismissed(AppDrawerDismissalReason), initial,
  presenting, presented }`; `AppDrawerDismissalReason { cancelledShow, pullToDismiss, homeAffordance, system }`;
  `AppDrawerViewModel.ActiveSheet { widgetGallery, widgetConfiguration }`; fields include `__state`,
  `contentPresence`, `_headerVisible`, `_scrollPhase`, `__drawerIsPresented`, `_showUnrecognizedUserView`,
  `_isLivePreviewingTint`, `_scrollGeometry`, `_scrollPosition`, `_gridPositionY`,
  `appDrawerGridModel`, `appDrawerGreetingViewModel`, `activeTransitionOriginInfo`; injected services include
  `applicationController`, `appLaunchCoordinator`, `visibleApplicationsProvider`, `userLaunchableProvider`,
  `userProfilesProvider`, `widgetHostManager`, `widgetStackStore`, `widgetStore`, `widgetViewModelStore`,
  `renderingParametersStore`, `gridArrangement`, `gridConfiguration`, `equivalentApplicationIdentifiersProvider`,
  `userApplicationDisabling`, `alertCoordinator`, `noticePosting`, `replicatorControlClient`.
  Logs: `"AppDrawer:Presentation"`, `"AppDrawer:Dismiss"`, `"AppDrawer:DismissCommitted"`,
  `"App drawer dismissal timer started {reason=occluded_by_app_switcher}"`, `"App drawer dismissal timer cancelled"`.
- **Transition types**: `AppDrawerTransition.Model` (`_contentIsOffscreen`, `_interactivePresentation`,
  `_interactiveDismiss`, `_interactiveScrollDismiss`, `_overscroll: AppDrawerOverscroll {value, edge?, settling,
  interactive}`, `_frozenVariant: Variant {slide, scaleDismiss}`, `_dismissState {inactive, scroll, interactive}`);
  `AppDrawerTransition.Variant { slide, scaleDismiss }`. `ContentPresence`, `VersionedValue`, `InteractivePresentation`.
  Rendering-parameter Swift fields in the binary (from string table/`ScaledResize.swift`/`TransitionCornerRadius.swift`):
  `gridWidth, gridHeight, elementHorizontalSpacing, elementVerticalSpacing, elementCornerRadius, activeCornerRadius,
  identityCornerRadius, pressScale, restingScale, dismissScaleEffect, topPadding, badgePadding, debugAreaPadding,
  hStackSpacing, appIconScale, sdfBackdropMargin, collapsedContentMarginOffset, scaleAnimation, activeCornerRadius`
  — these are `AppDrawerRenderingParametersData`/scaled metrics persisted per persona; numeric defaults are
  code constants (not recovered; **UNCERTAIN**).
- Dismissal timer class `ApplicationDrawerDismissTimer { handler, state {running(Task), idle} }`;
  `ApplicationDrawerDismissTiming` protocol; system gesture classes `SystemGestureCoordinator`,
  `SystemGestureArbitrationMap`, `SystemGestureRecognizerPriorityMap`, `UniversalSystemGestureRecognizer...`
  (types listed in Swift dump). `HomeAffordanceState`, `HomeAffordancePolicy`.
- Greeting: `AppDrawerGreetingViewModel` fields `_userProfileData`, `_userProfilePicture`, `_idealizedDateComponents`,
  `_hasShownUserGreeting`, `versionedContent`, `Content {greeting(LocalizationValue), dateAndTime}`; it uses
  `BreadBoardSupport.UserProfilesProviding` and `UserProfileData/Picture`. Greeting strings as listed above.
- `ControlCenterSandwichSliceViewModel` and `LiveActivityViewModel` also live in Charcuterie (see §4.1 and Live
  Activity notes: `LiveActivityViewModel.State {willHide, initial, hidden, displayed, willEnd, ended, removed}`,
  `StyleTransition {none, toFromCompact, platterToCompact, platterToFullScreen}`,
  `LiveActivityPresentationStyle` compact/platter/fullscreen driven by localized Pump/Platter strings).

### 5.3 Relation to SpringBoardHome

SpringBoardHome (7.5 MB, `RE/dsc/SpringBoardHome`) is the classic tvOS/iOS home-screen engine linked for icon
grid & editing mechanics; HomeView's actual drawer is Charcuterie's SwiftUI `AppDrawerGrid`, but SpringBoardHome
supplies CA animations and settings used by icon interactions:
`Icon Size Toggle.ca` (CAPackage 80×80, big/small morph m1 k300 d24 0.6 s), `Dim Icon Asset.ca` (81×81),
`suggestion-icon.ca` (48×48, squircle 56×56 r11 inside 48 canvas? decoded `drect` 56×56 r=11 at (-2,-2) relative
to `dynamicrightorigin`; two circular 40×40 r20 shapes; minus bars 18×4 r2 and 4×18 r2),
`ranking-icon.ca` (48×48), plus icon-grid size-class identifiers (`SBHIconGridSizeClassSmall/Medium/Large/
ExtraLarge/ExtraLargePortrait`, `SBHIconGridSize`, `SBHIconGridRange`) and settings classes
(`SBHDefaultIconListLayoutProvider`, `SBHIconAnimationSettings`, `SBHCenterZoomSettings`,
`SBHIconAccessoryVisualConfiguration`, ...). Localization strings: `Add Applications`, `Search`, `Choose Page`,
`Suggestions`, `Choose Folder`, `Page %lld`. See §1.7 for the exact CAML layer tree/state/transition values.

---

## 6. Faces, Rushmore face switcher/editor, PosterBoard / PosterKit

### 6.1 Rushmore app & RushmoreFramework

- `Rushmore.app` binary is only 77 KB SwiftUI shell; its Swift type dump shows only `Rushmore.RushmoreApp`
  (`Body = Rushmore.bootstrap()`) and `RushmoreAppIntentsPackage`; it registers URL scheme `rushmore`,
  `SBAppTags = [hidden]`, always-on support, indirect input, secure windows, device families 3 and 8.
  All behavior is in shared-cache `RushmoreFramework.framework` (extracted to `RE/dsc/RushmoreFramework`, 1.5 MB,
  `com.apple.Rushmore.RushmoreFramework`, Swift with 400 symbols) and `PosterKit`/`PosterBoard`.
- `RushmoreFramework` Swift types (from `ipsw swift-dump` on the DSC, 2891 lines):
  - `FaceSwitcher` view (generic over `FaceViewable, Equatable`): environments `_displayScale`, `_sceneSession`,
    `_systemColorScheme`, `_isSecureRenderingEnabled`, `_isLuminanceReduced`, `_backlightState: BLSBacklightState`,
    `_layoutDirection`; `_activeFaceID` binding, `_model: Bindable<FaceSwitcherViewModel>`, `__scrollViewIsLoaded`,
    `__buttonChromeHeight`, `__titleTextHeight`, behaviors `PairBehavior<BreadBoardHomeAffordanceBehavior<A>,
    DirectSwipeBehavior<A>>`, `_focusedFaceItemID: UUID?`.
  - `FaceSwitcherViewModel`: fields `_zoomMode: FaceSwitcherZoomMode`, `_showAddFace`, `_editorSessions`,
    `_acceptedFaceID`, `_gallerySessions`, `_scrollPhase`, `_activeFaceItemID`, `_activeFaceID`, `_faces`,
    `_presentingDeleteFaceAlert`, `_isFullScreen`, `_requiresClipping`, `_panRevealViewProgress`,
    `_visibleFaceIDsFromScroll`, `_editingAssertion`, `_hasSuccessfullyInlineAuthenticated`,
    `_showInlineAuthenticationPrompt`, `_presentingDoNotAllowActiveFaceWhileLockedAlert`, `_previousBounds: CGSize`,
    `_warmFaceItemIDs: WarmPool`, `_peekingFacesVisible`, `_faceDeletionAnimationTrigger`, `_isInnerDisplay`,
    `_deviceCornerRadii: RectangleCornerRadii`, `premountConfiguration`, `_premountPhase`, `hasPersistentSwipeIntent`,
    `_pendingAdmissionFaceItemIDs`, `admissionOrder`, `publishedRenderRingIDs`, `ambientDefaults: UserDefaults?`.
  - `FaceSwitcherZoomMode` enum: `viewing`, `interactive`, `switcher`, `editor`.
  - `FaceEditorSession`, `FaceGallerySession`, `FaceGalleryView`/`Representable`/`Coordinator`,
    `PosterEditor`/`PosterEditor.PosterEditorView`/`Representable`/`Coordinator`, `PosterEditorDismissal`,
    `FaceEditorDismissal`, `FaceArrival {ready, snapshot, blank}`, `SessionPhase {presented, retained, invalidated}`,
    `FaceItem {face(A), addFace(AddFace)}`, `AddFace`/`AddFace.AddFaceView`, `FaceClipShape
    {deviceCornerRadii: RectangleCornerRadii, requiresClipping: Bool, _faceScale, _faceScaleWhereCornersAreSymmetric}`,
    `FaceGeometryState {isFullScreen, requiresClipping}`, `FaceBorderView`, `FaceView`,
    `LaunchConfirmationBadge`, `LaunchConfirmationPillContent`, `PanRevealView`, `PanRevealGlyphModifier`,
    `PositionPreservingHStack`, `PortalInfo`, `PortalTransition`, `PortalLayerView: UIView`,
    `EditorPortalOverlay`, `AmbientPosterCoordinator`, `AmbientPosterRepresentable`, `PosterConfiguration`,
    `PosterModel`, `PosterBoardUpdateManager`, `HostConfigurationUpdater`, `LocalFacesViewModel<PosterModeling>`.
  - Strings recover the **tunable constants / UserDefaults keys** (all in `RushmoreFramework` binary):
    `FaceSwitcherZoomAnimationDuration`, `FaceSwitcherZoomAnimationBounce`,
    `FaceSwitcherZoomOutAnimationDuration`, `FaceSwitcherZoomOutAnimationBounce`,
    `FaceSwitcherViewingSwipeMaxTravel`, `FaceSwitcherViewingSwipeMaxSnapDamping`,
    `FaceSwitcherViewingSwipeMaxSnapResponse`, `FaceSwitcherPeekOpacityAnimationDuration`,
    `FaceSwitcherPeekOpacityAnimationBounce`, `FaceSwitcherPeekOpacityDelay`, `FaceSwitcherDebounceTimeout`,
    `FaceSwitcherWarmPoolMax`, `FaceSwitcherPremountCooldown`, `FaceSwitcherPremountEnabled`,
    `FaceSwitcherLaunchWarmUpDuration`, `FaceSwitcherLaunchMountRadius`, `FaceSwitcherLaunchRenderRadius`,
    `FaceSwitcherIntentMountRadius`, `FaceSwitcherIntentRenderRadius`, `FaceSwitcherRestingMountRadius`,
    `FaceSwitcherRestingRenderRadius`, `FaceSwitcherShowAppearanceOverlay`, `FaceSwitcherDomain`,
    `Book Mode Editing Scale` (debug overlay label), `PERSPECTIVE_ZOOM` in PosterKit,
    `editorZoomModeScale`, `isScaledForEditing`, `feature flags: solariumPosters, standByInfra,
    standByInfraGallery, standByInfraEditing, switcheroo, andromino`. **Numeric defaults are not stored in
    plists/resources and the Swift bodies are stripped (`// <stripped>`), so exact values are UNCERTAIN** —
    these key names are the right hooks to look up in Preferences or disassemble by string xref later.
  - Localization (`RushmoreFramework.framework/en.lproj/Localizable.strings`): `"Face %1$lld of %2$lld"`,
    `"Scroll to switch between faces."`, `"Add face"`, `"Delete face"`, `"Delete this Face?"`,
    `"Removing this Face will not delete any apps or data."`, `"Edit face"`, `"Customize"`, `"Add New"`,
    `"Open"`, `"Open in"`, `"Preview"`, `"Cancel"`, `"Delete"`, `"Done"` etc. This confirms the face switcher is
    a horizontally paged face deck with an Add Face gallery and per-face editor.
  - `AmbientHostConfigurationProvider.bundle` (`com.apple.Rushmore.AmbientHostConfigurationProvider`, binary 95 KB,
    `RushmoreHostConfigurationProvider_tvOS`) lists the tvOS ambient face provider identifiers it supports:
    `com.apple.CalendarPebble.CalendarPosterExtension`, `com.apple.ClockFacePosters.DimensionalAnalogPosterExtension`,
    `com.apple.ClockFacePosters.ResponsiveArtPosterExtension`,
    `com.apple.ClockFacePosters.SimpleClockPosterExtension`,
    `com.apple.ClockFacePosters.SimpleDigitalPosterExtension`, `com.apple.Home.HomeFace`,
    `com.apple.PhotosUIPrivate.*`, `com.apple.Rushmore`, `com.apple.WatchFacesWallpaperSupport.SnoopyPoster`,
    `com.apple.WidgetFace.WidgetFaceExtension`, `com.apple.weather.face`; log strings:
    `"Installer Mode enabled: switcher configuration will be limited to home faces: %s"`,
    `"Installer Mode is enabled but there is no home face configured. Falling back to default switcher
    configuration strategy."`

### 6.2 PosterBoard / PosterKit / PosterUIFoundation

- `PosterBoard.app/PosterBoard` (Swift shell, `PosterBoardApplication : UIApplication`, `ApplicationDelegate`;
  classes in app's Info.plist reference `PBFPosterSwitcherSceneDelegate`; strings `posterRackViewController`,
  `scrollPosterRack`, `scrollPosterGallery`, `switchPoster`). Its logic is in `PosterBoard.framework` (4.79 MB,
  `RE/dsc/PosterBoard`): key ObjC classes include `PBFPosterSwitcherSceneDelegate`,
  `PBFFaceGalleryViewController`, `PBFGalleryViewController`, `PBFPosterGalleryPreviewViewController`,
  `PBFPosterGalleryCollectionViewCell`, `PBFPosterGalleryPreviewView`, `PBFPosterSelectionViewController`,
  `PBFPosterRackCollectionViewController` (collection view with proportional cell layouts),
  `PBFAmbientEditingCollectionViewController`, `PBFPosterExtensionDataStore*`, `PBFDisplayTransformer`
  (conforms to `FBSDisplayTransformer`), `PBFEditingZoomDownAnimationController`,
  `PBFEditingSceneNavigationController`, `PBFWidgetIconViewController`, `PBFGenericPosterComplicationLayout`,
  `PBFComplicationSnapshotter`, `PBFWallpaperPublisherDelegate`.
  Strings include `displayCornerRadius`, `posterCornerRadius`, `sourceCornerRadius`, `cardCornerRadius`,
  `__Key_posterCellSize`/`_posterCellSize`, `interPosterSpacing`, `spacingBetweenCards`, `itemSpacing`,
  `minimumLineSpacing`, `groupSpacing`, `standardSpacing`, `footerLabelSpacingFromBottomEdge`,
  `headerBottomEdgeSpacing`, `titleLabelSpacingFromTopEdge`, `desiredSpacingFromCardToPageControl`
  (these belong to PosterBoard/PosterBoardUIServices collection view layout classes; numeric values are computed
  in code / loaded from BS display config → UNCERTAIN).
- `PosterBoard.framework/Info`/resources: `WeatherOrb.ca` (CAML 60×60, 6 layers), `Assets.car` (gallery hero images
  128×128 @2x for extensions: EmojiPoster, GradientPoster, AegirPoster, PhotosPosterProvider_CreateAFace{Photos,
  Portrait,Shuffle}, weather poster blank; shuffle-top-1..6 640×113).
- `PosterKit.framework` (6.07 MB, `RE/dsc/PosterKit`) contains the editor & gallery UI and the `PRPoster*` model:
  `PREditor`/`PREditingSceneViewController`, `PREditingButtonMaterialView`, `PREditingCancelButton`,
  `PREditingDoneButton`, `PREditingLook`, `PREditingColorItem`/`View`, `PREditingFrostLevelSlider`,
  `PREditingColorSlider`, `PREditingFontAndContentStylePickerViewController`, `PREditorTitleViewController`,
  `PRPosterColor`, `PRPosterContentStyle*`, `PRPosterAmbientConfiguration`, `PRPosterAmbientWidgetLayout`,
  `PRPosterHomeScreenConfiguration`, `PRAddWidgetDetailSheet...`, `PRComplicationGallery...`
  (`PRComplicationGalleryDetailView`, `PRComplicationGalleryViewController`, `PRComplicationGalleryItem`),
  `PRPosterCollection`, `PRPosterDescriptor*`, `PRPosterEditingEnvironment`/`PRPosterEnvironment`,
  `PRPosterSnapshot*`, `PRPosterTitleStyleConfiguration`, `PRIncomingPosterConfiguration`, etc.
  Swift strings confirm `AmbientPersistedWidgetStateManager`, `AmbientWidgetHostingManager`,
  `AmbientWidgetMetricsBuilder`, `AmbientWidgetMetricsDescriptor`, `AmbientWidgetStackStateResolver`,
  `AmbientWidgetConfiguration`, `AmbientWidgetStackSuggestion`, `AmbientWidgetStackSelectionChangeReason`,
  `PRPosterAmbientWidgetLayout`; ambient roles (`PRPosterRoleAmbient`), file `com.apple.posterkit.provider.contents.ambient.plist`,
  `Ambient SupportedDataLayout` validation. `PosterKit` has `Compact Time Toggle.ca` CAML (64×58.4062 canvas,
  `Small` 64×16.406 r9.662, `Big` 64×34 r10, `Fill` 64×14.406 r7.203; state `large` 5 values; transition
  CASpring mass 1 stiffness 300 damping 24 duration 0.6 — matches SpringBoardHome icon toggle).
  Localized strings `PosterKit-J490.strings` confirm j490-specific strings; editing strings include `TIME_FONT_*`
  (Classic/Regular/Rounded/Slab/Stencil), `POSTER_LAYOUT_HORIZONTAL/VERTICAL`, numeral systems, etc.
- `PosterUIFoundation.framework` (1.73 MB, `RE/dsc/PosterUIFoundation`): `homeScreenLegibility.materialrecipe`
  (blur 25, backdropScale 0.25, blurAtEnd, tint black α0.05), `editingButtonDark/Light.materialrecipe` (blur 30,
  backdropScale 0.125, ...), `choice-0..3.ca` CAML (54×54), `WallpaperLuminanceMap.png`, localized edit labels
  (`STYLE_HEADING`, `COLOR_HEADING`, `TIME_FONT_NEWYORK = "Classic"`, `TIME_FONT_SOFT = "Regular"`,
  `TIME_FONT_ROUNDED`, `TIME_FONT_SLAB`, `TIME_FONT_STENCIL`, `CLEAR`, `TINT`, `DARK`, `LIGHT`, `AUTO`,
  `ALWAYS`, `POSTER_LAYOUT_HORIZONTAL/VERTICAL`, numeral system names).
- Decoded faces metadata in `RE/data/faces.json` (10 providers) and localization contain exact style descriptors
  (`style: month`, `background: dynamic`, typeface keys `newYork/soft/stencil`, `threeColumnSixItems`,
  Snoopy 14 looks, Weather face styles `Daily Details` / `Hourly Forecast` / `Daily Forecast` / `Complication`).

---

## 7. Standalone app binaries (on-disk Mach-O, `dyld_info -objc` + Swift type dumps + resources)

All apps are Swift (ObjC-exposed classes are Swift classes with zero ObjC-implemented methods; local Swift
functions are largely stripped, so `otool -oV`/`dyld_info -objc` expose class names and Swift metadata/strings
supply fields/types). `Info.plist` keys add bundle IDs/URL schemes. Full ObjC class surface of all 26 apps was
dumped to `RE/data/objc_classes.json`; key app facts:

| App (bundle id) | Binary / classes | Concrete resource / behavior facts |
|---|---|---|
| **CupBoard** `com.apple.CupBoard` | 1.2 MB; 44 ObjC-visible classes; 390 Swift types | §4; hidden app, `BBUsePebbleUI=1`; 8 `.caar` files, 2 materialrecipes; 32 loc strings. |
| **Home** `com.apple.Home` | 3.9 MB; 44 Swift classes (`Home.Delegate`, deep-link handlers `AccessoryControl/CameraDetails/Dashboard/Room/Category/SearchResponse/Answer/IntentDeepLinkManager`, `HomeAppNavigator`, sheet & dashboard/room/category/nearby/answer/search/status view models, `FeedbackGenerator`, `WebViewCoordinator`, `SimpleDoorbellPlayer`); extensions HomeFace, CameraFace, HomeWidgetTV, HomeDiagnosticExtension | HomeFace/CameraFace facts in §3; HomeFace Assets.car 24.7 MB with 184 Color assets, 20 1088×1088 wallpapers, embedded tile sounds; CameraFace Assets.car `backyard` 1088×1088; HomeWidgetTV 424 KB widget ext; localization 90 HomeFace keys. |
| **Rushmore** `com.apple.Rushmore` | 77 KB; only `RushmoreApp` + intents package; URL scheme `rushmore`; hidden, always-on | §6.1; logic in `RushmoreFramework` (1.5 MB) + `AmbientHostConfigurationProvider.bundle`. |
| **Weather** `com.apple.weather` (assumed; Info has 30+ view models) | 3.8 MB; 30+ Swift VM classes (`MainViewModel`, `NextHourPrecipitationDetailViewModel`, `HumidityViewModel`, `ChartViewModel`, `SunriseSunsetChartBackgroundModelFactory`, `HourlyForecastViewModel`, `AirQualityViewModel`, `UVIndexDailyForecastViewModel`, `FeelsLikeComponentViewModel`, `TemperatureDailyForecastValueCalculator`, `AddLocationViewModel`, `LocationListViewModel`, `LocationGridViewModel`, `IntentsController`, `AppCacheController`, ...) | `weather-material.materialrecipe` (blur 15, luminanceAmount 0.4, lumValues [0.25,0.1,0.6667,0.33], saturation 2.0, blurAtEnd); WeatherFace appex (41 loc keys: "Conditions for the next 12 hours/four days", "Feels Like", "Humidity", "Air Quality", "Sunrise/Sunset", "UVI", "Wind", "Suggested Details"); WeatherUI has 7.7 MB framework resources incl. `ForegroundEffectShaders.metallib`, `FrostImageAlphaSpriteSheet.png`, `NUNIPipelineState.mtlpipeline`, `c4a-aegir.art`, `default.metallib`. |
| **CalendarPebble** | ~30 Swift classes (`DayViewModel`, `DayScrubberModel`, `EventLoader`, `EventDetailViewModel`, `EventEditorViewModel`, `AttendeesViewModel`, `ParticipantViewModel`, `LocationViewModel`, `LocationSearchModel`, `MapKitLocationSearchProvider`, `WeekDataSource`, `AppModel`, `AvatarLoader`, `DispatchProvider`, `Signposts`, `RowLayout`, `FakeDataSource`) | CalendarPosterExtension appex hidden descriptors (`style: month`, `background: dynamic`, `header.dateFormat "E h:mm"`, typeface `newYork`/`soft`/`stencil`, colors Red-Blue/Neon-Blue/Blue-Orange/Orange-Purple); CalendarWidgetExtension. |
| **Timers** | 12 ObjC-visible Swift types (`TimerModel`, `TimerObservableModel`, `GlobalTimerManager`, `StylingModel`, `RedModeTrait`, `RedModeCustomColorTrait`, `CPUnfairLock`, `_TickPaths`, `NTSTimerTimer`) | 6 CAML `PlayPause_{black,increasedContrast,mintDark,mintLight,orangeDark,orangeLight}.ca` each 84×84, 11 layers; widget styles `ROUND/PLATTER/CAPSULE/FULLSCREEN`; loc keys "All Timers", "Time remaining", "Pause Timer", "Resume Timer", "Automatically pause any media that is playing when the timer ends." |
| **Alarms** | 9 Swift types (`AlarmModel`, `ObservableAlarmViewModel`, `GlobalAlarmsManager`, `WidgetUtilities`, `Utilities`, `DateProvider`, `PackagePlatformView: UIView`, `PackageViewCoordinator`) | 2 CAML `firing-alarm-{orange,white}.ca` at 100×100 (8 layers); widget styles `CAPSULE/PLATTER/ROUND/FULLSCREEN`; loc keys Stop/Snooze/Snooze Duration/Repeat/Repeat Day/Label/Sound/Disabled/No Alarms Set. |
| **World Clock** | 7 Swift types (`WorldClocksCityModel`, `WorldClocksManagerModel`, `WorldClocksMapViewModel`, `WorldClocksLocationManagerModel`, `CoreLocationController`, `WorldClocksLogger`) | WorldClockWidget extension; loc "Choose a City", "Current location", "Today/Tomorrow/Yesterday", sunrise/sunset accessibility labels. |
| **Intercom** | 27 ObjC-visible Swift types (`AnnounceController`, `AnnouncePlaybackManager`, `AnnounceHelper`, `AudioCaptureManager`, `AudioNormalizer`, `AudioRecorder`, `AudioSpectrumAnalyzer`, `MessageCaptureController`, `SendMessageController`, `HomeKitController`, `HomeHelper`, `SceneManager`, `ReceiveButtonViewModel`, `SendButtonViewModel`, `SenderViewModel`, `SendMessageViewModel`, `PlaybackMessageViewModel`, `WaveformViewModel`, `WaveformModel`, `RecipientSelectionViewModel`, `AlertQueue`, `SerialTaskQueue`, `SiriAudioProvider`, `IntercomConfiguration`, `DispatchTimer`, ...) | Resource **`mic_open-Announce.wav`** (mic-open earcon); 116 loc strings documenting failure/disabled/playback states ("Intercom is disabled. Enable Intercom for this device in your Home app.", "Connecting to Intercom Devices", "Play sound for sent announcement", "Everywhere", "From %@", "ReplyToInboundAppLaunch"). |
| **Check In** `com.apple.checkin` (Info) | 3 Swift types `CheckInManager`, `CheckInAppStateController`, `LiveActivityManager` | No extra resources; widgets/live activities driven by ActivityKit. |
| **Cerberus** | 25 Swift types: `CerberusPickerViewModel`, `CerberusProfileViewModel`, `HorizontalUserPickerViewModel`, `FlowViewModel`, `FlowEventRecorder`, `PerceptionBrightnessMonitor`, `PrivateMetalRenderer`/`MetalRenderer` (`CAMetalDisplayLinkDelegate`), `QuadMesh`, `SwirlRenderer`, `SwirlVFXView: UIView<CAAnimationDelegate>`, `AnimatableLayer: CALayer`, `BrightnessRampingCoordinator`, `GlowPulseViewModel`, `BrightnessSystemFloorClient`, `CoreBrightnessFloorClient`, `IlluminationViewModel`, `LandingViewModel`, `PrivacySettingsProvider`, `RecognitionAvatarViewModel`, `MicaPlayer`, `PerceptionAnalyticsPublisher`, `CerberusAppModel`, `AppDelegate`, `SceneDelegate` | `default.metallib` 33.9 KB; two CAML `FaceAnimationLight.ca` / `FaceAnimationDark.ca` **240×240**, 23 nodes, duration 100, loopStart 0.28816 (3D face mesh rig with `Look-At-Container`, eyes saccades, soft `gaussianBlur` filter); loc strings: "Recognition Required", "Who is using %@?", "Too Dark" → "will temporarily increase the brightness of the screen to help illuminate your face", "No profiles found", "Confirm Your Identity to Open %@", "support.apple.com/apple-homeview/identification". |
| **PosterBoard** | 4 Swift classes in app (`PosterBoardApplication`, `PosterBoardTestingUtilities`, `ApplicationDelegate`, bundle marker) | §6.2; `WeatherOrb.ca` 60×60; Info declares poster switcher scene delegate; XPCServices `PosterPlatformSupportBundleService`. |
| **SetupBackground** | 4 Swift classes (`VideoManager`, `VideoPlayerLayerView: UIView`, `WindowReader.CallbackView: UIView`, `BlackOverlayListener`) | No extra files in bundle; plays setup background video; local classes minimal. |
| **BreadBoard** (`/System/Library/CoreServices/BreadBoard.app/BreadBoard`, 79 KB) | Zero ObjC classes; Info: `FBDisplayManagerTransformer = BBDisplayTransformer`, `UIApplicationInitializationContextFactoryClass = BBApplicationInitializationContextFactory`, always-on display, multiple scenes; strings only startup/temp dir logging | Core logic lives in shared cache `BreadBoardFramework`/`BreadBoardServices`/`BreadBoardSupport`/`BreadBoardUIServices`; full class names in `RE/data/objc_classes.json`. |
| **PebbleSettingsApp** | 30+ Swift types for Settings app (brightness/Night Shift updaters, Siri voice, device manager, follow-up provider, text/brightness/night-shift settings, sound controller, About/legal/diagnostics providers, HomeKitSettingsBridge, UTTypeBridge, PSBrightnessTransaction, slider/brightness-HUD gesture coordinators, candidate/existing user definitions, Bluetooth devices, companion auth cache) | 403 loc keys include `PSAdaptiveUITitle = "Adaptive Display"` with exact footer "Adjust display text based on how near people are, and allow display faces to subtly react to motion, gaze, and lighting.", user limit "Only six people can be set up …", AirPlay modes Never/Always/Everyone/Only Home Members, Alarms and Timers Volume, Alerts and System Sounds, Turn Off Display (After 20 Seconds/Automatically/Never), etc. |
| **Siri AI** (`com.apple.campo`) | 4 Swift app types (`AppDelegate`, `NotificationDelegate` + 2 resource bundle classes) | Info usage descriptions for camera/photo library/Siri/speech; UI hosted via Campo scenes in Charcuterie (`CampoSceneViewModel`, `CampoChatSessionController`, `CampoHostComponentRegistrar` etc. in Charcuterie). |
| **SoundScapesApp** | 1 Swift class `PlayerViewModel` | Localization "Soundscapes"/"Soundscapes Subtitle"; widget ext. |
| **NowCooking** | 5 Swift types (`CompactCookingModeLiveActivityViewModel`, `PlatterCookingModeLiveActivityViewModel`, `LiveActivityRootViewModel`, `LiveActivityRootViewModelSource`, `NowCookingCommandHandler`) | Loc 6 keys: "Step %lld", "Continue Step %lld of %lld", "Now Cooking", "Close", "This is the Now Cooking app, not the Live Activity." |
| **FindMy** | 16 Swift ViewModels (`PebbleAppMainViewModel`, `PebbleContentRootViewModel`, `PebbleItem*`, `PebblePerson*`, `PebblePlaySoundDetailsViewModel`, `PebbleSessionInfoProvider`, `ContinueOnCompanionManager`, `GlobalCacheHolder`) | CAML `PlaySoundDetails_AnimationBackground.ca` **1632×1632** (48 layers); Pebble-prefixed types confirm tvOS/HomeView variant. |
| **Messages** | ObjC `SMSApplicationDelegate` (Swift app) | No extra resources on disk besides binary/lproj. |
| **FaceTime** | 4 Swift app types + `TVFaceTimeAppConfig` (`AppDelegate`, `SceneDelegate`, `StartCallIntentHelper`, `IntentDonationCoordinator`) | `vc~ringing.aif` ringtone; `confirmOnNearbyDevicePhone.caar` (and Pad) NSKeyedArchiver; 113 localization keys mostly SharePlay/TV handoff strings ("Join SharePlay on Apple TV?", "Start on Apple TV"). |
| **Sing** | `Sing.AppDelegate`, `Sing.ViewController: UIViewController` | Minimal shell; Sing UI in frameworks/ContinuitySing. |
| **TVMirror** | 7 Swift types (`CameraProcessor: AVCaptureVideoDataOutputSampleBufferDelegate`, `CameraView.Coordinator`, `VideoPreviewView: UIView`, `RingLightViewModel`, `MirrorViewModel`, `ZoomViewModel`) | Uses camera capture + ring light + zoom view models in this binary. |
| **PumpkinSiriSystemUI** | 18 Swift types (`ConnectionListener: BSServiceConnectionListenerDelegate` for `SiriUIPumpkin`, NoticeModel/Presentables, `SiriTTSSessionManager`, `SpeechAudioSession`, `SpeechSynthesizer`, asset download tracker/store) | Hidden LaunchAngel; BSService server for Siri UI notices/TTS. |
| **ProximityControlUI** | 15 Swift types (`HandoffUICoordinator: SFProximityHandoffUIServerProtocol`, `ProximityControlUIServer`/`Client`, `ShockwaveViewModel`, `ShockwavesContainerViewModel`, `BannerPresentable`, `HandoffHintNoticePresentable`, `NoticePresenter`, `Transaction`, `Stopwatch`, `WorkActor`) | `shockwave-warp.ca` **1088×1088** 27 layers; handoff banner/shockwave server. |
| **WidgetRenderer_Default / _Snapshots / _StandBy** | Widget renderer apps (ObjC/Swift, classes in `RE/data/objc_classes.json`) | Host WidgetKit/Chrono widgets; extension list in `RE/data/widgets.json`. |

Also present but not separately re-dumped here (class lists in `RE/data/objc_classes.json`): `Alarms`, `Weather`,
`CalendarPebble`, `Home`, `Check In`, `FindMy`, `Messages`, `Sing`, `TVMirror`, `Siri AI`, `SoundScapesApp`,
`NowCooking`, `SetupBackground`, `PebbleSettingsApp`. The complete per-app class/method surfaces are accessible
via `dyld_info -objc <binary>`; Swift stored properties can be dumped with
`ipsw swift-dump --demangle <binary>` (works for standalone Mach-Os) or
`ipsw swift-dump <DSC> <framework image path> --demangle` for shared-cache dylibs.

---

## 8. Animation facts — verification and additions (vs `RE/data/animations.json`)

The existing `RE/data/animations.json` keyed archive summaries agree with the full graph decoded here for
`CupBoard/Brightness.caar`, `Volume.caar`, `Mute.caar`, `PebbleNowPlaying/{PlayPauseStop,Skip,FFWD RWND}.caar`,
`MediaCoreUI/{PlayPauseStop,Skip,BouncyBars}.caar`, `PosterKit/Compact Time Toggle.ca`,
`SpringBoardHome/{Icon Size Toggle,Dim Icon Asset,suggestion-icon,ranking-icon}.ca`. Exact values re-verified
from the raw objects: e.g. Brightness `m2 k300 d36 dur1.0`, `m2 k300 d50 dur0.8`, max pulse `CABasic 0.275 s`
(cubic `(0.25,0.1,0.25,1.0)`) + `CASpring m2 k200 d20 dur1.545 begin0.1`; Volume mute strike `m2 k400 d39 dur1.0`
plus `CABasic 0.0460093`, `m1.25 k300 d15 dur3.0`, `m1 k800 d8 dur3.0 begin 0.155/0.195`, `m1.6 k800 d5 dur3.0`;
Icon Size Toggle `m1 k300 d24 dur0.6` (`damping=24`, note existing table's "stiffness=300 damping=24" matches);
Compact Time Toggle same `m1 k300 d24 dur0.6`.
New/extra exact data now available in `RE/analysis/caar/*.json` (not in the old summary): full layer trees, colors,
positions/frames, per-state values, all transition elements including zero-duration and reverse transitions
(e.g. `Volume.caar max→*` uses 0.0-duration CABasicAnimations; Brightness `*→min mono`; Mute `silent→ringer`
14-element clapper choreography; `BouncyBars` per-layer keyframe arrays `bounds.size.height`/`position.y`
2.66 s looping cubic with keyTimes 0,0.091,...,1; `Skip` ring `strokeEnd` 21-value keyframe 0.23625 s).

---

## 9. Re-verification commands

```bash
# Decode any CAAR/CAML archive (script copies live in RE/analysis/caar/):
python3 RE/analysis/caar/caar_dump.py <path-to-caar> out.json
python3 RE/analysis/caar/caml_dump.py <path-to-.ca-dir> out.json

# Shared-cache extraction with symbols (76 MB total in RE/dsc):
ipsw dyld extract "$HV/System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64e" CoreMaterial \
  -o RE/dsc --slide --objc --force

# Class / method / ivar survey of an extracted dylib or standalone app:
otool -oV RE/dsc/CoreMaterial                 # classes, ivars, ivar offsets, methods
llvm-nm RE/dsc/CoreMaterial                   # local symbols (ObjC methods + some Swift)
llvm-objdump -d --no-show-raw-insn --start-address=0x... --stop-address=0x... RE/dsc/CoreMaterial
dyld_info -objc "$HV/Applications/CupBoard.app/CupBoard"   # standalone apps (ObjC metadata)
ipsw swift-dump --demangle "$HV/Applications/Home.app/Extensions/HomeFace.appex/HomeFace" # Swift types/fields

# Shared-cache local-symbol annotated disassembly (slow first run; do NOT let it write a 1 GB cache,
# use: ipsw dyld disass "$DSC" --symbol '<symbol>' --cache <path-on-disk-with-space> )
```
