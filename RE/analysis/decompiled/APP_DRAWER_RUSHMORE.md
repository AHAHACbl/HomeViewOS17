# App Drawer (Charcuterie) & Rushmore Face Switcher — Function-Level Decompilation

**Scope.** Numeric layout / transition / geometry constants recovered from the shared-cache dylibs in
`RE/dsc/` (`Charcuterie` 7.39 MB, `RushmoreFramework` 1.52 MB) using a real Ghidra 12.2 decompiler plus
targeted `llvm-objdump` disassembly and literal-pool decoding. No app source files were touched.

- Firmware mount (read-only): `HV=/private/var/folders/k8/m588kyfj1k1ggvqxtfdp9_1w0000gp/T/opencode/hv-os`
- Scratch tools / Ghidra project: `/private/var/folders/k8/m588kyfj1k1ggvqxtfdp9_1w0000gp/T/opencode/decomp-tools2`
- Raw dumps copied here:
  - `RE/analysis/decompiled/charcuterie/` — `charc_*.c`, `charc_funcs.tsv`, `charc_consts2.tsv`, `charc_files_xrefs.txt`
  - `RE/analysis/decompiled/rushmore/` — `rush_*.c`, `rush_funcs.tsv`, `rush_consts2.tsv`, `rush_files_xrefs.txt`

**Tooling notes (reproducible).**
- Ghidra 12.2 (`Ghidra_12.2_PUBLIC_20261016.zip`) requires **JDK 25** (`application.java.min=25`), not JDK 21.
  Portable Temurin 25 was used. The release ships no macOS/arm64 native decompiler binary, so
  `Ghidra/Features/Decompiler/src/decompile/cpp` was built with `clang++ -std=c++11 -arch arm64`
  (`make ghidra_opt`, `make sleigh_opt`) and copied to `Ghidra/Features/Decompiler/os/mac_arm_64/{decompile,sleigh}`.
- Headless scripts (in scratch `scripts/`): `DecompileAt.java` (decompile function containing address),
  `DumpFuncList.java`, `RefsTo.java`. Helper scripts `xrefs.py` (arm64 ADRP/ADD/LDR xref scan),
  `scan_consts2.py` (decode `fmov` immediates and `adrp+ldr/ldp/ldrq` literal-pool doubles per function).
- **All addresses below are virtual addresses in the extracted `RE/dsc/<dylib>` files** (as printed by
  `llvm-objdump` / Ghidra). Ghidra function names are shown where the Swift metadata analyzer recovered them;
  otherwise functions are shown as `FUN_<entry>`.
- Confidence tags: **[EXACT]** literal decoded from instruction / literal pool; **[FORMULA]** exact
  arithmetic from decompiled code; **[INFER]** semantics inferred from surrounding code / call sites;
  **[UNCERTAIN]** not recovered or ambiguous.

---

## 1. Charcuterie — App Drawer

### 1.1 `AppDrawerGrid.Metrics` defaults — **RECOVERED EXACTLY**

`Charcuterie::AppDrawerGrid::Model::get_gridArrangementMetrics` at **`0x2543427f8`** (36 bytes,
decompiled in `charcuterie/charc_model1.c`). The function returns a `Metrics` struct by value; the
decompiler + disassembly give:

```c
// AppDrawerGrid.Metrics layout (from Metrics getter 0x25430be1c and field order in __swift5_reflstr):
//   +0x00 gridWidth: Int      +0x08 gridHeight: Int
//   +0x10 elementWidth: Double +0x18 elementHeight: Double
//   +0x20 elementHorizontalSpacing: Double +0x28 elementVerticalSpacing: Double
void AppDrawerGrid::Model::get_gridArrangementMetrics(Metrics *out) {
    out->gridWidth               = 4;                    // [EXACT] 0x2543427f8
    out->gridHeight              = 0x7fffffffffffffff;   // [EXACT] Int.max (unbounded rows)
    out->elementWidth            = 80.0;                 // [EXACT] 0x4054000000000000
    out->elementHeight           = 108.0;                // [EXACT] 0x405b000000000000
    out->elementHorizontalSpacing= 38.0;                 // [EXACT] 0x4043000000000000
    out->elementVerticalSpacing  = 20.0;                 // [EXACT] 0x4034000000000000
}
```

| Field | Value | Evidence |
|---|---:|---|
| `gridWidth` | **4** | `0x2543427f8` (returned in x0/x8 struct) |
| `gridHeight` | **`Int.max` = 9223372036854775807** | same; `0x7fffffffffffffff` |
| `elementWidth` | **80.0 pt** | same; literal `0x4054000000000000` |
| `elementHeight` | **108.0 pt** | same; literal `0x405b000000000000` |
| `elementHorizontalSpacing` | **38.0 pt** | same; literal `0x4043000000000000` |
| `elementVerticalSpacing` | **20.0 pt** | same; literal `0x4034000000000000` |

Derived grid pitch (recovered from `FUN_25431f238` at `0x25431f440`: **118.0** and **128.0**, and
`FUN_25431fe0c` at `0x25431febc`: 40.0 / 54.0 / 99.0 / 118.0):

- Horizontal cell pitch = `80 + 38 = 118 pt` → **118.0** at `0x25431f440` [EXACT]
- Vertical cell pitch = `108 + 20 = 128 pt` → **128.0** at `0x25431f454` [EXACT]
- Drag-target location mapping (`FUN_25431fe0c`, `Decompiled in charc_num.c`):
  - x target cell = `trunc((tx + 40.0) / 99.0)` where **40.0 = elementWidth/2** and **99.0 = 80 + 38/2** [FORMULA]
  - y target cell = `trunc((ty + 54.0) / 118.0)` where **54.0 = elementHeight/2** and **118.0 = 108 + 20/2** [FORMULA]
  - clamps signed cell offsets to `>= 0` and modulo against grid width/element dimensions.

**GridView content-size formula** — `FUN_254333d1c` (`Charcuterie/AppDrawerGrid+GridView.swift`),
instructions `0x2543340f8`–`0x2543341b0` [FORMULA]:
- `width  = gridWidth * 80.0 + (gridWidth - 1) * 38.0 + 26.0` (fallback `26.0` if `gridWidth < 1`;
  literal `26.0` at `0x254334120`, fallback `0x403a000000000000` at `0x254334130`)
- `height = gridHeight * 108.0 + (gridHeight - 1) * 20.0` (fallback `0.0` if `gridHeight < 1`)
- For the real 4-column grid: content width = `4*80 + 3*38 + 26 = 460.0 pt` [FORMULA].
- Height for `r` rows = `108*r + 20*(r-1) = 128*r - 20 pt`.
- **26.0 pt** extra total width likely represents horizontal margin/padding (13 pt per side) [INFER].

Other functions confirming the same 80/108/20/38 constants:
- `FUN_2543348bc` (GridView) constants `0x254334b84`: 80, 108, 20, 38
- `FUN_254338390` (LayerView) constants `0x254338604`: 80, 108, 20, 38
- `FUN_254576a7c` / `FUN_254575a44` (AppDrawer init path): 208 + 80, 108, 20, 38.

### 1.2 `AppDrawerGrid.DefaultElements` / `Constants`

- `AppDrawerGrid.DefaultElements.init` (`$init` at `0x254315500`, 3824 bytes, `charc_b1.c`) allocates an
  array of **18 elements** (`0x12`; multiply `uVar16 * 0x12` at `0x254314...`-loop in `$init`,
  `local_120 + 0x10 = 0x12`, `+0x18 = 0x24` byte capacity) [EXACT count].
  - All element slots get `dimensions = {1,1}` in this constructor path (two 8-byte stores of 1)
    (`0x254315500`, repeated `local_80=1; uStack_78=1`) [DISASM].
  - Identifier construction calls (`FUN_254319cbc` with `Element.Identifier` metadata) invoke:
    `FUN_254315278` then `func_0x25805cc60(..., Element.typeMetadataAccessor)` etc. The first identifiers
    in the default set are populated via `DefaultElements.defaultElements()` async function at
    `0x2543163f0` (`$defaultElements`, 336 bytes; decompilation truncates at Swift async resume stub).
    The type surface (FRAMEWORKS.md §5.2) enumerates `DefaultWidgetIdentifier` cases
    `stackStandin, widget1, weather, calendarMonth, sunriseSunset, music` and `GridState {newPersona,
    neverEdited, userConfigured}`; the binary strings `AppDrawerDefaultElements` and
    `AppDrawerGridLayout` are os_log categories at `0x254696d00` / `0x254696d20`.
