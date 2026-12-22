// ============================================================================
// Recovered QuartzCore (CA::OGL::Metal) shaders — Apple HomeView OS 27.3 (24V669)
// Derived directly from LLVM AIR bitcode in:
//   System/Library/Frameworks/QuartzCore.framework/default.metallib
//   functions: glass_background_sdf_all_lpf/lph, glass_background_all_lpf,
//              glass_foreground_lpf/lph, glass_foreground_sdf_lpf/lph,
//              chromatic_aberration_lpf/lph, chromatic_aberration_map_lpf,
//              downsample_blur_2/4_frag, downsample_4/6/8_frag, narrow_blur_*,
//              brim_init/jump/outline, rim_outline, simple_rim,
//              sdf_gen_field, sdf_gen_gradients.
// Exact uniform layouts / field names / offsets extracted from !air.struct_type_info.
// Math is the float ("lpf") variant.  The "lph" variant uses half precision for
// colors and stores scalar fields from offset 160 onward as half (see SHADERS.md).
// ============================================================================
#include <metal_stdlib>
using namespace metal;

// ---------------------------------------------------------------------------
// Exact uniform structs (offsets in bytes; float variant)
// ---------------------------------------------------------------------------
struct SdfFragmentUniforms {            // 48 bytes
    float4 arg;                         // @0   mode<4: xy=halfExtent, z=mode, w=ellipseGradMix
    float4 tr;                          // @16  gradient transform rows xy/zw
    float4 arg2;                        // @32  mode4: xy=circularBlend, z=radius; mode>4: 4 corner radii
};

struct GlassBackgroundUniforms {        // 320 bytes (lpf; lph = 240 with half tail)
    float4 displacement_mat;            // @0   rows xy/zw 2x2 matrix applied to SDF gradient
    float inner_refraction_amount;      // @16
    float inner_refraction_inv_height;  // @20
    float outer_refraction_amount;      // @24
    float outer_refraction_inv_height;  // @28
    float refraction_threshold0;        // @32
    float refraction_threshold1;        // @36
    float blur_radius;                  // @40
    float edge_bleed_blur_radius;       // @44
    float edge_bleed_amount;            // @48
    float edge_bleed_inv_height;        // @52
    float shadow_amount;                // @56
    float shadow_inv_height;            // @60
    float2 shadow_offset;               // @64
    float shadow_blur_radius;           // @72
    float shadow_inv_radius;            // @76
    half4 face_cm0;                     // @80
    half4 face_cm1;                     // @88
    half4 face_cm2;                     // @96
    half4 bleed_cm0;                    // @104
    half4 bleed_cm1;                    // @112
    half4 bleed_cm2;                    // @120
    half4 shadow_cm0;                   // @128
    half4 shadow_cm1;                   // @136
    half4 shadow_cm2;                   // @144
    float shadow_contribution;          // @152
    float shadow_face_opacity;          // @156
    float blur_alpha0;                  // @160 (lph: half @160)
    float blur_alpha1;                  // @164
    float blur_alpha2;                  // @168
    float blur_alpha3;                  // @172
    float blur_dist0;                   // @176
    float blur_dist1;                   // @180
    float blur_dist2;                   // @184
    float blur_dist3;                   // @188
    float edge_bleed_dist0;             // @192
    float edge_bleed_dist1;             // @196
    float edge_bleed_opacity;           // @200
    float face_opacity;                 // @204
    float2 bleed_darken;                // @208
    float shadow_dist_offset;           // @216
    float shadow_opacity;               // @220
    float refraction_opacity;           // @224
    float holding_tone_opacity;         // @228
    float sdr_shadow_dist0;             // @232
    float sdr_shadow_inv;               // @236
    float2 ring_shadow_offset;          // @240
    float ring_shadow_stroke_width;     // @248
    float ring_shadow_radius;           // @252
    float ring_shadow_opacity;          // @256
    float ring_shadow_mask;             // @260
    float2 key_fill_highlight_dir;      // @264
    float key_fill_highlight_height;    // @272
    float key_fill_highlight_spread;    // @276
    float key_fill_highlight_amount;    // @280
    float key_fill_highlight_effect_offset; // @284
    float key_fill_highlight_color_bias;    // @288
    float blur_fill_blur_radius;        // @292
    float blur_fill_lighten_opacity;    // @296
    float blur_fill_darken_opacity;     // @300
    float blur_fill_normal_opacity;     // @304
    float aberration_amount;            // @308
    float2 aberration_dir;              // @312
};

struct GlassBackgroundUniformsExt {     // 28 bytes
    float inv_aberration_height;        // @0
    float aberration_offset;            // @4
    float sdr_white_value;              // @8
    float clamp_limit;                  // @12
    float face_color_matrix_max_luma_complement; // @16
    bool preserve_hue;                  // @20
    bool blur_fill_enabled;             // @21
    bool stroke_mode;                   // @22
    bool highlight_extension;           // @23
    bool wants_highlight_bias_correction; // @24
};

struct GlassBackgroundUniformsSdf {     // 368 bytes
    SdfFragmentUniforms sdf;            // @0
    GlassBackgroundUniforms glass;      // @48
};

struct GlassForegroundUniforms {        // 80 bytes (padded; 72 used)
    float4 displacement_mat;            // @0
    float refraction_amount;            // @16
    float inv_refraction_height;        // @20
    float refraction_offset;            // @24
    float aberration_amount;            // @28
    float inv_aberration_height;        // @32
    float aberration_offset;            // @36
    float2 aberration_dir;              // @40
    float edge_start;                   // @48
    float edge_end;                     // @52
    float edge_opacity_start;           // @56
    float edge_opacity_end;             // @60
    float2 refraction_dir;              // @64
};

struct GlassForegroundSdfUniforms {     // 128 bytes
    SdfFragmentUniforms sdf;            // @0
    GlassForegroundUniforms glass;      // @48
};

struct ChromaticAberrationUniforms {    // 40 bytes
    float2 r_offset;                    // @0
    float2 g_offset;                    // @8
    float2 b_offset;                    // @16
    float2 uv_min;                      // @24
    float2 uv_max;                      // @32
};

struct DownsampleBlurUniforms {         // 96 bytes
    float2 offset[8];                   // @0   (8 * 8 bytes)
    float4 weight[2];                   // @64
};

struct NarrowBlurUniforms {             // 112 bytes (96 + float divide + padding)
    float2 offset[8];                   // @0
    float4 weight[2];                   // @64
    float divide;                       // @96
};

// ---------------------------------------------------------------------------
// CA::OGL::Metal::ShaderUtils<float>::supercircle_sdf (exact)
// returns (signed distance, grad.x, grad.y)
// ---------------------------------------------------------------------------
static inline float3 ca_supercircle_sdf(float2 p, float2 halfExtent, float radius, float2 circularBlend) {
    float r = fabs(radius);
    float rExp = r * 1.528665f;                         // 0x3FF8756960000000
    float maxBlend = max(circularBlend.x, circularBlend.y);
    float rEff = mix(rExp, r, maxBlend);

    float2 q = p - halfExtent + float2(rExp);           // used only for insideEdge/grad
    float2 d = p - halfExtent + float2(rExp);
    float2 a = fabs(max(float2(0.0f), d / float2(rExp))); // rExp clamped implicitly (>0)
    // guard for radius==0: rExp=0 -> division; Apple IR divides directly (radius>0 expected)
    float lenA = length(a);
    float maxA = max(a.x, a.y);
    float minA = min(a.x, a.y);
    float k = (maxA == 0.0f) ? 0.0f : saturate(minA / maxA);

    // exact quartic corner polynomial (constants from IR)
    float poly = ((((-0.926054f * k + 3.15601f) * k - 3.64122f) * k + 1.26803f) * k + 0.268531f);
    float oneMinus = 1.0f - (k * k) * saturate(lenA) * poly;
    float dSquircle = (lenA + 1.0f) - 1.0f / oneMinus;

    float2 cVec = max(float2(0.0f), a * 1.528665f - float2(0.528665f));
    float dCirc = length(cVec) * 0.6541656f + 0.3458344f;

    float bx = mix(dSquircle, dCirc, circularBlend.x);
    float by = mix(dSquircle, dCirc, circularBlend.y);

    float sgn = (a.y > a.x) ? 1.0f : -1.0f;
    float cornerBlend = saturate(0.5f - sgn + sgn * k);
    float dCornerNorm = mix(bx, by, cornerBlend) - 1.0f;

    float insideEdge = min(max(q.x, q.y), 0.0f) + rExp * float(half(dCornerNorm)); // IR truncates norm to half

    float2 posQ = max(float2(0.0f), q);
    float2 grad;
    if (posQ.x + posQ.y > 0.0f) {
        grad = normalize(posQ);
    } else {
        grad = (q.x > q.y) ? float2(1.0f, 0.0f) : float2(0.0f, 1.0f);
    }
    // note: IR multiplies gradient by 1.528665 only in circular fallback? No:
    // insideEdge uses rExp * dCornerNorm; gradient is plain normalize(posQ).
    return float3(insideEdge, grad.x, grad.y);
}

