# Apple HomeView OS 27.3 (`24V669`) — Metal Shader Reverse-Engineering Report

Ground-truth recovery from compiled AIR (LLVM bitcode) embedded in the firmware's `.metallib` files.
Everything here is extracted from the firmware image mounted at
`$HV=/private/var/folders/k8/m588kyfj1k1ggvqxtfdp9_1w0000gp/T/opencode/hv-os`.

Companion artifacts (all under `RE/analysis/shaders/`):

| Path | Contents |
|---|---|
| `recovered_quartzcore_glass.metal` | Ready-to-use Metal implementation of the QuartzCore glass pipeline (exact uniform structs, SDF, refraction, shadow, ring shadow, highlight, edge bleed, aberration, foreground, blur, brim/rim/outline) |
| `recovered_materialtimekit.metal` | Ready-to-use SwiftUI-stitchable MaterialTimeKit glass-material functions |
| `recovered_misc.metal` | Ready-to-use HACU spectrum, IconRendering glassHighlight, ResponsiveArt fluid kernels, Siri fluidDots; Cerberus render/composite/quad kernels (noise snoise body only stubbed — see `ir/Cerberus_default__generate_noise_kernel.ll`) |
| `ir/*.ll` | Selected raw AIR LLVM IR (116 modules, 2.8 MB) |
| `pseudo/*.txt` | Readable pseudo-C translation of every selected `.ll` (116 files) |
| `uniforms_and_entries.txt` / `.md` | Exact entry-point metadata, sampler constants, struct field names/offsets/types for every selected module |
| `metallib_ir_inventory.json` | All 32 extracted metallibs → 849 entry modules, sizes, function lists |
| `tools/` | `extract_ir.py`, `ir2pseudo.py`, `entrymeta.py` (reproducible pipeline; requires `pip install llvmlite==0.50.0`, LLVM 22) |

---

## 1. Method — how the real AIR was recovered

1. `.metallib` files on tvOS 27.3 are **not** plain LLVM bitcode. Most are the tagged-TLV `MTLB` container
   (`magic "MTLB"`, version `1.2`, TLV tags `NAME`, `TYPE`, `HASH`, `OFFT`, `VERS`, `MDSZ`, `RFLT`, `HDYN`,
   `RLST`, `UUID`, `CNST`, `ENDT`) followed by per-function bitcode blobs wrapped in the standard Apple
   bitcode wrapper (`0x0B17C0DE` LE = `de c0 17 0b`). The wrapper's `offset` (0x14) and `size` locate a
   standard `BC C0 DE` LLVM bitcode stream containing the full, optimized LLVM IR for that function
   (including inlined helper functions and `!air.*` metadata).
2. `QuartzCore.framework/default.metallib` is a 2-slice fat archive (`CAFEBABE`): slice 1 is an `MTLB`
   AIR container, slice 2 is a Mach-O containing the device GPU binaries. The AIR slice contains 249 modules.
3. `llvmlite 0.50.0` (LLVM 22.1) parses Apple's AIR bitcode (`target triple = "air64_v29-apple-tvos27.3.0"`,
   `Apple metal version 32023.925 (metalfe-32023.925.12)`) directly. `extract_ir.py` scans wrappers,
   parses with LLVM 22, and writes textual IR using `source_filename` as the entry-point name.
4. Structured reflection is in LLVM metadata (`!air.fragment` / `!air.kernel` / `!air.visible`, and
   `!"air.struct_type_info"` inside `air.buffer` argument metadata), not in a `__GPU_METADATA` section.
   This gives exact field names, types, byte offsets, buffer indices, sampler states, and generated
   fragment inputs.
5. There was no `metal`/`metallib` compiler on the host (only Command Line Tools without Metal toolchain),
   so the recovered `.metal` files are hand-translated from IR and not compiled here; the raw IR + pseudo-C
   are provided for verification.

Extracted libraries (32; 849 modules total): QuartzCore (249), CoreMaterial3D (191), RenderBox (109),
SoundScapesVFXScenes (39), SiriUICore default/archive (32/37), WeatherUI default (26), ResponsiveArt
Patchwork/Setup (22/21/12/10), IconRendering (14), Setup (13), MediaCoreUI (12), DimensionalAnalog (9),
SetupAssistantSupportUI (6), Cerberus (5), WeatherUI ForegroundEffect (5), MaterialTimeKit (4),
DesignLibrary default/SiriWaveArchive (2/3), HomeAccessoryControlUI (2), SiriSetup (2),
HeadBoardIconRendering (2), PhotosSwiftUICore (10), SiriSharedUI (3), ClockKitUI (3),
PhotosensitivityProcessing (4), CoreUI (1), TextAnimationSupport (1), etc.

---

## 2. QuartzCore — the real Liquid Glass pipeline

File: `System/Library/Frameworks/QuartzCore.framework/default.metallib` (fat slice 1, `MTLB`).
The glass shaders are CA's `CA::OGL::Metal` "uber" family. Each entry point is a template instantiation
over three booleans (letter suffixes `e` = edge bleed, `r` = dual-zone refraction + multi-level blur,
`c` = highlight + blur-fill; `all` = `<true,true,true>`, `minimal` = `<false,false,false>`), and two
precision variants: `lpf` (float, color matrices stored half4, scalars float) and `lph` (half color
pipeline; uniform struct scalar tail from offset 160 onward is `half`, so the uniform struct shrinks
from 320 to 240 bytes).

Key entry points (full list in `metallib_ir_inventory.json`):

- `glass_background_sdf_all_lpf/lph` — computes SDF in-shader from `sdf_uv`; fragment args:
  `position float4`, `sdf_uv float2 [[stage_in]]`, `src_uv float2 [[stage_in]]`,
  `source_texture texture2d<float|half> [[texture(3)]]`, `u GlassBackgroundUniformsSdf [[buffer(1)]] (368 B)`,
  `u_ext GlassBackgroundUniformsExt [[buffer(9)]] (28 B)`, `edr_scale float|half [[buffer(6)]]`.
- `glass_background_all_lpf/lph` — SDF precomputed into `sdf_texture [[texture(4)]]` sampled at
  `texcoord1` (SDF texture: `r = distance`, `gb` gradient, `a = alpha/coverage`); `texcoord0` = source UV.
  Buffers: `u GlassBackgroundUniforms [[buffer(1)]]` (320 B), `u_ext [[buffer(9)]]`, `edr_scale [[buffer(6)]]`.
- `glass_background_sdf_{minimal,e,r,re,c,ce,cr}_lpf/lph` and `glass_background_{...}_lpf/lph` —
  feature-gated variants of the same `glass_background_base` template.
- `glass_foreground_lpf/lph` — foreground aberration/refraction layer. Args: `texcoord0` (src UV),
  `texcoord1` (SDF texture UV), `source_texture [[texture(3)]]`, `sdf_texture [[texture(4)]]`,
  `u GlassForegroundUniforms [[buffer(1)]]` (80 B), `edr_scale [[buffer(6)]]`.
- `glass_foreground_sdf_lpf/lph` — same with in-shader SDF (`sdf_uv`, `src_uv`, `GlassForegroundSdfUniforms` 128 B).
- `chromatic_aberration_lpf/lph` — 3-tap R/G/B screen shader.
- `chromatic_aberration_map_lpf/lph` — displacement-map driven 3-tap version.
- `brim_init_lpf/lph`, `brim_jump_lpf/lph`, `brim_outline_lpf/lph`, `rim_outline_lpf/lph`, `simple_rim_lpf/lph`,
  `sdf_gen_field_lpf/lph`, `sdf_gen_gradients_lpf/lph`.
- Blur/downsample family: `downsample_blur_2_frag`, `downsample_blur_4_frag`, `downsample_4_frag`,
  `downsample_6_frag`, `downsample_8_frag`, `narrow_blur_{7,11,15,19,23,27}_frag`, `single_pass_blur_3`,
  `resolve_blur_weight_frag`, `variable_blur_frag`, `variable_blur_downsample_frag`,
  `variable_blur_clamp_downsample_frag`, plus compute variants (`downsample_blur_2_compute`,
  `downsample_blur_4_compute`, `narrow_blur_*_compute(_final)`, `variable_blur_*_compute`,
  `compute_simd_blur_{5..27}`, `tile_simd_blur_*`, `tile_downsample_*`).

### 2.1 Exact uniform layouts (differ completely from `HVGlassUniforms`)

`GlassBackgroundUniformsSdf` = `{ SdfFragmentUniforms sdf @0; GlassBackgroundUniforms glass @48; }` (368 B).

**`SdfFragmentUniforms` (48 B)**

| off | type | field | meaning (from IR) |
|---|---|---|---|
| 0 | float4 | `arg` | `xy` half-extent; `z` SDF mode (int); `w` ellipse-gradient mix |
| 16 | float4 | `tr` | gradient transform matrix rows `xy`, `zw` |
| 32 | float4 | `arg2` | mode 4: `xy` circularBlend, `z` corner radius; mode >4: 4 per-corner radii |

**`GlassBackgroundUniforms` (lpf 320 B; lph 240 B — fields @160+ become `half`)**

| off | type | field | off | type | field |
|---|---|---|---|---|---|
| 0 | float4 | `displacement_mat` | 160 | float | `blur_alpha0` (lph half) |
| 16 | float | `inner_refraction_amount` | 164 | float | `blur_alpha1` |
| 20 | float | `inner_refraction_inv_height` | 168 | float | `blur_alpha2` |
| 24 | float | `outer_refraction_amount` | 172 | float | `blur_alpha3` |
| 28 | float | `outer_refraction_inv_height` | 176 | float | `blur_dist0` |
| 32 | float | `refraction_threshold0` | 180 | float | `blur_dist1` |
| 36 | float | `refraction_threshold1` | 184 | float | `blur_dist2` |
| 40 | float | `blur_radius` | 188 | float | `blur_dist3` |
| 44 | float | `edge_bleed_blur_radius` | 192 | float | `edge_bleed_dist0` |
| 48 | float | `edge_bleed_amount` | 196 | float | `edge_bleed_dist1` |
| 52 | float | `edge_bleed_inv_height` | 200 | float | `edge_bleed_opacity` |
| 56 | float | `shadow_amount` | 204 | float | `face_opacity` |
| 60 | float | `shadow_inv_height` | 208 | float2 | `bleed_darken` |
| 64 | float2 | `shadow_offset` | 216 | float | `shadow_dist_offset` |
| 72 | float | `shadow_blur_radius` | 220 | float | `shadow_opacity` |
| 76 | float | `shadow_inv_radius` | 224 | float | `refraction_opacity` |
| 80 | half4 | `face_cm0` | 228 | float | `holding_tone_opacity` |
| 88 | half4 | `face_cm1` | 232 | float | `sdr_shadow_dist0` |
| 96 | half4 | `face_cm2` | 236 | float | `sdr_shadow_inv` |
| 104 | half4 | `bleed_cm0` | 240 | float2 | `ring_shadow_offset` |
| 112 | half4 | `bleed_cm1` | 248 | float | `ring_shadow_stroke_width` |
| 120 | half4 | `bleed_cm2` | 252 | float | `ring_shadow_radius` |
| 128 | half4 | `shadow_cm0` | 256 | float | `ring_shadow_opacity` |
| 136 | half4 | `shadow_cm1` | 260 | float | `ring_shadow_mask` |
| 144 | half4 | `shadow_cm2` | 264 | float2 | `key_fill_highlight_dir` |
| 152 | float | `shadow_contribution` | 272 | float | `key_fill_highlight_height` |
| 156 | float | `shadow_face_opacity` | 276 | float | `key_fill_highlight_spread` |
| 280 | float | `key_fill_highlight_amount` | 284 | float | `key_fill_highlight_effect_offset` |
| 288 | float | `key_fill_highlight_color_bias` | 292 | float | `blur_fill_blur_radius` |
| 296 | float | `blur_fill_lighten_opacity` | 300 | float | `blur_fill_darken_opacity` |
| 304 | float | `blur_fill_normal_opacity` | 308 | float | `aberration_amount` |
| 312 | float2 | `aberration_dir` | | | |