- `FUN_254315448` (`get_widgetStack1Index` = 8 bytes) / `0x254315450` (`get_widget1Index` = 8 bytes) are
  constant-index getters; their bodies were not separately decoded (marked [UNCERTAIN] for exact index
  values). `get_widget1Index`/`get_widgetStack1Index` are static computed properties on DefaultElements
  used to splice default widgets/stacks into the 18-slot array.
- [UNCERTAIN] No numeric `Constants` values beyond the 18-element array and the metrics above were
  recovered from `DefaultElements.init`; the `Constants` struct is not referenced by literal numeric
  constants in the constructor.

### 1.3 `AppDrawerGrid.Layout`

`FUN_25430bb00` (`AppDrawerGridLayout` logger/description builder, strings at `0x25430ba8c`) is a
logging/formatting helper, not the geometry kernel. The geometry kernel is inlined into
`Model` / `GridView` / `LayerView` view bodies. Recovered pieces:

- `Arrangement.metrics` getter at **`0x25430be1c`**: reads fields at object offsets `+0x10..+0x38` into
  the `Metrics` return struct (field order verified: gridWidth, gridHeight, elementWidth, elementHeight,
  horizontalSpacing, verticalSpacing) [EXACT].
- `AppDrawerGrid.Metrics.get_description` at **`0x2543b02bc`** uses format strings at `0x254697530..`
  (`"; elementWidth: "`, `"; elementHeight: "`, `"; elementHorizontalSpacing: "`,
  `"; elementVerticalSpacing: "`) for debug logging [SYM+DECOMP].
- Grid-view layout (`FUN_254333d1c` / `FUN_2543348bc`, `AppDrawerGrid+GridView.swift`):
  content size formulas above; uses `0.1` vs `0.5` opacity threshold (`0x2543342d4`: `ldr d0,[0x2545fe808]=0.1`,
  `fmov d1,#0.5`, `fcsel d8, d0, d1, ne`) for scroll/visibility decoration [EXACT const, INFER semantics].
- Grid cell / icon view (`AppDrawerGrid+ElementView.swift`):
  - `FUN_2543301a8` at `0x2543301a8`: chooses a font size from a table of
    **14, 15, 17, 18, 19, 21 pt** based on Dynamic Type / UIFontMetrics trait (immediates at
    `0x2543302c8`, `0x2543302e0`, `0x254330494..0x2543304dc`) [EXACT values, INFER mapping].
  - `FUN_25432b880` (ElementView body, 0x25432b880..0x25432d...):
    - animation spring `spring(response: 0.65, dampingFraction: 1.0246951531919255, blend: 0)` using
      literals `0x254610358` (0.65) and `0x254610360` (1.0246951531919255 = √1.05) [EXACT]
    - second spring `spring(response: 0.3, dampingFraction: 1.0215548064153641, blend: 0)`
      (`0x25432be78`: 0.3; `0x254610368`: 1.0215548064153641 = √1.04357) [EXACT]
    - `0.2` constant at `0x2546043a0` (used with `.spring` / blend or opacity) [EXACT].
  - `FUN_254327624`: constants **0.2**, **1.0** (`0x254327624` area, scan line `0x254327ecc`) [EXACT].
  - `FUN_2543280a0` / `FUN_25432a2c4`: **208.0** (`0x254329098`, `0x25432a888`) — WidgetStack/Widget
    platter reference size [EXACT].
- LayerView (`AppDrawerGrid+LayerView.swift`): `FUN_254338390` uses 80/108/20/38 and **0.5** / **-1.0**
  (`0x2543395b8`, `0x2543395d8`, `0x25433965c`) for layer transform math [EXACT constants].
- Draggable (`AppDrawerGrid+Draggable.swift`):
  - `FUN_25431c9fc` (`0x25431cafc`): `spring(response: 0.15, dampingFraction: 0.85, blend: 0.25)` [EXACT]
  - `FUN_25431cbb8` (`0x25431cd24`): spring(response 0.25, dampingFraction 1.1), spring(response 0.3,
    dampingFraction 2.0), opacity/scale constants **1.0 / 1.1 / 2.0**, blend 0.0/0.25, and a conditional
    spring `0.55 / 0.85` or `0.15 / 0.85 / 0.25` [EXACT values; usage inferred].
- `AppDrawerGrid+Model.swift` (`0x25433a760`+):
  - `FUN_254355590` (`0x254355720` constants): **0.25** with damping **1.1** spring (`spring(0.25, 1.1, 0)`),
    **0.18** scale/opacity constant [EXACT].
  - `FUN_254357c7c` (`0x254357e3c`): **100.0** (likely swipe/projection or threshold) [EXACT].
  - three functions `FUN_25437f458` / `FUN_2543803f0` / `FUN_2543810cc`: **0.02** constant each
    (`0x2543801e4`, `0x254381004`, `0x254381cf8`) and zero literals [EXACT].
  - `FUN_25438629c` (`0x254386424..0x254386558`): constants **-5.0, 0.5, 8.0, 2.0, 5.0** (remove-button
    jiggle/offset animation math) [EXACT].

### 1.4 `AppDrawerTransition` — Model, animation constants, thresholds

`AppDrawerTransition+Types.swift` is at file-string `0x254697610` (VA); the transition implementation
functions sit around **`0x2543aff60 .. 0x2543b5cc0`**.

**Model state fields** (from debug description function `FUN_2543b4748` at `0x2543b4748`, strings
`contentIsOffscreen=`, `variant(frozen=`, `cancellationSeed=`, `overscroll=`, `dismissState=`):
- `+0x10` bool (contentIsOffscreen)
- `+0xb3` dismiss state tag (`0` inactive, `1` scroll, `2` interactive) [INFER from names/strings]
- `+0xb4` variant/frozen tag (`0` slide, `1` scaleDismiss, `2`/interactive?) — strings
  `slide` / `scaleDismiss` decoded in `FUN_2543b32dc` and `FUN_2543b329c` [DECOMP]
- `+0xa8` Double progress used by transition animation selection (`FUN_2543b17e4`) [DECOMP]
- `+0x40..0x68`, `+0x18..0x38`, `+0x70..0x98` nested `Overscroll`/frozen variant/interactive structs
  read by accessors `FUN_2543b2f14`, `FUN_2543b3090`, `FUN_2543b314c`, `FUN_2543b3200` [DECOMP].

**Threshold / progress facts:**
- **`0.5` gesture-progress threshold**: `FUN_2543b17e4` at `0x2543b185c` (`fmov d1,#0.5`; compares
  `*(double *)(model + 0xa8) <= 0.5`) selects the default transition animation vs. spring animations when
  `param_1 == 1` [EXACT const, INFER role as progress threshold].
- **Scroll-dismiss commit threshold = 120.0 pt with 0.25 s velocity projection**:
  `FUN_2545678fc` (`AppDrawerContentView`/scroll dismiss), `0x254568270` (`fmov 0.25`), `0x2545682f0` /
  `0x2545683dc` (`fmov 120.0` x2): `projected_end = current + velocity_y * 0.25 - reference`; if
  `projected_end >= 120.0` → `AppDrawer:DismissCommitted {source=pullToDismiss}` log path [DECOMP,
  `charc_num2.c` lines ~1098-1124].
- **Interactive gesture rubber-band / projection** (`FUN_25456a854`, `AppDrawerViewModel`):
  - velocity projection horizon = **0.25 s** (`param_2 * 0.25`) [EXACT, `charc_num2.c` lines 1700+]
  - rubber-band normalization uses **1.0 - progress**, and half-distance `param_1 * 0.5`; overscroll
    clamps progress to **[0, 1]**; projected velocity term = `v * (1 - eased) * 0.25`, clamped to
    `[ -max(1.0, term), ... ]` [FORMULA, `charc_num2.c`].
  - `FUN_25456a3e4` (begin/presentation gesture update): also uses **0.5** and **0.25** projection
    constants (`0x25456a5d4`, `0x25456a640`, etc.) [EXACT].