// ---------------------------------------------------------------------------
// compute_sdf_with_mode — result = (sdf, gradT.x, gradT.y, 1.0)
// ---------------------------------------------------------------------------
static inline float4 ca_compute_sdf(float2 p, int mode, constant const SdfFragmentUniforms &sdf) {
    float2 halfExt = sdf.arg.xy;
    if (mode < 4) {
        float2 d = fabs(p) - halfExt;
        float2 sgn = float2(p.x >= 0.0f ? 1.0f : -1.0f, p.y >= 0.0f ? 1.0f : -1.0f);
        float2 gAxis = (d.x > d.y) ? float2(1.0f, 0.0f) : float2(0.0f, 1.0f);
        gAxis *= sgn;
        float dist = max(d.x, d.y);
        float2 eq = float2(p.x, (sdf.arg.x * p.y) / sdf.arg.y);
        float2 gEll = eq * rsqrt(dot(eq, eq));
        float2 g = mix(gAxis, gEll, sdf.arg.w);
        g *= rsqrt(dot(g, g));
        float2 gt = float2(dot(g, sdf.tr.xy), dot(g, sdf.tr.zw));
        return float4(dist, gt.x, gt.y, 1.0f);
    }
    if (mode == 4) {
        float3 sc = ca_supercircle_sdf(fabs(p), halfExt, sdf.arg2.z, sdf.arg2.xy);
        float2 sgn = float2(p.x >= 0.0f ? 1.0f : -1.0f, p.y >= 0.0f ? 1.0f : -1.0f);
        float2 gSC = sc.yz * sgn;
        float2 eq = float2(p.x, (sdf.arg.x * p.y) / sdf.arg.y);
        float2 gEll = eq * rsqrt(dot(eq, eq));
        float2 g = mix(gSC, gEll, sdf.arg.w);
        g *= rsqrt(dot(g, g));
        float2 gt = float2(dot(g, sdf.tr.xy), dot(g, sdf.tr.zw));
        return float4(sc.x, gt.x, gt.y, 1.0f);
    }
    // mode > 4: per-corner radii in arg2 (exact shuffle order from IR)
    float4 a2 = sdf.arg2;
    float4 ra = float4(a2.x, a2.x, a2.w, a2.y);          // <0,0,3,1>
    float4 rb = float4(a2.y, a2.w, a2.z, a2.z);          // <1,3,2,2>
    float4 avg = (ra + rb) * 0.5f;
    float4 ratio = float4(sdf.arg.x, sdf.arg.y, sdf.arg.x, sdf.arg.y) / avg;
    float4 blend = saturate((-1.528665f - ratio) * (-1.891557f));
    blend = select(avg < float4(0.0f), float4(1.0f), blend);

    float3 best = ca_supercircle_sdf(p, halfExt, a2.y, float2(blend.x, blend.w));
    float3 c1 = ca_supercircle_sdf(float2(-p.x, p.y), halfExt, a2.x, float2(blend.x, blend.y));
    if (c1.x > best.x) best = float3(c1.x, -c1.y, c1.z);
    float3 c2 = ca_supercircle_sdf(float2(p.x, -p.y), halfExt, a2.z, float2(blend.z, blend.w));
    if (c2.x > best.x) best = float3(c2.x, c2.y, -c2.z);
    float3 c3 = ca_supercircle_sdf(float2(-p.x, -p.y), halfExt, a2.w, float2(blend.z, blend.y));
    if (c3.x > best.x) best = float3(c3.x, -c3.y, -c3.z);

    float2 eq = float2(p.x, (sdf.arg.x * p.y) / sdf.arg.y);
    float2 gEll = eq * rsqrt(dot(eq, eq));
    float2 g = mix(best.yz, gEll, sdf.arg.w);
    g *= rsqrt(dot(g, g));
    float2 gt = float2(dot(g, sdf.tr.xy), dot(g, sdf.tr.zw));
    return float4(best.x, gt.x, gt.y, 1.0f);
}

// ---------------------------------------------------------------------------
// Exact half-precision normal-CDF minimax polynomial used for ring shadow
// (IR: half ops; 0xH3400=0.25, 0xH3800=0.5, 0xHC000=-2, 0xH4400=4)
// ---------------------------------------------------------------------------
static inline half ca_ring_cdf_half(float z) {
    half h = half(z * 0.70709997f);       // 0x3FE6A09020000000
    half s = saturate(h * half(0.25h) + half(0.5h));
    half u = s * half(4.0h) + half(-2.0h);
    half u2 = u * u;
    half p = fma(half(0xH1A0D), u2, half(0xHA869));   // 0.002954483, -0.03445435
    p = fma(p, u2, half(0xH3162));                    // 0.1682129
    p = fma(p, u2, half(0xHB87C));                    // -0.5605469
    p = fma(p, u, half(0xH3800));                     // 0.5
    return p;
}
static inline float ca_ring_shadow_factor(float d0, float d1, float radius) {
    float inv = 1.0f / max(radius, 1e-6f);
    half a = ca_ring_cdf_half(d0 * inv);
    half b = ca_ring_cdf_half(d1 * inv);
    return float(saturate(a - b));
}

// ---------------------------------------------------------------------------
// Exact aberration vector transform from IR (note unusual rotation rows)
// ---------------------------------------------------------------------------
static inline float2 ca_transform_aberration_dir(float4 dm, float2 ab, float2 grad) {
    float2 r0 = float2(dot(dm.xy, ab), ab.x * dm.y - ab.y * dm.x);
    float2 r1 = float2(dot(dm.zw, ab), ab.x * dm.w - ab.y * dm.z);
    float a = dot(r1, grad);
    float b = dot(r0, grad);
    return float2(a, b);
}

static inline float ca_blur_lod(float blur, float texelQuarter = 0.0f) {
    float r = (blur < 2.0f) ? (blur * 0.5f + 1.0f) : blur;
    return max(0.0f, log2(r));
}