**`GlassBackgroundUniformsExt` (28 B)** — buffer index 9:

`@0 float inv_aberration_height`, `@4 float aberration_offset`, `@8 float sdr_white_value`,
`@12 float clamp_limit`, `@16 float face_color_matrix_max_luma_complement`, `@20 bool preserve_hue`,
`@21 bool blur_fill_enabled`, `@22 bool stroke_mode`, `@23 bool highlight_extension`,
`@24 bool wants_highlight_bias_correction`.

**`GlassForegroundUniforms` (80 B, 72 used; lph same field types)**:
`@0 float4 displacement_mat`, `@16 float refraction_amount`, `@20 float inv_refraction_height`,
`@24 float refraction_offset`, `@28 float aberration_amount`, `@32 float inv_aberration_height`,
`@36 float aberration_offset`, `@40 float2 aberration_dir`, `@48 float edge_start`, `@52 float edge_end`,
`@56 float edge_opacity_start`, `@60 float edge_opacity_end`, `@64 float2 refraction_dir`.
`GlassForegroundSdfUniforms` = `{ SdfFragmentUniforms sdf @0; GlassForegroundUniforms glass @48; }` (128 B).

`ChromaticAberrationUniforms` (40 B): `@0 float2 r_offset`, `@8 g_offset`, `@16 b_offset`,
`@24 uv_min`, `@32 uv_max`.

`DownsampleBlurUniforms` (96 B): `@0 float2 offset[8]`, `@64 float4 weight[2]`.
`NarrowBlurUniforms` (112 B): `@0 float2 offset[8]`, `@64 float4 weight[2]`, `@96 float divide`.

`BrimInitUniforms` (4 B): `alpha_threshold`.
`BrimJumpUniforms` (12 B): `jump_dist, offset, alpha_threshold` (all float converted to uint/int in IR).
`BrimOutlineUniforms` (64 B): `rim_color float4 @0`, `border_color float4 @16`, `rim_width @32`,
`border_width @36`, `rim_soft @40`, `border_soft @44`, `alpha_threshold @48`, `offset @52` (+8 pad).
`RimOutlineUniforms` (32 B): `rim_color @0`, `rim_width @16`, `rim_soft @20`, `alpha_threshold @24`, `offset @28`.
`SimpleRimUniforms` (32 B): `color @0`, `width @16`, `inside @20`, `soft @24`.
`DisplacementMapUniforms` (32 B): `mat float4 @0`, `map_offset float2 @16`, pad float2.

### 2.2 Recovered algorithms (exact, `lpf`)

#### Supercircle SDF (`CA::OGL::Metal::ShaderUtils<float>::supercircle_sdf`)

Inputs: `p` (already sign-adjusted by caller), `halfExtent`, `radius`, `circularBlend (float2)`.
Returns `(signedDistance, grad.x, grad.y)`.

```
r = fabs(radius);  rExp = r * 1.528665;                 // 1.528665 = 0x3FF8756960000000
rEff = mix(rExp, r, max(circularBlend.x, circularBlend.y));
q    = p - halfExtent + float2(rExp);
a    = fabs(max(0, (p - halfExtent + float2(rExp)) / float2(rExp)));
lenA = length(a); maxA = max(a.x,a.y); minA = min(a.x,a.y);
k    = (maxA == 0) ? 0 : saturate(minA / maxA);
poly = ((((-0.926054*k + 3.15601)*k - 3.64122)*k + 1.26803)*k + 0.268531);
denom= 1 - k*k*saturate(lenA)*poly;
dSquircle = (lenA + 1) - 1/denom;
cVec = max(0, a*1.528665 - 0.528665);
dCirc = length(cVec)*0.6541656 + 0.3458344;
bx = mix(dSquircle, dCirc, circularBlend.x);
by = mix(dSquircle, dCirc, circularBlend.y);
sgn = (a.y > a.x) ? 1 : -1;
cornerBlend = saturate(0.5 - sgn + sgn*k);
dCornerNorm = mix(bx, by, cornerBlend) - 1;
dist = min(max(q.x, q.y), 0) + rExp * float(half(dCornerNorm)); // IR truncates norm to half!
posQ = max(0, q);
grad = (posQ.x + posQ.y > 0) ? normalize(posQ)
                             : ((q.x > q.y) ? float2(1,0) : float2(0,1));
```

#### `compute_sdf_with_mode(p, mode, SdfFragmentUniforms)` → `float4(dist, gradT.x, gradT.y, 1.0)`

- `mode < 4`: box SDF `d = abs(p) - arg.xy`, `dist = max(d.x,d.y)`.
  `gAxis = (d.x > d.y ? (1,0) : (0,1)) * sign(p)`;
  `gEllipse = normalize(float2(p.x, arg.x * p.y / arg.y))`;
  `g = normalize(mix(gAxis, gEllipse, arg.w))`.
- `mode == 4`: `sc = supercircle_sdf(abs(p), arg.xy, arg2.z, arg2.xy)`;
  `g = mix(sc.yz * sign(p), gEllipse, arg.w)`, normalized.
- `mode > 4`: per-corner radii in `arg2`.
  `avg = 0.5 * ({a2.x,a2.x,a2.w,a2.y} + {a2.y,a2.w,a2.z,a2.z})`;
  `ratio = {arg.x,arg.y,arg.x,arg.y} / avg`;
  `blend = saturate((-1.528665 - ratio) * (-1.891557)); if (avg < 0) blend = 1;`
  Four supercircle calls (radius, blend pair):
  1. `p`, radius `a2.y`, blend `(blend.x, blend.w)`;
  2. `(-p.x,p.y)`, radius `a2.x`, blend `(blend.x, blend.y)`, choose if dist larger & negate grad.x;
  3. `(p.x,-p.y)`, radius `a2.z`, blend `(blend.z, blend.w)`, negate grad.y;
  4. `(-p.x,-p.y)`, radius `a2.w`, blend `(blend.z, blend.y)`, negate both.
  Winner (max dist) gradient mixed with `gEllipse` by `arg.w`, normalized.
- All modes: `gradT = float2(dot(g, tr.xy), dot(g, tr.zw))`; **no renormalization after `tr`**; lane 3 = 1.0.

#### Wrapper `glass_background_sdf_all_lpf`

```
mode = int(u.sdf.arg.z);
if (mode >= 0) {
    r = compute_sdf_with_mode(sdf_uv, mode, u.sdf);
    aa = max(fwidth(r.x), 1e-4);
    coverage = saturate(0.5 - r.x/aa) * r.w;    // r.w == 1
    dist = r.x; grad = r.yz; hasSdf = 1;
} else { coverage=0; aa=1e-4; dist=0; grad=0; hasSdf=0; }
if (coverage < 1) shadowSdf = compute_sdf_with_mode(sdf_uv + shadow_offset, abs(mode)|4, u.sdf).xw; // (dist, 1)
if (ring_shadow_opacity > 0 && (coverage > 0 || ring_shadow_mask < 1))
    ringSdf = compute_sdf_with_mode(sdf_uv + ring_shadow_offset, abs(mode)|4, u.sdf).xw;
```

`glass_background_all_lpf` instead samples `sdf_texture` at `texcoord1` with sampler `.1`:
`dist = s.x; aa = max(fwidth(dist),1e-4); coverage = saturate(0.5 - dist/aa) * s.a; grad = s.yz`;
shadow/ring SDF are sampled at `texcoord1 + shadow_offset` / `+ ring_shadow_offset`, taking `.x,.a`.

#### `glass_background_base<true,true,true>` (order of operations; all constants exact)

1. `texel = 0.25 / float2(sourceTexture.width, height)` (used only in aberration/blur-fill sample offsets).
   `dispGrad = float2(dot(grad, displacement_mat.xy), dot(grad, displacement_mat.zw))` (i.e. `mat * grad`).
2. **Key+fill highlight scalar** (computed first, applied near the end). Only if `height > 0`:
   `off = key_fill_highlight_effect_offset + sdfDist; halfAA = aa*0.5; stroke = ext.stroke_mode;`
   skip if `off >= halfAA` or `(stroke ? coverage >= 1 : height + halfAA <= -off)` or `coverage <= 0`.
   - `a1 = stroke ? 1 : mix(step0(s), s, 0.75)` where `s = 1 - saturate(-off/height)` and `step0(s) = (s != 0) ? 1 : 0` (IR: `convert.u.i1.f.f32(1 - saturate(-off/height))`).
   - `a2 = stroke ? (1 - coverage) : saturate(fma(off + height, 1/aa, 0.5))`.
   - `a3 = saturate(fma(-off, 1/aa, 0.5))`.
   - `weight = a1 * hasSdf * a2 * a3`.
   - `invSpread = 1 / max(1 - spread, 1e-6)`;
     `t = saturate((float2(ndl, -ndl) - spread) * invSpread) * weight`, `ndl = dot(key_fill_highlight_dir, grad)`.
   - `spec = t / max(1 + amount * (1 - t), 1e-6)`; `highlight = spec.x + spec.y`.