- **Overscroll settle math** (`FUN_254573778` at `0x254573928`/`0x254573938`):
  - uses **25.0 pt** offset and **0.1 × span** velocity/time constant with `_BSIntervalMake(-span, 0)`:
    `clamp(d - ((span - start) + 25.0), span*0.1, ...)` [EXACT constants; formula from decomp]
  - home-affordance dismiss commit path is `FUN_254573f5c` (logs `AppDrawer:DismissCommitted
    source=homeAffordance`) [SYM+DECOMP].
- **Transition scale/offset progress formulas** (`FUN_25454ad50` and `FUN_25454ae1c`, called from
  `FUN_2543b28c8` and `FUN_2543b2a48`):
  - `FUN_25454ad50(progress, flags)` normalizes progress by **100.0** (or **60.0** when flag bit 0x10000
    set) and returns `(scale = 1 - normalized*0.008, y = 1 + normalized*0.01)` in the normal path;
    in the 60.0 path it returns `(1 - clamp(progress/60,1)*0.015, 1.0)`; constants at literal pools
    `0x2546242b8` = **0.015**, `0x2546242c0` = **0.008**, `0x2545fe800` = **0.01** [EXACT, DECOMP].
  - `FUN_25454ae1c(progress, flags)` returns an offset in `[-20, 0]` (flag bit 0x10000) or `[-5, 0]`
    using **40.0** / **25.0** denominators: `y = -(1 - 1/(1 + progress/40)) * 20` (or `/25 * 5`);
    literals at `0x25454ad9c..0x25454ae8c`: **60.0, 100.0, 0.015, 0.008, 0.01, 40.0, -20.0, 25.0, 5.0**
    [EXACT, DECOMP].
  - I interpret `FUN_25454ad50`'s first return as a subtle scale (dismiss/overscroll effect) and second as
    offset/parallax; exact Swift property binding is [UNCERTAIN].
- **Transition corner/radius branch**: `FUN_2543b2ce4` at `0x2543b2db8`: returns **12.0** when
  `dismissState` conditions hold (`fmov d0,#12.0`, else 0.0) — likely clipped corner radius during
  `scaleDismiss`/interactive transition [EXACT const, INFER semantics].

**Transition animation spring constants (literal pools decoded):**

| Function | Address of `spring(response:dampingFraction:blendDuration:)` call | Response | Damping fraction | Blend | Evidence |
|---|---|---:|---:|---:|---|
| `FUN_2543b13e0` | `0x2543b13f8` | **0.24** (`0x2545fe850`) | **1.0** | 0 | `0x2543b13e0` |
| `FUN_2543b1410` | `0x2543b1438` | **0.15** | **0.85** | **0.08** (`0x254613498`) | `0x2543b1420/2c` |
| `FUN_2543b1450` | `0x2543b1470` | **0.35** | **0.65** (`0x254610358`) | 0 | `0x2543b1460` |
| `FUN_2543b1488` | `0x2543b14a8` | **0.42** (`0x2546134a0`) | **0.95** | 0 | `0x2543b14a0` |
| `FUN_2543b14c0` | `0x2543b14dc` | **0.33** (`0x2546134a8`) | **0.76** (`0x2546134b0`) | 0 | `0x2543b14cc` |
| `FUN_2543b14f4` | `0x2543b1510` | **0.12** (`0x254605a90`) | **1.0** | 0.08 | `0x2543b1500` |
| `FUN_2543b1528` | `0x2543b1550` | **0.15** | **0.85** | 0.08 | `0x2543b1538` |
| `FUN_2543b1568` | `0x2543b1580` | **0.5** | **1.1** (`0x2545fe820`) | 0 | `0x2543b1574/78` |
| `FUN_2543b1594` | `0x2543b15c0` | **0.15** | **0.86** (`0x2546134b8`) | **0.25** | `0x2543b15b0/5bc` |
| `FUN_2543b1620` | `0x2543b1640` | **0.42** | **0.95** | 0 | `0x2543b1638` |

(Note: `0x25805c570` is the 3-double SwiftUI spring factory; `0x2580682d0` is the alternate spring
factory used with (duration/bounce-style) args; both take three doubles in d0–d2.)
`FUN_2543b13dc` etc. store the resulting `Animation` into globals; selectors are chosen by
`FUN_2543b17e4`, `FUN_2543b1c48`, `FUN_2543b1d54`, `FUN_2543b2024`, `FUN_2543b28c8`, `FUN_2543b2a48`
(see `charcuterie/charc_trans.c`).

### 1.5 Rendering parameters / element view / style editor / content view / header / background

There is **no single stored struct named `AppDrawerRenderingParameters` in the binary**; the fields
cited in FRAMEWORKS.md §5.2 come from several types/views:
- `AppDrawerGrid.Model` fields: `gridMetrics`, `elementCornerRadius` (reflstr sequence at file offset
  `0x4c91b0`); `AppDrawerElementRenderingParameters` is the **per-style** color/tint configuration
  (`colorScheme`, `appearanceVariant`, `tint`), environment-injected via `get_gridElementRenderingParameters`
  (`0x254335bdc`, env key at `0x25428fa40`).
- `AppDrawerGrid.Model.gridArrangementMetrics` is the real source of `gridWidth/gridHeight/
  elementWidth/elementHeight/elementHorizontalSpacing/elementVerticalSpacing` (§1.1).
- `WidgetStackViewModel.widgetRadius / expandedPlatterRadius` are computed at runtime from a scaled
  reference value (§1.6).
- `activeCornerRadius`, `identityCornerRadius` occur in `TransitionCornerRadius`-related views
  (reflstr sequence at file offset `0x4c5610`); the file string `Charcuterie/TransitionCornerRadius.swift`
  is referenced at `0x2542371d4` (function near `0x254237...`, outside the AppDrawer block — shared with
  control-center/other transitions).
- `topPadding`, `restingScale`, `pressScale` in reflstr at `0x4cbc02..` belong to a `ControlCenter`/
  presentation-state type, **not** AppDrawer metrics [UNCERTAIN if reused].

**GridView / ElementView / LayerView concrete constants (address-tagged):**

| Constant(s) | Address (entry / literal) | Context |
|---|---|---|
| element cell **80 × 108**, spacings **38 / 20** | `0x2543427f8`, `0x254334100`, `0x254334b84`, `0x254338604`, `0x254576424/580` | `Metrics` + grid content-size + layer layout |
| grid content extra width **26.0** | `0x254334120` | GridView content width `...+26` |
| opacity/visibility threshold **0.1** vs **0.5** | `0x2543342d4` (literal `0x2545fe808`=0.1) | GridView decoration |
| **208.0** | `0x254329098`, `0x25432a888`, `0x2544b79d8`, `0x2544c00d4`, `0x254576424` | widget/stack reference diameter/canvas |
| element font sizes **14/15/17/18/19/21** | `0x2543302c8..0x2543304dc` in `FUN_2543301a8` | dynamic-type mapped label font |
| element animation springs **0.65 / 1.024695**, **0.3 / 1.021555** | literals `0x254610358/60/68`; call `0x25432be30/8c` | ElementView springs |
| **0.2** blend/opacity | `0x2546043a0`, used `0x25432be40` | ElementView |
| GridView **0.85 / 0.5** | `0x2543351a8`, `0x2543351ac` | `FUN_254334bd0` (grid overlay) |
| Draggable spring **0.15/0.85/0.25**, **0.25/1.1**, **0.3/2.0**, **0.55/0.85** | `0x25431cafc`, `0x25431cd24` | drag lift/drop animations |
| Drag target **40/54/99/118** | `0x25431fec0..0x25431ff98` | cell hit mapping (`FUN_25431fe0c`) |
| Drag cell pitch **118/128** | `0x25431f440/454` | `FUN_25431f238` |

**AppDrawerContentView (`0x254523de0 .. 0x254529994`):**

