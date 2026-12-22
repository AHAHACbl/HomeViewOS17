# HomeView OS 27.3 — Control Center (`CupBoard.app`) function-level decompilation

Target: `$HV/Applications/CupBoard.app/CupBoard` (Mach-O arm64e, standalone Swift binary, 1,215,280 bytes, stripped local symbols; Swift metadata intact). Ghidra 11.4.3 (`AARCH64:LE:64:AppleSilicon`, JDK 21) was used for full decompilation; helper metadata parsers read `__swift5_types` / `__swift5_proto` / `__swift5_fieldmd` directly to recover field layouts, type descriptors, and view-body witness addresses. Raw decompiled text: `RE/analysis/decompiled/cupboard/cupboard_all.c` (all 4,126 functions ≥8 bytes), `cupboard/functions.tsv` (4,912 Ghidra functions with addresses), and named selected dumps in `cupboard/raw/`.

All numbers below are literal constants or exact instructions recovered from the binary unless explicitly marked **UNCERTAIN**. Source-file names in evidence strings are embedded in the binary (`swift_task_reportUnexpectedExecutor` assertions), not inferred.

---

## 1. `Metrics` — exact default values (the primary layout table)

Type: `CupBoard.Metrics` (struct descriptor `0x1000b5704`, metadata accessor `0x100038584`, 16 fields / 20 qwords = 0xA0 bytes). Default value is a lazy global initialized once by `swift_once(&DAT_1000e6438, FUN_100038594)`.

- Initializer: `0x100038594` (`raw/Metrics_default_initializer_100038594.c`), 744 bytes
- `EnvironmentKey.defaultValue.getter` (copies the 0xA0-byte global at `0x1000e6440`): `0x10003887c` (`raw/MetricsKey_defaultValue_10003887c.c`)

| # | Field | Offset | Default | Literal / construction evidence (in `FUN_100038594`) |
|---:|---|---:|---:|---|
| 0 | `baseSpacing: CGFloat` | 0x00 | **9.0** | `0x4022000000000000` |
| 1 | `gridSpacing: CGFloat` | 0x08 | **17.0** | `0x4031000000000000` |
| 2 | `stackSpacing: CGFloat` | 0x10 | **8.0** | `0x4020000000000000` |
| 3 | `rowHeight: CGFloat` | 0x18 | **76.0** | `0x4053000000000000` |
| 4 | `moduleCornerRadius: CGFloat` | 0x20 | **25.0** | `0x4039000000000000` |
| 5 | `moduleGridSpacing: CGFloat` | 0x28 | **14.0** | `0x402c000000000000` |
| 6 | `symbolFontSize: CGFloat` | 0x30 | **32.0** | `0x4040000000000000` |
| 7 | `textFontColor: Color` | 0x38 | **Color.white** (`#FFFFFF`) | `SwiftUI::Color::get_white()` |
| 8 | `selectedBackgroundColor: Color` | 0x40 | **sRGB(154,154,154) α1** | `Color(.sRGB, 0.6039215686274509, 0.6039215686274509, 0.6039215686274509, 1.0)` (= 154/255) |
| 9 | `avatarGradientBackground: LinearGradient` | 0x48 (0x28 bytes) | **2-stop vertical gradient #B0B0B4 → #8E8F93** | `Color(.sRGB, 0.6901960784313725, 0.6901960784313725, 0.7058823529411765, 1.0)` (=176,176,180) and `Color(.sRGB, 0.5568627450980392, 0.5607843137254902, 0.5764705882352941, 1.0)` (=142,143,147); `UnitPoint.top` → `UnitPoint.bottom`; gradient storage allocated with 2 colors |
| 10 | `accessoryStateFontColor: Color` | 0x70 | **sRGB(79,79,79) α1** (`#4F4F4F`) | `Color(.sRGB, 0.30980392156862746, …, 1.0)` (=79/255) |
| 11 | `disabledControlOpacity: Double` | 0x78 | **0.3** | `0x3fd3333333333333` |
| 12 | `accessibilityFontSize: CGFloat` | 0x80 | **32.0** | `0x4040000000000000` |
| 13 | `expandedMenuFontColor: Color` | 0x88 | **sRGB(167,167,167) α1** (`#A7A7A7`) | `Color(.sRGB, 0.6549019607843137, …, 1.0)` (=167/255) |
| 14 | `expandedMenuPadding: CGFloat` | 0x90 | **10.0** | `0x4024000000000000` |
| 15 | `solariumSubmoduleBackgroundColor: Color` | 0x98 | **Color.white.opacity(0.12)** | `Color.white.opacity(0.12)` (`0x1000aaec8` literal 0.12) |

The same scalar constants are duplicated in the `__TEXT.__const` literal pool at `0x1000aaed0..0x1000aaf08` (9, 17, 8, 76, 25, 14, 0.3, 32). No plist or resource contains these; they exist only as code literals above.

---

## 2. Control Center grid / 544 pt stage geometry

The display stage is 544×544 pt (1088×1088 px @2x, from `FRAMEWORKS.md` §3.1). Geometry recovered from `ControlCenterView.swift` functions (all bodies in `raw/`):

### 2.1 Grid constants (derived from `Metrics.rowHeight` and `Metrics.gridSpacing`)

| Expression in code | Address | Value | Meaning |
|---|---|---:|---|
| `5*rowHeight + 4*gridSpacing` | `0x100090448` @ `0x100090fbc..0x100090fd8`; also `0x100093894` @ `0x1000939ec..0x100093a0c` | **448.0** (5×76 + 4×17) | full width of a 5-column row / controls grid |
| `2*rowHeight + gridSpacing` | `0x100090448` @ `0x100090e90..0x100090ec4`; `0x100092660` @ `0x100092a24..0x100092a4c` | **169.0** (2×76 + 17) | height of a 2-row block; also width of a 2-column block |
| `3*rowHeight + 2*gridSpacing` | `0x100092660` @ `0x100092868..0x10009289c` | **262.0** (3×76 + 2×17) | width of a 3-column block |
| `rowHeight` | `0x100093894` @ `0x100093a98` | **76.0** | module / single-row height and square module width |

So the implied grid is **5 columns × 76 pt modules with 17 pt column gaps**: `5·76 + 4·17 = 448` pt. Centered on the 544 pt stage this leaves 48 pt on each side (`544 − 448 = 96`). Two rows with one 17 pt gap give **169 pt**; three columns give 262 pt; two columns give 169 pt.

Evidence disassembly (`0x100090fb8..0x100090fd8`, inside `FUN_100090448`):

```
100090fbc: fmov d0, #5.00000000
100090fc0: ldr  d1, [x19, #0x10e8]     ; Metrics + 0x18 = rowHeight (76.0)
100090fc4: ldr  d2, [x19, #0x10d8]     ; Metrics + 0x08 = gridSpacing (17.0)
100090fc8: fmul d0, d1, d0             ; 380.0
100090fcc: fmov d1, #4.00000000
100090fd0: fmul d1, d2, d1             ; 68.0
100090fd4: fadd d0, d0, d1             ; 448.0
100090fd8: fmov x22, d0                ; width arg for _FrameLayout
```

And the 2-row height (`0x100090e8c..0x100090ec4`):

```
100090e90: ldr  d0, [x19, #0xfa8]      ; Metrics(0xf90) + 0x18 = rowHeight 76
100090e94: fadd d8, d0, d0             ; 152
100090ec0: ldr  d0, [x19, #0x1038]     ; Metrics(0x1030) + 0x08 = gridSpacing 17
100090ec4: fadd d0, d8, d0             ; 169.0 -> _FrameLayout height (width nil)
```

Both blocks use `SwiftUI._FrameLayout(_:width:height:alignment:)` with `Alignment.center`. In `0x100090448` a second frame sets `width = 448.0` and `height = [x19+0x1230]` (the decompiler loses the 2nd register argument; `[0x1230]` is the height from the same grid data and is strongly consistent with 169, **height at 0x1000910c8 not 100% pinned**). `0x100093894` explicitly builds `_FrameLayout(width: 448.0, height: 76.0)` (a single 5-column row).

### 2.2 `ControlCenterView` body and content structure

- `ControlCenterView` descriptor `0x1000b7278`, accessor `0x10008e5d4`, fields: `model`, `_metrics`, `_presentationState`, `_presentationVisibility`, `__position: LazyState<ScrollPosition>`, `__rowHeights: LazyState<RowHeights>`, `_rowScaleOffsets: State<[CGFloat]>`.
- View body thunk `0x100095470` → `FUN_10008f14c` (`raw/ControlCenterView_body_10008f14c.c`, 3416 B). It creates `SwiftUI.ScrollView(.vertical, showsIndicators: true)` (decompiled `SwiftUI::ScrollView::_init(SVAR, true)` with `Axis.Set.vertical`), and applies:
  - `.scrollPosition($__position)` (binding from `LazyState` at `FUN_100096a88/ae8`),
  - `.onChange(...)` for visibility/phase,
  - `.onScrollGeometryChange` (calls `FUN_100094e70` → `FUN_1000349b4` for `rawOverscroll`; closure `FUN_100094f3c` updates `_scrollViewHeight` (+0x68)),
  - `.onScrollPhaseChange` (`FUN_1000950cc`),
  - a geometry action modifier (`FUN_100094be8`/`0x100094c80` async) that, when `reduceMotion` is on and `layoutDirection`/state matches, sets `ControlCenterModel._presentationOpacity` (offset 0xd0) to **1.0** inside a transaction with animations disabled,
  - `.task` / `FUN_1000949e8`: when presentation visibility is true, calls `ScrollPosition.scrollTo(edge: .top)`.
- Scroll content is `FUN_100095474` → `FUN_10008fea4` (`raw/ControlCenterView_contentBuilder_10008fea4.c`): wraps the grid in modifier/inset chain (reads `Environment<Metrics>` 4×; horizontal/bottom/top EdgeInsets and `.padding`, all derived from the Metrics values). It calls `FUN_100090448` (`raw/ControlCenterView_gridLayout_100090448.c`, 5900 B) to build the 448×169 two-row grid.

Rows inside `FUN_100090448` (SwiftUI async builders; order visible in decomp):