3. **Ring shadow** (if opacity>0 and (coverage>0 || mask<1)):
   `invR = 1/max(ring_shadow_radius,1e-6); z0 = ringSdf.x*invR; z1 = z0 + stroke_width*invR;`
   `factor = saturate(CDF_half(z0) - CDF_half(z1));` `CDF_half(x)` = half ops:
   `h=half(x*0.70709997); s=saturate(h*0.25h+0.5h); u=s*4h-2h; u2=u*u;`
   `p=fma(0xH1A0D,u2,0xHA869); p=fma(p,u2,0xH3162); p=fma(p,u2,0xHB87C); p=fma(p,u,0xH3800);`
   `ringShadow = ring_shadow_opacity * ringSdf.y * factor * mix(1, coverage, ring_shadow_mask)`. (`ringSdf.y` is 1.0.)
4. **Shadow** (only if `coverage < 1`):
   - `off = shadow_dist_offset + sdfDist; t = saturate(shadow_inv_height * -off);`
     `prof = shadow_amount * (1 - saturate(sqrt(saturate(t*(2-t)))));`
   - `shadowUV = srcUV + prof * dispGrad;`
   - `cdf = CDF_half(shadowSdf.x * shadow_inv_radius)` (same polynomial, no stroke subtraction);
     `shadowAlpha = shadow_opacity * shadowSdf.y * cdf`.
   - Discard fragment if `coverage == 0 && shadowAlpha < 1e-6 && highlight < 1e-6 && ringShadow < 1e-6`.
   - If `shadow_contribution > 1e-6`: sample source at `shadowUV` with `lod = ca_blur_lod(shadow_blur_radius)`,
     unpremultiply with zero-tiny (`abs(c) < 1e-6 -> 0`), apply `shadow_cm0..2` (`dot(rgb, cm.rgb)`, `* shadow_contribution`,
     `+ cm.a`), alpha = `mix(shadow_face_opacity, 1, shadow_contribution)`. Else color = `cm.a` biases, alpha=`shadow_face_opacity`.
   - `shadowColor = shadowVec * shadowAlpha`.
5. **Glass body** (only if `coverage > 0`):
   - **Inner refraction**: `t = saturate(-sdfDist * inner_refraction_inv_height);`
     `dome = (1 - saturate(sqrt(saturate(t*(2-t))))) * inner_refraction_amount;`
     `blurDist = sdfDist + dome`. Piecewise blur weights:
     `w3 = saturate((blurDist - {blur_dist0,blur_dist1,blur_dist2}) / ({blur_dist1,blur_dist2,blur_dist3}-{blur_dist0,blur_dist1,blur_dist2}))`;
     `effBlur = (blur_alpha0 - dot(w3, {blur_alpha1,blur_alpha2,blur_alpha3})) * blur_radius`.
     **LOD mapping**: `r = effBlur < 2 ? 0.5*effBlur + 1 : effBlur; lod = max(0, log2(r))`.
     `refrUV = srcUV + dome * dispGrad`.
     - If `aberration_amount == 0`: `refr = source.sample(sampler.4, refrUV, level(lod))`.
     - Else: compute aberration vector:
       `abDir = transformAberrationDir(displacement_mat, aberration_dir, grad)` where
       `r0 = float2(dot(dm.xy, ab), ab.x*dm.y - ab.y*dm.x); r1 = float2(dot(dm.zw, ab), ab.x*dm.w - ab.y*dm.z); abDir = float2(dot(r1,grad), dot(r0,grad));` (literal IR).
       `tAb = saturate((-sdfDist - ext.aberration_offset) * ext.inv_aberration_height);`
       `domeAb = (1 - saturate(sqrt(saturate(tAb*(2-tAb))))) * aberration_amount;`
       `refr = aberrate_texture(source, sampler.4, refrUV, domeAb*abDir, normalize=true, cubic=true, effBlur, texel)`.
     - `col = refr.rgb / max(refr.a, 1e-6)`; `outCol = float4(col, 1)`.
   - **`aberrate_texture`** (exact):
     `lod = max(0, log2(effBlur < 2 ? 0.5*effBlur+1 : effBlur))`; cubic branch takes 4 samples each tap with
     explicit `level(lod)` at `baseUV + {(0,0), (0,-off.y), (-off.x,0), (-off.x,-off.y)}`, `off = lod * texel`
     (`texel = 0.25/texSize`), averaged `*0.25`; each sample unpremultiplied (`rgb / max(a,1e-6)`), tiny components
     (`<1e-6`) zeroed per RGB component, alpha kept raw.
     Positive loop i=0..2: `w = 1, 2/3, 1/3` (decrement `1/3`), `baseUV = uv + w*aberVec`; `acc.r += w*R`; `acc.g += (1-w)*G`; `acc.a += a`.
     Negative loop i=0..3: `w = 0, 1/3, 2/3, 1`, `baseUV = uv - w*aberVec`; `acc.g += (1-w)*G`; `acc.b += w*B`; `acc.a += a`.
     `avgA = acc.a * 0.14285715` (1/7); `col = acc.rgb * {0.5, 0.33333334, 0.5}`.
     Final return in IR (`normalize=true`): `{col.r * avgA, col.g * avgA, col.b, avgA * avgA}` — literal IR shuffle
     `<4,5,2,6>` (B is not multiplied and alpha is `avgA^2`; this is the exact compiled behavior, likely only benign
     because the backdrop is opaque, but the bitcode literally does this). `normalize=false` returns `{col.rgb, avgA}`.
   - **Blur fill** (if `ext.blur_fill_enabled`): `lod = ca_blur_lod(blur_fill_blur_radius)`;
     sample at `srcUV ± lod*texel` with `level(lod)`; `avg = (s0+s1)*0.5`; `fill = avg.rgb/max(avg.a,1e-6)` with tiny-zeroing;
     `base = lighten_opacity*max(col,fill) + darken_opacity*min(col,fill) + (1 - darken_opacity - lighten_opacity)*col`;
     `outCol = float4(mix(base, fill, normal_opacity), 1)`.
   - **Outer refraction** (if `refraction_opacity > 0`): same dome formula with `outer_refraction_*`;
     same piecewise blur weights on `blurDist2 = sdfDist + domeOut`; sample `source` at `srcUV + domeOut*dispGrad`
     at that LOD, unpremultiply + tiny-zero RGB; `th = saturate((sdfDist - threshold0)/(threshold1 - threshold0));`
     `k = th * refraction_opacity`; `outCol = mix(outCol, float4(c2, sample.a), k)`.
   - **Face color matrix** (if `face_opacity > 0`): if `ext.face_color_matrix_max_luma_complement > 0`:
     `luma = dot(c, {0.2126,0.7152,0.0722}); t = saturate(1 - luma*comp);`
     `tinted = c*t; scale = 1 + (1-t)*0.3; c = mix(float3(t*luma), tinted, float3(scale));`
     `m = {dot(c, face_cm0.rgb), dot(c, face_cm1.rgb), dot(c, face_cm2.rgb)} + {face_cm0.a, face_cm1.a, face_cm2.a}`;
     if `wants_highlight_bias_correction`: if `key_fill_highlight_color_bias < 0` `m = min(m,c)` else `m = max(m,c)`;
     `outCol.rgb = mix(outCol.rgb, m, face_opacity)` (alpha preserved).
   - **Edge bleed**: `domeBe` same formula with `edge_bleed_*`; sample at `srcUV + domeBe*dispGrad` with
     `ca_blur_lod(edge_bleed_blur_radius)`, unpremultiply + tiny-zero RGB; apply `bleed_cm0..2` (`dot`, `+ cm.a`);
     `fade = saturate((sdfDist - edge_bleed_dist0)/(edge_bleed_dist1 - edge_bleed_dist0));`
     `luma = saturate(dot(outCol.rgb, {0.2125,0.7154,0.0721}));`
     `x = bleed_darken.x*luma + bleed_darken.y; mixW = ((x*x) * fade)^2 * edge_bleed_opacity;`
     `outCol.rgb = mix(outCol.rgb, bleedResult, mixW)`.
6. **Compose**:
   `comp = mix(shadowColor, glassCol, coverage);`
   `comp = comp * (1 - ringShadow) + float4(0,0,0,ringShadow);`
7. **Highlight application** (if `highlight > 1e-6`):
   - `alpha = comp.a`. If `alpha < 1`: resample source at `srcUV` `level(0)`, unpremultiply + tiny-zero → `hlSample`;
     apply face CM (+luma complement + bias correction) to `hlSample` → `m`; `k = face_opacity * highlight`;
     `baseRGB = comp.rgb + mix(hlSample, m, k) * (1 - alpha)`. Else `baseRGB = comp.rgb`, `hlSample = 0`.
   - `bias = key_fill_highlight_color_bias * highlight;`
     `curved = baseRGB * (1 + bias*(3 - 2*baseRGB))` (per-channel).
   - `newAlpha = alpha + (1 - alpha) * highlight * float(ext.highlight_extension);`
     `comp.rgb = curved - (1 - newAlpha) * hlSample; comp.a = newAlpha`.
8. **Holding tone** (if >0): `t = saturate((sdfDist - sdr_shadow_dist0) * sdr_shadow_inv); k = (1-t)*holding_tone_opacity;`
   `a = max(comp.a,1e-6); sa = saturate(comp.a); nc = ext.sdr_white_value * comp.rgb * sa / a;`
   `comp = mix(comp, float4(nc, sa), k)`.
9. **Clamp limit** (if `ext.clamp_limit > 0`):
   - `preserve_hue`: `c = comp.rgb / max(comp.a,1e-6); mx = max(c); if (mx > limit) c *= limit/mx; c *= comp.a; comp = float4(c, comp.a);`
   - else: `c = clamp(comp.rgb / max(comp.a,1e-6), -0.75, limit) * comp.a; comp = float4(c, comp.a);`
10. **EDR**: `comp.rgb *= edr_scale`; return `comp` (float4 lpf / half4 lph).

The minimal variant (`<false,false,false>`) skips steps 2,5(aberration/blur-fill/outer/edge bleed) and uses only
`blur_alpha0 * blur_radius` with `ca_blur_lod` on sampled primary color, still applies shadow, face CM, ring shadow,
holding-tone, clamp, EDR.

#### Glass foreground (`glass_foreground_lpf` / `glass_foreground_sdf`)

Inputs: `sdf` = `sample(sdf_texture, texcoord1)` (`glass_foreground_lpf`) or `compute_sdf_with_mode(sdf_uv,
abs(int(sdf.arg.z)), u.sdf)` (`glass_foreground_sdf_lpf`, result lane 3 = 1). `srcUV` = texcoord0 / src_uv.