| Constant(s) | Address | Function / note |
|---|---|---|
| **32.0** | `0x2545245bc` (`fmov d0,#32`) | SwiftUI layout modifier (`0x258060fe0`) |
| **46.0, 14.0, 0.01** | `0x254524cc8` (`ldr d0,[0x2545fe800]=0.01`), `0x254524b...`, scan lines in `FUN_25452487c` | scroll/geometry modifier (`0.01` passed to `0x258067900` with closure) |
| **-32.0** | `0x2545256b8` | `FUN_254525630` (scroll offset/overscroll adjustment) |
| **0.5** | `0x254526420` | `FUN_254526264` (animation timing) |
| **-14.0** | `0x254527350` | `FUN_2545272d8` (offset clamp) |
| **46.0** | `0x2545296a4` | `FUN_254529560` (layout modifier) |
| **22.0** | `0x25452ae14` | `FUN_25452abb8` (`.frame`/padding numeric arg via `0x25805c1e0`) |
| **0.2 / 1.1** | `0x25452b120` | `FUN_25452b108` (spring 0.2, damping 1.1) |
| **0.5/1.0/±0.3333** | `0x25452c808`, `0x25452ca80`, `0x25452ee84` | `FUN_25452c5d4/9c4/edc8` |
| **0.3333** | `0x254522d60` (literal `0x2546134a8`=0.33) | `AppDrawerBackground` progress scale multiplier |
| **60.0/100.0/0.015/0.008/0.01** | `0x25454ad9c..` | transition scale/offset formula (§1.4) |

**AppDrawerBackground / glass (`AppDrawerBackground.swift`, file string `0x254699460`, function
`FUN_2545229e4` at `0x2545229e4`):**
- Material recipe `appDrawerBackground.materialrecipe` (already decoded in `RE/data/materials.json`):
  **blurRadius 30, backdropScale 1, blurAtEnd true, zoom 0.05**, `platformContentGlass` color matrix
  (`[0.921,-0.265,-0.027,0,0.235; ...]`) [DATA].
- Code animation constants: `FUN_25452297c` = `spring(response: **0.15**, dampingFraction: **0.85**,
  blendDuration: **0.25**)`; `FUN_2545229b8` = `spring(0.5, 1.1, 0)`; `FUN_2545229e4` multiplies
  animation progress by **0.33** (`0x254522d60`). [EXACT]
- `AppDrawerGlassMaterialProvider` / `FrostConfiguration { blurRadius, distances{d1,d2} }`: the field
  names exist in `__swift5_reflstr` (offsets `0x4cc95f..0x4cc98f`), but **no literal numeric defaults for
  `d1`/`d2` or a separate frost blurRadius were found in code** — they are likely derived from
  `MTMaterial` recipe values / geometry at runtime. **`d1`, `d2`, `FrostConfiguration.blurRadius`:
  UNCERTAIN** (do not fabricate; recipe blurRadius = 30 is the only firm value).

**AppDrawerGreetingView / GreetingViewModel / HeaderView:**
- Source-file boundaries (from file-path string xrefs in `charc_files_xrefs.txt`):
  `AppDrawerGreetingViewModel.swift` refs at `0x2545400fc`, `0x2545415b8`;
  `AppDrawerHeaderView.swift` ref at `0x254544bb4`; `AppDrawerGreetingView.swift` task string referenced
  at `0x254538c4c`; `AppDrawerSandwichSliceView.swift` ref at `0x25454f048`; StyleEditorView at
  `0x2545513f0`.
- Greeting/header view layout constants recovered:
  - `FUN_254544370` (`0x254544370`..`0x25454468c`): SwiftUI layout structs (`_PaddingLayout`-like
    5-field structs) from literal pools `0x254621ac0/28` = **14.0, 46.0** and `0x254624040/48` =
    **20.0, 46.0**; plus **1.0** at `0x254544554`; `0x25805c190` modifier call at `0x254544428` [EXACT].
  - `FUN_25454468c` (`0x25454468c`, 2584 bytes): **5.0** and **1.0** (`0x254544cb4`, `0x254544dfc`)
    [EXACT]. Likely greeting/header card chrome dimensions (5pt/1pt) — exact role [UNCERTAIN].
  - Adjacent animation/scale functions in the same block:
    - `FUN_254544348`: `spring(0.5, 1.0, 0)` [EXACT]
    - `FUN_254539654`: **0.93**; `FUN_2545396b0`: **0.93**, **-0.07**, **1.0** (greeting/header hide/show
      scale 0.93 + offset -0.07) [EXACT]
    - `FUN_25453ab30`: **0.4, 1.0, 0.25, 0.6** [EXACT]
    - `FUN_25453cfb0`: **5.0**; `FUN_25453e0d4`: **0.3**; `FUN_25453e10c`: **18.0** font size for
      symbol/label; `FUN_25453e258`: **0.5** [EXACT]
    - `FUN_25453946c`: tuple `(1.0, 344.0, 37.0)`; `FUN_254539494`: `(2.0, 470.0, 34.0)` passed to
      helper `0x2545394b8` with globals `0x26c239550/570` — likely gesture/transition geometry descriptors
      (sizes 344×37 / 470×34) [EXACT values; semantic role UNCERTAIN].
- Greeting strings / localizations unchanged from FRAMEWORKS.md §5.1.

**AppDrawerStyleEditorView (`0x2545513f0 .. 0x25455cf24`):**
- `FUN_254551738`: **29.0, 20.0** (`0x254551b8c`, `0x254551ec0`) — control height/padding [EXACT]
- `FUN_254551f2c`: **0.25, -0.25, 0.75, 5.0, 1.0** (`0x254552280..`) — tab/selection animation geometry [EXACT]
- `FUN_2545543c4`: **300.0** (`0x2545546d4`) — sheet width/offset [EXACT]
- `FUN_254555c2c`: **0.45, 0.5, 1.0, ±0.3333** [EXACT]
- `FUN_254555e14`: **0.45, 0.75, 0.25, 1.0** [EXACT]
- `FUN_254555f04`: **0.01, 1.0, ±0.3333, 0.5, 0.6667, 0.45, 6.0, 0.1667** [EXACT]
- `FUN_254556908`: **0.45, 1.0, 0.5, ±0.3333** [EXACT]
- `FUN_254557004`: **-36.0**; `FUN_254557154`: **5.0, 20.0, 46.0**; `FUN_254557c9c`: **2,3,4,8,-0.5,-36**;
  `FUN_254558a68`: **10.0**; `FUN_25455cb6c`: **0.6667, 0.45, 1.0** [EXACT]
- `FUN_254550d98/0f90/0fd8`: **0.12, 0.16, 0.1** (style editor swatch opacity / scale) [EXACT]
- Style editor tab/colorscheme strings: `DRAWER_STYLE_EDITOR_TAB_{DEFAULT,DARK,CLEAR,TINTED}` at
  `0x254699a30..a90`, colorschemes at `0x254699970..9d0` [SYM].

**Widget stack / widget radii:**
- `FUN_2544c0d38` (WidgetStackViewModel init path) at `0x2544c0d38`: calls scaling helper
  `FUN_2544831cc(208.0)` (`0x406a000000000000`) → stores result into `widgetRadius` (`DAT_26c2394e0`)
  and `widgetRadius + 4.16` into `expandedPlatterRadius` (`DAT_26c2394e8`; literal at `0x25461d6a8` =
  **4.159999999999997**) [EXACT formula].
- `FUN_2544831cc` (at `0x2544831cc`): scaling helper; reads a geometry/environment scale and returns
  `value * (available / reference)` using `fdiv`/`fmul`; exact reference denominator is read from a
  SwiftUI geometry value, not a literal [DECOMP partial, UNCERTAIN denominator].
- `WidgetStackView`/`WidgetStackEditingView` constants:
  - **208.0** and **216.32** (`0x406b0a3d70a3d70a`, literal at `0x25461d6b0`) selected by editing flags
    at `0x2544b79d8..0x2544b79f4` and `0x2544c00d4`; **70.0** (`0x4051800000000000`) in the alternate
    editing branch at `0x25448f8c0`/`0x25448f96c`/`0x2544902b0`; then `+ 4.16` (`0x25461d6a8`)
    [EXACT constants; branch semantics INFER].
  - `FUN_2544bfc5c` / `FUN_2544c0d38` (WidgetStackView/ViewModel) also contain 208-scaled values.
- WidgetView / Carousel widget radii: no additional distinct literal defaults found; they consume the
  same scaled 208/216.32 values [UNCERTAIN for per-widget radii].