// ---------------------------------------------------------------------------
// Exact 7-tap spectral aberration (3 positive + 4 negative taps, cubic 4-tap box)
// texelQuarter = 0.25 / float2(textureWidth, textureHeight)
// normalizeColors corresponds to arg3 (true from glass_background).
// ---------------------------------------------------------------------------
static inline float4 ca_aberrate_texture(
    texture2d<float> tex, sampler s, float2 uv, float2 aberVec,
    bool normalizeColors, bool cubic, float blurRadius, float2 texelQuarter)
{
    float4 acc = float4(0.0f);
    float w = 1.0f;
    for (int i = 0; i < 3; ++i) {
        float2 baseUV = uv + w * aberVec;
        float lod = ca_blur_lod(blurRadius);
        float4 c;
        if (cubic) {
            float2 off = lod * texelQuarter;
            float4 t0 = tex.sample(s, baseUV + float2(0.0f, 0.0f), level(lod));
            float4 t1 = tex.sample(s, baseUV + float2(0.0f, -off.y), level(lod));
            float4 t2 = tex.sample(s, baseUV + float2(-off.x, 0.0f), level(lod));
            float4 t3 = tex.sample(s, baseUV + float2(-off.x, -off.y), level(lod));
            c = (t0 + t1 + t2 + t3) * 0.25f;
        } else {
            c = tex.sample(s, baseUV, level(lod));
        }
        float a = max(c.a, 1e-6f);
        float2 rg = c.rg / a;
        float r = (fabs(rg.x) < 1e-6f) ? 0.0f : rg.x;
        float g = (fabs(rg.y) < 1e-6f) ? 0.0f : rg.y;
        acc.r += r * w;
        acc.g += g * (1.0f - w);
        acc.a += c.a;
        w -= 1.0f / 3.0f;
    }
    w = 0.0f;
    for (int i = 0; i < 4; ++i) {
        float2 baseUV = uv - w * aberVec;
        float lod = ca_blur_lod(blurRadius);
        float4 c;
        if (cubic) {
            float2 off = lod * texelQuarter;
            float4 t0 = tex.sample(s, baseUV + float2(0.0f, 0.0f), level(lod));
            float4 t1 = tex.sample(s, baseUV + float2(0.0f, -off.y), level(lod));
            float4 t2 = tex.sample(s, baseUV + float2(-off.x, 0.0f), level(lod));
            float4 t3 = tex.sample(s, baseUV + float2(-off.x, -off.y), level(lod));
            c = (t0 + t1 + t2 + t3) * 0.25f;
        } else {
            c = tex.sample(s, baseUV, level(lod));
        }
        float a = max(c.a, 1e-6f);
        float2 gb = c.gb / a;
        float g = (fabs(gb.x) < 1e-6f) ? 0.0f : gb.x;
        float b = (fabs(gb.y) < 1e-6f) ? 0.0f : gb.y;
        acc.g += g * (1.0f - w);
        acc.b += b * w;
        acc.a += c.a;
        w += 1.0f / 3.0f;
    }
    float avgA = acc.a * 0.14285715f;
    float3 col = acc.rgb * float3(0.5f, 0.33333334f, 0.5f);
    // IR literal result (arg3=true): {col.r*avgA, col.g*avgA, col.b, avgA*avgA}
    if (normalizeColors) {
        return float4(col.r * avgA, col.g * avgA, col.b, avgA * avgA);
    }
    return float4(col.rgb, avgA);
}

// ---------------------------------------------------------------------------
// lerp helper matching linear piecewise fade (edge_bleed_thresholds etc.)
// ---------------------------------------------------------------------------
static inline float ca_linear_fade(float x, float a, float b) {
    return saturate((x - a) * (1.0f / (b - a)));
}