```
dist = sdf.x; fw = fwidth(dist); coverage = saturate(0.5 - dist / max(fw, 1e-4));
if (sdf.a < 0.001) return 0;                       // exact early-out
grad = sdf.yz; dispGrad = float2(dot(grad, dm.xy), dot(grad, dm.zw));
// refraction direction uses same odd row transform as aberration, then dot with grad:
r0 = float2(dot(dm.xy, refraction_dir), refraction_dir.x*dm.y - refraction_dir.y*dm.x);
r1 = float2(dot(dm.zw, refraction_dir), refraction_dir.x*dm.w - refraction_dir.y*dm.z);
refrDir = float2(dot(r0, grad), dot(r1, grad));    // note order: r0 then r1 (pseudo confirms)
t = saturate((-dist - refraction_offset) * inv_refraction_height);
dome = (1 - saturate(sqrt(saturate(t*(2-t))))) * refraction_amount;
baseUV = srcUV + dome * refrDir;
abDir = transformAberrationDir(dm, aberration_dir, grad);  // same helper as background (r1,r0 swapped order)
tAb = saturate((-dist - aberration_offset) * inv_aberration_height);
domeAb = (1 - saturate(sqrt(saturate(tAb*(2-tAb))))) * aberration_amount;
aberVec = domeAb * abDir;
// 3 positive taps (w=1,2/3,1/3) + 4 negative taps (w=0,1/3,2/3,1) sampling at level 0 (no explicit lod)
// same channel accumulation as aberrate_texture, no per-tap 4-tap box
col = acc.rgb * {0.5, 1/3, 0.5};
alpha = sdf.a * (1/7) * coverage * acc.a;
out = float4(col * (alpha * edr_scale), alpha);
fade = saturate((dist - edge_start) / (edge_end - edge_start));
out *= (1 - mix(edge_opacity_start, edge_opacity_end, fade));
return out;
```

#### `chromatic_aberration_lpf`

`uvRGB = texcoord + {r_offset,g_offset,b_offset}`; sample all three with sampler `.1`.
For each channel: if `all(uv >= uv_min) && all(uv <= uv_max)` accumulate `channel / max(a,1e-6)` and `a`;
out-of-range channels contribute nothing. `avgA = acc.a * (1/3)`; return `float4(acc.rgb * {0.5,1/3,0.5} * avgA, avgA)`.
(So R/G/B are weighted 1/2, 1/3, 1/2 with sum-alpha/3 — the weights are NOT equal 1/3 per channel.)

`chromatic_aberration_map_lpf`: args `color`, `uv`, `mapUV`, `surf texture(3)`, `displacementMap texture(4)`,
`u DisplacementMapUniforms buffer(1)`, `scale float buffer(6)`. `dm = map.sample(mapUV)`, `d = dm.xy - u.map_offset`,
`off = float2(dot(d, mat.xy), dot(d, mat.zw))`; samples `surf` at `uv+off` (R), `uv` (G), `uv-off` (B);
unpremultiplied each; `sumA = a+ + a0 + a-`; `k = dm.b * (1/3) * sumA * scale`;
return `float4(rgb * k, sumA * (1/3))`.

#### Blur / downsample kernels

- `downsample_blur_2_frag`: 7 taps: center * `weight[0].x`; ±`offset[0]` * `weight[0].y`;
  ±`offset[1]` * `weight[0].z`; ±`offset[2]` * `weight[0].w`. RGB *= `edr_scale`.
- `downsample_blur_4_frag`: 13 taps: center * `w[0].x`; ±offset[0..2] * `w[0].y,z,w`;
  ±offset[3..5] * `w[1].x,y,z`.
- `downsample_4_frag`: 4 taps at `uv + offset[0..3]` * `weight[0].x..w`.
- `downsample_6_frag`: 6 taps = 3 pairs ±offset[0..2] * `weight[0].x,y,z` (no center).
- `downsample_8_frag`: 16 taps = offsets[0..3] in four sign combinations `(±x,±y)` with constant weight `1/16`
  (`0.0625`), plus `edr_scale` on RGB.
- `narrow_blur_N_frag` (N ∈ {7,11,15,19,23,27}): `pairs = (N+1)/4 ∈ {2,3,4,5,6,7}`; symmetric pairs
  `Σ_{i<pairs} w_i * (tex(uv+offset[i]) + tex(uv-offset[i]))`, `w_i` loaded sequentially from
  `weight[0].xyzw` then `weight[1].xyz`; no center sample. If `divide != 0`: `acc /= max(acc.a, 0.001)`;
  RGB *= `edr_scale` always (alpha untouched). (Names refer to equivalent Gaussian tap count; the
  implementation uses precombined bilinear pairs.)
- Compute variants (`*_compute`) use identical weights/offsets with `imageblock<ComputeColorData>` and
  additional `CA::OGL::Metal::ComputeBlurUniforms` (192 B: offsets[8], weight[2], tg_bounds, group_size,
  divide half, edr_scale half, dst_vertex_to_tex_scale, dst_vertex_to_tex_offset, tex_mat, src_size,
  tg_offset_x/y, clamp_edges, blend_function). `narrow_blur_*_compute_final` add fill/edge handling.
- `variable_blur_frag`: extra uniforms `VariableBlurUniforms` (64 B): `max_blur, noise, divide, offset, dx, dy,
  fade_mul, fade_add, fill_radius, fill_darken_opacity, fill_lighten_opacity, fill_normal_opacity, high_quality,
  reserved`; reads mask texture + noise texture (see pseudo if needed). No Kawase shader exists in QuartzCore.

#### Brim / rim / outline / SDF-gen

- `brim_init_lpf`: samples alpha at 4 neighbor texel offsets `(-1,0),(1,0),(0,-1),(0,1)` via sampler `.3`;
  if `min(neighborA) <= alpha_threshold && centerA > alpha_threshold` outputs `uint2(floor(position.xy))`, else 0.
- `brim_jump_lpf`: 2×2 neighborhood of ±`int(jump_dist)` around pixel; `dist_surf` is `texture2d<uint>` of
  nearest opaque pixel coords (`.xy`, `.x != 0` valid); penalty = `opaque ? near.a : 1 - near.a` where near
  sampled at `cp - offset` (no sampler; read), picks candidate minimizing `length(pixel - cp) + penalty`;
  returns uint2(0) if bestDist stays +inf.
- helper `outline_alpha(a0, a1, width, soft)`:
  non-soft `saturate(1.2 - a0 + width)`; soft: `w = width + 1.1; s = saturate(1.2 - a0 + w);
  t = saturate((a1 - 1.1)/w); p = CDF_poly_half(t)*2; return s*p`.
- `rim_outline_lpf`: reads dist_surf at `floor(texcoord0*size)`; if valid, `opaque = src.a > alpha_threshold`;
  `near = img_surf.read(cp - offset)`; `base = (opaque ? near.a : 1-near.a) + length(pos - cp)`;
  `rim = saturate(rim_width + 1 - base)`; if `rim_soft != 0` multiply by `CDF_poly_half(saturate((base-1)/rim_width))*2`;
  `out = float4(rim) * rim_color`; if opaque `out *= saturate(1 - max(base*base,1)*src.a)`.
- `brim_outline_lpf`: combines border + rim with alpha compositing; exact formulas in recovered metal file.
- `sdf_gen_field_lpf`: pixel `p=floor(position.xy)`; `dist = length(float2(p)-float2(dist_surf.read(p).xy))`;
  `inside = img_surf.read(p-off).a > u.x`; `signed = inside ? -dist : dist`;
  `res = (signed + 0.5 - img_surf.read(cp-off).a) * u.z + u.w`; returns `float4(res,0,0,1)` (u = float4 threshold, off(int), scale, bias).
- `sdf_gen_gradients_lpf`: reads `base_surf.read(p).x`, 4-neighbors in `blur_surf`; `g = normalize(float2(R-L, T-B))`;
  `field = base*u.x + u.y`; `gg = g*u.z + u.w`; returns `float4(field, gg.x, gg.y, 1)`.

### 2.3 Exact corrections to `Shaders/HVShaders.metal` — QuartzCore sections

`Shaders/HVShaders.metal` does not match the firmware's QuartzCore bitcode. The uniform structs, entry-point
argument lists, field sets and most formulas are synthetic. Use `RE/analysis/shaders/recovered_quartzcore_glass.metal`
for the faithful implementation. Concrete corrections:

| HVShaders.metal item | Firmware reality / correction |
|---|---|
| `HVGlassUniforms` (float2 viewSize, cornerRadius, saturation, brightness, tintColor, keyLightDir, pressAmount, shadowOffset, time, touchUV, darkMode, redNightMode…) | **Does not exist.** Actual buffers are `GlassBackgroundUniformsSdf { SdfFragmentUniforms sdf; GlassBackgroundUniforms glass; }` (368 B, buffer 1), `GlassBackgroundUniformsExt` (28 B, buffer 9), `edr_scale` (buffer 6). No cornerRadius/circularity/tint/brightness/saturation/time/touch fields. 9 half4 color-matrix rows (`face_cm0..2`, `bleed_cm0..2`, `shadow_cm0..2`), piecewise blur table, shadow/ring/highlight/blur-fill/aberration fields as in §2.1. |
| `sdf_uv/src_uv` as generic `in.uv`, `cornerRadius` | SDF geometry is **not** a radius parameter; SDF is computed from `SdfFragmentUniforms.arg/tr/arg2` with 3 modes (box, supercircle, per-corner multi-supercircle), or sampled from `sdf_texture` in the non-SDF variants. |
| `aa = max(fwidth(d), 0.75f)` | Actual `aa = max(fwidth(sdfDist), 1e-4f)`, `coverage = saturate(0.5f - sdfDist/aa) * sdf.w` (`sdf.w` = 1 in SDF mode, alpha in SDF-texture mode). |
| Squircle SDF | Polynomial & circular fallback constants are right, but actual `supercircle_sdf` uses `rExp = r*1.528665`, `rEff = mix(rExp, r, maxBlend)` (unused for distance), `a = fabs(max(0,(p-half+rExp)/rExp))`, inside-edge uses `min(max(q.x,q.y),0) + rExp * float(half(dCornerNorm))`, and gradient = `normalize(posQ)` with fallback `(q.x>q.y ? (1,0):(0,1))`, then transformed by `SdfFragmentUniforms.tr`; no `rEff` dependence for distance. Mode>4 4-corner blend constants `(-1.528665 - ratio) * (-1.891557)` saturate (or 1 if avg<0). |
| Drop shadow (`hv_gaussian_cdf_approx(shSdf.dist * invSR) * shadowOpacity * (1-coverage)`) | Actual shadow uses `shadow_dist_offset`, dome profile `shadow_amount*(1-saturate(sqrt(t*(2-t))))`, shifts sample UV by `prof*dispGrad`, uses **half** normal-CDF polynomial `CDF_half(dist * shadow_inv_radius)` with constants 0xH1A0D/0xHA869/0xH3162/0xHB87C/0xH3800, multiplies by `shadow_cm0..2` (dot + bias) when `shadow_contribution > 1e-6`, blends alpha via `shadow_face_opacity`, and composites **premultiplied** at end. Ring shadow is a separate SDF (`sdfUV + ring_shadow_offset`, mode abs(mode)|4) with `CDF(z0)-CDF(z1)` where `z1=z0+stroke_width/radius`; applied as `comp*(1-ringShadow) + (0,0,0,ringShadow)` (alpha is modified). |
| Refraction `dispUV = -grad * (innerProfile*innerAmount + outerProfile*outerAmount) * uvPerPt`; single blurred backdrop sample | Actual `dispGrad = (dot(grad, dm.xy), dot(grad, dm.zw))`; inner dome `domeIn = (1 - saturate(sqrt(saturate(t*(2-t))))) * inner_refraction_amount`, `t = saturate(-sdfDist * inner_refraction_inv_height)`; `refrUV = srcUV + domeIn*dispGrad`. Outer refraction is **separate**: computed after blur-fill with `outer_refraction_*`, remapped with `refraction_threshold0/1` and `refraction_opacity` (`mix(outCol, sampled, saturate((sdfDist-th0)/(th1-th0))*refraction_opacity)`). No touch lens / lensDir / press bulge / top-dome gradient. |
| LOD `effBlur = mix(blurRadius*0.25, blurRadius, rimCrispness); lod = log2(...)` | Actual piecewise: `w3 = saturate((sdfDist+dome - {blur_dist0,1,2})/({blur_dist1,2,3}-{blur_dist0,1,2}))`, `effBlur = (blur_alpha0 - dot(w3, blur_alpha1..3)) * blur_radius`; `lod = max(0, log2(effBlur < 2 ? 0.5*effBlur+1 : effBlur))`. Same mapping used for `shadow_blur_radius`, `edge_bleed_blur_radius`, `blur_fill_blur_radius`, `aberrate_texture`. |
| 7-tap chromatic aberration `hv_aberrate_sample` | Actual in-shader chromatic path uses `aberrate_texture` with explicit LOD and 4-tap box per tap; taps ± along `aberVec`; positive weights w=1,2/3,1/3, negative w=0,1/3,2/3,1; channel factors (R*w, G*(1-w); G*(1-w), B*w); final rgb multipliers `{0.5, 1/3, 0.5}`, alpha `sumA/7`; literal final return `{r*avgA, g*avgA, b, avgA*avgA}` for normalize=true. The standalone `chromatic_aberration_lpf` shader is a 3-tap per-channel offset shader (`r/g/b_offset`, `uv_min/max`), output `{acc.rgb * {0.5,1/3,0.5} * avgA, avgA}`. |
| Edge bleed `saturate(bleedSample*1.18 + 0.06)` mixed by `bleedProfile*edgeBleedOpacity` | Actual: dome `edge_bleed_amount`, LOD from `edge_bleed_blur_radius`, sample at `srcUV + domeBe*dispGrad`, unpremultiply + zero-tiny, apply `bleed_cm0..2`, fade `saturate((sdfDist-edge_bleed_dist0)/(edge_bleed_dist1-edge_bleed_dist0))`; `mixW = ((bleed_darken.x*saturate(luma(outCol.rgb))+bleed_darken.y)^2 * fade)^2 * edge_bleed_opacity` with luma weights `(0.2125,0.7154,0.0721)`. |
| Face matrix / tintColor / saturation / brightness / darkMode / redNightMode | Actual face color matrix path: optional luma-complement `t = saturate(1 - dot(c,0.2126,0.7152,0.0722)*ext.face_color_matrix_max_luma_complement)`, `mix(t*luma, c*t, 1+(1-t)*0.3)`, dot with `face_cm0..2.rgb` + `.a` biases, optional `min`/`max` correction by `key_fill_highlight_color_bias` sign when `wants_highlight_bias_correction`, mixed with `face_opacity`. No tint overlay, no saturation/brightness, no dark/red mode in the shader. |
| Rim highlight (edgeFalloff, band mix 0.75, ndl spread, fill*0.62, hairline) | Actual scalar computed early with `a1 = stroke ? 1 : mix(1-(saturate(-off/h)>0), 1-saturate(-off/h), 0.75)`, `a2 = stroke ? 1-coverage : saturate(fma(off+height,1/aa,0.5))`, `a3 = saturate(fma(-off,1/aa,0.5))`, `weight = a1*hasSdf*a2*a3`, `t = saturate((±ndl - spread)/(1-spread))*weight`, rational `t/(1+amount*(1-t))`, sum key+fill. Applied after compositing as contrast curve `color*(1 + bias*highlight*(3-2*color))`, adds alpha `(1-alpha)*highlight*highlight_extension`, and subtracts `(1-newAlpha)*hlSample`. No fixed hairline / 0.62 fill / topDome. |
| Touch sheen / caustic / press | Not present anywhere in QuartzCore glass shaders. |
| Missing in HVShaders | `blur_fill_*` (lighten/darken/normal opacities over avg of ±lod*texel samples), `holding_tone_opacity`/`sdr_shadow_dist0`/`sdr_shadow_inv`/`sdr_white_value`, `clamp_limit` (`preserve_hue` clamps unpremul to limit then re-multiplies alpha; else clamp `[-0.75, limit]` then alpha), `edr_scale` RGB multiply at very end, `glass_foreground_lpf`/`glass_foreground_sdf_lpf`, `chromatic_aberration_lpf` & `_map_lpf`, `chromatic_aberration` uniforms. |
| `hv_kawase_downsample_fragment` (5-tap, offset 1.25, weights 4/1/1/1/1 /8) | **Does not exist in QuartzCore.** Real blur kernels are `downsample_blur_2` (7 taps, center + 3 pairs, host offsets/weights), `downsample_blur_4` (13 taps, center + 6 pairs), `downsample_4` (4 taps), `downsample_6` (3 pairs, no center), `downsample_8` (16 taps fixed 1/16 at ±offset[0..3]), `narrow_blur_N` (N=7..27, pairs=(N+1)/4, symmetric pairs, optional `divide` alpha normalization), `variable_blur_*`, and compute variants. `DownsampleBlurUniforms = {float2 offset[8]; float4 weight[2];}`; `NarrowBlurUniforms` adds `float divide` and `edr_scale` applies to RGB only. |

---

## 3. MaterialTimeKit — real glass material functions

File: `System/Library/PrivateFrameworks/MaterialTimeKit.framework/default.metallib` (4 modules).
They are **SwiftUI stitching layer-effect functions** (`!air.visible` metadata, signature returns `half4`,
takes `position float2`, `SwiftUI::Layer { texture2d<half> tex; float2 info[5]; }`; info is an affine UV
transform: `uv = clamp(p.x*info[0] + p.y*info[1] + info[2], info[3], info[4])`). They are not fragment
entry points and do not use a uniform buffer.

- `glassMaterialEmboss(position, layer, strength float, samplingVectors float4, dontMask float) -> half4`:
  samples layer alpha at 5 points: `p ± (sv.x,0)` weighted `sv.z` and `p ± (0,sv.y)` weighted `sv.w`;
  `emboss = ((w+x + w+y) - (w-x + w-y)) * half(strength)` in half;
  `mask = min(aCenter + half(dontMask), 1)`; returns `half4(emboss.xxx * mask, 1)`. (Not refraction of background.)
- `glassMaterialSheen(position, color half4, device const float* data, int count(unused), float sheenInstances,
  float showDebug, float springEnabled) -> half4`: loops `i < int(sheenInstances)`, data indexing base = 4*i:
  spring center `{data[base], data[base+1]}`, static center `{data[base+2], data[base+3]}`, radius
  `data[base+4]`, weight `data[base+5]`; `center = springEnabled>0.5 ? spring : static`;
  `t = saturate(length(p-center)/radius); falloff = 1 - t*t*(3-2t)` (smoothstep complement, half);
  debug: distance to center <15 → (1,0,0,1), to static center <15 → (0,1,0,1); accumulate `v*half(weight)`.
  Final: `return half4(acc.rgb, acc.a * color.a)` (RGB NOT multiplied by color.a).
- `glassMaterialSheenGradient(position, color, data, count(unused), sheenInstances, viewSize, noUserTrackingProgress,
  showDebug, springEnabled) -> half4`: same buffer layout; defines curve point from x0=data[base]:
  `q=(x0-0.5*viewW)/viewW; s=saturate(2|q|); ang=-asin(s*s*0.99*sign(q)*(3-2s));`
  `bandHalfH=(0.5*|sin(ang)|+1)*viewH; xc=(sin(ang)+0.5)*viewW;`
  `p0=(cos(ang)*r, xc+sin(ang)*r)`, `p1=(-cos(ang)*r, xc-sin(ang)*r)`;
  `t=clamp(dot(p-p0,p1-p0)/dot(p1-p0,p1-p0),0,1); d=length(p-(p0+t*(p1-p0)));`
  `u=clamp(d/bandHalfH,0,1); smoothstep=u*u*(3-2u); fade=1 - smoothstep*(1-0.3*noUserTrackingProgress)`;
  debug red/green at centers <15 and blue for `0.3 < smoothstep < 0.35`; accumulate `half4(half(weight))*v`;
  final `return acc * color.a` (ALL 4 channels multiplied by color.a).
- `specularEdgeHightlightBoxSearch(p float2, layer, bevelWidth, softenRadius, bevelAlphaInnerProportion,
  device const float* positions, int count) -> half4`: early-out on layer alpha `> 1.192093e-7`, calls
  `interceptsOutsideForBevel` in expanding box rings up to `softenRadius^2`, then iterates `count/2` directions
  from `positions` normalized with `(-10,0,1)` z terms, accumulating half specular + alpha fraction
  `min((bevelWidth - interceptDist)/(bevelAlphaInnerProportion*bevelWidth), 1)*0.2`; full IR is dumped in
  `ir/MaterialTimeKit_default__specularEdgeHightlightBoxSearch.ll` + pseudo file (not fully transcribed into Metal).

**HVShaders.metal #4 (`hv_material_time_glass`) is synthetic**; replace with `recovered_materialtimekit.metal`.
Exact discrepancies: no `HVMaterialTimeUniforms` buffer (args passed as stitchable inputs), no
glyph-mask Sobel, no pointer-free backdrop refraction, no RGB dispersion sampling, no moving diagonal sin
sheen, no redNightMode, alpha handling differs (emboss returns alpha 1; sheen multiplies only alpha; gradient
multiplies all channels by color.a).

---

## 4. DesignLibrary — Siri / Apple Intelligence compute kernels

File: `System/Library/PrivateFrameworks/DesignLibrary.framework/default.metallib` (2 modules) and
`SiriWaveArchive.metallib` (3 modules: `siriEffect`, `siriEffect_wave`, `siriEffect_fluidDots`).
All are **compute kernels** writing `texture2d<half, access::write>` at `gid uint2` (not fullscreen fragments).