**AppDrawerViewModel / AppDrawerView constants & states:**
- `AppDrawerView` (`0x254562f78..`): `FUN_2545643ec` uses **0.5 / 1.0** (`0x25456485c/60`) [EXACT].
- `AppDrawerViewModel` (`0x25456f550..0x254577ca0`):
  - `FUN_25456a3e4`: **1.0, 0.5, 0.25** (rubber-band / projection)
  - `FUN_25456a854`: **1.0, 0.25, 0.5** (interactive update)
  - `FUN_25456e0ac`: `spring(0.5, 1.1, 0)` [EXACT]
  - `FUN_254573778`: **25.0 + 0.1** (overscroll settle)
  - `FUN_254575a44` / `FUN_254576a7c`: **208.0**, **1.0**, and metrics 80/108/20/38 (creates stack/grid
    view models).
- States & logs (from `__swift5_reflstr` / oslog strings; addresses in `charc_files_xrefs`):
  - `AppDrawerViewModel.State`: `{dismissed(AppDrawerDismissalReason), initial, presenting, presented}`
  - `AppDrawerDismissalReason`: `{cancelledShow, pullToDismiss, homeAffordance, system}`
  - Logs: `"App drawer dismissal timer started {reason=occluded_by_app_switcher}"` / `"... cancelled"`
    at `0x2542d4364` / `0x2542d448c`; `"AppDrawer:Presentation"` refs at `0x25456f918/25456febc/25457067c`;
    `"AppDrawer:Dismiss"` at `0x25456bed0/25456e964`; `"AppDrawer:DismissCommitted"` at `0x2545684f8/
    2545741f0`; `"Grid editing started/ended"` at `0x25436d210/0x25436dc40`; `"Scroll dismiss ended
    {comp=content_model projected_end=%f velocity_y=%f commit=%{bool}d}"` at `0x254568348` [SYM].
  - `AppDrawerViewModel.ActiveSheet {widgetGallery, widgetConfiguration}`; `Grid editing` states.
- `Navigation` note: `AppDrawerViewModel` methods call `AppDrawerTransition.Model` via
  `func_0x2580555c0` observation registrar; fields named `_contentIsOffscreen`, `_interactivePresentation`,
  `_interactiveDismiss`, `_interactiveScrollDismiss`, `_overscroll`, `_frozenVariant`,
  `_dismissState` (reflstr indices 1329-1335) [SYM].

**Gesture / system constants:**
- `ControlCenterPresentationGestureThreshold` default **0.1** (`0x3fb999999999999a`) registered in
  `FUN_25424651c` at `0x254246640..0x254246654` (key length 0x29 = 41 chars) [EXACT].
- SpringBoardHome strings `Long Press To Edit Duration` (`0x25d3eb696`; ObjC setting
  `-[SBHIconEditingSettings longPressToEditDuration]` @ `0x25d0b7960`), `Minimum Translation Fraction
  for Swipe To Dismiss` (`0x25d3f3e91`; `-[SBHAppLibrarySettings minimumTranslationFractionForSwipeToDismiss]`
  @ `0x25d19bacc`), `Short Swipe Max % Expected Velocity` (`0x25d3f48ef`;
  `-[SBHHomePullToSearchSettings shortSwipeMaximumPercentageOfExpectedVelocity]` @ `0x25d19ec34`) exist
  in `RE/dsc/SpringBoardHome`. The surrounding code (`0x25d0b6f00`+, `0x25d19b700`+) is the Settings UI
  row builder and only exposes slider *ranges* (e.g. 0…2, 0…1, 0…100), so the actual numeric defaults
  were not recovered here. **UNCERTAIN** (they are stored in the settings objects' default registration,
  not in Charcuterie). Charcuterie's `ControlCenterPresentationGestureThreshold = 0.1` is the only exact
  gesture-fraction default recovered.

### 1.6 App Drawer 544×544 pt implementation numbers (derived, high confidence)

Stage: **544 × 544 pt** (1088×1088 px @2x; corner radius 86 pt from earlier RE). For a drawer on this stage:

| Parameter | Recovered value | Confidence |
|---|---:|---|
| Grid columns (`gridWidth`) | **4** | EXACT (`0x2543427f8`) |
| Grid rows (`gridHeight`) | **unbounded (`Int.max`)** — scrolls | EXACT |
| Element/cell size | **80 × 108 pt** | EXACT |
| Horizontal spacing | **38 pt** → pitch **118 pt** | EXACT |
| Vertical spacing | **20 pt** → pitch **128 pt** | EXACT |
| Grid content width (4 cols) | **460 pt** (`4*80+3*38+26`; 26 pt extra) | FORMULA (`0x254334140`) |
| Row *r* Y position (top of row) | `r * 128 pt` (element y = row*128) | FORMULA (pitch 128 at `0x25431f454`) |
| Default element count | **18** (2 stacks + 16 app/widget placeholders) | count EXACT; composition partly INFER |
| Drag target mapping | x: `(tx+40)/99`, y: `(ty+54)/118` | FORMULA (`0x25431fe0c`) |
| Label font size | dynamic-type mapped **14/15/17/18/19/21 pt** | constants EXACT (`0x2543301a8`) |
| ElementView springs | `(0.65, 1.024695)`, `(0.3, 1.021555)`; opacity/blend 0.2 | constants EXACT |
| GridView overlay spring | `(0.85, 0.5)` | constants EXACT |
| Widget stack reference diameter | **208 pt** scaled; `widgetRadius = scale(208)`; `expandedPlatterRadius = widgetRadius + 4.16` | FORMULA (`0x2544c0d38`) |
| Widget editing alternate | **70 pt** or **216.32 pt** depending branch | constants EXACT; branch INFER |
| AppDrawer background | material `appDrawerBackground`: blur **30**, zoom **0.05**, backdropScale 1 | DATA |
| Background animation | spring `(0.15, 0.85, 0.25)`; spring `(0.5, 1.1, 0)`; progress ×0.33 | constants EXACT |
| Scroll-dismiss | velocity projection **0.25 s**, commit at projected end **≥ 120 pt** | FORMULA (`0x2545678fc`) |
| Interactive overscroll | velocity projection **0.25 s**, rubber-band half-span; settle offset **25 pt + 0.1×span** | FORMULA (`0x25456a854`, `0x254573778`) |
| Transition progress threshold | **0.5** (`model+0xa8 <= 0.5`) | EXACT const (`0x2543b185c`) |
| Transition progress scale/offset | `/100` → scale `1-0.008p`, y `+0.01p`; `/60` → scale `1-0.015p`; y offset up to **-20 pt** (`/40`) or **-5 pt** (`/25`) | EXACT constants + FORMULA |
| Transition corner radius branch | **12.0 pt** or 0.0 | EXACT const (`0x2543b2db8`) |
| Transition springs | table in §1.4 (0.24/1.0, 0.15/0.85, 0.35/0.65, 0.42/0.95, 0.33/0.76, 0.5/1.1, 0.15/0.86) | EXACT |
| Greeting/Header layout structs | **14, 46, 20, 46** (pools), **5.0, 1.0**, hide/show scale **0.93 / -0.07** | constants EXACT; role partly INFER |
| Style editor sheet | **300.0**; row metrics **29/20**; offsets **-36**, **5/20/46**, **10**; springs `0.45/..`, `0.6667/0.45/1` | constants EXACT |
| ControlCenter gesture threshold | **0.1** | EXACT (`0x25424651c`) |
| Icon size / icon corner radius | **NOT recovered as literal defaults**; passed via rendering/element config; label font 14–21; see §2 | UNCERTAIN |
| Frost blurRadius/d1/d2 | **d1/d2 UNCERTAIN**; material blurRadius **30** | DATA + UNCERTAIN |

---

## 2. RushmoreFramework — Face Switcher

### 2.1 `FaceSwitcherZoomMode` — cases and mapping (all EXACT from code)

The enum's case order is confirmed by `__swift5_reflstr` strings (`viewing`, `interactive`, `switcher`,
`editor` at file offsets `0x1033d7/df/eb/f4`) and the switch/compare code:
`viewing = 0`, `interactive = 1`, `switcher = 2`, `editor = 3`.

Getters in the block `0x25a2fa8d8 .. 0x25a2fae34` (all functions named by Ghidra as
`FaceSwitcherZoomMode.<prop>.getter`):