// ---------------------------------------------------------------------------
// glass_background_base<true,true,true> (lpf, all features)
//   srcUV       : source texture UV (texcoord0 / src_uv) - also base for resampling highlight
//   shadowSdf   : (shadowSdfDist, 1.0) computed at sdfUV + shadow_offset with mode|4
//   ringSdf     : (ringSdfDist, 1.0) computed at sdfUV + ring_shadow_offset with mode|4
//   sdfDist, sdfAA (max(fwidth,1e-4)), sdfGrad, coverage, hasSdf
// ---------------------------------------------------------------------------
static inline float4 ca_glass_background_base(
    float2 srcUV, float2 shadowSdf, float2 ringSdf,
    float sdfDist, float sdfAA, float2 sdfGrad, float coverage, float hasSdf,
    texture2d<float> sourceTexture, sampler sourceSampler,
    constant const GlassBackgroundUniforms &g,
    constant const GlassBackgroundUniformsExt &ext,
    float edrScale)
{
    float2 texel = float2(0.25f) / float2(sourceTexture.get_width(0), sourceTexture.get_height(0));
    float2 dispGrad = float2(dot(sdfGrad, g.displacement_mat.xy), dot(sdfGrad, g.displacement_mat.zw));

    // ---- key+fill highlight scalar ----
    float highlight = 0.0f;
    if (g.key_fill_highlight_height > 0.0f) {
        float off = g.key_fill_highlight_effect_offset + sdfDist;
        float neg = -off;
        float halfAA = sdfAA * 0.5f;
        bool stroke = ext.stroke_mode;
        bool cond = stroke ? (coverage >= 1.0f) : (g.key_fill_highlight_height + halfAA <= neg);
        bool c2 = (off >= halfAA) || cond;
        if (!c2 && coverage > 0.0f) {
            float invAA = 1.0f / sdfAA;
            float hs = g.key_fill_highlight_height;
            float a1 = 1.0f;
            if (!stroke) {
                float s = 1.0f - saturate(neg / hs);
                float stepv = (s > 0.0f) ? 1.0f : 0.0f;
                a1 = mix(stepv, s, 0.75f);
            }
            float a2 = stroke ? (1.0f - coverage) : saturate(fma(off + hs, invAA, 0.5f));
            float a3 = saturate(fma(neg, invAA, 0.5f));
            float weight = a1 * hasSdf * a2 * a3;
            float invSpread = 1.0f / max(1.0f - g.key_fill_highlight_spread, 1e-6f);
            float ndl = dot(g.key_fill_highlight_dir, sdfGrad);
            float2 dirv = float2(ndl, -ndl);
            float2 t2 = saturate((dirv - float2(g.key_fill_highlight_spread)) * invSpread) * weight;
            float2 den = max(1.0f + g.key_fill_highlight_amount * (1.0f - t2), float2(1e-6f));
            float2 spec = t2 / den;
            highlight = spec.x + spec.y;
        }
    }

    // ---- ring shadow ----
    float ringShadow = 0.0f;
    if (g.ring_shadow_opacity > 0.0f && (coverage > 0.0f || g.ring_shadow_mask < 1.0f)) {
        float invR = 1.0f / max(g.ring_shadow_radius, 1e-6f);
        float z0 = ringSdf.x * invR;
        float z1 = z0 + g.ring_shadow_stroke_width * invR;
        float f = ca_ring_shadow_factor(z0, z1, g.ring_shadow_radius);
        float mask = mix(1.0f, coverage, g.ring_shadow_mask);
        ringShadow = g.ring_shadow_opacity * ringSdf.y * f * mask;
    }

    // ---- shadow vector (only if coverage < 1) ----
    float4 shadowColor = float4(0.0f);
    float shadowAlpha = 0.0f;
    if (coverage < 1.0f) {
        float off = g.shadow_dist_offset + sdfDist;
        float t = saturate(g.shadow_inv_height * (-off));
        float prof = g.shadow_amount * (1.0f - saturate(sqrt(saturate(t * (2.0f - t)))));
        float2 shadowUV = srcUV + prof * dispGrad;
        float z = shadowSdf.x * g.shadow_inv_radius;
        half hz = half(z * 0.70709997f * 0.25f + 0.5f);
        half hs = saturate(hz);
        half u = hs * half(4.0h) - half(2.0h);
        half u2 = u * u;
        half p = fma(half(0xH1A0D), u2, half(0xHA869));
        p = fma(p, u2, half(0xH3162));
        p = fma(p, u2, half(0xHB87C));
        p = fma(p, u, half(0xH3800));
        float cdf = float(p);
        shadowAlpha = g.shadow_opacity * shadowSdf.y * cdf;
        if (coverage == 0.0f && shadowAlpha < 1e-6f && highlight < 1e-6f && ringShadow < 1e-6f) {
            discard_fragment();
        }
        float4 shadowVec;
        if (g.shadow_contribution > 1e-6f) {
            float lod = ca_blur_lod(g.shadow_blur_radius);
            float4 s = sourceTexture.sample(sourceSampler, shadowUV, level(lod));
            float3 rgb = s.rgb / max(s.a, 1e-6f);
            rgb = float3(fabs(rgb.x) < 1e-6f ? 0.0f : rgb.x,
                         fabs(rgb.y) < 1e-6f ? 0.0f : rgb.y,
                         fabs(rgb.z) < 1e-6f ? 0.0f : rgb.z);
            float3 cm = float3(dot(rgb, float3(g.shadow_cm0.rgb)),
                               dot(rgb, float3(g.shadow_cm1.rgb)),
                               dot(rgb, float3(g.shadow_cm2.rgb)));
            cm *= g.shadow_contribution;
            cm += float3(float(g.shadow_cm0.a), float(g.shadow_cm1.a), float(g.shadow_cm2.a));
            shadowVec = float4(cm, mix(g.shadow_face_opacity, 1.0f, g.shadow_contribution));
        } else {
            shadowVec = float4(float(g.shadow_cm0.a), float(g.shadow_cm1.a), float(g.shadow_cm2.a), g.shadow_face_opacity);
        }
        shadowColor = shadowVec * shadowAlpha;
    }

    // ---- glass body ----
    float4 glassCol = float4(0.0f);
    if (coverage > 0.0f) {
        // 1) inner refraction + piecewise blur LOD
        float tIn = saturate(-sdfDist * g.inner_refraction_inv_height);
        float domeIn = (1.0f - saturate(sqrt(saturate(tIn * (2.0f - tIn))))) * g.inner_refraction_amount;
        float blurDist = sdfDist + domeIn;
        float3 a0 = float3(g.blur_dist0, g.blur_dist1, g.blur_dist2);
        float3 a1 = float3(g.blur_dist1, g.blur_dist2, g.blur_dist3);
        float3 w3 = saturate((blurDist - a0) / (a1 - a0));
        float alphaSum = dot(w3, float3(g.blur_alpha1, g.blur_alpha2, g.blur_alpha3));
        float effBlur = (g.blur_alpha0 - alphaSum) * g.blur_radius;
        float2 refrUV = srcUV + domeIn * dispGrad;

        float4 refr;
        if (g.aberration_amount == 0.0f) {
            float lod = ca_blur_lod(effBlur);
            refr = sourceTexture.sample(sourceSampler, refrUV, level(lod));
        } else {
            float2 abDir = ca_transform_aberration_dir(g.displacement_mat, g.aberration_dir, sdfGrad);
            float tAb = saturate((-sdfDist - ext.aberration_offset) * ext.inv_aberration_height);
            float domeAb = (1.0f - saturate(sqrt(saturate(tAb * (2.0f - tAb))))) * g.aberration_amount;
            float2 aberVec = domeAb * abDir;
            refr = ca_aberrate_texture(sourceTexture, sourceSampler, refrUV, aberVec, true, true, effBlur, texel);
        }

        float3 col = refr.rgb / max(refr.a, 1e-6f);
        float4 outCol = float4(col, 1.0f);

        // 2) blur fill (lighten/darken/normal)
        if (ext.blur_fill_enabled) {
            float lod = ca_blur_lod(g.blur_fill_blur_radius);
            float4 s0 = sourceTexture.sample(sourceSampler, srcUV + lod * texel, level(lod));
            float4 s1 = sourceTexture.sample(sourceSampler, srcUV - lod * texel, level(lod));
            float4 avg = (s0 + s1) * 0.5f;
            float3 fill = avg.rgb / max(avg.a, 1e-6f);
            fill = float3(fabs(fill.x) < 1e-6f ? 0.0f : fill.x,
                          fabs(fill.y) < 1e-6f ? 0.0f : fill.y,
                          fabs(fill.z) < 1e-6f ? 0.0f : fill.z);
            float3 dk = g.blur_fill_darken_opacity * min(col, fill);
            float3 lt = g.blur_fill_lighten_opacity * max(col, fill);
            float3 base = lt + dk + (1.0f - (g.blur_fill_darken_opacity + g.blur_fill_lighten_opacity)) * col;
            col = mix(base, fill, g.blur_fill_normal_opacity);
            outCol = float4(col, 1.0f);
        }

        // 3) outer refraction (threshold fade)
        if (g.refraction_opacity > 0.0f) {
            float tOut = saturate(-sdfDist * g.outer_refraction_inv_height);
            float domeOut = (1.0f - saturate(sqrt(saturate(tOut * (2.0f - tOut))))) * g.outer_refraction_amount;
            float blurDist2 = sdfDist + domeOut;
            float3 w3b = saturate((blurDist2 - a0) / (a1 - a0));
            float effBlur2 = (g.blur_alpha0 - dot(w3b, float3(g.blur_alpha1, g.blur_alpha2, g.blur_alpha3))) * g.blur_radius;
            float2 uv2 = srcUV + domeOut * dispGrad;
            float lod2 = ca_blur_lod(effBlur2);
            float4 s = sourceTexture.sample(sourceSampler, uv2, level(lod2));
            float3 c2 = s.rgb / max(s.a, 1e-6f);
            c2 = float3(fabs(c2.x) < 1e-6f ? 0.0f : c2.x, fabs(c2.y) < 1e-6f ? 0.0f : c2.y, fabs(c2.z) < 1e-6f ? 0.0f : c2.z);
            float th = saturate((sdfDist - g.refraction_threshold0) * (1.0f / (g.refraction_threshold1 - g.refraction_threshold0)));
            float k = th * g.refraction_opacity;
            outCol = mix(outCol, float4(c2, s.a), k);
        }

        // 4) face color matrix & luma complement
        if (g.face_opacity > 0.0f) {
            float3 c = outCol.rgb;
            float3 pre = c;
            if (ext.face_color_matrix_max_luma_complement > 0.0f) {
                float luma = dot(c, float3(0.2126f, 0.7152f, 0.0722f));
                float t = saturate(1.0f - luma * ext.face_color_matrix_max_luma_complement);
                float3 tinted = c * t;
                float scale = 1.0f + (1.0f - t) * 0.3f;
                c = mix(float3(t * luma), tinted, float3(scale));
            }
            float3 m = float3(dot(c, float3(g.face_cm0.rgb)),
                              dot(c, float3(g.face_cm1.rgb)),
                              dot(c, float3(g.face_cm2.rgb)));
            m += float3(float(g.face_cm0.a), float(g.face_cm1.a), float(g.face_cm2.a));
            if (ext.wants_highlight_bias_correction) {
                if (g.key_fill_highlight_color_bias < 0.0f) m = min(m, c);
                else m = max(m, c);
            }
            outCol.rgb = mix(pre, m, g.face_opacity);
        }

        // 5) edge bleed
        float tBe = saturate(-sdfDist * g.edge_bleed_inv_height);
        float domeBe = (1.0f - saturate(sqrt(saturate(tBe * (2.0f - tBe))))) * g.edge_bleed_amount;
        float2 beUV = srcUV + domeBe * dispGrad;
        float lodBe = ca_blur_lod(g.edge_bleed_blur_radius);
        float4 bs = sourceTexture.sample(sourceSampler, beUV, level(lodBe));
        float3 bcol = bs.rgb / max(bs.a, 1e-6f);
        bcol = float3(fabs(bcol.x) < 1e-6f ? 0.0f : bcol.x, fabs(bcol.y) < 1e-6f ? 0.0f : bcol.y, fabs(bcol.z) < 1e-6f ? 0.0f : bcol.z);
        float3 bm = float3(dot(bcol, float3(g.bleed_cm0.rgb)),
                           dot(bcol, float3(g.bleed_cm1.rgb)),
                           dot(bcol, float3(g.bleed_cm2.rgb)));
        bm += float3(float(g.bleed_cm0.a), float(g.bleed_cm1.a), float(g.bleed_cm2.a));
        float fade = saturate((sdfDist - g.edge_bleed_dist0) / (g.edge_bleed_dist1 - g.edge_bleed_dist0));
        float luma = saturate(dot(outCol.rgb, float3(0.2125f, 0.7154f, 0.0721f)));
        float beMix = g.bleed_darken.x * luma + g.bleed_darken.y;
        beMix = beMix * beMix;
        beMix = beMix * fade;
        beMix = beMix * beMix;
        beMix = beMix * g.edge_bleed_opacity;
        outCol.rgb = mix(outCol.rgb, bm, beMix);
        glassCol = outCol;
    }

    // ---- composite shadow & glass, ring shadow ----
    float4 comp = mix(shadowColor, glassCol, coverage);
    comp = comp * (1.0f - ringShadow) + float4(0.0f, 0.0f, 0.0f, ringShadow);

    // ---- highlight add / contrast curve / extension alpha ----
    if (highlight > 1e-6f) {
        float alpha = comp.a;
        float3 hlSampleRGB = float3(0.0f);
        float3 cmColor = comp.rgb;
        if (alpha < 1.0f) {
            float4 s = sourceTexture.sample(sourceSampler, srcUV, level(0.0f));
            float3 sm = s.rgb / max(s.a, 1e-6f);
            float3 hc = float3(fabs(sm.x) < 1e-6f ? 0.0f : sm.x,
                               fabs(sm.y) < 1e-6f ? 0.0f : sm.y,
                               fabs(sm.z) < 1e-6f ? 0.0f : sm.z);
            hlSampleRGB = hc;
            float3 c = hc;
            if (ext.face_color_matrix_max_luma_complement > 0.0f) {
                float lum = dot(c, float3(0.2126f, 0.7152f, 0.0722f));
                float tt = saturate(1.0f - lum * ext.face_color_matrix_max_luma_complement);
                float3 tinted = c * tt;
                float sc = 1.0f + (1.0f - tt) * 0.3f;
                c = mix(float3(tt * lum), tinted, float3(sc));
            }
            float3 m = float3(dot(c, float3(g.face_cm0.rgb)),
                              dot(c, float3(g.face_cm1.rgb)),
                              dot(c, float3(g.face_cm2.rgb)));
            m += float3(float(g.face_cm0.a), float(g.face_cm1.a), float(g.face_cm2.a));
            if (ext.wants_highlight_bias_correction) {
                if (g.key_fill_highlight_color_bias < 0.0f) m = min(m, hc);
                else m = max(m, hc);
            }
            float k = g.face_opacity * highlight;
            cmColor = comp.rgb + mix(hc, m, k) * (1.0f - alpha);
        }
        float bias = g.key_fill_highlight_color_bias * highlight;
        float3 curved = cmColor * (1.0f + bias * (3.0f - 2.0f * cmColor));
        float extK = ext.highlight_extension ? 1.0f : 0.0f;
        float newAlpha = alpha + (1.0f - alpha) * highlight * extK;
        curved = curved - (1.0f - newAlpha) * hlSampleRGB;
        comp = float4(curved, newAlpha);
    }

    // ---- holding tone ----
    if (g.holding_tone_opacity > 0.0f) {
        float t = saturate((sdfDist - g.sdr_shadow_dist0) * g.sdr_shadow_inv);
        float k = (1.0f - t) * g.holding_tone_opacity;
        float a = max(comp.a, 1e-6f);
        float sa = saturate(comp.a);
        float3 nc = (ext.sdr_white_value * comp.rgb * sa) / a;
        comp = mix(comp, float4(nc, sa), k);
    }

    // ---- clamp limit ----
    if (ext.clamp_limit > 0.0f) {
        if (ext.preserve_hue) {
            float a = max(comp.a, 1e-6f);
            float3 c = comp.rgb / a;
            float mx = max(max(c.x, c.y), c.z);
            if (mx > ext.clamp_limit) c *= ext.clamp_limit / mx;
            c *= comp.a; // IR multiplies back by original alpha
            comp = float4(c, comp.a);
        } else {
            float a = max(comp.a, 1e-6f);
            float3 c = comp.rgb / a;
            c = clamp(c, float3(-0.75f), float3(ext.clamp_limit));
            c *= comp.a;
            comp = float4(c, comp.a);
        }
    }
    comp.rgb *= edrScale;
    return comp;
}