- `spectralRings` (kernel args `outTexture [[texture(0)]]`, `GlassGlowUniforms uniforms [[buffer(0)]]`,
  `gid uint2`). Uniforms (112 B): `float time @0`, `float2 size @8`, `float2 ringPositions[4][3]?` — metadata
  flattened as `float2 ringPositions` @16 with 12 float2 entries (4 rings × 3 control points = 96 B; type is
  `[4 x [3 x float2]]`). IR loops 4 rings: coordinates `(pix/max(size*2,?) - 0.5)` (see pseudo file), distance to
  3 float2 point positions per ring, quadratic falloff polynomial, accumulates `half3` color `(1 - Σ)`; writes
  `half4(color, dot(color, luminanceHalf3))`. See `pseudo/DesignLibrary_default__spectralRings.txt`.
- `siriEffect` (kernel args `out texture(0)`, `SiriWaveUniforms u buffer(0) 272 B`, `gid uint2`). Dispatches on
  function constant `siriEffectMode` (`0` → `siriWaveCore`, `1` → `siriFluidDotsCore`).
- `siriEffect_wave` / `siriEffect_fluidDots` (archive) call the respective cores directly.

**Exact `SiriWaveUniforms` layout (272 B):** `SiriEffectUniforms effect @0` (40 B), `WaveUniforms wave @40`
(144 B), `FluidDotsUniforms fluidDots @184` (84 B), pad 4 B.

```
SiriEffectUniforms:  time, resolved, unresolvedScale, power, scale, pad(4), size float2, anchor float2
WaveUniforms (36 floats): amplitude, freq, aberrationFreq, speed, phase, scale, aberration,
  centerThickness, aberrationThickness, intensity, falloff, edgeMask, edgeMaskInset, bandFill,
  bandFillThickness, bloom, bloomThickness, redChannelShift, greenChannelShift, chromaBoost,
  waveSaturation, amplitudeTaper, aberrationAmplitudeTaper, aberrationTaper, freqTaper,
  low, mid, high, lowAmplitude, lowIntensity, lowAberration, lowAberrationThickness,
  lowAberrationIntensity, midAberration, midBandFill, highAberration
FluidDotsUniforms (21 floats): rotation, ringRadius, dotRadius, pairOffset, pairSmoothness, smoothness,
  progress0..progress5, scaleDuration, scaleStagger, scaleMin, scaleMax, glowRadius, glowStrength,
  scale, appear, useBlack
```

**`siriWaveCore` (key constants & structure; full pseudo in `pseudo/DesignLibrary_default__siriEffect.txt`):**
- `saturate(low,mid,high,resolved)`; `phaseMod = fmod(wave.phase, 62.83185 (=20π))`;
  `midBandFillSum = mid*midBandFill + bandFill`; `centerThickness*0.01 + 1e-4`; `intensity*0.01`;
  `bloom*0.01`; `lowScale = low*0.01`;
  `ampLow = min(amplitude + lowScale*lowAmplitude, max(0.3, amplitude)) * resolved`;
  `aberrationSum = min(low*lowAberration + aberration + mid*midAberration + high*highAberration, max(4, aberration)) * resolved`;
  `intensityLow = min(0.01*low*(lowIntensity+lowAberrationIntensity) + 0.01*intensity, max(0.2, 0.01*intensity))`;
  `aberThickness = 0.01*(low*lowAberrationThickness + aberrationThickness)`;
  `chromaScale = min(1 + (low+mid+high)*chromaBoost, 1.25)`; `lowFreq = 14*low`, `midFreq = 10*mid`.
  Resolved-dependent mixes: `0.1` ↔ `0.01*centerThickness+1e-4` (thickness), `0.1` ↔ `intensityLow`, `0.1` ↔ `aberThickness`,
  `{0.14,0.075,0.302}` (3-row spectral taper table) ↔ `1.0`, `{14*low+4, 10*mid+4}` ↔ `1.0`,
  `0.14` ↔ `unresolvedScale`.
- Geometry: 4 directional offsets `{(-0.125,-0.375),(0.375,-0.125),(-0.375,0.125),(0.125,0.375)}` sampled around
  pixel center, normalized to `[-1,1]²`, aspect-corrected x, scaled by `1/max(wave.scale*effect.scale, 0.01)`
  and shifted by `(2*anchor-1)*(aspect,1)`.
- 3-channel wave: offsets `{-0.6, 0, 1}` multiplied into phase/wavelength; per channel `cos/sin` weighting with
  `centerThickness`, `aberrationFreq` shifts `redChannelShift`/`greenChannelShift` × `chromaScale`;
  `freqTaper` controls `atan` phase remap; `sin` wave with amplitude taper, `aberration` thickness/falloff,
  edge mask `(edgeMask, edgeMaskInset)`, band fill, bloom additive, and final 3×3 spectral taper matrix
  (`{0.14,0.075,0.302}` rows mixed to 1 by resolved) applied per sample; termination uses subpixel span
  `4 / (max(scale,0.01)*size.y)` and min distance early exit. Output: `3x3` color summed over channels,
  `mix(luma, color, waveSaturation)`, max(0), converted to half3, alpha = max(rgb), written `half4`. (See IR for
  exact line-by-line translation.)

**`siriFluidDotsCore`** (transcribed faithfully in `recovered_misc.metal`): 6 wedge pairs arranged at 60° (`1.047198` rad)
with rotation `fmod(time, 62.83185)*rotation`; scale from `mix(scaleMin, scaleMax, (1-cos(2π*fract((time+i*scaleStagger)/scaleDuration)))/2)`;
pair positions = `dir * ringRadius*appear*(1-2*progress[i]) ± perp * pairOffset*appear*scale`;
dot radius = `scale*dotRadius`; pixel normalized by `halfDim*max(fluidDots.scale*effect.scale,0.001)` with
anchor offset `((w/halfDim)*(anchor.x-0.5), 2*(anchor.y-0.5))`; smooth-min across pairs with `pairSmoothness`
(`min(a,b) - ((max(k-|a-b|,0)/k)^2)*k/4`), then across instances with `smoothness`; glow per 2 dots:
`t = max(d,0)/(max(r*glowRadius,1e-4))+1; u = saturate((t-1)/6); ((1-u^4)/t)^2`; core mask =
`1 - smoothstep(clamp((minD + 2/(scale*halfDim)) / (4/(scale*halfDim)),0,1))`; if `useBlack>0.5` writes
`half4(0,0,0,mask)` else `v = 1 - exp(-(mask*4 + glowSum*glowStrength)); half4(v,v,v,v)`.

**HVShaders.metal #5 (`hv_siri_effect_fragment`) is entirely synthetic** — no edge-perimeter SDF wave, no
coral/violet/cyan/amber palette, no orb mode, no `HVSiriUniforms`. Replace with compute kernels above
(`recovered_misc.metal` has fluidDots; wave algorithm & pseudo in this directory).

---

## 5. WeatherUI — foreground effects + default backgrounds

- `WeatherUI.framework/ForegroundEffectShaders.metallib` (5 modules): vertex `vertex_main`, `simple_image_vertex`;
  fragments `weather_material_match_fragment`, `droplets_fragment`, `frost_fragment`.
  Uniform `ForegroundEffectShaderParameters` (112 B @buffer 1) exact fields:
  `@0 int randomSeed`, `@8 float2 drawableSizeRatioWithBackground`, `@16 float2 drawableSize`,
  `@24 float2 normalizedPositionInBackground`, `@32 float drawableAspectRatio`, `@40 float2 initalDrawableSize`,
  `@48 float initalAspectRatio`, `@52 float invertedInitalAspectRatio`, `@56 float horizontalScaleFactor`,
  `@60 float dropletsScale`, `@64 float dropletsRefractionStrength`, `@68 float dropletsHighlightStrength`,
  `@72 float dropletsLayer1Opacity`, `@76 float dropletsStillDensity`, `@80 float dropletsMovingDensity`,
  `@84 float dropletsNotMovingTimeMultiplyer`, `@88 float frostScale`, `@92 float frostLayer1OverlayOpacity`,
  `@96 float frostLayer2AdditivetOpacity`, `@100 float frostAdditiveMaskTop`, `@104 float frostAdditiveMaskBottom`,
  `@108 float frostAdditiveMaskAmount`. Buffer 0 = `float myTime`. Textures: backgroundBlurTexture (0),
  droplets backgroundTexture (0) + backgroundBlurTexture (1), frost frostSpriteTexture (1).
  Fragment inputs: `uv, backgroundUV, aspectUV, initalAspactUV(half2), croppedUV(half2), border(half2),
  dropletUVScaled, dropletUVScaledUp`.
  - `weather_material_match_fragment`: samples blur texture at `float2(backgroundUV.x, 1-backgroundUV.y)`,
    applies S-curve vibrance/luma-like polynomial with constants `0.2126465, 0.715332, 0.07220459, 0.25, 0.2998047, 0.3300781`
    (weights sum luma), mixes 40% toward luminance-tinted color (half 0.3999023), mixes with luminance chroma at 0.5,
    then adds dither noise `fract(sin(dot(uv,{13.9238,23.233}))*3458.545)` mapped to `±0.001960754`.
  - `droplets_fragment`: same tone-base; calls `RainDropsLayer(dropletUVScaledUp, initalAspactUV, dropletUVScaled, time,
    seed, dropletsMovingDensity, {2,1})` twice (second at `time*0.8`, seed+15), combines layers `layer1 + (1-layer2.a)*layer2`;
    calls `RainDropsNotMoving(half2(dropletUVScaled), time*dropletsNotMovingTimeMultiplyer, dropletsStillDensity, seed)`
    twice (second at UV*1.2, seed+21.983), combines; if total alpha > 0 calls
    `composit_droplets_over_blur(...)` with dropletsRefractionStrength, dropletsHighlightStrength, dropletsLayer1Opacity
    (refraction distorts backgroundBlurTexture by droplet gradient + adds highlights; see pseudo file).
  - `frost_fragment`: border/cropped UV mask, calls `frost_layer_edges` up to twice for edge frost (overlay then
    additive with 1-a), then 4 animated frost UVs with per-layer `sin(time*... - seed*...)` offsets using
    `frostScale`, `frostLayer1OverlayOpacity`, `frostLayer2AdditivetOpacity`, frost additive mask top/bottom/amount.
- `WeatherUI.framework/default.metallib` (26 modules): `aegir_*` (planet / starfield / luna / saturn / gaseous /
  sprite / locdot / threshold / post / display shaders), `droplets_fragment`, `frost_fragment`,
  `weather_material_match_fragment`, `vfx_custom_shader_WeatherV136DefaultBackground_shader_227::vfx_fragment`,
  `compute_apl`, `compute_convert_xrsrgb_to_p3`, `compute_apply_dimming`.