| Property / function | Address | Mapping |
|---|---|---|
| `scale` | `0x25a2fa8d8` | raw `< 2` (viewing, interactive) → **1.0**; raw `>= 2` (switcher, editor) → **0.643** (literal `0x25a37c310` = 0.643) |
| `activeEditorScale` | `0x25a2fa9b8` | raw `< 2` → **0.5919117647058824** (`0x25a37f3a8`); raw `>= 2` → **0.9205470679718233** (`0x25a37f3a0`) |
| `absoluteEditorScale` | `0x25a2fa9dc` | constant **0.5919117647058824** (`0x25a37f388` = 161/272 = 644/1088) |
| `isScaledForEditing` | `0x25a2fa8f4` | raw `> 1` (switcher, editor) → true; viewing/interactive → false |
| `isIdle` | `0x25a2fa8f4` (Ghidra name; logic same helper) | raw `> 1` |
| `isFaceInteractionEnabled` | `0x25a2fa904` | raw `== 0` (viewing) → true |
| `zoomInAnimation` | `0x25a2faa0c` (cache `0x26c7490d8`) | spring(response **0.33**, dampingFraction **0.875**, blend 0) (closure `0x25a2d5000`) |
| `zoomOutAnimation` | `0x25a2fa9e8` (cache `0x26c7490e8`) | spring(response **0.45**, dampingFraction **0.875**, blend 0) (closure `0x25a2d5054`) |
| `zoomAnimation(to:)` | `0x25a2fa914` | if target raw == 0 (viewing) → `zoomOutAnimation`; else → `zoomInAnimation` |
| `peekDelay` | `0x25a2faa30` | UserDefaults double `FaceSwitcherPeekOpacityDelay`, fallback **0.15** s |
| `peekingFaceOpacityAnimation` | `0x25a2faac0` | UserDefaults durations/bounce; default **response 0.8**, dampingFraction `bounce > 0 ? 1 - min(bounce,1) : 1.0` (default bounce 0 → damping 1.0) |
| `peekAnimation(peekingFacesVisible:)` | `0x25a2fabd8` | uses peekingFaceOpacityAnimation; if `peekingFacesVisible == true` adds `.delay(peekDelay)` (fallback 0.15 s) |
| `viewingModeSwipeMaxTravel` | `0x25a2fac98` | UserDefaults double `FaceSwitcherViewingSwipeMaxTravel`, fallback **100.0** pt |
| `viewingModeSnapBackAnimation` | `0x25a2fad24` | UserDefaults response (`...Response`, fallback **0.55**) and damping (`...Damping`, fallback **0.8**); `spring(response: 0.55, dampingFraction: 0.8, blend: 0)` |

**`FaceSwitcherViewModel` zoom behavior:**
- `setZoomMode` (`0x25a2d6bd8`): on change to raw **0 (viewing)**: `peekingFacesVisible = false`,
  `prepareFaceClipping()`, animate with **zoomOutAnimation** (0.45 / 0.875). For any other mode:
  if raw == **2 (switcher)** → `showAddFace = true`; `prepareFaceClipping()`; animate with
  **zoomInAnimation** (0.33 / 0.875). [DECOMP `rush_vm.c`]
- `applyZoomMode` (`0x25a2eb278`): if new mode != viewing and != current mode → `prepareFaceClipping()`.
- `isScaledForEditing` (`0x25a2d6714`, VM property): true when `isEditorPresentationRequested` is true,
  or (accepted/active face ID comparison in the generic optional compare path) — effectively editor /
  accepted-face mismatch state [DECOMP partly obscured by generic Optional compare].
- `prepareFaceClipping` (`0x25a2de08c`) / `resetFaceClipping` (`0x25a2ef168`): schedule async work when
  `requiresClipping` toggles.
- `FaceSwitcherDomain` (`0x25a353758..0x25a35398c`): `domainGroupName` = **"Rushmore"** (bytes
  `52 75 73 68 6d 6f 72 65`), `domainName` = **"Switcher"** (bytes `53 77 69 74 63 68 65 72`),
  `rootSettingsClass` = `RushmorePrototypeSettings`; `rootSettings` returns the PTDomain root settings.
- `RushmorePrototypeSettings.editorZoomModeScale` (`get/set` at `0x25a353a1c`/`0x25a353aac`): stored
  Double ivar at offset 48; default written in initializer at `0x25a353d48` / `0x25a353db0` =
  bits `0x3fe55c28f5c28f5c` = **0.6675** [EXACT]. The debug HUD (`0x25a353e2c..`) shows SwiftUI slider
  labelled **"Book Mode Editing Scale"** bound to key **"editorZoomModeScale"**.

### 2.2 `FaceSwitcherViewModel` / `Constants` numeric defaults

All from `/tmp/rush_batch1.c` / `rush_consts.c`; `Constants` getters at `0x25a2d4ee4..0x25a2d6178`:

| Constant / getter | Value | Evidence |
|---|---|---|
| `Constants.zoomScale` (`0x25a2d4f40`) | **0.643** | literal `0x25a37c310` |
| `Constants.titleTopPadding` (`0x25a2d4f90`) | **50.0 pt** | `mov x8,#0x4049000000000000` |
| `Constants.titleFont` (`0x25a2d4fdc`, closure `0x25a2d4f9c`) | SwiftUI Font built from `Font.system`-style APIs (no numeric literal in closure; likely semantic text style/bold) | numeric size **UNCERTAIN** |
| `Constants.zoomInAnimation` (`0x25a2d5030`, closure `0x25a2d5000`) | `spring(response: **0.33**, dampingFraction: **0.875**, blend: 0)` | literals `0x25a37e7f8`=0.33, `fmov 0.875` |
| `Constants.zoomOutAnimation` (`0x25a2d5084`, closure `0x25a2d5054`) | `spring(response: **0.45**, dampingFraction: **0.875**, blend: 0)` | `0x25a37e800`=0.45 |
| `Constants.customizeSpring` (`0x25a2d50fc`, closure `0x25a2d50a8`) | spring/Spring built with `d0 = 0.5`, `d1 = 0` (call `0x26006a540`) | **0.5** constant |
| `Constants.customizeAnimation` (`0x25a2d5264`) | derived from customizeSpring | — |
| `Constants.faceDeletionAnimation` (`0x25a2d52bc`, closure `0x25a2d5288`) | `spring(response: **0.35**, dampingFraction: **1.0**, blend: 0)` | literal `0x3fd6666666666666` |
| `Constants.scrollTargetVisibilityThreshold` (`0x25a2d52e0`) | **0.001** | literal `0x25a37df08` |
| `Constants.faceBorderWidth` (`0x25a2d52ec`) | **4.0 pt** | `fmov d0,#4.0` |
| `Constants.extraEditorDelay` (`0x25a2d5564`) | **0.6 s** | `fmov d0,#0.6` |
| `Constants.buttonEdgePadding` (`0x25a2d5574`) | **28.0 pt** | `fmov d0,#28.0` |
| `Constants.maximumDynamicTypeSize` (`0x25a2d5374`) | dynamic type cap (runtime value) | — |
| `Constants.customizeButtonSize` (`0x25a2d5ff4`) | **184.0 × 54.0 pt** | `0x4067…`, `0x404b…` |
| `Constants.roundButtonSizeRegular` (`0x25a2d6008`) | **54.0 × 54.0 pt** | `0x404b…` both dims |
| `Constants.roundButtonSizeLarge` (`0x25a2d6018`) | **92.0 × 92.0 pt** | `0x4057…` both dims |
| `Constants.roundButtonFontRegular` (`0x25a2d5e50`, closure `0x25a2d5e40`) | system font size **20.0** | `fmov d0,#20.0` |
| `Constants.roundButtonFontLarge` (`0x25a2d5f70`, closure `0x25a2d5e74`) | system font size **40.0** | `fmov d0,#40.0` |
| `Constants.customizeButtonFont` (`0x25a2d5e1c`, closure `0x25a2d5c34`) | UIFontMetrics/dynamic font; no literal | size **UNCERTAIN** |
| `Constants.extensionInstanceDebounceTimeout` (`0x25a2d6060`) | **15 s** (`0xd02ab486cedc0000` = 15e18 attoseconds) | exact |
| `Constants.launchRevealTimeout` (`0x25a2d6074`) | **15 s** | same |
| `Constants.launchSpinnerDelay` (`0x25a2d6088`) | **2 s** (`0x1bc16d674ec80000` = 2e18) | exact |
| `Constants.contentReadyTimeout` (`0x25a2d609c`) | **2 s** | same |
| `Constants.blankPosterRevealTimeout` (`0x25a2d60b0`) | **5 s** (`0x4563918244f40000` = 5e18) | exact |
| `Constants.portalTransitionTimeout` (`0x25a2d60d4`) | **5 s** | same |
| `Constants.contentReadyFadeDuration` (`0x25a2d60c4`) | **0.3 s** | exact |
| `Constants.maxResidentFaces` (`0x25a2d60e8`) | **7** | exact |