// ---------------------------------------------------------------------------
// Wrappers: glass_background_sdf_all_lpf (entry) + glass_background_all_lpf
// ---------------------------------------------------------------------------
struct QuadIn { float4 position [[position]]; float2 uv; };

fragment float4 glass_background_sdf_all_lpf(
    float4 position [[position]],
    float2 sdf_uv [[stage_in]],
    float2 src_uv [[stage_in]],
    texture2d<float> source_texture [[texture(3)]],
    constant const GlassBackgroundUniformsSdf &u [[buffer(1)]],
    constant const GlassBackgroundUniformsExt &u_ext [[buffer(9)]],
    constant const float &edr_scale [[buffer(6)]])
{
    constexpr sampler s4(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);
    const SdfFragmentUniforms &sdf = u.sdf;
    const GlassBackgroundUniforms &g = u.glass;
    int mode = int(sdf.arg.z);
    float coverage = 0.0f, aa = 1e-4f, dist = 0.0f, hasSdf = 0.0f;
    float2 grad = float2(0.0f);
    if (mode >= 0) {
        float4 r = ca_compute_sdf(sdf_uv, mode, sdf);
        aa = max(fwidth(r.x), 1e-4f);
        coverage = saturate(0.5f - r.x / aa) * r.w;
        dist = r.x; grad = r.yz;
        hasSdf = 1.0f;
    }
    float2 shadowSdf = float2(0.0f, 1.0f);
    if (coverage < 1.0f) {
        int m2 = abs(mode) | 4;
        float4 r = ca_compute_sdf(sdf_uv + g.shadow_offset, m2, sdf);
        shadowSdf = float2(r.x, r.w);
    }
    float2 ringSdf = float2(0.0f, 1.0f);
    if (g.ring_shadow_opacity > 0.0f && (coverage > 0.0f || g.ring_shadow_mask < 1.0f)) {
        int m3 = abs(mode) | 4;
        float4 r = ca_compute_sdf(sdf_uv + g.ring_shadow_offset, m3, sdf);
        ringSdf = float2(r.x, r.w);
    }
    return ca_glass_background_base(src_uv, shadowSdf, ringSdf, dist, aa, grad, coverage, hasSdf,
                                    source_texture, s4, g, u_ext, edr_scale);
}