| Builder | Function | Contents / controls |
|---|---|---|
| Row wrapper (conditional/expanded) | `0x100091b54` (`raw/CCV_row_expandedModules_100091b54.c`) | one screen row, consumes `_rowScaleOffsets[0]` (`State` array at `ControlCenterView+...`: count at `+0x10`, first element at `+0x20`), field `local_7b0 = 5` |
| Sliders block wrapper | `0x1000923d8` → `0x100092660` (`raw/CCV_slidersBlock_100092660.c`) | 3-column left block (262 pt) + 2-column right block (169 pt); left block invokes `0x100092bc4` (BrightnessSlider + VolumeSlider + Bindable/LazyState plumbing) |
| Dynamic controls wrapper | `0x100093058` → `0x1000932e0` (`raw/CCV_dynamicControlsRow_1000932e0.c`) | **WiFiControl + SilentModeControl + AccessibilityControl** (3 modules, from metadata helpers `0x100088aa0`, `0x10005baec`, `0x1000395c4`) |
| Home recommendations row | `0x1000940e4` | `HomeRecommendationsView` (`0x1000492c8`) when `ControlCenterRecommendationModel.recommendationList.count >= 3` |
| Home button row | `0x1000944a4` | alternative row when `recommendationList.count < 3` (uses `HomeButton` style) |
| Extra controls | `0x100093db0` | `SensitiveUILockControl`, `SwitchingNoticesControl` etc. (helper `0x100056400`, `0x100059650`) |

### 2.3 Row offset / row scale table (`_rowScaleOffsets`)

`FUN_10008e8fc` (`raw/ControlCenterView_rowScaleOffsets_10008e8fc.c`, 2128 B) computes the `[CGFloat]` stored by `FUN_1000953a0` into `_rowScaleOffsets` (`State`). Recovered math:

- It fills a closure/context struct with 7 doubles at offsets `+0x20, +0x28, +0x30, +0x38, +0x40, +0x48, +0x50`, each computed from `Environment<Metrics>`/`RowHeights` values multiplied by **0.05**.
- Then it loops **6 times** (`mov w24, #0x6`), and for each row reads a double from an environment value (`dStack_9c8`), computes
  `step = min(value * 0.7, 3.0)` (`fmov d9 = 0x3fe6666666666666 = 0.7`, `fmov d10 = 3.0`; `fcsel` = min), accumulates into the running offset and appends the cumulative value to a Swift Array (`__swiftEmptyArrayStorage` grows via `FUN_10003f5f4`).
- Meaning/units of the `0.05` multiplier and the cap `3.0` are **UNCERTAIN** (the decompiler aliases the stack copy of the environment structs; exact `RowHeights` field read at `dStack_9c8` is not pinned). The constants and loop count (6) are exact.

`RowHeights` fields are runtime-measured SwiftUI heights (`dynamicControlsRowHeight`, `homeRecommendationsRowHeight`, `homeButtonRowHeight`) and are written by closures `0x1000943b0`, `0x1000948f8`, `0x1000922e8`; no numeric defaults exist in the binary.

### 2.4 Outer padding / insets

`FUN_10008fea4` builds EdgeInsets for `.horizontal`, `.bottom`, `.top` and one all-edge padding using values read from `Metrics` (it calls the Metrics environment getter `FUN_10009d7ec` four times; note device `EdgeInsets` constructors, not literal constants). The exact mapping of each padding to individual Metrics fields is **UNCERTAIN** (values are loaded via stack copies at runtime), but all values come from the 16-entry Metrics table in §1.

---

## 3. `CCPresentationState` — exact state fields and state machine

Type: `CupBoard.CCPresentationState` (class descriptor `0x1000b509c`, metadata accessor `0x1000354b8`, 21 stored fields, 0x78+ bytes; class header ends at +0x10). Field offsets confirmed from generated getter/setter memory accesses (`0x10003162c`…`0x100035114`) and vtable entries (`vtableOffset = 0x1f`, `vtableSize = 144`).

| Field | Offset | Type | Setter/getter evidence |
|---|---:|---|---|
| `_showControlCenter` | `+0x10` | Bool | getter `0x10003162c`, setter `0x100031734` |
| `_rawPresentationProgress` | `+0x18` | CGFloat | getter `0x1000317e4`/`0x1000318c4` |
| `_overscroll` | `+0x20` | CGFloat | getter `0x10003197c`/setter `0x100031a5c` |
| `rawOverscroll` | `+0x28` | CGFloat | set directly in `FUN_1000349b4`; non-observed |
| `_isDematerializing` | `+0x30` | Bool | getter `0x100031b14`/setter `0x100031c1c` |
| `_isPresentationGestureActive` | `+0x31` | Bool | getter `0x100031cd4`/setter `0x100031ddc` |
| `_controlBouncePulse` | `+0x38` | CGFloat | getter `0x100031e94`/setter `0x100031f9c`; keypath `DAT_1000aaad8` |
| `_controlBounceYOffset` | `+0x40` | CGFloat | getter `0x100032054`/setter `0x10003215c`; keypath `DAT_1000aab00` |
| `_controlBounceTask` | `+0x48` | Task? | getter `0x100032214`/setter `0x100032300` |
| `_pullDownReleaseBand` | `+0x50` | CGFloat | getter `0x10003241c`/setter `0x100032524` |
| `_pullDownReturnProgress` | `+0x58` | CGFloat | getter `0x1000325dc`/setter `0x1000326e4` |
| `_isReturningFromPullDown` | `+0x60` | Bool | getter `0x10003279c`/setter `0x1000328a4` |
| `_stretchSettleSource` | `+0x61` | enum UInt8 (`StretchSettleSource`: invocation=0, pullDown=1) | getter `0x100032954`/setter `0x100032a5c` |
| `_panelWasParked` | `+0x62` | Bool | getter `0x100032b04`/setter `0x100032be4` |
| `_didTrackPresentationTravel` | `+0x63` | Bool | getter `0x100032c94` (byte +99) |
| `_scrollViewHeight` | `+0x68` | CGFloat | getter `0x100032e24`/setter `0x100032f2c` |
| `scrollPhase` | `+0x70` | ScrollPhase UInt8 | set directly in `FUN_1000950cc` (`+0x70`) and `FUN_100034a80` |
| `_scrollViewIsInteracting` | `+0x71` | Bool | getter `0x100034cc4`/setter `0x100034da4` |
| `_scrollViewIsPresenting` | `+0x72` | Bool | getter `0x100034e54`/setter `0x100034f5c` |
| `_isInteractivelyDriven` | `+0x73` | Bool | getter `0x10003500c`/setter `0x100035114` |
| `_$observationRegistrar` | `+0x78` | ObservationRegistrar | — |

### 3.1 Progress mapping (computed getters)

1. **`FUN_100032fec` (`raw/CCPS_progressA_100032fec.c`), "visibility/presentation-aware overscroll progress"**
   ```
   cap = (_scrollViewHeight > 0) ? _scrollViewHeight * 0.3548387096774194 : 70.0
   if cap <= 0: return 0
   return min(_overscroll, cap) / cap
   ```
   Literal `0x3fd6b5ad6b5ad6b6 = 0.3548387096774194` (exactly `11/31`); fallback cap **70.0**.
2. **`FUN_1000330f8` (`raw/CCPS_progressB_1000330f8.c`)**
   ```
   cap = (_scrollViewHeight > 0) ? _scrollViewHeight * (11/31) : 70.0
   if cap <= 0: return 0
   return min(FUN_1000331e0(), cap) / cap
   ```
3. **`FUN_1000331e0` (`raw/CCPS_stretchProgress_1000331e0.c`), rubber-band input from raw presentation progress**
   ```
   if _rawPresentationProgress <= 0: return 0
   x = _rawPresentationProgress / 35.0 - 0.1          // literals 35.0, -0.1
   if x <= 0: return 0
   cap = (_scrollViewHeight > 0) ? _scrollViewHeight * (11/31) : 70.0
   return ((1 - 1/(x * 0.55 + 1)) * cap) / (11/31)   // literal 0.55
   ```

### 3.2 Setters / transition actions

- **`FUN_100033364(param: Bool)` (`raw/CCPS_setShowControlCenter_100033364.c`)** — setter for `_showControlCenter` (+0x10), with side effects:
  - When setting `false` after previously `true`: clears `_isDematerializing` (+0x30) via observation, sets `_panelWasParked` (+0x62) = true, clears `_didTrackPresentationTravel`? (if byte +99 ==1 sets it 0 via keypath `aa9e8`).
  - When setting `true`: clears `_isDematerializing` (+0x30)=0, clears `rawOverscroll` (+0x28)=0 and `_overscroll` (+0x20)=0, clears scrollPhase-derived state by saving byte +0x70 and zeroing it then calling `FUN_100034a80(oldPhase)`; if `_isReturningFromPullDown` (+0x60) is true, executes with `Transaction.disablesAnimations = true`.
- **`FUN_100033718(progress: Double)` (`raw/CCPS_setRawPresentationProgress_100033718.c`)** — setter for `_rawPresentationProgress` (+0x18):
  - if `progress > 0`: sets `_didTrackPresentationTravel` (+0x63)=1 (via keypath `aa9e8`) and `dVar4 = FUN_1000330f8()`.
  - if `progress <= 0` and old progress > 0: if `_stretchSettleSource` (+0x61) != 0 → keypath `aab28` clears it; `bVar1 = true`; `dVar4 = FUN_1000330f8()`.
  - sets `_rawPresentationProgress = progress` via ObservationRegistrar `_withMutation`; calls `FUN_1000351c4()`.
  - if `bVar1` and `_isDematerializing` (+0x30)==0 and `dVar4 < 0.6` → calls `FUN_1000339a4(0.6, 0.0)` (bounce trigger; **0.6 threshold** `0x3fe3333333333333`).
- **`FUN_100034778(velocity: Double)` (`raw/CCPS_velocityBounce_100034778.c`)** — called from `CupBoardAppView` velocity handler:
  ```
  if _panelWasParked (+0x62) == true and _didTrackPresentationTravel (+0x63) == false:
      d = min(|velocity| / 3000.0, 1.0)              // 3000.0 literal
      FUN_1000339a4(d * 0.2 + 0.4, 8.0)               // pulse 0.4..0.6, yOffset 8.0
  ```
- **`FUN_100034870(velocity: Double)` (`raw/CCPS_velocityDematerialize_100034870.c`)**:
  ```
  if velocity <= -100.0: _panelWasParked = true; _didTrackPresentationTravel = false   // threshold -100.0
  ```