**UserDefaults keys / defaults (RushmoreFramework):**

| Key | Default | Where read / computed | Evidence |
|---|---:|---|---|
| `FaceSwitcherPeekOpacityDelay` | **0.15 s** | `0x25a2faa30` (d0 fallback literals `0x3fc3333333333333`), re-read in `0x25a2fabd8` | EXACT |
| `FaceSwitcherPeekOpacityAnimationDuration` | **0.8 s** | `0x25a2faac0` (fallback literal `0x25a37f390` = 0.8) | EXACT |
| `FaceSwitcherPeekOpacityAnimationBounce` | **0.0** (converted to dampingFraction: `bounce > 0 ? 1 - min(bounce,1) : 1.0`) | `0x25a2faac0` | EXACT |
| `FaceSwitcherViewingSwipeMaxTravel` | **100.0 pt** | `0x25a2fac98` (`0x4059000000000000`) | EXACT |
| `FaceSwitcherViewingSwipeMaxSnapResponse` | **0.55 s** | `0x25a2fad24` (`0x25a37f398` = 0.55) | EXACT |
| `FaceSwitcherViewingSwipeMaxSnapDamping` | **0.8** (dampingFraction) | `0x25a2fad24` (`0x25a37f390` = 0.8) | EXACT |
| `FaceSwitcherZoomAnimationDuration` | **0.33 s** (hardcoded in `Constants.zoomInAnimation` closure `0x25a2d5000`; key string exists in key-name switch `0x25a2fae38`) | `0x25a2fae38` / `0x25a2d5000` | constants EXACT; key-override read path not found [UNCERTAIN] |
| `FaceSwitcherZoomAnimationBounce` | **0.125** (= 1 − 0.875 dampingFraction; same caveat) | `0x25a2d5000` | exact-derived |
| `FaceSwitcherZoomOutAnimationDuration` | **0.45 s** (`Constants.zoomOutAnimation`) | `0x25a2d5054` | exact |
| `FaceSwitcherZoomOutAnimationBounce` | **0.125** (1 − 0.875) | `0x25a2d5054` | exact-derived |
| `FaceSwitcherDebounceTimeout` | **15 s** | `0x25a2cbd08` (reads Int seconds; fallback 15e18 attoseconds) | EXACT |
| `FaceSwitcherWarmPoolMax` | **7** | `0x25a2f8f90`, `0x25a35821c`, `0x25a37a17c` (cmp >0 else 7) | EXACT |
| `FaceSwitcherPremountEnabled` | **true** by default (key absent → default premount config; explicit false → disabled config with 0 radii) | `PremountConfiguration.fromUserDefaults` `0x25a349ce8` | INFER (default absent path) |

**`PremountConfiguration` defaults** (`FUN_25a34abd8` initializer, `FUN_25a349ce8 fromUserDefaults`,
`FUN_25a34ac90` disabled initializer; constants in literal pools `0x25a381f70..0x25a381fa8`):
- `restingMountRadius` = **1** (`restingMountRadiusDefaultsKey` `FaceSwitcherRestingMountRadius`)
- `restingRenderRadius` = **0** (`FaceSwitcherRestingRenderRadius`)
- `intentMountRadius` = **2** (`FaceSwitcherIntentMountRadius`)
- `intentRenderRadius` = **2** (`FaceSwitcherIntentRenderRadius`)
- `launchMountRadius` = **2** (`FaceSwitcherLaunchMountRadius`)
- `launchRenderRadius` = **1** (`FaceSwitcherLaunchRenderRadius`)
- `launchWarmUpDuration` = **3 s** (`0x29a2241af62c0000` = 3e18 attoseconds; key
  `FaceSwitcherLaunchWarmUpDuration`, value converted seconds × 1e18)
- `premountCooldown` = **5 s** (`0x4563918244f40000` = 5e18 attoseconds; key
  `FaceSwitcherPremountCooldown`)
- Disabled config (`0x25a34ac90`): radii all 0 for resting/intent/launch (pool `0x25a381f70`={0,0} and
  zeros); durations from runtime calls `0x2600636c0` (not literal).
- `currentMountRadius` = `max(current, premountPhase-dependent radius)` (`0x25a2df7b8`).
- `currentRenderRadius` = `PremountConfiguration.renderRadius(phase)` (`0x25a2e5e24`).
- `FaceSwitcherWarmPoolMax` also caps WarmPool max size (default 7), matching `Constants.maxResidentFaces=7`.

**FaceSwitcher domain/settings:**
- Domain group **"Rushmore"**, domain **"Switcher"** (`0x25a353758`, `0x25a3537ac`), root settings
  `RushmorePrototypeSettings`, editable default `editorZoomModeScale = 0.6675`.

### 2.3 FaceSwitcher view / layout / `FaceClipShape` / `PanRevealView`

**Environment scales & `FaceClipShape`:**
- `EnvironmentValues.faceScale` default getter `$faceScale` at `0x25a2cf914` = **1.0**
  (`fmov d0,#1.0`) [EXACT].
- `EnvironmentValues.faceScaleWhereCornersAreSymmetric` getter `0x25a2cf928` = **0.643**
  (`ldr d0,[0x25a37c310]`, same `Constants.zoomScale`) [EXACT].
- `$faceScale` view modifier at `0x25a2cf998`: reads two environment scales (`faceScale` and
  `faceScaleWhereCornersAreSymmetric`) and multiplies them (`fmul d0, d8, d0` at `0x25a2cfa30`);
  the `FaceClipShape` modifier therefore scales the face by `faceScale * faceScaleWhereCornersAreSymmetric`
  (1.0 × 0.643 = **0.643** in symmetric-corner stage) [FORMULA].
- `get_faceScaleWhereCornersAreSymmetric` closure `0x25a2cfc1c`: computes `min(scale1, scale2)`
  (`fcmp d8,d0; fcsel d0,d0,d8,ls` at `0x25a2cfc78`) — picks the smaller of the two environment scales
  when the corners are symmetric [DECOMP].
- `FaceClipShape` fields (reflstr): `deviceCornerRadii: RectangleCornerRadii`, `requiresClipping: Bool`,
  `_faceScale`, `_faceScaleWhereCornersAreSymmetric`; view-modifier body calls
  `prepareFaceClipping`/`resetFaceClipping` on `FaceSwitcherViewModel`.
- 0.5919117647058824 (constant `0x25a37f388` = 161/272 = 644/1088) also appears in
  `FUN_25a339888` at `0x25a339a2c` (scene/window setup path using a scale) and as
  `absoluteEditorScale` (`0x25a2fa9dc`). Relation: `0.5919117647 = 0.643 × 0.920547068` [EXACT
  arithmetic]; the 0.920547068 factor is `activeEditorScale` in switcher/editor modes.

**FaceSwitcher view numeric constants (Ghidra names; see `rush_consts2.tsv`):**
- `FaceSwitcher.$get_body` (`0x25a2fb674`): **0.98** vs **1.0** multiplier at `0x25a2fc0c4`
  (`ldr d0,[0x25a37c308]=0.98; fmov d1,#1.0; fcsel; fmul`) — inactive card opacity/scale factor
  [EXACT const, INFER role].
- `Constants.backgroundColor` (`0x25a2d4f6c`), `addFaceBackgroundColor`, delete colors: runtime colors
  (RGB components not decoded here).
- Launch confirmation badge `FUN_25a3095c0` (`0x25a3095c0..0x25a30a118`), string
  `"launch-confirmation-badge"` at `0x25a30a0c4`:
  - font size **16.0** (`0x25a309a88`, call `0x260062070`) [EXACT]
  - corner radius / inset style values **16.0** and **12.0** passed to `0x260061150` at
    `0x25a309c94` / `0x25a309d48` [EXACT constants, INFER shape corner radii]
  - `0.643`/`12`/`16` constants in the same function per `rush_consts2.tsv` [EXACT].