fragment float4 glass_background_all_lpf(
    float4 position [[position]],
    float2 texcoord0 [[stage_in]],                     // src_uv -> source_texture
    float2 texcoord1 [[stage_in]],                     // sdf_uv -> sdf_texture
    texture2d<float> source_texture [[texture(3)]],
    texture2d<float> sdf_texture [[texture(4)]],
    constant const GlassBackgroundUniforms &g [[buffer(1)]],
    constant const GlassBackgroundUniformsExt &u_ext [[buffer(9)]],
    constant const float &edr_scale [[buffer(6)]])
{
    constexpr sampler s4(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);
    constexpr sampler s1(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    float4 s = sdf_texture.sample(s1, texcoord1);
    float dist = s.x;
    float aa = max(fwidth(dist), 1e-4f);
    float coverage = saturate(0.5f - dist / aa) * s.a;
    float2 shadowSdf = float2(0.0f, 1.0f);
    if (coverage < 1.0f) {
        float4 sh = sdf_texture.sample(s1, texcoord1 + g.shadow_offset);
        shadowSdf = float2(sh.x, sh.a);
    }
    float2 ringSdf = float2(0.0f, 1.0f);
    if (g.ring_shadow_opacity > 0.0f && (coverage > 0.0f || g.ring_shadow_mask < 1.0f)) {
        float4 rs = sdf_texture.sample(s1, texcoord1 + g.ring_shadow_offset);
        ringSdf = float2(rs.x, rs.a);
    }
    float2 grad = s.yz;
    return ca_glass_background_base(texcoord0, shadowSdf, ringSdf, dist, aa, grad, coverage, 1.0f,
                                    source_texture, s4, g, u_ext, edr_scale);
}

// ---------------------------------------------------------------------------
// glass_foreground_base / glass_foreground (exact 7-tap spectral loop, no LOD)
// ---------------------------------------------------------------------------
static inline float4 ca_glass_foreground_base(
    float2 uv, float4 sdf, texture2d<float> sourceTexture, sampler s,
    constant const GlassForegroundUniforms &g, float edrScale)
{
    float dist = sdf.x;
    float fw = fwidth(dist);
    float coverage = saturate(0.5f - dist / max(fw, 1e-4f));
    float sdfAlpha = sdf.a;
    if (sdfAlpha < 0.001f) return float4(0.0f);
    float2 sdfGrad = sdf.yz;
    float2 dispGrad = float2(dot(sdfGrad, g.displacement_mat.xy), dot(sdfGrad, g.displacement_mat.zw));

    // refraction direction: dot rows of displacement_mat with g.refraction_dir, then dot with sdfGrad
    float2 rVec = float2(dot(g.displacement_mat.xy, g.refraction_dir),
                         g.refraction_dir.x * g.displacement_mat.y - g.refraction_dir.y * g.displacement_mat.x);
    float2 rVec2 = float2(dot(g.displacement_mat.zw, g.refraction_dir),
                          g.refraction_dir.x * g.displacement_mat.w - g.refraction_dir.y * g.displacement_mat.z);
    float refrScalar = dot(rVec, sdfGrad);
    float refrScalar2 = dot(rVec2, sdfGrad);
    float2 refrDir = float2(refrScalar, refrScalar2); // %44 = {dot(%32,%16), dot(%40,%16)}
    float tRef = saturate((-dist - g.refraction_offset) * g.inv_refraction_height);
    float domeRef = (1.0f - saturate(sqrt(saturate(tRef * (2.0f - tRef))))) * g.refraction_amount;
    float2 offsetRef = domeRef * refrDir;

    // aberration direction (same odd transform pattern as background)
    float2 abDir = ca_transform_aberration_dir(g.displacement_mat, g.aberration_dir, sdfGrad);
    float tAb = saturate((-dist - g.aberration_offset) * g.inv_aberration_height);
    float domeAb = (1.0f - saturate(sqrt(saturate(tAb * (2.0f - tAb))))) * g.aberration_amount;
    float2 aberVec = domeAb * abDir;

    float2 baseUV = uv + offsetRef;
    float4 acc = float4(0.0f);
    float w = 1.0f;
    for (int i = 0; i < 3; ++i) {
        float4 c = sourceTexture.sample(s, baseUV + w * aberVec);
        float a = max(c.a, 1e-6f);
        float2 rg = c.rg / a;
        rg = select(fabs(rg) < 1e-6f, float2(0.0f), rg);
        acc.r += rg.x * w;
        acc.g += rg.y * (1.0f - w);
        acc.a += c.a;
        w -= 1.0f / 3.0f;
    }
    w = 0.0f;
    for (int i = 0; i < 4; ++i) {
        float4 c = sourceTexture.sample(s, baseUV - w * aberVec);
        float a = max(c.a, 1e-6f);
        float2 gb = c.gb / a;
        gb = select(fabs(gb) < 1e-6f, float2(0.0f), gb);
        acc.g += gb.x * (1.0f - w);
        acc.b += gb.y * w;
        acc.a += c.a;
        w += 1.0f / 3.0f;
    }
    float avgA = acc.a * 0.14285715f;
    float3 col = acc.rgb * float3(0.5f, 0.33333334f, 0.5f);
    float alpha = sdfAlpha * 0.14285715f * coverage * acc.a;
    float4 outv = float4(col * (alpha * edrScale), alpha);
    // (IR: %177 = splat(alpha*edrScale); %178 = col * %177; alpha lane = %173)
    float fade = saturate(fma(dist, 1.0f / (g.edge_end - g.edge_start), -g.edge_start / (g.edge_end - g.edge_start)));
    float edgeOpacity = mix(g.edge_opacity_start, g.edge_opacity_end, fade);
    outv *= (1.0f - edgeOpacity);
    return outv;
}

fragment float4 glass_foreground_lpf(
    float4 position [[position]],
    float2 texcoord0 [[stage_in]], float2 texcoord1 [[stage_in]],
    texture2d<float> source_texture [[texture(3)]],
    texture2d<float> sdf_texture [[texture(4)]],
    constant const GlassForegroundUniforms &u [[buffer(1)]],
    constant const float &edr_scale [[buffer(6)]])
{
    constexpr sampler s4(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);
    constexpr sampler s1(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    float4 sdf = sdf_texture.sample(s1, texcoord1);
    return ca_glass_foreground_base(texcoord0, sdf, source_texture, s4, u, edr_scale);
}

fragment float4 glass_foreground_sdf_lpf(
    float4 position [[position]],
    float2 sdf_uv [[stage_in]], float2 src_uv [[stage_in]],
    texture2d<float> source_texture [[texture(3)]],
    constant const GlassForegroundSdfUniforms &u [[buffer(1)]],
    constant const float &edr_scale [[buffer(6)]])
{
    constexpr sampler s4(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);
    int mode = abs(int(u.sdf.arg.z));
    float4 sdf = ca_compute_sdf(sdf_uv, mode, u.sdf);
    return ca_glass_foreground_base(src_uv, sdf, source_texture, s4, u.glass, edr_scale);
}

// ---------------------------------------------------------------------------
// chromatic_aberration_lpf (texture RGBA, 3 taps R/G/B) — EXACT
// ---------------------------------------------------------------------------
fragment float4 chromatic_aberration_lpf(
    float4 position [[position]], float4 color [[stage_in]], float2 texcoord [[stage_in]],
    texture2d<float> surf [[texture(3)]],
    constant const ChromaticAberrationUniforms &u [[buffer(1)]])
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    float2 uvR = texcoord + u.r_offset;
    float2 uvG = texcoord + u.g_offset;
    float2 uvB = texcoord + u.b_offset;
    float4 a = surf.sample(s, uvR);
    float4 b = surf.sample(s, uvG);
    float4 c = surf.sample(s, uvB);
    float4 acc = float4(0.0f);
    if (all(uvR >= u.uv_min) && all(uvR <= u.uv_max)) {
        acc = float4(a.r / max(a.a, 1e-6f), 0.0f, 0.0f, a.a);
    }
    if (all(uvG >= u.uv_min) && all(uvG <= u.uv_max)) {
        acc.g = b.g / max(b.a, 1e-6f);
        acc.a += b.a;
    }
    if (all(uvB >= u.uv_min) && all(uvB <= u.uv_max)) {
        acc.b = c.b / max(c.a, 1e-6f);
        acc.a += c.a;
    }
    float avgA = acc.a * 0.33333334f;
    return float4(acc.rgb * float3(0.5f, 0.33333334f, 0.5f) * avgA, avgA);
}

// ---------------------------------------------------------------------------
// chromatic_aberration_map_lpf (displacement map + 3 taps) — EXACT
// u: DisplacementMapUniforms { float4 mat; float2 map_offset; float2 pad } (size 32)
// scale: float buffer 6 (chromatic strength multiplier; IR multiplies by it)
// ---------------------------------------------------------------------------
struct DisplacementMapUniforms { float4 mat; float2 map_offset; float2 pad; };
fragment float4 chromatic_aberration_map_lpf(
    float4 position [[position]], float2 uv [[stage_in]], float2 mapUV [[stage_in]],
    texture2d<float> surf [[texture(3)]], texture2d<float> displacementMap [[texture(4)]],
    constant const DisplacementMapUniforms &u [[buffer(1)]], constant const float &scale [[buffer(6)]])
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    float4 dm = displacementMap.sample(s, mapUV);
    float2 d = dm.xy - u.map_offset;
    float2 off = float2(dot(d, u.mat.xy), dot(d, u.mat.zw));
    float4 p = surf.sample(s, uv + off);
    float4 c = surf.sample(s, uv);
    float4 n = surf.sample(s, uv - off);
    float3 rgb = float3(p.r / max(p.a, 1e-6f), c.g / max(c.a, 1e-6f), n.b / max(n.a, 1e-6f));
    float sumA = p.a + c.a + n.a;
    float k = dm.b * (1.0f / 3.0f) * sumA * scale;
    return float4(rgb * k, sumA * (1.0f / 3.0f)); // IR: rgb * (dm.b/3*sumA*scale), alpha = sumA/3
}