- **`FUN_1000339a4(pulse: Double, yOffset: Double)` (`raw/CCPS_bounce_trigger_1000339a4.c`)**:
  - Cancels existing `_controlBounceTask` (+0x48), then inside `withTransaction(Transaction(disablesAnimations: true))` calls `FUN_10003598c` → `FUN_100033cb8(self, max(pulse, 0.4), yOffset)` (clamp lower bound 0.4 from literal `0x1000a8ef8`; `fcsel` at `0x100033a98`).
  - `FUN_100033cb8` (`raw/CCPS_bounce_driver_100033cb8.c`): clears `_stretchSettleSource` (+0x61) if nonzero; sets `_controlBouncePulse` (+0x38) = pulse and `_controlBounceYOffset` (+0x40) = yOffset (ObservationRegistrar `_withMutation`).
  - Spawns a new `Task` at `&DAT_1000aaad0` (async closure `0x10002d00c` → `0x1000359ec` → `0x100033ed0`: `Task<Never,Never>.yield()`), whose continuation `FUN_1000340a0` sets both `_controlBouncePulse` and `_controlBounceYOffset` back to 0 unless cancelled (`Task.isCancelled`).
- **`FUN_1000349b4(rawOverscroll: Double)` (`raw/CCPS_setRawOverscroll_1000349b4.c`)** — called by `ControlCenterView` scroll-geometry callback `0x100094e70`:
  - stores `rawOverscroll` (+0x28) = input;
  - if `ScrollPhase == 2` (`.interacting`?) and old `_overscroll` (+0x20) != input → updates `_overscroll` (+0x20) via ObservationRegistrar.
  - `0x100094db4` computes input from scroll geometry: `dVar3 = 0; if (param_3 <= 0.0) dVar3 = ABS(param_3);` (i.e. `max(0, -contentOffsetY)` passed through closure).
- **`FUN_100034210(_, disablesAnimations:)`**: wraps `withTransaction(Transaction(disablesAnimations))`, calls `Transaction.barrier`, resets `_pullDownReturnProgress` (+0x58) to 0.
- **`FUN_100034a80(oldPhase)` (`raw/CCPS_onScrollPhaseChange_100034a80.c`)**:
  - calls `FUN_1000351c4()`;
  - if oldPhase == 2 and new phase (+0x70) != 2 and `rawOverscroll` (+0x28) > 0: if `_stretchSettleSource` != 1 set via keypath `aab28`, then `FUN_100034210(..., rawOverscroll)`;
  - if phase transitions handling (new phase values 3/4) and `_isReturningFromPullDown` (+0x60) is true: transaction with animations disabled;
  - if `_scrollViewIsInteracting` (+0x71) == 0 and `_overscroll` (+0x20) > 0: sets `_overscroll = 0` via Observation (`keypath aa998`).
- **`FUN_1000351c4()` (`raw/CCPS_updateDerivedFlags_1000351c4.c`)** — recomputes derived flags:
  - `_scrollViewIsInteracting` (+0x71) = `(scrollPhase == ScrollPhase(rawValue: 2))`
  - `_scrollViewIsPresenting` (+0x72) = `_rawPresentationProgress > 0`
  - `_isInteractivelyDriven` (+0x73) = `isInteracting || _rawPresentationProgress > 0`
  All three written only when changed (ObservationRegistrar keys `aa8f8`, `aa948`, `aa970`).

### 3.3 `CupBoardAppView` handlers (`CupBoardAppView.swift`)

- `FUN_10009b35c(progress, self)` (`raw/CupBoardAppView_progressHandler_10009b35c.c`): if progress > 0 calls `FUN_100037d38` after reading `LazyState`; always forwards to `FUN_100033718(progress)`.
- `FUN_10009bd7c(velocity)` (`raw/CupBoardAppView_velocityHandler_10009bd7c.c`):
  - if `ExpandedMenuStateModel._isExpandedMenuVisible` (byte +200) or similar guard: early return;
  - if velocity <= -100.0: `FUN_100038010()` (dismiss expanded menu/panel);
  - if velocity < 0: checks `_showControlCenter` (+0x10); if false return;
  - writes `ControlCenterModel._dismissalOffset` (+0xc0) = velocity (under conditions: velocity <= -100 or expanded menu not visible);
  - calls `FUN_100034870(velocity)`;
  - maintains `_isDematerializing` (+0x30): velocity < 0 → true; velocity >= 0 → false (with `withMutation`);
  - calls `FUN_100034778(velocity)` via separate closure handler `0x10009c29c` (`raw/CupBoardAppView_velocityBounceHandler_10009c29c.c`).
- `FUN_1000992e8` (`raw/CupBoardAppView_body_1000992e8.c`): body reads `_isDematerializing` → `.glassDematerializing(bool)`; reads `ControlCenterModel._presentationOpacity` (+0xd0) and applies animation + opacity:
  - `reduceMotion` → `.linear(0.2)`
  - otherwise `opacity <= 0` → `.easeOut(0.15)`, else `.easeIn(0.15)`
  - also applies `Color.white.opacity(0.001)` (literal **0.001**) as a background/overlay and `AccessibilityTraits.isModal`.
- `FUN_1000950cc` (`raw/CCV_onScrollPhaseChange_1000950cc.c`): on ScrollPhase change stores `scrollPhase` (+0x70), calls `FUN_100034a80(oldPhase)`; if `recommendationList.count > 2` and scroll phase crosses while `maxY(contentOffset?) > 20.0` and velocity > 0 → opens URL `com.apple.Home-private://` (threshold **20.0**, literal at `0x1000950cc`).

---

## 4. Stretch, rubber band, bounce, progress constants (summary table)

| Constant | Value | Where | Use |
|---|---:|---|---|
| rubber-band cap / scale | **70.0** | `0x100026d98`, `0x10002701c`, `0x1000271e4`, `0x100032fec`, `0x1000330f8`, `0x1000331e0` | `rubberBand(x) = (1 - exp(-x/70.0)) * 70.0`; cap=70.0 when `_scrollViewHeight <= 0` |
| progress→overscroll cap scale | **0.3548387096774194 (=11/31)** | `0x100032fec`, `0x1000330f8`, `0x1000331e0` | `cap = _scrollViewHeight * 11/31` |
| raw progress divisor | **35.0** | `0x1000331e0` | `x = rawProgress/35 - 0.1` |
| raw progress offset | **-0.1** | `0x1000331e0` | same formula |
| asymptotic factor | **0.55** | `0x1000331e0` | `1 - 1/(x*0.55 + 1)` |
| progress bounce threshold | **0.6** | `0x100033718`, `0x1000339a4` call | bounce when returning to 0 above 0.6? (call `FUN_1000339a4(0.6, 0)` when `dVar4 < 0.6`) |
| bounce pulse (base) | **0.4** | `0x1000339a4` clamp, `0x100034778` | min pulse |
| bounce pulse (setter) | **0.6** | `0x100033718` → `FUN_1000339a4(0.6, 0.0)` | pulse on release |
| bounce velocity scale | **3000.0** | `0x100034778` | `norm = min(|v|/3000, 1)` |
| bounce pulse velocity range | **0.2 × norm + 0.4** | `0x100034778` | pulse = 0.4..0.6 |
| bounce Y offset | **8.0** | `0x100034778` → `FUN_1000339a4(..., 8.0)` | `_controlBounceYOffset` |
| dematerialize threshold | **-100.0** | `0x100034870`, `0x10009bd7c` | velocity ≤ -100 |
| scroll-top home URL threshold | **20.0** | `0x1000950cc` | overscroll threshold to open Home URL |
| stretch X factor | **1 - 0.07·p** (clamped max 1.0) | `0x10002ade4` (`-0.07` literal `0x1000aa748`) | ControlCenterStretchEffect scaleX |
| stretch Y factor | **1 + 0.05·p** | `0x10002ade4` (0.05 literal) | ControlCenterStretchEffect scaleY |
| ProfilePill stretch deadzone | **0.02** | `0x1000645c8` | `if |p| >= 0.02 use p else 0` |
| ProfilePill stretch factor | **0.05·p** | `0x1000645c8` | passed to `systemProfilePillContentStretch` |
| CCStretchTransition properties | **0.9 × 1.015** (motion), **1.0 × 1.0** (reduce motion) | `0x100024d84` (`0x3feccccccccccccd`, `0x3ff03d70a3d70a3d`) | scale factors stored in transition properties |

Rubber-band evidence (`FUN_1000271e4`, `0x1000271e4`):

```
dVar6 = _pullDownReleaseBand (+0x50)
if 0 < dVar6: dVar5 = (1 - exp(dVar6 / -70.0)) * 70.0
dVar6 = _pullDownReturnProgress (+0x58)
return dVar5 * dVar6
```

`FUN_10002701c` computes pull-down offset: `_controlBounceYOffset (+0x40) + ((_scrollViewIsPresenting==0) ? 0 : rubberBand(FUN_1000331e0()))`.

---

## 5. Transitions, view modifiers, animation specs

All animation helper functions and constants below are in `cupboard_all.c`; selected dumps in `cupboard/raw/`.

### 5.1 `CCContentRevealTransition` (`raw/CCContentRevealTransition_body_10002489c.c`)

- Body `0x10002489c`; transition opacity visual effect `0x10002482c` (`opacity = TransitionPhase.isIdentity ? 1.0 : 0.0`).
- Animation selection:
  - Reduce Motion (`reduceMotion == true`) → **`.linear(duration: 0.2)`**
  - else → **`.spring(response: 0.4, dampingFraction: 0.9, blendDuration: 0)`** then **`.speed(1.0)`**
- Applies `.animation(animation, value: ...)` and `visualEffect` opacity.

### 5.2 `CCStretchTransition` (`raw/CCStretchTransition_body_100024ed0.c`, `raw/CCStretchTransition_properties_100024d84.c`)

- Transition properties (`0x100024d84`): when Reduce Motion false stores `(0.9, 1.015, anchor, interactive)`, when true `(1.0, 1.0, ...)`.
- Body animation:
  - Reduce Motion → **`.linear(0.2)`**
  - not interactive (`interactive == false`) → **`.spring(response: 0.5, dampingFraction: 0.4, blendDuration: 0)`**, `.speed(1.0)`
  - interactive (`interactive == true`) → **`.spring(response: 0.15, dampingFraction: 0.85, blendDuration: 0.25)`**
- (Note: in `0x100024ed0` the two spring argument sets are in the branches shown above; exact mapping of `interactive`/non-interactive follows `unaff_x20[0x18] & 1`.)