- Launch confirmation pill `FUN_25a310618` (`0x25a310618`): `fmov d0, #52.0` × scale at `0x25a310724`
  and `fmov d0, #40.0` × scale at `0x25a310778` passed to shape/radius builder `0x260061150` — top/bottom
  pill corner radii (52 × displayScale, 40 × displayScale) [EXACT constants, INFER corner semantics].
- `FUN_25a311434` (`0x25a311434`, `PanRevealGlyphModifier` helper):
  - computes `d0 - 26.0` (`fmov d1,#-26.0` at `0x25a3114bc`) and compares `< threshold` [EXACT 26.0
    gap/threshold]; caller `FUN_25a311b54` uses its boolean to choose **2.0 vs 0.0** (`0x25a3122e4`)
    as a blur/offset amount for the reveal glyph [EXACT constants, INFER role].
  - `FUN_25a3114f8` (subsequent camera/reveal renderer) uses constants 2.0 / 1.0 / 0.0.
- `FUN_25a3105d4` / `FUN_25a310618`: **52.0 / 40.0** above.
- `FUN_25a339888` (scene/window setup): uses **0.5919117647** scale literal (`0x25a37f388`) and a global
  default scale.
- FaceSwitcher card/title gaps: no explicit numeric card width/height constants were located; card
  geometry is derived from GeometryReader/proxy bounds and `0.98`/`0.95`/`0.75` factors. Title top
  padding **50.0** (`0x25a2d4f90`), button edge padding **28.0** (`0x25a2d5574`), button sizes
  184×54 / 54×54 / 92×92 (§2.2). Any exact per-face card size is **UNCERTAIN** (computed from stage).
- `PanRevealViewProgress` preference key default getter `get_defaultValue` (`0x25a30f5e0`) returns
  **0.0**; no further literal threshold inside `PanRevealView` body was found besides the **26.0 pt**
  glyph gap and **2.0/0.0** reveal value above. Treat any other PanReveal threshold as **UNCERTAIN**.

### 2.4 Rushmore 544×544 pt implementation numbers

| Parameter | Recovered value | Confidence |
|---|---:|---|
| Switcher zoom-out final scale (viewing/interactive) | **1.0** | EXACT (`0x25a2fa8d8`) |
| Switcher/editor stage zoom scale | **0.643** | EXACT (`0x25a37c310`) |
| Active editor scale (viewing/interactive) | **0.5919117647** (= 161/272) | EXACT (`0x25a37f3a8`, `0x25a37f388`) |
| Active editor scale (switcher/editor) | **0.920547068** (= 0.5919117647 / 0.643) | EXACT (`0x25a37f3a0`) |
| Symmetric-corner face scale | **0.643** (multiplies environment faceScale 1.0) | EXACT (`0x25a2cf928`) |
| Zoom-in spring | response **0.33 s**, dampingFraction **0.875** (bounce 0.125) | EXACT |
| Zoom-out spring | response **0.45 s**, dampingFraction **0.875** (bounce 0.125) | EXACT |
| Peek opacity delay | **0.15 s** | EXACT |
| Peek opacity animation | response **0.8 s**, dampingFraction **1.0** (default bounce 0) | EXACT |
| Viewing swipe max travel | **100 pt** | EXACT |
| Viewing snap-back spring | response **0.55 s**, dampingFraction **0.8** | EXACT |
| Debounce timeout | **15 s** | EXACT |
| Warm pool max / max resident faces | **7** | EXACT |
| Premount radii (resting mount/render, intent mount/render, launch mount/render) | **1 / 0, 2 / 2, 2 / 1** | EXACT |
| Premount launch warm-up / cooldown | **3 s / 5 s** | EXACT |
| Title top padding | **50 pt** | EXACT |
| Button edge padding | **28 pt** | EXACT |
| Customize button size / round regular / round large | **184×54 / 54×54 / 92×92 pt** | EXACT |
| Round button font sizes | **20 pt** regular, **40 pt** large | EXACT |
| Extra editor delay | **0.6 s** | EXACT |
| Face border width | **4 pt** | EXACT |
| Scroll target visibility threshold | **0.001** | EXACT |
| Face deletion spring | response **0.35 s**, dampingFraction **1.0** | EXACT |
| Editor "Book Mode" zoom scale default | **0.6675** | EXACT (`0x25a353d48`) |
| Face inactive-card multiplier | **0.98** | EXACT (`0x25a37c308`) |
| Launch confirmation badge font / corner values | **16 pt**, **16 / 12** | EXACT constants |
| Launch confirmation pill corner refs | **52 / 40** (× displayScale) | EXACT constants |
| PanReveal glyph margin / reveal amount | **26 pt**, **2.0 / 0.0** | EXACT constants |
| Garden/other view constants | 0.95 (`0x25a2ff300`), 0.75/0.98/1.0 (`0x25a300b40`), 10.0/0.5 (`0x25a300d38`), 16.0/12.0 (`0x25a3095c0`), -26.0 (`0x25a310618` area), 0.4/0.6 (`0x25a307eec..f80`), 0.7 (`0x25a30a220`) | constants EXACT; semantics partly UNCERTAIN |

---

## 3. Confidence / gaps summary

- **Exact & directly verified**: AppDrawer grid metrics (4 cols, unbounded rows, 80×108, h-gap 38,
  v-gap 20, 26 pt extra width, 118×128 pitch, 99/118/40/54 drag mapping); AppDrawer transition springs and
  progress formulas/thresholds (0.5 progress, 120 pt scroll dismiss with 0.25 s projection, 100/60
  normalization with 0.008/0.015/0.01, -20/-5/-26 offsets, 12 pt radius branch); AppDrawerContentView
  and StyleEditor numbers listed above; ControlCenter gesture threshold 0.1; Rushmore all listed
  Constants, UserDefaults fallbacks, premount defaults, FaceSwitcherZoomMode mappings, `editorZoomModeScale`
  0.6675, FaceSwitcher springs/sizes/paddings and badge/pill/reveal constants.
- **Explicitly uncertain / not found as literals**:
  - AppDrawer icon size & icon/element corner-radius literal defaults (passed via configuration /
    rendering parameters; no standalone literal found in Charcuterie's AppDrawer functions). ElementView
    cell is 80×108; label dynamic type sizes 14–21; `elementCornerRadius` field exists on
    `AppDrawerGrid.Model` / rendering store but value not recovered.
  - `AppDrawerGlassMaterialProvider.FrostConfiguration` `blurRadius`, `distances.d1`, `distances.d2`
    (only material recipe blurRadius **30**, zoom 0.05 firm; d1/d2 likely runtime/derived).
  - `AppDrawerGreetingView` / `AppDrawerHeaderView` exact text font sizes and full frame layout
    (layout structs 14/46/20/46, 5/1, scale 0.93/-0.07 recovered; SwiftUI text styles have no numeric literals).
  - `FaceSwitcher` exact card sizes/gaps and title font size (titleTopPadding 50, buttonEdgePadding 28,
    button sizes 184×54 etc are exact; title font has no numeric literal).
  - Exact `PanRevealView` progress thresholds beyond the 26 pt glyph-gap comparison and 2.0/0.0 reveal
    value; `FaceClipShape` full corner-radius formula beyond `faceScale = 1.0` ×
    `faceScaleWhereCornersAreSymmetric = 0.643` and min() selection.
  - SpringBoardHome `Long Press To Edit Duration`, `Minimum Translation Fraction for Swipe To Dismiss`,
    `Short Swipe Max % Expected Velocity` numeric defaults: keys/settings selectors confirmed
    (`0x25d0b7960`, `0x25d19bacc`, `0x25d19ec34`); actual defaults live in SBH settings initialization
    and were not extracted here; adjacent code only showed Settings slider ranges (0…2, 0…1, 0…100).
  - `FaceSwitcherZoomAnimationDuration/Bounce/...` UserDefaults keys exist (key-name switch
    `0x25a2fae38`), but the observed animation values come from hardcoded `Constants` closures (0.33/0.875,
    0.45/0.875); the defaults-override read path was not located (could be dead/debug-only or read via a
    generic defaults wrapper).
  - `AppDrawerGrid.DefaultElements.Constants` values and exact 18-element recipe were only partly decoded
    (element struct init is fully decompiled in `charc_b1.c`; async `defaultElements()` body resumes via
    Swift async stubs not followed by Ghidra).

All evidence files and decompiled C are in `RE/analysis/decompiled/{charcuterie,rushmore}/`.