// ---------------------------------------------------------------------------
// Blur kernels (exact host-provided offsets / weights)
// ---------------------------------------------------------------------------
static inline float4 ca_downsample_blur_2(texture2d<float> tex, sampler s, float2 uv,
                                           constant const DownsampleBlurUniforms &u, float edr) {
    float4 c = tex.sample(s, uv) * u.weight[0].x;
    float4 a = float4(0.0f);
    a += u.weight[0].y * (tex.sample(s, uv + u.offset[0]) + tex.sample(s, uv - u.offset[0]));
    a += u.weight[0].z * (tex.sample(s, uv + u.offset[1]) + tex.sample(s, uv - u.offset[1]));
    a += u.weight[0].w * (tex.sample(s, uv + u.offset[2]) + tex.sample(s, uv - u.offset[2]));
    c = c + a;
    c.rgb *= edr;
    return c;
}
static inline float4 ca_downsample_blur_4(texture2d<float> tex, sampler s, float2 uv,
                                           constant const DownsampleBlurUniforms &u, float edr) {
    float4 c = tex.sample(s, uv) * u.weight[0].x;
    float4 a = float4(0.0f);
    a += u.weight[0].y * (tex.sample(s, uv + u.offset[0]) + tex.sample(s, uv - u.offset[0]));
    a += u.weight[0].z * (tex.sample(s, uv + u.offset[1]) + tex.sample(s, uv - u.offset[1]));
    a += u.weight[0].w * (tex.sample(s, uv + u.offset[2]) + tex.sample(s, uv - u.offset[2]));
    a += u.weight[1].x * (tex.sample(s, uv + u.offset[3]) + tex.sample(s, uv - u.offset[3]));
    a += u.weight[1].y * (tex.sample(s, uv + u.offset[4]) + tex.sample(s, uv - u.offset[4]));
    a += u.weight[1].z * (tex.sample(s, uv + u.offset[5]) + tex.sample(s, uv - u.offset[5]));
    c += a;
    c.rgb *= edr;
    return c;
}
static inline float4 ca_downsample_6(texture2d<float> tex, sampler s, float2 uv,
                                      constant const DownsampleBlurUniforms &u, float edr) {
    float4 a = u.weight[0].x * (tex.sample(s, uv + u.offset[0]) + tex.sample(s, uv - u.offset[0]));
    a += u.weight[0].y * (tex.sample(s, uv + u.offset[1]) + tex.sample(s, uv - u.offset[1]));
    a += u.weight[0].z * (tex.sample(s, uv + u.offset[2]) + tex.sample(s, uv - u.offset[2]));
    a.rgb *= edr;
    return a;
}
static inline float4 ca_downsample_4(texture2d<float> tex, sampler s, float2 uv,
                                      constant const DownsampleBlurUniforms &u, float edr) {
    float4 a = tex.sample(s, uv + u.offset[0]) * u.weight[0].x;
    a += tex.sample(s, uv + u.offset[1]) * u.weight[0].y;
    a += tex.sample(s, uv + u.offset[2]) * u.weight[0].z;
    a += tex.sample(s, uv + u.offset[3]) * u.weight[0].w;
    a.rgb *= edr;
    return a;
}
static inline float4 ca_downsample_8(texture2d<float> tex, sampler s, float2 uv,
                                      constant const DownsampleBlurUniforms &u, float edr) {
    float4 acc = float4(0.0f);
    for (int i = 0; i < 4; ++i) {
        float2 o = u.offset[i];
        acc += tex.sample(s, uv + float2(o.x, o.y));
        acc += tex.sample(s, uv + float2(o.x, -o.y));
        acc += tex.sample(s, uv + float2(-o.x, o.y));
        acc += tex.sample(s, uv + float2(-o.x, -o.y));
    }
    acc *= 0.0625f; // 1/16
    acc.rgb *= edr;
    return acc;
}
// narrow_blur_N: N in {7,11,15,19,23,27}; PAIRS = (N+1)/4 offsets sampled at +/-offset[i]
// weights loaded sequentially from weight[0].xyzw, weight[1].xyz; divide: out /= max(alpha, 0.001)
static inline float4 ca_narrow_blur(texture2d<float> tex, sampler s, float2 uv,
                                     constant const NarrowBlurUniforms &u, float edr, int pairs, bool divide) {
    float4 acc = float4(0.0f);
    for (int i = 0; i < pairs; ++i) {
        float w = (i < 4) ? u.weight[0][i] : u.weight[1][i - 4];
        acc += w * (tex.sample(s, uv + u.offset[i]) + tex.sample(s, uv - u.offset[i]));
    }
    if (divide) acc = acc / max(acc.a, 0.001f);
    acc.rgb *= edr;
    return acc;
}

// ---------------------------------------------------------------------------
// Brim / Rim / outline / field / gradients (exact)
// ---------------------------------------------------------------------------
struct BrimInitUniforms { float alpha_threshold; };
struct BrimJumpUniforms { float jump_dist; float offset; float alpha_threshold; };
struct BrimOutlineUniforms {
    float4 rim_color; float4 border_color;
    float rim_width; float border_width; float rim_soft; float border_soft;
    float alpha_threshold; float offset; float pad0; float pad1; // size 64 (2 floats padding)
};
struct RimOutlineUniforms {
    float4 rim_color; float rim_width; float rim_soft; float alpha_threshold; float offset;
};
struct SimpleRimUniforms { float4 color; float width; float inside; float soft; float pad; };

// brim_init_lpf: returns uint2 pixel coordinate of nearest opaque pixel along 4-neighborhood, else (0,0)
fragment uint2 brim_init_lpf(float4 position [[position]], float4 color [[stage_in]], float2 uv [[stage_in]],
    texture2d<float> surf [[texture(3)]], constant const BrimInitUniforms &u [[buffer(1)]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::nearest, mip_filter::none);
    float4 c = surf.sample(s, uv);
    constexpr int2 off[4] = {int2(-1,0), int2(1,0), int2(0,-1), int2(0,1)};
    float m = 1e9f;
    for (int i = 0; i < 4; ++i) {
        float4 n = surf.sample(s, uv, off[i]);
        m = min(m, n.a);
    }
    float a = c.a;
    if (m <= u.alpha_threshold && a > u.alpha_threshold) {
        return uint2(float2(floor(position.xy)));
    }
    return uint2(0);
}