### 5.3 `CCRowOffsetTransition` (`raw/CCRowOffsetTransition_body_100027c70.c`) and `CCRowOffsetViewModifier` (`raw/CCRowOffsetViewModifier_body_100027ebc.c`)

- Row transition animation:
  - Reduce Motion → **`.linear(0.2)`**
  - else → **`.spring(response: 0.6, dampingFraction: 0.6, blendDuration: 0)`** delayed by **`.delay(0.25)`**, `.speed(1.0)`
- Visual effect: `offset(x: ?, y: yOffset)` (CCRowOffsetTransition.yOffset).
- Modifier (`0x100027ebc`): computes `progress = max(FUN_100032fec(), FUN_1000330f8())` only when `TransitionPhase == .identity` (otherwise 0); `interactive = (progress > 0) ? _isInteractivelyDriven : false`; `dematerializing = _isPresentationGestureActive ? true : _isDematerializing`; calls animation helper `FUN_1000242d8(interactive, dematerializing, reduceMotion)`.
- `FUN_1000242d8` branches:
  - `interactive == false` (param_1 bit0 == 0):
    - `delay = 0.2`; if reduceMotion false → `delay = 0.15`; if `dematerializing == false` → `delay = 0.0`
    - if reduceMotion false → `Animation.interpolatingSpring(Spring(response: 0.6, dampingFraction: 0.7), initialVelocity: 0)` + `.speed(1.0)`; else `.linear(0.2)`; then `.delay(delay)`
  - `interactive == true`: if reduceMotion false → `.spring(0.15, 0.85, 0.25)`; else `.linear(0.2)`.
  - (Spring init call is `Spring::init(0.6, 0.7)`; SwiftUI's `Spring(response:dampingFraction:)` overload.)

### 5.4 `CCPullDownOffsetViewModifier` (`raw/CCPullDownOffsetViewModifier_body_10002652c.c`)

- Offset source: `FUN_1000271e4` (rubber-band release band × return progress) and `FUN_10002701c`.
- Progress value used for animation: `d = max(FUN_100032fec(), FUN_1000330f8())`; boolean `active = (d > 0) ? _isInteractivelyDriven : false`.
- Animation helper `FUN_1000244c8(active, dematerializing, reduceMotion)` (`raw/CCPullDown_animation_1000244c8.c`):
  - if reduceMotion → `.linear(0.2)`
  - else if `active == 0`: delay `0.15` (or `0.2`/`0.0` variants); spring **`(response: 0.5, dampingFraction: 0.55, blendDuration: 0)`**, `.speed(1.0)`, `.delay(delay)`; if not active branch uses `.linear(0.2).delay(...)`
  - else → `.spring(0.15, 0.85, 0.25)`.
- Second animation applied directly: reduceMotion ? `.linear(0.2)` : `.spring(0.5, 0.55, 0.0).speed(1.0)` then `.delay(0.0)`; animated value `_pullDownReturnProgress` (+0x58).
- Visual effect `FUN_100026d98`: if `_scrollViewIsPresenting` false → offset 0; else reads geometry bounds, computes negative overscroll and `exp(param_1 / -70.0)` (rubber-band cap 70) for visual offset.

### 5.5 `CCDismissalOffsetViewModifier` (`raw/CCDismissalOffsetViewModifier_body_100026904.c`)

- Offset = `ControlCenterModel._dismissalOffset` (offset `+0xc0`, Observation keypath `DAT_1000a96c8`), applied as visualEffect offset.
- Animation:
  - `offset >= 0` → **`.spring(0.5, 1.0, 0.0)`**
  - `offset < 0` → **`.spring(0.3, 1.0, 0.0)`** then `.speed(1.0)`
  - Reduce Motion → **`.linear(0.2)`**
- Animated value is the same `dismissalOffset`.

### 5.6 `CCRubberBandCapViewModifier` (`raw/CCRubberBand_visualOffset_100026d98.c`, body `0x100026b30`)

- Reads `_scrollViewIsPresenting` (+0x72), `_isReturningFromPullDown` (+0x60), `rawOverscroll` (+0x28); installs visualEffect closure `FUN_100026d98`.
- `FUN_100026d98`: if `_scrollViewIsPresenting == 0` → offset effect pass-through; otherwise reads `GeometryProxy.bounds(in: .scrollView)`, computes:
  - if `minY < 0`: `param_1 = -minY`;
  - if `_isReturningFromPullDown == 0 && param_1 > 0`: `exp(param_1 / -70.0)` (rubber-band); cap 70.
  - returns `.visualEffect.offset(x: 0, y: param_1)`.

### 5.7 `ControlCenterGlassViewModifier` (`raw/ControlCenterGlassViewModifier_body_10002a328.c`, `..._animation_10002a0e8.c`)

- Body 0x10002a328: mixes `_Glass` with `.identity` vs `1.0` based on `enabled` (`self.enabled` byte at modifier offset +?); sets `glass.interactive(!ExpandedMenuStateModel.isExpandedMenuVisible)`; calls `FUN_10002ad04(shape, max(progress, bouncePulse), ...)`; applies `.glassEffectTransition(.materialize, isEnabled: true)` (and content effect `.disabled` variant) and `.animation(animation, value: max(progress, bouncePulse))`.
- `progress = max(FUN_100032fec(), FUN_1000330f8())`; `value = max(progress, _controlBouncePulse (+0x38))`.
- Animation helper `0x10002a0e8`:
  - Reduce Motion → `.linear(0.2)`
  - else `v = max(progress, _controlBouncePulse(+0x38))`;
    - if `v <= 0` or `_isInteractivelyDriven == false` → **`.spring(response: 0.5, dampingFraction: d, blendDuration: 0)`**, `.speed(1.0)`, where **`d = 0.5` if `_stretchSettleSource (+0x61) == 1` (pullDown) else `0.35`**;
    - if `v > 0 && _isInteractivelyDriven` → **`.spring(0.15, 0.85, 0.25)`**.

### 5.8 `ControlCenterStretchEffect` (`raw/ControlCenterStretchEffect_body_10002ade4.c`)

- Fields: `progress: CGFloat`, `shape: A`, `glass: _Glass`, `reduceMotion: Bool`.
- In body (`0x10002ade4`):
  ```c
  dVar13 = progress;
  scaleX = min(1.0, 1.0 - 0.07 * progress);       // dVar14 = progress * -0.07 + 1.0; clamp max 1.0
  scaleY = 1.0 + 0.05 * progress;
  ```
  Applies `scaleEffect` (via `FUN_10002ec78` / `CCScaledShape` with `scaleX`, `scaleY`), `_glassEffect` with shape/glass; calls `FUN_1000250f0` and `FUN_100025350` for animation/transition plumbing.
- `CCScaledShape` struct fields: `base`, `scaleX`, `scaleY` (conformances in `cupboard_all.c` at `0x10002f120`, `0x10002f4c8`).

### 5.9 `ProfilePillStretchEffect` (`raw/ProfilePillStretchEffect_1000645c8.c`)

```c
p = progress; if (ABS(p) < 0.02) p = 0;   // deadzone 0.02
systemProfilePillContentStretch(p * 0.05)
```
The modifier body calls `MultiUserUIServices.View.systemProfilePillContentStretch(amount)`. Applied in `ProfilePillView` body with `value = max(progress, _controlBouncePulse (+0x38))` and animation:
- Reduce Motion → `.linear(0.2)`
- else if interactively driven (`progress>0 && _isInteractivelyDriven`) → `.spring(0.15, 0.85, 0.25)`
- else → `.spring(0.5, dampingFraction, 0.0).speed(1.0)` with `dampingFraction = 0.5` if `_stretchSettleSource (+0x61) == 1` else `0.35`.

---

## 6. Controls and widgets

### 6.1 `PebbleCCVerticalSliderStyle` / Brightness & Volume sliders

- `PebbleCCVerticalSliderStyleBody` body: `0x100021630` (`raw/PebbleCCVerticalSliderStyleBody_body_100021630.c`, 3444 B; source `CupBoard/PebbleCCVerticalSlider.swift:0x25`).
- **Frame:** `.frame(width: 54.0, height: 54.0)` — disassembly at `0x100021e40..0x100021e50`: `mov x0,#0x404b000000000000 (54.0); mov w1,#0; mov x2,#0x404b...; mov w3,#0; bl _FrameLayout.init`. Also second `_FrameLayout` in body with width=height=54.
- **Padding:** `EdgeInsets(top: 0, leading: 11.0, bottom: 8.0, trailing: 11.0)` — `0x4020000000000000=8.0`, `0x4026000000000000=11.0` stored into EdgeInsets fields at `0x100021e..` (decomp line `puVar2+0x10=11; +0x18=8; +0x20=11; +0x08=0` with edge set `.all`); gives outer footprint **76 × 62** (54+11+11 × 54+0+8).
- **Background:** `RoundedRectangle(cornerRadius: 38.0, style: .continuous)` (`0x4043000000000000 = 38.0`; globals `DAT_1000e5380 = 38.0` set in `FUN_1000215e4`), fill via `PebbleUI.ModulesSelectedBackgroundView(cornerRadius:)` / `ModulesClearBackgroundView`, `.passthroughMaterialBackground(in: Capsule())`; `.contentShape(.interaction, ...)`; `.gesture(DragGesture(...), including: .all)`.
- **Animation global init `FUN_1000215e4` (`raw/Slider_animationConstants_init_1000215e4.c`):**
  - `DAT_1000e5378 = Animation.spring(response: 0.2, dampingFraction: 0.6, blendDuration: 0.0)`
  - `DAT_1000e5370 = 0x3ff0cccccccccccd = 1.05`
  - `DAT_1000e5380 = 0x4043000000000000 = 38.0`
  - `0x1000215e4` is triggered lazily via `swift_once(&DAT_1000e5368, ...)`; also used from `FUN_100022eac` (drag) for the 1.05 clamp.
- **Track/knob layout (`0x1000223a4`, `raw/Slider_track_body_1000223a4.c`):**
  - value = `clamp(SliderStyleConfiguration.value, 0, 1)` via `NEON_fminnm(v, 1.0)`; track fill height/proportional extent = `local_b8 * value`; outer `_FrameLayout` uses `.frame(...)`; stores `-1.0` (`0xbff0000000000000`) in one offset field; `PebbleUI.ModulesClearBackgroundView(cornerRadius:)` and `ModulesSelectedBackgroundView` for track.
  - The raw `value` is `Float` range `0...1` (`ClosedRange<Float>` encoded as qword `0x3f80000000000000`: low float 0.0, high float 1.0; see `0x100047604`/`0x100087168` `Slider::_init`).
- **Drag behavior (`0x100022eac`, `raw/Slider_onDragChanged_100022eac.c`):**
  - if `__isDragging == false`: set true and call `SliderStyleConfiguration.onEditingChanged(true)`.
  - `isActiveGesture` = `GestureState.wrappedValue == .active` (byte `local_a8 == 1`); if active, uses `startLocation` else current `location`.
  - `dragPercent = oldDragPercent - (currentY - startY) / scrollHeight` (vertical, inverted; `scrollHeight` is proposed height param `param_1`).
  - `_dragPercent` clamped to **[-0.05, 1.05]** (`1.0 - 1.05 = -0.05` lower; `DAT_1000e5370 = 1.05` upper).
  - Slider value = `clamp(dragPercent, 0.0, 1.0)` (uses `NEON_fminnm(..., 0x3ff0000000000000)` then max 0).
- **Gesture end (`0x1000231d0`, `raw/Slider_gestureEnd` not separately copied; function in `cupboard_all.c`):** resets `_isDragging`, calls `onEditingChanged(false)`; details in `cupboard_all.c` at address `0x1000231d0`.
- **Drag gesture config (`0x1000227ec`):** `DragGesture(minimumDistance: 0? local coordinate space, .local)`; `Gesture.onChanged(FUN_100023d3c→FUN_100022eac)`, `onEnded(FUN_10002311c→FUN_1000231d0)`; `GestureState` projected value; `GestureMask.all`.

#### BrightnessSlider (`raw/BrightnessSlider_body_100047604.c`, `raw/Brightness_micaView_100047b00.c`)

- Body `0x100047604`: `Slider(value: Binding<Float>, in: 0...1)` (range `0x3f80000000000000`), `.sliderStyle(PebbleCCVerticalSliderStyle())`; no explicit animation call in the body (default/transaction animation).
- Accessibility label key = **`AX_BRIGHTNESS_DESCRIPTION`** (localized "Brightness"; string at `0x1000c9260`, length 0x19) via `.accessibilityLabel(LocalizedStringKey)`.
- Accessibility identifier = **`brightness-slider`** (string at `0x1000c9280`, length 0x11).
- Animated mica glyph `0x100047b00`: `PebbleUI.PebbleAnimatedMicaView` packageName **"Brightness"** (small string `0x656e746867697242` + tail `0xea...7373`) or **"Brightness_IncreasedContrast"** when `ColorSchemeContrast == .increased` (appends `_IncreasedContrast`, cstring `0x1000c92a0` length 0x12), bundle `CupBoard` resource bundle, contentMode `.scaleToFit`.
- State mapping `FUN_10004708c(value: Float)` (`raw/Brightness_stateMapping_10004708c.c`) exact thresholds:
  - `0.0 <= v < 0.17` → **`"min mono"`**
  - `0.17 <= v < 0.34` → **`"min"`**
  - `0.34 <= v < 0.67` → **`"mid"`**
  - `0.67 <= v < 1.0` → **`"full"`**
  - `v == 1.0` → **`"max"`**; otherwise (negative/NaN fallthrough) → `"mid"`.
- Timeline builder `FUN_100046eb8` (`raw/Brightness_timeline_100046eb8.c`): allocates 5 `PebbleMicaAnimationTimelineEntry`s with `Duration.zero`, state names in order **`min mono`, `min`, `mid`, `max`, `full`** (array count 5, capacity 10).
- Brightness model/controller: `BrightnessModel` fields `specs`, `__brightness: Float` (offset +0x10 in model per observation access at `0x100047b00`), `brightnessController`, registrar; `CupBoardBrightnessTransaction` alloc/dealloc wraps `BKSDisplayBrightnessTransaction` (see `0x1000026f0` init / `dealloc`; `FUN_100048178` toggles transaction while dragging).

#### VolumeSlider (`raw/VolumeSlider_body_100087168.c`, `raw/Volume_micaView_1000877f0.c`)

- Body `0x100087168`: `Slider(value: Binding<Float>, in: 0...1)` (`local_b0=0x3f80000000000000`), `.sliderStyle(PebbleCCVerticalSliderStyle())`, `Animation.easeInOut` (`SwiftUI::Animation::get_easeInOut` at `0x1000874ac`) used with the `__dragging` LazyState and `.onChange` (`FUN_1000883cc`/`0x1000885f8`).
- Accessibility label key = **`AX_VOLUME_DESCRIPTION`** (localized "Volume"; cstring `0x1000c9ed0`, length 0x15=21) via `LocalizedStringKey`.
- Accessibility identifier = **`volume-slider`** (length 13; small string `0x732d656d756c6f76` + tail `0xed...726564696c`).
- Mica glyph (`0x1000877f0`): packageName built by `FUN_100086960(layoutDirection, colorSchemeContrast)` from small string **"Volume"** (`0x656d756c6f56`, 6 chars); if `LayoutDirection == .rightToLeft` appends **`_RTL`** (`0x4c54525f`, 4 chars); if `ColorSchemeContrast == .increased` appends the 18-char suffix `_IncreasedContrast` (cstring `0x1000c92a0`). Resulting bundle names verified on disk: `Volume`, `Volume_RTL`, `Volume_IncreasedContrast`, `Volume_RTL_IncreasedContrast`.
- State mapping `FUN_10008686c(value: Float)` (`raw/Volume_stateMapping_10008686c.c`):
  - `v == 0.0` → **`"mute"`**
  - `0.0 < v < 0.17` → **`"min mono"`**
  - `0.17 <= v < 0.34` → **`"min"`**
  - `0.34 <= v < 0.67` → **`"half"`**
  - `0.67 <= v < 1.0` → **`"full"`**
  - `v == 1.0` → **`"max"`**; otherwise fallthrough → `"half"`.
- Timeline builder `FUN_100086674` (`raw/Volume_timeline_100086674.c`): 6 entries with `Duration.zero`, state names in order **`mute`, `min mono`, `min`, `half`, `max`, `full`** (array count 6, capacity 0xc).
- Volume model fields: `specs`, `_shouldDisplayVolumeHUD`, `__volume: Float` at offset +0x14 (observation access in `0x100087168`), `_volumeController`; controller is `MPVolumeController` subclass delegate (see `CupBoard.strings.txt` and ObjC methods `volumeController:volumeValueDidChange:` at `0x100083f38`, `volumeController:mutedStateDidChange:` at `0x1000841a0`). HUD callbacks at `0x100084210`/`0x1000842f4`.

### 6.2 `SilentModeControl` (`raw/SilentModeControl_body_10005bcb4.c`, `..._label_10005bf1c.c`, `..._mica_10005c27c.c`)

- Body `0x10005bcb4`: `Toggle(isOn: Binding<Bool>) { label }` with `.toggleStyle(PebbleCCButtonToggleStyle(...))`? (label style/witness table at `0x10005ca80`), accessibility identifier **`silent-mode-control`** (length 0x13, cstring `0x1000c9840`).
- Label builder `0x10005bf1c`:
  - `Label(title: { Text("Silent Mode") }, icon: { <Mica view> })` (stub `Label.init(title:icon:)` at `0x10005c0c8`).
  - Title closure `0x10005c188`: `Text(LocalizedStringKey("Silent Mode"))` — small string `0x4d20746e656c6953` + `0xeb0000000065646f` ("Silent Mode", 11 chars).
  - Icon closure `0x10005cb38` → `FUN_10005c27c`: **PebbleAnimatedMicaView**, packageName **`"Mute"`** (`0x6574754d`, len 4) or **`"Mute_IncreasedContrast"`** (suffix is exactly **`_IncreasedContrast`**; the code appends the cstring literal `_IncreasedContrast` at `0x1000c92c0` to `"Mute"` in `SVar25`), bundle `local_128`, contentMode `.scaleToFit`.
  - State selected via `SilentModeModel.__silentMode` (bool from binding): `selectedState = __silentMode ? "silent" : "ringer"` (`0x746e656c6973` vs `0x7265676e6972`), timeline entries 2 with `Duration.zero`: **`silent`, `ringer`**.
  - Label padding: `.padding(EdgeInsets.all(11.0))` (`fmov d0,#11.0`; `EdgeInsets.all(11.0)` at `0x10005c0fc`, applied through `Bindable`/edge set all).
- `SilentModeModel.ViewSpec { padding: Double }` exists, but default padding in this label is literal 11.0; runtime use of `specs.padding` may vary (**UNCERTAIN** which value is used at runtime; the label code literal is 11.0).

### 6.3 `WiFiControl` (`raw/WiFiControl_body_100088c50.c`, `raw/WiFiControl_labelText_100089364.c`, `raw/WiFi_model_imageLogic_10008b974.c`)

- Body `0x100088c50`: `Toggle(isOn: Binding<Bool>)` with label; uses `State<WiFiStateModel>` from environment/state; applies `.toggleStyle(PebbleCCButtonToggleStyle(...))` (style metadata `0x100088aa0`), accessibility identifier supplied by `WiFiStateModel.ViewSpec.accessibilityIdentifier` (string constant; likely `"wifi-control"` — **not directly found in binary cstrings; identifier lives in model ViewSpec, UNCERTAIN**).
- Label title `0x100089364`: text is **`"Wi-Fi"`** (small string `0x69462d6957` + tail `0xe5...`) or **`"WLAN"`** (`0x4e414c57` + `0xe4...`) depending on static bool `DAT_1000f1528` initialized in `FUN_100038a30` (likely device idiom/locale; exact condition not decompiled).
- Label icon `0x1000894b4`: `Image(systemName: model._image)` with `.frame` flex layout.
- Model image logic `0x10008b974` (Observation field `_wiFiState` at offset +0x60):
  - when `_wiFiState == 1` (`associated`) → systemName **`"wifi"`** (4-char small string `0x69666977`)
  - otherwise (state 0 `unavailable` / 2 `noBackhaul`) → systemName **`"wifi.exclamationmark"`** (cstring `0x1000c9f10`, length 20)
  - tints: if state is 1 or 2 applies `specs.symbolColor` / `specs.symbolIncreaseContrastColor` (model offsets +0x10 / +0x18); otherwise nil.
- Opens Settings URL **`prefs:root=Network&path=WifiPicker&activate=true`** (`0x10008c0e0`, cstring `0x1000c9f50`, length 48) when tapped.
- WiFiState enum: `unavailable=0`, `associated=1`, `noBackhaul=2`; `WiFiStatus { state, linkQualityScaledRSSI: Float }`.

### 6.4 `HomeButton` (`raw/HomeButton_body_100048be0.c`, `..._icon_100048a10.c`, `..._title_10004892c.c`, `..._openURL_10004876c.c`)

- Body `0x100048be0`: `Button { ... } label: { Label("Home", systemImage: "homekit") }` + `.buttonStyle(PebbleCCHomeButtonStyle())` + `.accessibilityIdentifier("home-button")` (small string `0x7475622d656d6f68` + `0xeb...6e6f74`); action opens URL **`com.apple.Home-private://`** (cstring `0x1000c9300`, length 25) via `OpenURLAction` helper `FUN_100030c68`.
- Title `0x10004892c`: `LocalizedStringKey("Home")` (`0x656d6f48`, tail `0xe4...`, 4 chars).
- Icon `0x100048a10`: `Image(systemName: "homekit")` (`0x6f68`+`656d`+`696b`+`74`, 7 chars) with `.symbolRenderingMode(.palette)`; returns view with palette/environment modifiers.

### 6.5 `IntercomControl` (`raw/IntercomControl_body_10004b0e0.c`, `..._title_10004aed4.c`, `..._icon_10004afc0.c`, `..._openURL_10004ad14.c`)

- Body `0x10004b0e0`: `Button { ... } label: { Label("Intercom", systemImage: "intercom") }` + style (same `PebbleCCButtonStyle`/`PebbleCCButtonToggleStyle` chain) + `.accessibilityIdentifier("intercom-control")` (cstring `0x1000c9370`, length 16); action opens **`com.apple.intercom`** (cstring `0x1000c93b0`, length 18) via URL helper `FUN_1000313b4`.
- Title `0x10004aed4`: `LocalizedStringKey("Intercom")` (small string `0x6d6f637265746e49` + `0xe8...`, 8 chars).
- Icon `0x10004afc0`: `Image(_internalSystemName: "intercom")` (arm64e internal symbol string, 8 chars), `.frame` flex.

### 6.6 `NowPlayingView` (`raw/NowPlayingView_body_10005b0a8.c`)

- Body thunk `0x10005b508` → `FUN_10005b0a8`. Builds `NowPlaying.ControlCenterMediaPlatter` (PebbleNowPlaying framework) with:
  - closure context storing `param_2`, bool; `NowPlaying.ControlCenterMediaPlatter.init(...)`;
  - **`RoundedRectangle(cornerRadius: 34.0, style: .continuous)`** (`0x4041000000000000 = 34.0`) for platter background and for a second rounded-rect layer; content shape with `.interaction`; applies `.toggleStyle(0x10005b570 witness)` and `.labelStyle(PebbleCCNowPlayingLabelStyle)` (conformance `0x1000a89e0` → label style body `0x10001fa18`).
- `PebbleCCNowPlayingLabelStyle` (`raw/PebbleCCNowPlayingLabelStyle_body_10001f4d8.c`, `raw/PebbleCCNowPlayingLabel_font_10001fb68.c`):
  - Label style body `0x10001fa18`: `VStack(alignment: .leading, spacing: 2.0)` (`0x4000000000000000 = 2.0` stored after `HorizontalAlignment.leading`), then `PebbleCCNowPlayingLabelStyleBody` at `0x10001f4d8`.
  - LabelGroup body uses `Font.TextStyle.subheadline` (`SwiftUI::Font::TextStyle.subheadline` enum), **`0x4032000000000000 = 18.0`** passed as initial value to `ScaledMetric<CGFloat>` (init in `0x10001f4d8` at line `local_140[3]=0x4032000000000000; ScaledMetric::init(...)`), and `Font.Design.rounded` (enum `SwiftUI_Font_Design_rounded` in `0x10001fb68`; weight `.medium` via `Font.Weight::get_medium`), plus `FUN_100017e20()` scaled value helper and `fontDesign(.rounded)` modifier in label group.

### 6.7 `ProfilePillView`, `StatusBarView`, `DateTimeView`

- **`ProfilePillView`** (`raw/ProfilePillView_body_100063a64.c`):
  - Embeds `MultiUserUIServices.SystemProfilePillView(model: SystemProfilePillViewModel, userSession: MUUISUserSession, isPanelOpen: Bool, kind: .capsule)` (`SystemProfilePillKind::capsule` enum case at `PTR___enum_case_for_MultiUserUIServices_SystemProfilePillKind_capsule...`).
  - Applies `.preferredColorScheme(.dark)` (`ColorScheme.dark` modifier) and `ProfilePillStretchEffect(progress: ...)`; progress used = `max(FUN_100032fec(), FUN_1000330f8(), _controlBouncePulse (+0x38))`.
  - Animation as §5.9; uses `_stretchSettleSource` damping and `_isInteractivelyDriven`; reads `ExpandedMenuStateModel._state` via observation keypath for panel open state.
  - There is also an empty `PebbleCCDateTime...` independent; no SF symbols.
- **`StatusBarView`** (`raw/StatusBarView_body_100065130.c`, `raw/StatusBarView_layout_100065408.c`):
  - Body `0x1000658b8` → `0x100065130`: `VerticalAlignment.center`, builds `ProfilePillView + DateTimeView` combination (`FUN_100065408`), `.accessibilityElement(children: .contain)`, `.accessibilityIdentifier("cupboard-status-bar")` (small string length 0x13; cstring `0x1000c9a00`).
  - `FUN_100065408` creates an environment-conditional layout (uses `LazyState` + `ViewThatFits`/conditional keys; calls `FUN_100063854` ProfilePillView metadata and `FUN_10005fb9c` DateTimeView metadata); no literal numeric layout constants of its own — layout is composed from ProfilePill + DateTime + SwiftUI stacks (exact spacing values inside generic builders not visible in decomp; **UNCERTAIN** if any literal spacing).
- **`DateTimeView`** (`raw/DateTimeView_body_1000613ec.c`, `raw/DateTimeView_content_100060a38.c`, `raw/DateTimeView_timeText_10005ffd8.c`, `raw/DateTimeView_dateText_100060508.c`, `raw/DateTimeView_longPress_100061dbc.c`):
  - Body `0x1000613ec`: `VStack/HStack(alignment: .leading, spacing: 2.0)` (`0x4000000000000000` at `puVar12[1]`), locale `Locale.autoupdatingCurrent`, date/time text generated by `0x10005ffd8`/`0x100060508`; accessibility identifiers (cstrings `0x1000c9940..0x1000c99b0`):
    - time: **`cupboard-status-bar-time`**, override time: **`cupboard-status-bar-override-time`**
    - date: **`cupboard-status-bar-date`**, override date: **`cupboard-status-bar-override-date`**
  - `0x100060a38`: weights: time/date use `Font.Weight.medium` and `Font.Weight.semibold` (both `get_medium`/`get_semibold` called), Text case `.uppercase`, colors set from two lazily-initialized `Color.white.opacity(...)` globals:
    - `FUN_10005f920`: `Color.white.opacity(0.3)` (`0x3fd3333333333333 = 0.3`) → global `DAT_1000e7ef8`
    - `FUN_10005f938`: `Color.white.opacity(0.55)` (`0x3fe199999999999a = 0.55`) → global `DAT_1000e7f10`
  - `0x1000619c0`: date/time text style helper: `Font.subheadline` + `.fontDesign(.rounded)` + `BlendMode.plusLighter` (`PTR...BlendMode_plusLighter`) + `FlexFrameLayout` + leading padding; `PebbleUI.passthroughMaterialBackground`.
  - `0x100061dbc`: `LongPressGesture(minimumDuration: 1.0)` → `.onEnded` toggles build-number display (used by `PebbleCCDateTimeBuildNumberGesture` ViewModifier conformance; body at `0x100062...`).

### 6.8 Button styles / press animation / HomeKit accessory specs

- **`PebbleCCButtonAnimationSpecs`** fields (descriptor `0x1000b4260`): `blurRadius: Double`, `scale: Double`, `pressOpacity: Double`, `pressAnimation: Animation`, `releaseAnimation: Animation` (5 fields, 40 bytes).
- Canonical spec literal construction found in `FUN_100018dfc` (`raw/HomeKitButtonToggleStyle_body_specs_100018dfc.c`, source `CupBoard/PebbleCCHomeKitAccessory.swift` / `PebbleCCHomeKitAccessoryButtonToggleStyle.body`):
  - `blurRadius = 2.0` (`0x4000000000000000`)
  - `scale = 1.15` (`0x3ff2666666666666`)
  - `pressOpacity = 0.65` (`0x3fe4cccccccccccd`)
  - `pressAnimation = Animation.spring(Spring(mass: 2.0, stiffness: 800.0, damping: 50.0, allowOverDamping: false), blendDuration: 0.0)` — `SwiftUI::Spring::init(2.0, 800.0, 50.0, false)` at `0x100018dfc` followed by `Animation::spring(Spring, 0.0)`
  - `releaseAnimation = Animation.spring(Spring(mass: 2.0, stiffness: 800.0, damping: 30.0, allowOverDamping: false), blendDuration: 0.0)` — `Spring::init(2.0, 800.0, 30.0, false)`.
  - These values are stored into `InternalPebbleCCHomeKitAccessoryButtonStyle.animationSpecs` at struct offsets 0xa0..0xc8 (qword indices 0x14..0x18); `InternalPebbleCCHomeKitAccessoryButtonStyle` copies them into the label style closure in `0x100019718` (`raw/HomeKitButtonStyle_body_100019718.c`) at closure offsets +0xb8..+0xe0.
- **`PebbleCCPressStateAnimation` wrapper** (`0x100019b7c`, `raw/PebbleCCPressStateAnimation_scale_100019b7c.c`):
  - Reads `isTapping` (`param_5 & 1`); when tapping:
    - fixed content scale **`1.03`** (`0x3ff07ae147ae147b` from literal pool `0x1000a8080`) applied via scale effect (UnitPoint.center);
    - animation = `pressAnimation` (captured at pointer offset +0xc8);
  - when not tapping: scale **1.0** and animation = `releaseAnimation` (offset +0xd0);
  - `.animation(animation, value: isTapping)`.
  - **UNCERTAINTY:** The 1.03/1.0 scale here is hard-coded in the generic press wrapper (not the specs' `scale=1.15`). Where the specs' `scale`, `blurRadius`, `pressOpacity` fields are applied in the HomeKit label style is not clearly visible in the decompiled body (`0x100019d88` / `0x10001a8ec`); they are present in the struct and constructed in `0x100018dfc`, but the exact modifier application is not fully resolved. For regular `PebbleCCButtonStyle`/`PebbleCCButtonToggleStyle` (non-HomeKit), no `PebbleCCButtonAnimationSpecs` construction exists in the binary; the style body uses `PebbleUI.ModulesSelectedBackgroundView`, `ModulesClearBackgroundView`, a continuous `RoundedRectangle` with `cornerRadius = GeometryProxy size × 0.5` (`FUN_10000cebc`), opacity 1.0/0.0 toggle, and `PebbleCCPressStateAnimation`/`PressObservingGesture`.
- **`PressObservingGesture`** (`raw/PressObservingGesture_makeRecognizer_100020b98.c`, `raw/PressObservingGesture_action_100020ae4.c`):
  - `UILongPressGestureRecognizer` (`_objc_allocWithZone`), **`minimumPressDuration = 1e-5`** (literal `0x3ee4f8b588e368f1` passed to `FUN_1000a5e20`, i.e. `setMinimumPressDuration:`), delegate = coordinator;
  - coordinator `shouldRecognizeSimultaneouslyWithGestureRecognizer:` returns **true** (`0x10002032c`); `acceptsBeingFailureRequirementForGestureRecognizer:` returns **false** (`0x1000203b0`);
  - recognizer action `FUN_100020ae4`: for states 1 (began), 3 (ended), 4 (cancelled), 5 (failed) invokes closure with `(state == 1)` → `LazyState<Bool> __isTapping`; body applies gesture and animates on change.
- Press wrapper `RoundedRectangle(cornerRadius: GeometryProxy size * 0.5)` uses `.continuous` style (`0x10000c29c`), `PebbleUI.ModulesSelectedBackgroundView(cornerRadius:)` in toggle style (`0x10000bde8`).

### 6.9 `PebbleCCButtonStyle` press/blur/opacity values (partial)

- `PebbleCCButtonStyle` (descriptor `0x1000b4090`, body witness `0x10000b690` → `0x10000b328`): wraps content in `Button` and applies `InternalPebbleCCButtonStyle` via `.buttonStyle`.
- `PebbleCCButtonToggleStyle` (`0x10000bbdc` → `0x10000bde8`): opacity `1.0` when `isOn` else `0.0`, `ModulesSelectedBackgroundView` when selected, passthrough background otherwise.
- `InternalPebbleCCButtonStyle` body (`0x10000c29c`): `RoundedRectangle(cornerRadius: __cornerRadius, style: .continuous)`, computes corner radius via `FUN_10000cebc` = `param_3 * 0.5` (GeometryProxy size half), `contentShape(.interaction)`, `symbolRenderingMode(.hierarchical)`, uses `PebbleCCDynamicControlsLabel`/`LabelStyle`; disabled opacity comes from Metrics (`disabledControlOpacity = 0.3`).

### 6.10 `PebbleCCDynamicControlsLabel` / label layout (`raw/PebbleCCDynamicControls_layout_1000106ec.c`)

Recovered from `FUN_1000106ec` (`CupBoard/PebbleCCDynamicControls.swift:0x26`):

- `HStack(alignment: .center, spacing: 8.0)` (`0x10001132c; HStack.init` stub `0x1000a3ab8`).
- `.padding(.leading, 14.0)` (`0x100011360..0x100011370`)
- `.padding(.trailing, 8.0)` (`0x100011390..0x1000113d8`)
- `.padding(.vertical, 22.0)` (`0x1000113f8..0x10001143c`)
- `.frame(height: 76.0)` (`0x100011488..0x1000114ac`; width Optional none in x0, height 76.0 in x2).
- Uses `ZStack`/`VStack`/`HStack` variadic layout roots (`_VariadicView.Tree`, `LayoutRoot`, `TupleContent`) for ideal-width layout and label truncation (`PebbleCCDynamicControlsIdealWidthLayout` layout conformance).
- `PebbleCCDynamicControlsLabel` has LazyState fields `__isTitleTruncated`, `__titleVisibleWidth`, `__titleIntrinsicWidth`, `__isSubtitleTruncated`, `__subtitleVisibleWidth`, `__subtitleIntrinsicWidth` (runtime measurement state, no literal defaults).

### 6.11 Other small layout literals in Pebble UI/controls

| Function / file | Literal(s) | Evidence |
|---|---:|---|
| `0x10001a8ec` (`PebbleCCHomeKitAccessoryLabelStyle` icon frame) | **46.0 × 46.0** | disassembly `0x10001ab0c: mov x0,#0x4047000000000000; mov x2,#0x4047…; _FrameLayout.init` |
| `0x10001a6fc` (`PebbleCCHomeKitAccessoryLabelGroupStyle`) | **7.0** (`0x401c000000000000`) | stored as vertical padding initial value before `EdgeInsets` |
| `0x100019d88` / `0x10001a8ec` | 1.0 (`0x3ff0000000000000`) | scale/priority values; see raw `homekit_label.c` in scratch, not selected dump (in `cupboard_all.c` at those addresses) |
| `0x100017824` (`PebbleCCHomeButtonStyle` body) | **11.0** (`ScaledMetric`), **4.0** (`ScaledMetric`), `Font.TextStyle.body`, `Capsule`, `RoundedRectangle` continuous | `0x100017824`; `local_140[5]=0x4026… (11.0)`, `local_140[5]=0x4010… (4.0)` |
| `0x100017f6c` (`PebbleCCHomeButtonLabelGroupStyle`) | ScaledMetric spacing / **11.0** | `raw` dump not duplicated; in `cupboard_all.c` @ `0x100017f6c` |
| `0x10001fc8c`/`0x10001fa18` (`PebbleCCNowPlayingLabelStyle`) | spacing **2.0**, ScaledMetric initial **18.0**, `Font.Design.rounded` | `raw/PebbleCCNowPlayingLabelStyle_body_10001f4d8.c` |
| `0x10001523c` (`PebbleCCDynamicControls` helper) | `_FrameLayout` literal **20.0** (`0x4034000000000000`) | disassembly at `0x10001523c` |

---

## 7. Controls' SF Symbols, localization keys, URLs, accessibility identifiers (complete recovered list)

| Item | Value(s) | Evidence |
|---|---|---|
| Brightness label key | `AX_BRIGHTNESS_DESCRIPTION` → localized "Brightness" | cstring `0x1000c9260`; `0x100047604` |
| Brightness id | `brightness-slider` | cstring `0x1000c9280` |
| Brightness Mica packages | `Brightness`, `Brightness_IncreasedContrast` | `0x100047b00`; cstring `0x1000c92a0` |
| Volume label key | `AX_VOLUME_DESCRIPTION` → "Volume" | cstring `0x1000c9ed0`; `0x100087168` |
| Volume id | `volume-slider` | `0x100087168` (small string) |
| Volume Mica packages | `Volume`, `Volume_RTL`, `_IncreasedContrast` suffix | `0x1000877f0`, `0x100086960` |
| Silent Mode title | `Silent Mode` | `0x10005c188` |
| Silent Mode id | `silent-mode-control` | cstring `0x1000c9840` |
| Silent Mode Mica package/states | `Mute` (+ `_IncreasedContrast`), states `silent`, `ringer` | `0x10005c27c` |
| Silent Mode queue label | `com.apple.CupBoard.silentModeControl.avSystemControllerQueue` | cstring `0x1000c9890` |
| Silent Mode accessibility description | `Control Center Silent Mode Control` | cstring `0x1000c98d0` |
| Wi-Fi titles | `Wi-Fi`, `WLAN` (locale/idiom conditional) | `0x100089364` |
| Wi-Fi symbols | `wifi` (associated), `wifi.exclamationmark` (unavailable/noBackhaul) | `0x10008b974`; cstring `0x1000c9f10` |
| Wi-Fi settings URL | `prefs:root=Network&path=WifiPicker&activate=true` | `0x10008c0e0`; cstring `0x1000c9f50` |
| Home title/icon/id/URL | `Home`, `homekit`, `home-button`, `com.apple.Home-private://` | `0x10004892c`, `0x100048a10`, `0x100048be0`, cstring `0x1000c9300` |
| Intercom title/icon/id/URL | `Intercom`, `intercom` (`_internalSystemName`), `intercom-control`, `com.apple.intercom` | `0x10004aed4`, `0x10004afc0`, `0x10004b0e0`, cstring `0x1000c93b0` |
| Now Playing | `NowPlaying.ControlCenterMediaPlatter`, `PebbleCCNowPlayingLabelStyle`, `RoundedRectangle(34.0, .continuous)` | `0x10005b0a8` |
| Status bar id | `cupboard-status-bar` | `0x100065130` |
| Date/time ids | `cupboard-status-bar-time`, `cupboard-status-bar-override-time`, `cupboard-status-bar-date`, `cupboard-status-bar-override-date` | `0x10005ffd8`, `0x100060508`; cstrings `0x1000c9940..0x1000c99b0` |
| Home recommendations id | `home-recommendations-module` | cstring `0x1000c9350` |
| Accessibility control id | `accessibility-control`, settings `open-accessibility-shortcuts-settings-button` | cstrings `0x1000c9020`, `0x1000c90c0` |
| Accessibility settings URL | `prefs:root=ACCESSIBILITY&path=TRIPLE_CLICK_TITLE` / `prefs:root=Person&path=ACCESSIBILITY/TRIPLE_CLICK_TITLE` | cstrings `0x1000c9190`, `0x1000c91d0` |
| Tap-to-Radar id | `Tap-to-Radar-Control` | cstring `0x1000c9720` |
| Sensitive UI lock | `Lock Sensitive UI` | cstring `0x1000c9610` |
| User switch notices | `preventnotices-control`, symbols `person.2.slash.fill`, strings `Prevent User Switch Notices`, `Allow User Switch Notices` | cstrings `0x1000c96a0`, `0x1000c96c0`, `0x1000c96e0`, `0x1000c9700` |
| Companion ping | symbols `iphone.radiowaves.left.and.right`, `dot.radiowaves.left.and.right`; strings `Still searching...`, `Sign-in to use Companion ping`, `Failed to connect`, `Pinging companion`, `CompanionConnectivity`, `CompanionDevicePingIntent` | cstrings `0x1000c94b0..0x1000c95a0` |
| Mirror | `Mirror`; icon identifier `EE458CD238764A7EB970F23A01D42758` (private symbol name); URL `com.apple.TVMirror` | cstring `0x1000c9770`, `0x1000c97b0`, `0x1000c97e0` |
| Mic Mode | title keys `MIC_MODE`, `AUTOMATIC_MIC_MODE`; symbols `waveform.arrow.left.and.right`, `microphone.fill?`/`microphone` (see `0x10006677c`), id `mic-mode-control` | cstrings `0x1000c9a60`, `0x1000c9ae0`; disasm `0x10006677c` |
| Video Effects | title `VIDEO_EFFECTS`, `VIDEO_EFFECTS_NONE`; symbols `video.circle.fill`, `person.and.background.dotted`, `plus.bubble.tapback.fill`, `person.fill.viewfinder`; effect keys `CENTER_STAGE`, `PORTRAIT`, `STUDIO_LIGHTING`, `REACTIONS`, `BACKGROUND`, `VOICE_ISOLATION`, `WIDE_SPECTRUM`, etc.; id `video-effects-control` | cstrings `0x1000c9bf0..0x1000c9e20`, `0x1000c9d10` |
| Privacy indicator | symbols `location.circle.fill`, `microphone.circle.fill`, `video.circle.fill` | cstrings `0x1000c9bf0..0x1000c9c30` |
| Localization table | `en.lproj/Localizable.strings` has 32 keys (Home, Intercom, Silent Mode, Wi-Fi, WLAN, Brightness, Volume, Accessibility, etc.) | bundle resources |

---

## 8. Charcuterie host-side `ControlCenterSandwichSlice` findings

The host framework `RE/dsc/Charcuterie` (symbols mostly stripped; string/metadata evidence only) contains:

- `Charcuterie.ControlCenterSandwichSliceViewModel` (class metadata `0x26e2839f8`), fields per `Charcuterie.swift.all.txt`: `contentViewModel`, `dismissControlCenterPublisher`, gesture/presentation state (`_showGestureInProgress`, `_dismissGestureInProgress`, `_backgroundTransitionProgress`, `_contentDismissalOpacity`, `_debugGestureProgress`, `_debugGestureVelocityY`, `_transitionState: {dismissed, dismissing, presented, presenting}`, `_pendingDismissalReason`, `_dismissalGeneration`, `_useShowContentTransition`), `_dismissControlCenterTransitionCrossedThreshold`.
- **`ControlCenterPresentationGestureThreshold`**: UserDefaults key string at Charcuterie `0x254695820`; `ControlCenterSandwichSliceUserDefaults._presentationGestureThreshold: UserDefault<Double>` initializes it with default **`0.1`**.
  - Evidence: disassembly `0x25424664c..0x2542466b4` (Charcuterie): `mov x8,#-0x6666666666666667; movk x8,#0x999a; movk x8,#0x3fb9,lsl #48` → double `0x3fb999999999999a` = **0.1**; key string pointer `0x254695820` = `"ControlCenterPresentationGestureThreshold"` (xref at `0x254246640: adrp/add x8, 0x254695820`). Excerpt saved at `cupboard/raw/charcuterie_threshold_disasm.txt` (scratch tool generated; see below).
- Related notification string **`ControlCenter:ThresholdCrossed`** (`0x2546957d0`, xrefs at `0x25423e788` and `0x25423f7ac` in the transition-threshold crossing notification path).
- A lazily initialized animation/transition constant function at Charcuterie `0x2542466cc` builds **response 0.7** (`0x3fe6666666666666`) and **damping 0.88** (literal pool `0x2546016d0` = `0.88`) and passes `0.0` to an external SwiftUI/Charcuterie helper (likely host presentation transition spring; exact callee at `0x25805c570` is stubbed in the shared cache, so the role is **UNCERTAIN** but the two values are exact).
- Host-side coordinate spaces: `ControlCenterSandwichSliceViewModel` uses `globalCoordinateSpaceProvider`, `UISceneSession`, SwiftUI gesture proxies (see `Charcuterie.swift.all.txt` field list). No further numeric coordinate-space constants could be attributed without host symbols; CupBoard side receives normalized progress/velocity through the handlers in §3.2/§3.3. Marked **partial**.

---

## 9. Raw evidence / address index

Full decompilation: `RE/analysis/decompiled/cupboard/cupboard_all.c`; function index: `cupboard/functions.tsv`. Selected raw dumps (exact Ghidra C output) in `cupboard/raw/` with addresses embedded in filenames; key ones:

| Address | Function / role | Dump |
|---:|---|---|
| `0x100038594` | `Metrics` lazy default initializer | `Metrics_default_initializer_100038594.c` |
| `0x10003887c` | `MetricsKey.defaultValue` | `MetricsKey_defaultValue_10003887c.c` |
| `0x100038584` | `Metrics` metadata accessor | `Metrics_metadataAccessor_100038584.c` |
| `0x10008e8fc` | `ControlCenterView` row scale offsets | `ControlCenterView_rowScaleOffsets_10008e8fc.c` |
| `0x10008fea4` | `ControlCenterView` content builder | `ControlCenterView_contentBuilder_10008fea4.c` |
| `0x100090448` | `ControlCenterView` grid layout / frames 448 & 169 | `ControlCenterView_gridLayout_100090448.c` |
| `0x100092660` | 3-col (262) + 2-col (169) sliders block | `CCV_slidersBlock_100092660.c` |
| `0x1000932e0` | WiFi + Silent + Accessibility dynamic controls row | `CCV_dynamicControlsRow_1000932e0.c` |
| `0x100093894` | row frame 448×76 | `CCV_row_frame448x76_100093894.c` |
| `0x1000950cc` | scroll phase callback, 20.0 threshold / Home URL | `CCV_onScrollPhaseChange_1000950cc.c` |
| `0x10004708c` / `0x10008686c` | Brightness / Volume state thresholds | `Brightness_stateMapping_10004708c.c`, `Volume_stateMapping_10008686c.c` |
| `0x100046eb8` / `0x100086674` | Brightness / Volume mica timeline entries | `Brightness_timeline_100046eb8.c`, `Volume_timeline_100086674.c` |
| `0x100047604` / `0x100087168` | BrightnessSlider / VolumeSlider bodies | `BrightnessSlider_body_100047604.c`, `VolumeSlider_body_100087168.c` |
| `0x1000215e4` | slider animation constants (spring 0.2/0.6, 1.05, 38.0) | `Slider_animationConstants_init_1000215e4.c` |
| `0x100021630` | `PebbleCCVerticalSliderStyleBody` body (54×54, padding 11/8, r38) | `PebbleCCVerticalSliderStyleBody_body_100021630.c` |
| `0x100022eac` | vertical slider drag math (clamp −0.05..1.05) | `Slider_onDragChanged_100022eac.c` |
| `0x100032fec`..`0x1000351c4` | `CCPresentationState` state machine | `CCPS_*.c` |
| `0x10002489c`..`0x10002ade4` | transitions/modifiers/animation helpers | `CC*.c`, `ControlCenter*.c` |
| `0x100018dfc` | HomeKit button animation specs (2.0, 1.15, 0.65; springs 2/800/50 & 2/800/30) | `HomeKitButtonToggleStyle_body_specs_100018dfc.c` |
| `0x100019b7c` | `PebbleCCPressStateAnimation` scale 1.03 / animation selection | `PebbleCCPressStateAnimation_scale_100019b7c.c` |
| `0x1000106ec` | Dynamic controls label layout (spacing 8, pads 14/8/22, height 76) | `PebbleCCDynamicControls_layout_1000106ec.c` |
| `0x1000992e8` | `CupBoardAppView` body (glass/dematerialize/opacity 0.001) | `CupBoardAppView_body_1000992e8.c` |
| `0x10009bd7c` | velocity handler (−100 threshold, dismissal offset, dematerialize) | `CupBoardAppView_velocityHandler_10009bd7c.c` |

Charcuterie threshold evidence: `cupboard/raw/charcuterie_threshold_disasm.txt` (excerpt `0x25424651c..0x254246704`).

---

## 10. Explicit uncertainties / not fully recovered

1. `FUN_10008e8fc` (`_rowScaleOffsets`): exact semantic name/units of the `0.05` multiplier and the `min(value * 0.7, 3.0)` cap; loop count 6 and literals are exact, but the source `RowHeights` field read through the opaque stack copy could not be isolated.
2. `ControlCenterView.contentBuilder` (`FUN_10008fea4`): which Metrics fields feed each of the horizontal/bottom/top paddings; all are loaded from the Metrics table at runtime; no literal numbers appear in the function.
3. `ControlCenterModel.ViewSpec` / `WiFiStateModel.ViewSpec` / `SilentModeModel.ViewSpec` runtime values (e.g. exact `accessibilityIdentifier` for Wi-Fi, `symbolColor`/`symbolIncreaseContrastColor` colors, `silentModeModel.specs.padding` when not literal 11.0) come from model constructors outside the functions inspected (ControlCenterModel lazy model factory functions around `0x1000069b4`/`0x100007220`/`0x100007450` still undecoded). The literal padding 11.0 in SilentMode label is confirmed; spec field values are not in resources.
4. `PebbleCCButtonAnimationSpecs` fields `blurRadius=2.0`, `scale=1.15`, `pressOpacity=0.65` are confirmed as constructed values in `0x100018dfc`; exactly how `scale/blurRadius/pressOpacity` are applied in the HomeKit label style (vs the fixed 1.03 scale in `PebbleCCPressStateAnimation`) was not resolved. Regular `PebbleCCButtonStyle` does not construct specs in the binary.
5. `StatusBarView.layout` (`FUN_100065408`) internal stack spacing is produced by generic SwiftUI layout types; no literal layout constant appears in the function.
6. Charcuterie host: only the default `ControlCenterPresentationGestureThreshold = 0.1`, key name, `ControlCenter:ThresholdCrossed` notification, and candidate transition spring (0.7, 0.88) were recovered; full host gesture state machine (`_transitionState`, `_contentDismissalOpacity`, coordinate-space conversion) remains un-decompiled (large stripped dylib; can be followed up with the same Ghidra workflow if host-side spring/dismiss curves are needed).
7. `CCPresentationState` stacked `rawOverscroll` (+0x28) is written directly in `FUN_1000349b4` and via `FUN_100034a80`; its observation keypath-name mapping is from field ordering + accessor offsets (vtable slot mismatch with ipsw `swift-dump` heuristic labels — offsets in §3 were verified directly from getter machine code, which is authoritative).