**HVShaders.metal #8 (`hv_weather_atmosphere_fragment`) is synthetic** (no hash/noise/fbm sky, no gradient
palette, no starfield/rain/frost fragment). Real WeatherUI is a stack of Aegir planet shaders + the three
foreground effect fragments above using `ForegroundEffectShaderParameters` and texture inputs.

---

## 6. ResponsiveArt / PatchworkScenes — GPU Navier-Stokes fluid solver

Metallibs: `ResponsiveArtPosterExtension.appex/ResponsiveArt.binary.metallib` (22 modules),
`PatchworkScenes_PatchworkScenes.bundle/default.metallib` (12), `Patchwork_Patchwork.bundle/default.metallib` (10),
`Setup.app/PatchworkScenes.metallib` (21). All fluid kernels are compute kernels on `texture2d<half>` with
`gid uint2` and sampler `coord::normalized, address::clamp_to_edge, filter::linear`, using `inv = 1/float2(width,height)`,
`uv = (float2(gid)+0.5)*inv` (no uniform texelSize; dimensions taken from output texture or input `u`).

- `fluidSimVorticity(output, u)`: `curl = 0.5h * ((u(uv+dx).y - u(uv-dx).y) - (u(uv+dy).x - u(uv-dy).x))`
  (computed in half); writes `half4(curl,0,0,0)`.
- `fluidSimVorticityConfinement(output, omega, u, epsilon float b0, deltaTime float b1)`:
  `L/R/T/B = omega(uv±dx/±dy).x`, `C = omega(uv).x`;
  `g = 0.5h*float2(|R|-|L|, |T|-|B|)`; `g /= half(length(g)+1e-4)`; `force = half2(g.x, -g.y)`;
  `vel = u(uv).xy + half(epsilon) * C * half(deltaTime) * force`; writes `half4(vel,0,0)`.
- `fluidSimDivergence(output, w)`: `0.5h*((w(+x).x - w(-x).x) + (w(+y).y - w(-y).y))`, clamped ±65504 half;
  writes `half4(div,0,0,0)`.
- `fluidSimJacobiPressure(output, x, b, alpha b0, rBeta b1)`: float sum `L+R+B+T + alpha*b(uv).x`,
  output `clamp(half(sum*rBeta), ±65504)` in lane x.
- `fluidSimJacobi(output, x, b, alpha, rBeta)`: same for all 4 components in float, half clamp, writes half4.
- `fluidSimGradient(output, w, p)`: `w(uv).xy - 0.5*float2(p(+x).x-p(-x).x, p(+y).x-p(-y).x)`, clamp ±65504, half2.
- `fluidSimBoundaryVelocity(output, x, boundary)`: `b = boundary(uv).rg`; `dir = (b==0) ? -1 : +1` per comp;
  `v = x(uv + b*inv).rg * dir * ((boundary.b == 0) ? 1 : 0)` (sampler state 1 for x).
- `fluidSimBoundaryPressure(output, x, boundary)`: `p = x(uv + boundary.rg*inv).r` broadcast to half4.
- `fluidSimAdvect(output, u, x, timestep, numericalDiffusion, cubicInterp bool)`: semi-Lagrangian
  `uv - timestep * u(uv).xy` on `x`, optional cubic (Catmull-Rom-like half interpolation with 1/6≈0.166626 weights)
  selected by `cubicInterp`; full formula in `pseudo/ResponsiveArt_binary__fluidSimAdvect.txt`.