fragment uint2 brim_jump_lpf(float4 position [[position]], float2 texcoord0 [[stage_in]], float2 texcoord1 [[stage_in]],
    texture2d<uint> dist_surf [[texture(3)]], texture2d<float> img_surf [[texture(4)]],
    constant const BrimJumpUniforms &u [[buffer(1)]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    float2 px = floor(position.xy);
    uint2 start = uint2(px);
    int jump = int(u.jump_dist);
    int offi = int(u.offset);
    float bestDist = INFINITY;
    uint2 best = start;
    float4 col = img_surf.sample(s, texcoord1);
    bool opaque = col.a > u.alpha_threshold;
    for (int dy = -1; dy < 2; dy += 2) {
        for (int dx = -1; dx < 2; dx += 2) {
            uint2 cand = start + uint2(dx * jump, dy * jump);
            uint4 d = dist_surf.read(cand);
            if (d.x == 0) continue;
            uint2 cp = d.xy;
            float dist = length(float2(start) - float2(cp));
            float4 c2 = img_surf.read(uint2(cp) - uint2(offi));
            float pen = opaque ? c2.a : (1.0f - c2.a);
            float total = dist + pen;
            if (total < bestDist) { bestDist = total; best = cp; }
        }
    }
    if (as_type<uint>(bestDist) == 0x7f800000u) return uint2(0);
    return best;
}

// outline_alpha helper from IR
static inline float ca_outline_alpha(float a0, float a1, float width, bool soft) {
    if (!soft) {
        return saturate(1.2f - a0 + width);
    }
    float w = width + 1.1f;
    float s = saturate(1.2f - a0 + w);
    float t = saturate((a1 - 1.1f) / w);
    half ht = half(t);
    half h = saturate(ht * half(0.5h) + half(0.5h));
    half u = h * half(4.0h) - half(2.0h);
    half u2 = u * u;
    half p = fma(half(0xH1A0D), u2, half(0xHA869));
    p = fma(p, u2, half(0xH3162));
    p = fma(p, u2, half(0xHB87C));
    p = fma(p, u, half(0xH3800));
    return s * float(half(p * half(2.0h)));
}

// brim_outline_lpf returns both attachment outputs identical (IR returns {v,v})
fragment float4 brim_outline_lpf(
    float4 position [[position]], float2 texcoord0 [[stage_in]], float2 texcoord1 [[stage_in]],
    texture2d<uint> dist_surf [[texture(3)]], texture2d<float> img_surf [[texture(4)]],
    constant const BrimOutlineUniforms &u [[buffer(1)]], constant const float &edr [[buffer(6)]])
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    float2 sz = float2(dist_surf.get_width(0), dist_surf.get_height(0));
    float2 posf = texcoord0 * sz;
    uint2 pos = uint2(floor(posf));
    uint4 d = dist_surf.read(pos);
    float4 src = img_surf.sample(s, texcoord1);
    if (d.x == 0) {
        src.rgb *= edr;
        return src;
    }
    bool opaque = src.a > u.alpha_threshold;
    float2 cp = float2(d.xy);
    float distBase = length(posf - cp);
    float4 near = img_surf.read(uint2(cp - float2(u.offset, u.offset)));
    float nearA = near.a;
    float base = (opaque ? nearA : (1.0f - nearA)) + distBase;
    float rimAlpha = ca_outline_alpha(base + (opaque ? u.rim_width - 1.1f : 0.0f), base, u.rim_width, u.rim_soft != 0.0f);
    float4 rim = float4(rimAlpha) * u.rim_color;
    float borderAlpha = ca_outline_alpha(base, base, u.border_width, u.border_soft != 0.0f);
    float4 border = float4(borderAlpha) * u.border_color;
    float4 baseCol = src;
    float4 outv = baseCol * (1.0f - border.a); // actually border * (opaque||base<1.1 ? alpha : 1) below
    // Exact IR:
    float4 bg = float4(1.0f - border.a) * src;
    float4 aVec = (!opaque || base < 1.1f) ? float4(src.a) : float4(1.0f);
    float4 mid = bg + border * aVec;
    float4 res = mid + rim * (1.0f - mid.a);
    res.rgb *= edr;
    return res;
}

fragment float4 rim_outline_lpf(
    float4 position [[position]], float2 texcoord0 [[stage_in]], float2 texcoord1 [[stage_in]],
    texture2d<uint> dist_surf [[texture(3)]], texture2d<float> img_surf [[texture(4)]],
    constant const RimOutlineUniforms &u [[buffer(1)]])
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    float2 sz = float2(dist_surf.get_width(0), dist_surf.get_height(0));
    float2 posf = texcoord0 * sz;
    uint2 pos = uint2(floor(posf));
    uint4 d = dist_surf.read(pos);
    float4 src = img_surf.sample(s, texcoord1);
    if (d.x == 0) return float4(0.0f);
    bool opaque = src.a > u.alpha_threshold;
    float2 cp = float2(d.xy);
    float dist = length(posf - cp);
    float4 near = img_surf.read(uint2(cp - float2(u.offset, u.offset)));
    float base = (opaque ? near.a : (1.0f - near.a)) + dist;
    float softMask = saturate((u.rim_width + 1.0f) - base);
    float rim = 1.0f;
    if (u.rim_soft != 0.0f) {
        float t = saturate((base - 1.0f) / u.rim_width);
        half ht = half(t);
        half h = saturate(ht * half(0.5h) + half(0.5h));
        half q = h * half(4.0h) - half(2.0h);
        half q2 = q * q;
        half p = fma(half(0xH1A0D), q2, half(0xHA869));
        p = fma(p, q2, half(0xH3162));
        p = fma(p, q2, half(0xHB87C));
        p = fma(p, q, half(0xH3800));
        rim = softMask * float(half(p * half(2.0h)));
    } else {
        rim = softMask;
    }
    float4 outc = float4(rim) * u.rim_color;
    if (opaque) {
        float k = saturate(1.0f - max(base * base, 1.0f) * src.a);
        outc *= k;
    }
    return outc;
}

// sdf_gen_field_lpf: u = float4(threshold, offset(int), scale, bias) -> (dist, 0, 0, 1)
fragment float4 sdf_gen_field_lpf(
    float4 position [[position]], float2 texcoord0 [[stage_in]], float2 texcoord1 [[stage_in]],
    texture2d<uint> dist_surf [[texture(3)]], texture2d<float> img_surf [[texture(4)]],
    constant const float4 &u [[buffer(1)]])
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    int2 p = int2(floor(position.xy));
    int off = int(u.y);
    float th = u.x;
    uint4 d = dist_surf.read(uint2(p));
    float4 imgC = img_surf.read(uint2(p - int2(off, off)));
    bool inside = imgC.a > th;
    uint2 cp = d.xy;
    float dist = length(float2(p) - float2(cp));
    uint2 bp = cp - uint2(off);
    float4 bi = img_surf.read(bp);
    float signedDist = inside ? -dist : dist;
    float res = (signedDist + 0.5f - bi.a) * u.z + u.w;
    return float4(0.0f, 0.0f, res, 1.0f); // IR inserts lane0? check: <undef,0,0,1> with ins lane0=res => (res,0,0,1)
}

// sdf_gen_gradients_lpf: u = float4(scale, bias, gradScale, gradBias)
fragment float4 sdf_gen_gradients_lpf(
    float4 position [[position]], float2 texcoord0 [[stage_in]], float2 texcoord1 [[stage_in]],
    texture2d<float> base_surf [[texture(3)]], texture2d<float> blur_surf [[texture(4)]],
    constant const float4 &u [[buffer(1)]])
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::none);
    int2 p = int2(floor(position.xy));
    float base = base_surf.read(uint2(p)).x;
    float l = blur_surf.read(uint2(p + int2(-1, 0))).x;
    float r = blur_surf.read(uint2(p + int2(1, 0))).x;
    float t = blur_surf.read(uint2(p + int2(0, -1))).x;
    float b = blur_surf.read(uint2(p + int2(0, 1))).x;
    float2 g = float2(r - l, t - b);
    g = g * rsqrt(dot(g, g));
    float field = base * u.x + u.y;
    float2 gg = g * u.z + u.w;
    return float4(field, gg.x, gg.y, 1.0f);
}