- `fluidSimTextureBoundaryGenerator(output)`: generates boundary texture (see pseudo).
- `responsiveArtDyeNode(output, arguments ResponsiveArtDyeArguments {float aspectRatio; int numInstances; bool velocityTreatment;} ,
  instances ResponsiveArtDyeInstance[ ] {float2 normalizedPoint @0; float radius @8; float4 color @16;} (32 B stride)):
  draws instance splats with velocity treatment; see pseudo.
- Combining/color nodes: `colorMatrixNode(ColorMatrixNodeShaderArgument {float4x4 col1To4; float4 col5;}, 80 B)`,
  `rampNode(RampArguments {int type, interpolationMode, rampKeysLength;} + RampKey {float position; pad; float4 color; 32 B})`,
  `lookupNode(LookupArguments {float2 indexRange,darkUV,lightUV})`, `rampLookupNode` (dual ramps + color matrices + AB interpolation),
  `compositeNode`/`composite3`/`compositeConstant` (`operation` int, pre/post color matrices, bool inputOnTop),
  `computeCopy(copySampleMode int)`, `constantColor`, `patchworkLimitNode(LimitArguments {float4 limitLower, limitUpper})`,
  `textureTransform(float3x3 transform, float2 anchorPoint)`.

**HVShaders.metal #6 (`HVFluidSimUniforms`, `hv_flow_*`) is synthetic.** Exact corrections: use compute kernels +
texture-size `inv` (no single uniform struct), half precision lanes/clamps (±65504), `rBeta*(L+R+B+T+alpha*b)`
Jacobi pressure, force `(g.x,-g.y)` scaled by `epsilon*C*dt` in confinement, separate `fluidSimBoundaryVelocity`/
`BoundaryPressure`/`fluidSimJacobi` kernels, no `hv_flow_splat` entry, advection with optional cubic and no
velocity clamp ±6 / texel*90, `responsiveArtDyeNode` instance struct layout (32 B), and `rampLookupNode` uses
explicit ramp keys + 4x4+4 color matrices (no fixed 5-stop Hermite in shader). The `hv_flow_ramp_render` harmonic
wave/dye composite is invented; composite output goes through `compositeNode`/`rampLookupNode` chains.

---

## 7. DimensionalAnalog ("Fade"/"Dimensional Analog" poster) — mesh/heightfield renderer

File: `ClockFacePosters.framework/PlugIns/DimensionalAnalogPosterExtension.appex/default.metallib` (9 modules):
`quadVertex`, `quadHeightfieldFragment`, `meshVertex`, `meshFragment`, `shadowQuadVertex`, `shadowMeshVertex`,
`varianceShadowMeshFragment`, `blendTextureFragment`, `fullscreenQuadVertex`.

Uniform structs (exact):
- `FrameData` (400 B, buffer loc 10): `float4x4 projectionMatrix @0`, `modelViewMatrix @64`, `modelMatrix @128`,
  `float3x3 normalMatrix @192`, `shadowProjectionMatrix @240`, `shadowModelViewMatrix @304`,
  `float3 cameraPosition @368`, `float smearFactor @384` (16 B padding? struct 400).
- `Material` (80 B, buffer 12): `float roughness @0`, `subsurfaceStrength @4`, pad, `float3 albedo @16`,
  `transmissionFactor @32`, `diffuseFactor @36`, pad, `float3 emissive @48`, `emissiveFactor @64`.
- `LightingInfo` (208 B, buffer 13): `lightColor float3 @0`, `lightDirection float3 @16`,
  3 hand blocks each `handShadowStart float2, handShadowEnd float2, handShadowHeight, handShadowRadius,
  handGlowStrength, handGlowColor float3` at @32/@80/@128, `handsEmissiveGlowColor float3 @176`,
  `nightMode @192`, `diagonalGradientStrength @196`.
- `ParallaxDepthInfo` (96 B, buffer 16): `fullWidth @0`, `maxDepth @4`, `normalScale @8`, `debossHandAngle @12`,
  `debossExtent @16`, `debossStrength @20`, pad, `shadowPVMatrix float4x4 @32`.
- `HandGeometryInfo` (32 B, buffer 15): `handStart float2 @0`, `handEnd @8`, `handRadius @16`, `armWidth @20`, `centerRadius @24`.
- `ShadowData` (144 B, buffer 14): `projectionMatrix @0`, `modelViewMatrix @64`, `smearFactor @128`.

Textures (quadHeightfieldFragment): `heightMap half texture(0)`, `varianceShadowMap float texture(2)`,
`ambientIBLCube half texturecube(3)`, `grainNormalMap half texture(5)`; meshFragment adds `blurredBgMap half texture(4)`.
Algorithm: full 3D heightfield raytrace with parallax depth (heightMap lookup, 3 hand shadow/glow cylinders,
debossed hand angle, shadowPVMatrix variance shadows, IBL cubemap, grain normal, transmission/emissive,
nightMode, diagonal gradient), mesh and shadow passes. **HVShaders.metal #7 (`HVFadeUniforms`,
`hv_fade_heightfield_fragment`) does not correspond to these shaders** — it invents 2D procedural hands,
uniform fields (viewSize, hourAngle, etc.) that do not exist, and 5-tap derivative normals; real hands are 3D
meshes (`meshVertex`+`meshFragment`) with `HandGeometryInfo`, `LightingInfo`, `FrameData`.

---

## 8. HomeAccessoryControlUI — spectrum color shader

File: `System/Library/PrivateFrameworks/HomeAccessoryControlUI.framework/default.metallib` (2 modules):
`vertexShader` (Vertex {float2 pos}, vid uint → position), `fragmentShader`:
args `normalPos float2 [[stage_in]]`, `pos float4 [[position]]`, `fragmentShaderArgs FragmentShaderArguments
{ushort startColor @0, ushort endColor @2} [[buffer(0)]]`. Exact `Spectrum::colorRGBAtPosition` formula is in
`recovered_misc.metal`: `t=(normalPos.x+1)/2; T=clamp(mix(startColor,endColor,t),0,1000); x=1e6/T`;
if `x<1000 || x>40000` → black; else threshold 6500: piecewise `num/(den+x)+add` with constants
`(1745.042,1216.617,-8257.8)/(-2666.347,-2173.101,2575.283)+(0.5599539,0.703812,1.899375)` for x>6500,
else `(0,-2902.196,-8257.8)/(0,1669.58,2575.283)+(1,1.330267,1.899375)`; clamp [0,1], alpha 1.
No corresponding section exists in HVShaders.metal.

---

## 9. Cerberus — noise swirl renderer

File: `Applications/Cerberus.app/default.metallib` (5 modules):
`generate_noise_kernel`, `render_intermediate_kernel`, `composite_kernel`, `quad_vertex`, `quad_fragment`.
- `generate_noise_kernel(thread_id uint3, thread_count uint3, texture3d<half, write> tex [[texture(0)]])`:
  `p = (float3(thread_id)+0.5)/float3(texSize)`; `q = (p.x*0.4, p.y*0.4, sin(p.z*2π), cos(p.z*2π))`;
  `genThreeComponentNoise(q.xyz, q.w) = 0.7*(snoise4D(q) + 0.5*snoise4D(q*2, w*1.4) + 0.25*snoise4D(q*4, w*2))`;
  writes `half4(v)` (full 4D simplex `snoise` IR in `ir/Cerberus_default__generate_noise_kernel.ll`).
- `render_intermediate_kernel(thread_id, thread_count, time b0, radius b1, noise_tex tex0, tex tex1 write)`:
  `p = (float2(thread_id)+0.5)*2/extent - 1`; if function-constant `useSuperEllipse`:
  `q = max(sqrt(|p.x|^4 + |p.y|^4) - radius, 0); v = 1 - exp(-5*q^4)`; else `d = max(|p|-radius,0);
  s = pow(d,2); v = pow(dot(s,s), 4)` (check pseudo/IR; IR: `%45 = pow(%44,2); %46 = dot(%45,%45); %47 = pow(%46,4)`);
  writes `half4(v)`.
- `composite_kernel(thread_id, thread_count, decay b0, time b1, direction b2, src_tex write tex0,
  src_tex_smp tex1, noise_tex tex2 3D, dst_tex_smp tex3)`: centered read of dst, samples 3D noise at
  `uv ± 1/64` (`0.015625`) with `z=fract(time*0.01)`, curl-like gradient `(0.5*(ny1-ny0), -0.5*(nx1-nx0))`
  plus `(uv*0.03125-0.015625)*(-direction)`, half displacement, advects src, blends
  `(1-src)*0.7001953*srcAdv + src*0.3000488`, multiplies `(1-dst.a)*decay`, adds to dst, clamps [0,1] half4.
- `quad_vertex` passes `float4(position,1)`; `quad_fragment` samples intermediate texture at centered UV
  `(pos.xy + (texSize - resolution)/2) / texSize`.
HVShaders.metal #10 (`HVShockwaveUniforms` / `hv_shockwave_cerberus_fragment`) is synthetic and does not
correspond to these kernels.

---

## 10. Other relevant libraries found

- **IconRendering.framework/default.metallib** (14 modules) + **HeadBoardIconRendering.framework/default.metallib**
  (2): SwiftUI stitchable icon glass functions `glassHighlight`, `glassHighlight_v1`,
  `shapeAwareGradientMask`, `simplifiedShapeAwareGradientMask`, `sdfFill`, `glow`, `clampToEdges`, `clampedPlusL`,
  each with `_v1` variant. `glassHighlight` (exact formula in `recovered_misc.metal`) takes `(position, height,
  inset, spread, bias_amount, curvature, light_dir, color, sdfScale, sdfZero, texture t)` and computes a
  rim-normalized rational specular band from SDF distance `.r` and normal `1 - 2*gb`, with curvature smoothstep
  and half `fwidth` edge mask.
- **RenderBox.framework/default.metallib** (109 modules, SwiftUI rendering): contains SwiftUI's own
  `glassBackground_v1` / `glassForeground_v1` in `shader_system_glass.metal` (different uniform ABI:
  `RB::Shader::Glass::BackgroundUniforms` via raw `ptr addrspace(2)` + `RB::shaderVariant` bits + multi-level
  layer mip array; IR dumped at `ir/RenderBox_default__filter_blur_fragment.ll` only for filter; extract
  glassBackground_v1/glassForeground_v1 with `tools/extract_ir.py` if needed), plus `filter_blur_fragment`,
  `distanceGradient_v1`, `ovalizeGradient_v1`, `displacementMap_v1`, `uber_fragment`/`uber_resolve_fragment`,
  path coverage/distance, `spill_fragment`.
- **SiriUICore.framework** default/archive: `SiriBlur`, `siriAuraFragmentShader`, `siriFlameFragmentShader`,
  `EdgeLightFragment(2)`, `IntelligentLight*Frag`, `sphereFrag`, etc.
- **SoundScapesVFXScenes.framework/default.metallib** (39 modules): VFX custom shaders and particle kernels
  for ocean, fire, stream, noise, forest, rain, night (full list in inventory).
- **CoreMaterial3D** (191), **CoreUI** (1 hash-named), **PhotosSwiftUICore** (10 scan/shimmer effects),
  **MediaCoreUI** (12 material/pinch shaders), **SiriSharedUI** (`AppleIntelligenceSDF` + 2), etc. are present
  in the inventory but outside the primary scope.

---

## 11. Data / texture inputs required by the corrected shaders

- **QuartzCore glass**: only backdrop `source_texture` (with mip chain for `sample(..., level(lod))`) and, for
  `glass_background_all` / `glass_foreground` non-SDF variants, an `sdf_texture` (r = signed distance, gb =
  gradient, a = coverage/alpha; float texture). No noise textures, LUTs, or runtime-generated arrays are
  required. `edr_scale` and extra buffer indices (1, 6, 9) must be bound as in §2.1. The `lph` variant
  expects the 240-byte half-tail `GlassBackgroundUniforms` (or share layout carefully; do not alias lpf/lph).
- **MaterialTimeKit**: SwiftUI layer texture (half4) + `info[5]` affine/clamp transform; sheen functions need a
  device float buffer laid out per §3 and args `count/sheenInstances/showDebug/springEnabled`.
- **DesignLibrary Siri**: compute target texture (half RGBA, size must match `effect.size`), 272-byte
  `SiriWaveUniforms` with all 36 wave floats (defaults must be supplied by app), `siriEffectMode` function constant
  or use `siriEffect_wave`/`siriEffect_fluidDots` directly. No textures beyond output.
- **WeatherUI**: `ForegroundEffectShaderParameters` 112 B, `backgroundTexture`, `backgroundBlurTexture`,
  `frostSpriteTexture` (real apple frost sprite asset in WeatherUI bundle), plus generated inputs in vertex_main.
- **ResponsiveArt**: velocity/dye/pressure/divergence/curl/boundary half textures sized to face resolution;
  `ColorMatrixNodeShaderArgument` (80 B), ramp key buffers, lookup source/dye textures per scene.
- **DimensionalAnalog**: heightMap (half), varianceShadowMap (float), ambientIBLCube, grainNormalMap,
  blurredBgMap, meshes for hands and dial, frame/material/lighting/parallax/hand/shadow uniform buffers.
- **Cerberus**: 3D noise texture (e.g. 64³ half generated by `generate_noise_kernel`), intermediate 2D half
  texture, and source/dst textures for feedback composite.
- **IconRendering**: SDF texture (r = distance, gb = normal-ish), layer texture, stitch args.

---

## 11b. Honest limits

- The hand-written `.metal` files in this directory were produced under time pressure and were **not compiled**
  with Apple's Metal compiler (no `metal`/`metallib` toolchain was installed). Treat `ir/*.ll` and
  `pseudo/*.txt` as the authoritative recovered artifacts; `recovered_quartzcore_glass.metal` covers the full
  `glass_background_sdf_all`/`glass_background_all`/`glass_foreground`/`chromatic_aberration(_map)`/blur/
  brim/rim/outline paths, `recovered_materialtimekit.metal` covers the four MaterialTimeKit entries (except
  the ray-marched helper of `specularEdgeHightlightBoxSearch`, whose IR/pseudo are dumped),
  `recovered_misc.metal` covers HACU, IconRendering `glassHighlight`, ResponsiveArt core fluid kernels,
  Siri `fluidDots`, Cerberus render/composite/quad (Cerberus `generate_noise_kernel`'s 4D simplex body and
  Siri `siriWaveCore` are fully dumped as IR/pseudo but not hand-transcribed into Metal).
- `pseudo/*.txt` is a heuristic IR-to-C printer; a few vector `insertelement`/`shufflevector` lines display
  imprecisely (e.g. vector constants). Where a detail mattered (QuartzCore glass, MaterialTimeKit, Siri
  uniforms, HACU, ResponsiveArt, Cerberus) the report and recovered Metal were written against the raw .ll.
- `RenderBox.framework` SwiftUI `glassBackground_v1`/`glassForeground_v1` exist and likely back SwiftUI
  `glassEffect` surfaces, but were not decoded in depth here (beyond confirming module presence and uniform
  ABI); their IR is in the firmware metallib and can be extracted with `tools/extract_ir.py`.
- `CoreMaterial3D.framework` (191 modules) and SoundScapes VFX modules (39) were inventoried, not analyzed.

---

## 12. Summary of highest-impact corrections for `Shaders/HVShaders.metal`

1. Replace `HVGlassUniforms` + `hv_glass_background_sdf_all` with the exact structs in §2.1 and the
   `glass_background_sdf_all_lpf` implementation in `recovered_quartzcore_glass.metal` (SDF uniforms,
   2×2 `displacement_mat`, dual inner/outer dome refraction, piecewise `blur_alpha/dist` LOD, half-precision
   ring-shadow/shadow CDF polynomial, 9 half4 color-matrix rows, `shadow_contribution` resampling, `face_opacity`,
   `blur_fill_*`, `edge_bleed_*`, `refraction_threshold0/1`, `holding_tone`, `clamp_limit`, `edr_scale`,
   exact highlight key/fill rational + contrast curve + highlight extension).
2. Replace chromatic-aberration helper with exact `aberrate_texture` tap/weight structure and add
   `chromatic_aberration_lpf` (3-tap `r/g/b_offset`, `uv_min/max`, channel weights 0.5/1/3/0.5) and
   `chromatic_aberration_map_lpf`; add `glass_foreground_lpf`/`glass_foreground_sdf_lpf` with exact
   `GlassForegroundUniforms` (80 B).
3. Replace synthetic Kawase blur with exact `downsample_blur_2/4`, `downsample_4/6/8`, `narrow_blur_7..27`
   (host `offset[]`/`weight[]` uniforms, 96/112 B structs, optional divide + RGB-only EDR).
4. Replace MaterialTimeKit shader #4 with the four stitchable functions in `recovered_materialtimekit.metal`.
5. Replace Siri shader #5 with DesignLibrary compute kernels (`siriEffect` dispatch, 272-byte `SiriWaveUniforms`,
   `siriWaveCore`/`siriFluidDotsCore`, `spectralRings`); drop invented palette/orb/edge SDF.
6. Replace ResponsiveArt #6 with exact half-precision compute fluid kernels (§6; `recovered_misc.metal`) and
   node graphs; replace DimensionalAnalog #7 with the mesh/heightfield/variance-shadow shader family and
   exact `FrameData`/`Material`/`LightingInfo`/`ParallaxDepthInfo`/`HandGeometryInfo` structs.
7. Replace WeatherUI #8 with `weather_material_match_fragment`/`droplets_fragment`/`frost_fragment` +
   `ForegroundEffectShaderParameters` (112 B); add HACU `Spectrum::colorRGBAtPosition`; replace Cerberus
   shader #10 with the 5 real kernels; replace synthetic `hv_wallpaper_sculpt_fragment`/`hv_soundscapes_vfx_fragment`
   (SoundScapes has 39 real VFX modules in inventory) as needed.
