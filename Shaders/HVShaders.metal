#include <metal_stdlib>
using namespace metal;

// ============================================================================
// Apple HomeView OS 27.3 (24V669) — Reverse-Engineered Metal Shader Suite
// Derived from LLVM AIR disassembly of:
//   - QuartzCore.framework/default.metallib
//   - MaterialTimeKit.framework/default.metallib
//   - IconRendering.framework/default.metallib
//   - DesignLibrary.framework/default.metallib
//   - ClockFacePosters (DimensionalAnalog + ResponsiveArt PatchworkScenes)
//   - WeatherUI.framework/ForegroundEffectShaders.metallib
//   - SoundScapesVFXScenes.framework/default.metallib
//   - Cerberus.app/default.metallib
// ============================================================================

struct HVQuadVertexOut {
    float4 position [[position]];
    float2 uv;
};

vertex HVQuadVertexOut hv_fullscreen_vertex(uint vid [[vertex_id]]) {
    constexpr float2 pos[4] = {
        float2(-1.0, -1.0),
        float2( 1.0, -1.0),
        float2(-1.0,  1.0),
        float2( 1.0,  1.0)
    };
    constexpr float2 uv[4] = {
        float2(0.0, 1.0),
        float2(1.0, 1.0),
        float2(0.0, 0.0),
        float2(1.0, 0.0)
    };
    HVQuadVertexOut out;
    out.position = float4(pos[vid], 0.0, 1.0);
    out.uv = uv[vid];
    return out;
}

// ============================================================================
// 1. QuartzCore Continuous-Curvature Squircle SDF
//    CA::OGL::Metal::ShaderUtils<float>::supercircle_sdf
// ============================================================================

struct HVSDFResult {
    float dist;
    float2 grad;
    float valid;
};

static inline float3 hv_supercircle_sdf_quadrant(float2 absP, float2 halfExtent, float cornerRadius, float2 circularBlend) {
    float r = fabs(cornerRadius);
    // Exact Apple QuartzCore continuous squircle expansion factor (0x3FF8756960000000)
    const float kSquircleExpand = 1.52866495f;
    float rExp = max(r * kSquircleExpand, 1e-4f);
    float maxBlend = max(circularBlend.x, circularBlend.y);
    float rEff = mix(rExp, max(r, 1e-4f), maxBlend);

    float2 q = absP - halfExtent + float2(rEff);
    float2 qExp = absP - halfExtent + float2(rExp);
    float2 a = max(float2(0.0f), qExp / rExp);
    float lenA = length(a);

    float maxA = max(a.x, a.y);
    float minA = min(a.x, a.y);
    float k = (maxA == 0.0f) ? 0.0f : saturate(minA / maxA);

    // Exact QuartzCore quartic corner polynomial coefficients decoded from AIR bitcode
    float poly = ((((-0.92605400f * k + 3.15600991f) * k - 3.64122009f) * k + 1.26803005f) * k + 0.26853099f);
    float denom = max(1.0f - (k * k) * saturate(lenA) * poly, 1e-4f);
    float dSquircle = (lenA + 1.0f) - (1.0f / denom);

    // Exact circular corner fallback blend (0x3FE4EEECA0000000, 0x3FD62226C0000000)
    float2 cVec = max(float2(0.0f), a * kSquircleExpand - float2(0.52866501f));
    float dCirc = length(cVec) * 0.65416557f + 0.34583443f;

    float bx = mix(dSquircle, dCirc, circularBlend.x);
    float by = mix(dSquircle, dCirc, circularBlend.y);
    float sgn = (a.y > a.x) ? 1.0f : -1.0f;
    float cornerBlend = saturate(0.5f - sgn + sgn * k);
    float dCornerNorm = mix(bx, by, cornerBlend) - 1.0f;

    float insideEdge = max(qExp.x, qExp.y) - rExp;
    float dist = (max(qExp.x, qExp.y) > 0.0f) ? (dCornerNorm * rExp) : insideEdge;

    float2 posQ = max(float2(0.0f), qExp);
    float posLen2 = dot(posQ, posQ);
    float2 grad;
    if (posLen2 > 1e-6f) {
        grad = posQ * rsqrt(posLen2);
    } else {
        grad = (qExp.x > qExp.y) ? float2(1.0f, 0.0f) : float2(0.0f, 1.0f);
    }
    return float3(dist, grad.x, grad.y);
}

static inline HVSDFResult hv_eval_squircle_sdf(float2 p, float2 halfExtent, float cornerRadius, float circularity) {
    float2 absP = fabs(p);
    float2 sgn = float2(p.x >= 0.0f ? 1.0f : -1.0f, p.y >= 0.0f ? 1.0f : -1.0f);
    float3 res = hv_supercircle_sdf_quadrant(absP, halfExtent, cornerRadius, float2(circularity));
    HVSDFResult out;
    out.dist = res.x;
    out.grad = normalize(res.yz * sgn + float2(1e-6f, 0.0f));
    out.valid = 1.0f;
    return out;
}

// ============================================================================
// 2. QuartzCore Analytical Gaussian Shadow ERFC Minimax Polynomial
//    Decoded from glass_background_base lines 225-261 & 296-315
// ============================================================================

static inline float hv_gaussian_cdf_approx(float x) {
    float scaled = x * 0.70709997f; // 1/sqrt(2)
    float s = saturate(scaled * 0.25f + 0.5f);
    float u = s * 4.0f - 2.0f;
    float u2 = u * u;
    float p = fma(0.00295448f, u2, -0.03445435f);
    p = fma(p, u2, 0.16821289f);
    p = fma(p, u2, -0.56054688f);
    return saturate(fma(p, u, 0.5f));
}

// Circular dome bezel lens profile: 1 - sqrt(t * (2 - t))
static inline float hv_dome_lens_profile(float dInside, float offset, float invHeight) {
    float t = saturate((dInside - offset) * invHeight);
    return 1.0f - saturate(sqrt(max(0.0f, t * (2.0f - t))));
}

// Exact QuartzCore 7-Tap Spectral Chromatic Aberration Kernel
static inline float4 hv_aberrate_sample(texture2d<float> tex, sampler s, float2 baseUV, float2 aberVec, float lod) {
    float4 acc = float4(0.0f);
    // Positive spectrum taps: w = 1.0, 2/3, 1/3 -> R*w, G*(1-w)
    for (int i = 0; i < 3; i++) {
        float w = 1.0f - float(i) * 0.33333334f;
        float4 c = tex.sample(s, clamp(baseUV + w * aberVec, float2(0.001f), float2(0.999f)), level(lod));
        float invA = 1.0f / max(c.a, 1e-6f);
        float2 rg = c.rg * invA;
        acc.r += rg.x * w;
        acc.g += rg.y * (1.0f - w);
        acc.a += c.a;
    }
    // Negative spectrum taps: w = 0.0, 1/3, 2/3, 1.0 -> G*(1-w), B*w
    for (int i = 0; i < 4; i++) {
        float w = float(i) * 0.33333334f;
        float4 c = tex.sample(s, clamp(baseUV - w * aberVec, float2(0.001f), float2(0.999f)), level(lod));
        float invA = 1.0f / max(c.a, 1e-6f);
        float2 gb = c.gb * invA;
        acc.g += gb.x * (1.0f - w);
        acc.b += gb.y * w;
        acc.a += c.a;
    }
    acc.rgb *= float3(0.5f, 0.33333334f, 0.5f);
    acc.a *= 0.14285715f; // 1/7
    return acc;
}

static inline float3 hv_apply_color_matrix_3x4(float3 rgb, float4 cm0, float4 cm1, float4 cm2) {
    return float3(
        dot(rgb, cm0.xyz) + cm0.w,
        dot(rgb, cm1.xyz) + cm1.w,
        dot(rgb, cm2.xyz) + cm2.w
    );
}

// ============================================================================
// 3. QuartzCore Liquid Glass Background & Foreground Shaders
//    Mirrors GlassBackgroundUniforms (63 fields) + GlassBackgroundUniformsExt
// ============================================================================

struct HVGlassUniforms {
    float2 viewSize;        // in points
    float2 backdropSize;    // full stage size in points
    float4 backdropRect;    // (x, y, w, h) normalized UV rect of this view in backdrop
    float cornerRadius;     // continuous corner radius in points
    float circularity;      // 0 = Apple squircle, 1 = circle/capsule
    float saturation;       // CoreMaterial materialFiltering.saturation
    float brightness;       // CoreMaterial materialFiltering.brightness

    // Dual-zone refraction
    float innerRefractionAmount;     // UV refraction amplitude
    float innerRefractionHeight;     // bevel width in points
    float outerRefractionAmount;
    float outerRefractionHeight;

    // 7-tap spectral chromatic aberration
    float aberrationAmount;
    float aberrationHeight;
    float aberrationOffset;
    float blurRadius;                // mipmap LOD driver

    // Edge bleed internal caustic reflection
    float edgeBleedBlurRadius;
    float edgeBleedAmount;
    float edgeBleedHeight;
    float edgeBleedOpacity;

    // Face tint & CoreMaterial matrix (platformContentGlass)
    float4 faceCM0;
    float4 faceCM1;
    float4 faceCM2;
    float4 tintColor;                // rgba tint overlay
    float faceOpacity;
    float refractionOpacity;
    float darkMode;                  // 0 = light, 1 = dark
    float redNightMode;              // 0 = normal, 1 = RedModeTrait

    // Key + Fill opposing specular rim highlights
    float2 keyLightDir;              // normalized light vector (reacts to touch/gyro)
    float highlightHeight;           // rim thickness in points
    float highlightSpread;           // directional spread threshold
    float highlightAmount;           // rational curve sharpness
    float highlightIntensity;        // key+fill boost
    float pressAmount;               // interactive press glow [0..1]
    float shadowOpacity;

    // Analytical Gaussian drop shadow & ring shadow
    float2 shadowOffset;
    float shadowRadius;
    float ringShadowWidth;
    float ringShadowOpacity;
    float time;
    float2 touchUV;                  // local touch point [0..1] for interactive caustic sheen
};

fragment float4 hv_glass_background_sdf_all(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> backdropTex [[texture(0)]],
    constant HVGlassUniforms &u [[buffer(0)]]
) {
    constexpr sampler linSampler(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);

    float2 localPx = (in.uv - 0.5f) * u.viewSize;
    float2 halfExt = u.viewSize * 0.5f - float2(max(u.shadowRadius * 0.15f, 1.0f));
    float cr = min(u.cornerRadius, min(halfExt.x, halfExt.y));

    HVSDFResult sdf = hv_eval_squircle_sdf(localPx, halfExt, cr, u.circularity);
    float d = sdf.dist;
    float2 grad = sdf.grad;
    float aa = max(fwidth(d), 0.75f);
    float coverage = saturate(0.5f - d / aa);

    // 1. Analytical Gaussian Drop Shadow outside / around boundary
    float shadowAlpha = 0.0f;
    if (u.shadowOpacity > 0.001f && coverage < 1.0f) {
        HVSDFResult shSdf = hv_eval_squircle_sdf(localPx - u.shadowOffset, halfExt, cr, u.circularity);
        float invSR = 1.0f / max(u.shadowRadius, 1.0f);
        shadowAlpha = hv_gaussian_cdf_approx(shSdf.dist * invSR) * u.shadowOpacity * (1.0f - coverage);
    }

    if (coverage <= 0.001f && shadowAlpha <= 0.001f) {
        discard_fragment();
    }

    // 2. Backdrop UV inside full stage texture
    float2 srcUV = u.backdropRect.xy + in.uv * u.backdropRect.zw;
    float2 uvPerPt = u.backdropRect.zw / max(u.viewSize, float2(1.0f));
    float dInside = max(-d, 0.0f);

    // 3. Dual-Zone Dome Refraction (QuartzCore inner + outer bevel dome)
    float innerProfile = hv_dome_lens_profile(dInside, 0.0f, 1.0f / max(u.innerRefractionHeight, 1.0f));
    float outerProfile = hv_dome_lens_profile(dInside, 0.0f, 1.0f / max(u.outerRefractionHeight, 1.0f));
    float2 dispUV = -grad * (innerProfile * u.innerRefractionAmount + outerProfile * u.outerRefractionAmount) * uvPerPt;

    // 3b. Interactive Liquid Glass lens (touch press bulges the surface locally)
    float2 touchLocalPx = (u.touchUV - 0.5f) * u.viewSize;
    float2 fromTouch = localPx - touchLocalPx;
    float touchRadius = length(fromTouch) / max(min(u.viewSize.x, u.viewSize.y) * 0.30f, 1.0f);
    float lens = exp(-touchRadius * touchRadius * 2.4f) * u.pressAmount;
    float2 lensDir = fromTouch * rsqrt(max(dot(fromTouch, fromTouch), 1e-4f));
    dispUV += lensDir * (lens * 11.0f) * uvPerPt;
    float2 refractedUV = clamp(srcUV + dispUV, float2(0.001f), float2(0.999f));

    // 4. Adaptive Mipmap LOD (log2(blur_radius), softer in center, crisper refractive rim)
    float rimCrispness = saturate(dInside / max(u.innerRefractionHeight * 0.85f, 1.0f));
    float effBlur = mix(max(u.blurRadius * 0.25f, 1.0f), max(u.blurRadius, 1.0f), rimCrispness);
    float lod = max(0.0f, log2(effBlur < 2.0f ? (effBlur * 0.5f + 1.0f) : effBlur));

    // 5. 7-Tap Spectral Chromatic Aberration along refracted rim
    float aberProfile = hv_dome_lens_profile(dInside, u.aberrationOffset, 1.0f / max(u.aberrationHeight, 1.0f));
    float2 aberVec = grad * (aberProfile * u.aberrationAmount) * uvPerPt
                   + lensDir * (lens * 7.0f) * uvPerPt;
    float4 refractedCol;
    if (length(aberVec) > 0.00015f) {
        refractedCol = hv_aberrate_sample(backdropTex, linSampler, refractedUV, aberVec, lod);
    } else {
        refractedCol = backdropTex.sample(linSampler, refractedUV, level(lod));
    }

    // 6. Edge Bleed Internal Caustic Reflection (secondary higher-LOD luminous rim pull)
    float bleedProfile = hv_dome_lens_profile(dInside, 0.0f, 1.0f / max(u.edgeBleedHeight, 1.0f));
    float bleedLod = max(0.0f, log2(max(u.edgeBleedBlurRadius, 1.5f)));
    float2 bleedUV = clamp(srcUV + grad * (bleedProfile * u.edgeBleedAmount) * uvPerPt, float2(0.001f), float2(0.999f));
    float3 bleedSample = backdropTex.sample(linSampler, bleedUV, level(bleedLod)).rgb;
    float3 bleedTinted = saturate(bleedSample * 1.18f + float3(0.06f));

    // 6b. CoreMaterial materialFiltering: vibrancy (saturation) + brightness
    float3 filtered = refractedCol.rgb;
    float filteredLuma = dot(filtered, float3(0.2126f, 0.7152f, 0.0722f));
    filtered = mix(float3(filteredLuma), filtered, u.saturation);
    filtered = saturate(filtered + float3(u.brightness));

    // 7. Apply CoreMaterial platformContentGlass 3x4 color matrix & tint
    float3 glassRGB = hv_apply_color_matrix_3x4(filtered, u.faceCM0, u.faceCM1, u.faceCM2);
    // Preserve filtered backdrop detail without blowing out highlights
    glassRGB = mix(filtered, saturate(glassRGB), u.faceOpacity);

    // Blend edge bleed caustic glow
    glassRGB = mix(glassRGB, bleedTinted, bleedProfile * u.edgeBleedOpacity);

    // Blend tint overlay (light/dark/tinted adaptive glass)
    glassRGB = mix(glassRGB, u.tintColor.rgb, u.tintColor.a);

    // 8. Ring Shadow / Subtle Inner Bezel Depth
    if (u.ringShadowOpacity > 0.001f) {
        float invRing = 1.0f / max(u.ringShadowWidth, 1.0f);
        float innerDark = (hv_gaussian_cdf_approx(d * invRing) - hv_gaussian_cdf_approx((d + u.ringShadowWidth) * invRing));
        glassRGB *= (1.0f - saturate(innerDark) * u.ringShadowOpacity);
    }

    // 9. Opposing Key + Fill Specular Rim Highlight (exact QuartzCore rational curve)
    float rimMask = 0.0f;
    if (u.highlightHeight > 0.0f) {
        float h = max(u.highlightHeight, 0.75f);
        float edgeFalloff = saturate(1.0f - dInside / h);
        // Smooth outer anti-aliased edge + inner bevel decay (mix(step, linear, 0.75) from AIR L150)
        float band = mix(edgeFalloff > 0.0f ? 1.0f : 0.0f, edgeFalloff, 0.75f) * smoothstep(h + aa, 0.0f, dInside);
        float ndl = dot(normalize(u.keyLightDir), grad);
        float invSpan = 1.0f / max(1.0f - u.highlightSpread, 1e-4f);
        float keyL = saturate(( ndl - u.highlightSpread) * invSpan) * band;
        float fillL = saturate((-ndl - u.highlightSpread) * invSpan) * band * 0.62f;
        // Exact QuartzCore rational specular curve: r / (1 + amount * (1 - r))
        float keySpec = keyL / max(1.0f + u.highlightAmount * (1.0f - keyL), 1e-4f);
        float fillSpec = fillL / max(1.0f + u.highlightAmount * (1.0f - fillL), 1e-4f);
        // Subtle 1px crisp outer Fresnel hairline
        float hairline = exp(-pow(dInside / max(aa * 1.15f, 0.9f), 2.0f)) * 0.34f;
        rimMask = (keySpec + fillSpec + hairline) * u.highlightIntensity;
    }

    // 10. Interactive Touch / Press Specular Sheen
    float touchDist = length((in.uv - u.touchUV) * (u.viewSize / max(u.viewSize.x, u.viewSize.y)));
    float touchGlow = exp(-touchDist * touchDist * 7.5f) * u.pressAmount * 0.32f;
    // Bright meniscus ring around the pressed glass lens
    float touchRing = exp(-pow((touchRadius - 0.52f) / 0.15f, 2.0f)) * u.pressAmount * 0.24f;
    float touchCore = exp(-touchRadius * touchRadius * 14.0f) * u.pressAmount * 0.16f;
    float3 rimColor = mix(float3(1.0f, 1.0f, 1.0f), float3(0.92f, 0.96f, 1.0f), u.darkMode);
    glassRGB += rimColor * (rimMask + touchGlow + touchRing + touchCore);

    // Subtle top-to-bottom dome specular reflection gradient
    float topDome = smoothstep(0.65f, 0.0f, in.uv.y) * (u.darkMode > 0.5f ? 0.045f : 0.08f);
    glassRGB += float3(topDome);

    // 11. Red Night Mode (HomeView RedModeTrait) optical transform
    if (u.redNightMode > 0.01f) {
        float luma = dot(glassRGB, float3(0.299f, 0.587f, 0.114f));
        float3 redCol = float3(luma * 0.95f + 0.03f, luma * 0.04f, luma * 0.02f);
        glassRGB = mix(glassRGB, redCol, u.redNightMode);
    }

    // Composite glass body over analytical drop shadow
    float3 shadowRGB = float3(0.0f);
    float outAlpha = coverage + shadowAlpha * (1.0f - coverage);
    float3 outRGB = (glassRGB * coverage + shadowRGB * shadowAlpha * (1.0f - coverage)) / max(outAlpha, 1e-5f);

    return float4(saturate(outRGB), saturate(outAlpha));
}

// ============================================================================
// 4. MaterialTimeKit Translucent Glass Numerals Shader
//    (glassMaterialEmboss + glassMaterialSheen + specularEdgeHightlight)
// ============================================================================

struct HVMaterialTimeUniforms {
    float2 viewSize;
    float time;
    float embossStrength;
    float sheenPhase;
    float redNightMode;
    float2 lightDir;
    float4 tintColor;
};

fragment float4 hv_material_time_glass(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> glyphMaskTex [[texture(0)]],
    texture2d<float> backdropTex [[texture(1)]],
    constant HVMaterialTimeUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 texel = 1.0f / max(u.viewSize, float2(1.0f));

    float alpha = glyphMaskTex.sample(s, in.uv).a;
    if (alpha < 0.005f) discard_fragment();

    // Estimate glyph bevel gradient via 8-tap Sobel box search (specularEdgeHightlightBoxSearch)
    float aL = glyphMaskTex.sample(s, in.uv - float2(texel.x * 2.5f, 0.0f)).a;
    float aR = glyphMaskTex.sample(s, in.uv + float2(texel.x * 2.5f, 0.0f)).a;
    float aT = glyphMaskTex.sample(s, in.uv - float2(0.0f, texel.y * 2.5f)).a;
    float aB = glyphMaskTex.sample(s, in.uv + float2(0.0f, texel.y * 2.5f)).a;
    float2 grad = float2(aL - aR, aT - aB);
    float edgeMag = saturate(length(grad) * 1.4f);

    // Optical glass refraction of background photo through the numerals
    float2 refrUV = clamp(in.uv + grad * texel * 18.0f * u.embossStrength, float2(0.002f), float2(0.998f));
    float3 bgR = backdropTex.sample(s, refrUV + grad * texel * 2.5f).rgb;
    float3 bgG = backdropTex.sample(s, refrUV).rgb;
    float3 bgB = backdropTex.sample(s, refrUV - grad * texel * 2.5f).rgb;
    float3 refrBg = float3(bgR.r, bgG.g, bgB.b);

    // Brighten & frost slightly like Liquid Glass typography on Photos/Weather faces
    float3 glassBody = mix(refrBg * 1.15f + 0.08f, u.tintColor.rgb, u.tintColor.a);

    // Directional emboss bevel + moving specular sheen
    float2 normGrad = (edgeMag > 0.01f) ? normalize(grad) : float2(0.0f, -1.0f);
    float keySpec = pow(saturate(dot(normGrad, normalize(u.lightDir))), 1.5f) * edgeMag;
    float oppSpec = pow(saturate(dot(-normGrad, normalize(u.lightDir))), 2.0f) * edgeMag * 0.55f;

    // Diagonal animated sheen sweep (glassMaterialSheen)
    float diag = in.uv.x * 0.7f + in.uv.y * 0.7f;
    float sheenWave = exp(-pow((diag - fract(u.sheenPhase)) * 5.0f, 2.0f)) * 0.22f;

    float3 col = glassBody + float3(1.0f) * (keySpec * 0.65f + oppSpec * 0.35f + sheenWave);
    if (u.redNightMode > 0.01f) {
        float l = dot(col, float3(0.299f, 0.587f, 0.114f));
        col = mix(col, float3(l * 0.95f, 0.02f, 0.01f), u.redNightMode);
    }
    return float4(saturate(col), alpha * 0.94f);
}

// ============================================================================
// 5. DesignLibrary Apple Intelligence / Siri Edge Glow & Spectral Rings
//    (siriEffect + spectralRings from DesignLibrary.framework/default.metallib)
// ============================================================================

struct HVSiriUniforms {
    float2 viewSize;
    float time;
    float intensity;        // 0..1 activation level
    float audioLevel;       // 0..1 voice reactivity
    float cornerRadius;     // continuous squircle radius matching screen
    float mode;             // 0 = edge glow, 1 = floating Siri orb
    float redNightMode;
};

static inline float3 hv_siri_palette(float t) {
    // Apple Intelligence spectral gradient: Coral -> Magenta -> Violet -> Cyan -> Amber
    float3 c0 = float3(1.00f, 0.36f, 0.56f); // Coral Pink
    float3 c1 = float3(0.75f, 0.32f, 1.00f); // Electric Violet
    float3 c2 = float3(0.20f, 0.76f, 1.00f); // Luminous Cyan
    float3 c3 = float3(1.00f, 0.65f, 0.28f); // Warm Amber
    float p = fract(t) * 4.0f;
    if (p < 1.0f) return mix(c0, c1, smoothstep(0.0f, 1.0f, p));
    if (p < 2.0f) return mix(c1, c2, smoothstep(0.0f, 1.0f, p - 1.0f));
    if (p < 3.0f) return mix(c2, c3, smoothstep(0.0f, 1.0f, p - 2.0f));
    return mix(c3, c0, smoothstep(0.0f, 1.0f, p - 3.0f));
}

fragment float4 hv_siri_effect_fragment(
    HVQuadVertexOut in [[stage_in]],
    constant HVSiriUniforms &u [[buffer(0)]]
) {
    float2 p = (in.uv - 0.5f) * u.viewSize;
    float2 halfExt = u.viewSize * 0.5f;

    if (u.mode > 0.5f) {
        // Floating Liquid Glass Siri AI Orb (Siri AI.app / PumpkinSiriSystemUI)
        float rad = min(halfExt.x, halfExt.y) * 0.88f;
        float dist = length(p) / max(rad, 1.0f);
        if (dist > 1.15f) discard_fragment();

        float angle = atan2(p.y, p.x);
        float w1 = sin(angle * 3.0f + u.time * 2.2f) * 0.08f * (1.0f + u.audioLevel);
        float w2 = cos(angle * 5.0f - u.time * 3.1f) * 0.05f * (1.0f + u.audioLevel);
        float sphereMask = smoothstep(1.02f, 0.94f, dist);

        // Refracting liquid core ribbons
        float2 rp = p / max(rad, 1.0f);
        float swirl = sin(rp.x * 4.2f + u.time * 1.9f + cos(rp.y * 3.8f - u.time * 1.4f));
        float3 col = hv_siri_palette(angle / 6.28318f + u.time * 0.18f + swirl * 0.15f);
        float3 coreDark = float3(0.04f, 0.05f, 0.12f);
        float horizonBand = exp(-pow((rp.y + w1 * 1.4f - 0.05f) * 3.8f, 2.0f));
        float rimGlow = pow(saturate(dist + w2), 2.6f);

        float3 orb = mix(coreDark, col * 1.35f, saturate(horizonBand * 0.9f + rimGlow * 0.85f));
        // Glass specular dome highlight
        float spec = exp(-dot(rp - float2(-0.28f, -0.34f), rp - float2(-0.28f, -0.34f)) * 11.0f);
        orb += float3(1.0f, 0.98f, 1.0f) * (spec * 0.85f + pow(saturate(dist), 5.0f) * 0.55f);

        float halo = exp(-pow(max(dist - 0.95f, 0.0f) * 7.0f, 2.0f)) * 0.35f;
        float alpha = saturate(sphereMask + halo) * u.intensity;
        return float4(saturate(orb), alpha);
    }

    // Full-screen continuous-squircle Apple Intelligence Siri Perimeter Wave
    HVSDFResult sdf = hv_eval_squircle_sdf(p, halfExt, u.cornerRadius, 0.0f);
    float dIn = max(-sdf.dist, 0.0f);
    float angle = atan2(p.y, p.x);

    // Multi-frequency organic wave modulation driven by time + audioLevel
    float wave = sin(angle * 3.0f + u.time * 2.4f) * 8.0f
               + cos(angle * 5.0f - u.time * 3.2f) * 5.0f
               + sin(angle * 7.0f + u.time * 1.7f) * 3.0f;
    float edgeWidth = (18.0f + 22.0f * u.audioLevel + wave * 0.45f) * u.intensity;

    // Spectral chromatic aberration rings (3 phase-offset RGB channels)
    float ringR = exp(-pow(dIn / max(edgeWidth * 1.15f, 1.0f), 1.6f));
    float ringG = exp(-pow(dIn / max(edgeWidth * 0.92f, 1.0f), 1.7f));
    float ringB = exp(-pow(dIn / max(edgeWidth * 0.72f, 1.0f), 1.8f));

    float3 cR = hv_siri_palette(angle / 6.28318f + u.time * 0.22f + 0.00f);
    float3 cG = hv_siri_palette(angle / 6.28318f + u.time * 0.22f + 0.06f);
    float3 cB = hv_siri_palette(angle / 6.28318f + u.time * 0.22f + 0.12f);
    float3 glow = float3(cR.r * ringR, cG.g * ringG, cB.b * ringB) * 1.45f;

    // Crisp bright inner hairline along the bezel
    float crisp = exp(-dIn * 0.22f) * 0.75f * u.intensity;
    glow += hv_siri_palette(angle / 6.28318f - u.time * 0.35f) * crisp;

    float alpha = saturate((ringR * 0.55f + ringG * 0.30f + crisp) * u.intensity);
    if (u.redNightMode > 0.01f) {
        float l = dot(glow, float3(0.3f, 0.59f, 0.11f));
        glow = mix(glow, float3(l * 1.1f, 0.04f, 0.02f), u.redNightMode);
    }
    return float4(saturate(glow), alpha);
}

// ============================================================================
// 6. ResponsiveArt ("Flow" Face) — Real-Time 2D Navier-Stokes Fluid Simulation
//    Derived from PatchworkScenes_PatchworkScenes.bundle/default.metallib:
//    fluidSimAdvect, fluidSimVorticity, fluidSimVorticityConfinement,
//    fluidSimDivergence, fluidSimJacobiPressure, fluidSimGradient,
//    responsiveArtDyeNode, rampLookupNode (with exact face.json Hermite ramps)
// ============================================================================

struct HVFluidSimUniforms {
    float2 texelSize;
    float dt;
    float dissipation;
    float curlStrength;
    float splatRadius;
    float2 splatPos;
    float2 splatForce;
    float splatDye;
    float time;
};

fragment float4 hv_flow_advect(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> velocityTex [[texture(0)]],
    texture2d<float> sourceTex [[texture(1)]],
    constant HVFluidSimUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 vel = velocityTex.sample(s, in.uv).xy;
    if (!isfinite(vel.x) || !isfinite(vel.y)) vel = float2(0.0f);
    vel = clamp(vel, float2(-6.0f), float2(6.0f));
    float2 backUV = clamp(in.uv - u.dt * vel * u.texelSize * 90.0f, float2(0.002f), float2(0.998f));
    float4 adv = sourceTex.sample(s, backUV) * u.dissipation;
    if (!isfinite(adv.x) || !isfinite(adv.y) || !isfinite(adv.z)) adv = float4(0.0f);
    return float4(clamp(adv.x, -4.0f, 4.0f), clamp(adv.y, -4.0f, 4.0f), clamp(adv.z, 0.0f, 4.0f), 1.0f);
}

fragment float4 hv_flow_splat(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> targetTex [[texture(0)]],
    constant HVFluidSimUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float4 base = targetTex.sample(s, in.uv);
    if (!isfinite(base.x) || !isfinite(base.y) || !isfinite(base.z)) base = float4(0.0f);
    float2 diff = in.uv - u.splatPos;
    float falloff = exp(-dot(diff, diff) / max(u.splatRadius, 0.0005f));
    float4 o = base + float4(u.splatForce * falloff, u.splatDye * falloff, 0.0f);
    return float4(clamp(o.x, -4.0f, 4.0f), clamp(o.y, -4.0f, 4.0f), clamp(o.z, 0.0f, 4.0f), 1.0f);
}

fragment float4 hv_flow_vorticity(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> velocityTex [[texture(0)]],
    constant HVFluidSimUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float L = velocityTex.sample(s, in.uv - float2(u.texelSize.x, 0.0f)).y;
    float R = velocityTex.sample(s, in.uv + float2(u.texelSize.x, 0.0f)).y;
    float T = velocityTex.sample(s, in.uv + float2(0.0f, u.texelSize.y)).x;
    float B = velocityTex.sample(s, in.uv - float2(0.0f, u.texelSize.y)).x;
    float curl = 0.5f * ((R - L) - (T - B));
    return float4(curl, 0.0f, 0.0f, 1.0f);
}

fragment float4 hv_flow_vorticity_confinement(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> velocityTex [[texture(0)]],
    texture2d<float> curlTex [[texture(1)]],
    constant HVFluidSimUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float L = fabs(curlTex.sample(s, in.uv - float2(u.texelSize.x, 0.0f)).x);
    float R = fabs(curlTex.sample(s, in.uv + float2(u.texelSize.x, 0.0f)).x);
    float T = fabs(curlTex.sample(s, in.uv + float2(0.0f, u.texelSize.y)).x);
    float B = fabs(curlTex.sample(s, in.uv - float2(0.0f, u.texelSize.y)).x);
    float C = curlTex.sample(s, in.uv).x;
    float2 force = 0.5f * float2(T - B, L - R);
    force /= (length(force) + 0.0001f);
    force *= u.curlStrength * C;
    float4 vel = velocityTex.sample(s, in.uv);
    vel.xy += force * u.dt;
    return vel;
}

fragment float4 hv_flow_divergence(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> velocityTex [[texture(0)]],
    constant HVFluidSimUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float L = velocityTex.sample(s, in.uv - float2(u.texelSize.x, 0.0f)).x;
    float R = velocityTex.sample(s, in.uv + float2(u.texelSize.x, 0.0f)).x;
    float T = velocityTex.sample(s, in.uv + float2(0.0f, u.texelSize.y)).y;
    float B = velocityTex.sample(s, in.uv - float2(0.0f, u.texelSize.y)).y;
    float div = 0.5f * ((R - L) + (T - B));
    return float4(div, 0.0f, 0.0f, 1.0f);
}

fragment float4 hv_flow_jacobi_pressure(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> pressureTex [[texture(0)]],
    texture2d<float> divTex [[texture(1)]],
    constant HVFluidSimUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float L = pressureTex.sample(s, in.uv - float2(u.texelSize.x, 0.0f)).x;
    float R = pressureTex.sample(s, in.uv + float2(u.texelSize.x, 0.0f)).x;
    float T = pressureTex.sample(s, in.uv + float2(0.0f, u.texelSize.y)).x;
    float B = pressureTex.sample(s, in.uv - float2(0.0f, u.texelSize.y)).x;
    float div = divTex.sample(s, in.uv).x;
    return float4((L + R + T + B - div) * 0.25f, 0.0f, 0.0f, 1.0f);
}

fragment float4 hv_flow_gradient_subtract(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> pressureTex [[texture(0)]],
    texture2d<float> velocityTex [[texture(1)]],
    constant HVFluidSimUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float L = pressureTex.sample(s, in.uv - float2(u.texelSize.x, 0.0f)).x;
    float R = pressureTex.sample(s, in.uv + float2(u.texelSize.x, 0.0f)).x;
    float T = pressureTex.sample(s, in.uv + float2(0.0f, u.texelSize.y)).x;
    float B = pressureTex.sample(s, in.uv - float2(0.0f, u.texelSize.y)).x;
    float4 vel = velocityTex.sample(s, in.uv);
    vel.xy -= 0.5f * float2(R - L, T - B);
    return vel;
}

struct HVFlowRenderUniforms {
    float4 ramp[5];         // 5 Hermite color ramp stops from face.json
    float time;
    float darkMode;
    float redNightMode;
    float pad;
};

static inline float3 hv_hermite_ramp5(float t, constant float4 ramp[5]) {
    float x = saturate(t) * 4.0f;
    int idx = min(int(floor(x)), 3);
    float f = smoothstep(0.0f, 1.0f, fract(x));
    return mix(ramp[idx].rgb, ramp[idx + 1].rgb, f);
}

fragment float4 hv_flow_ramp_render(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> dyeTex [[texture(0)]],
    texture2d<float> velTex [[texture(1)]],
    constant HVFlowRenderUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float dye = dyeTex.sample(s, in.uv).z;
    float2 vel = velTex.sample(s, in.uv).xy;

    // Combine fluid dye + gentle harmonic wave so face always breathes luxuriously
    float2 p = in.uv - 0.5f;
    float harmonic = 0.5f + 0.25f * sin(p.x * 3.8f + u.time * 0.45f + vel.x * 2.2f)
                          + 0.25f * cos(p.y * 3.4f - u.time * 0.38f + vel.y * 2.2f);
    if (!isfinite(vel.x) || !isfinite(vel.y)) vel = float2(0.0f);
    if (!isfinite(dye)) dye = 0.0f;
    float val = saturate(harmonic * 0.65f + dye * 0.55f + length(vel) * 0.25f);
    float3 col = hv_hermite_ramp5(val, u.ramp);

    // Subtle iridescent gloss highlight on fluid ridges
    float ridge = smoothstep(0.55f, 0.92f, val);
    col += float3(0.18f, 0.20f, 0.26f) * ridge * (1.0f - u.darkMode * 0.5f);

    if (u.redNightMode > 0.01f) {
        float l = dot(col, float3(0.299f, 0.587f, 0.114f));
        col = mix(col, float3(l * 0.85f, 0.02f, 0.01f), u.redNightMode);
    }
    return float4(saturate(col), 1.0f);
}

// ============================================================================
// 7. DimensionalAnalog ("Fade" Face) — Sculpted Heightfield + Variance Shadows
//    Derived from DimensionalAnalogPosterExtension.appex/default.metallib
// ============================================================================

struct HVFadeUniforms {
    float2 viewSize;
    float time;
    float hourAngle;        // radians
    float minuteAngle;      // radians
    float secondAngle;      // radians
    float redNightMode;
    float pad;
    float4 bgColor;         // dial surface color
    float4 handColor;       // hour/minute 3D hand color
    float4 accentColor;     // second hand accent
    float2 lightDir;        // directional overhead light
};

static inline float hv_seg_dist(float2 pt, float2 a, float2 b) {
    float2 pa = pt - a;
    float2 ba = b - a;
    float h = saturate(dot(pa, ba) / max(dot(ba, ba), 1e-5f));
    return length(pa - ba * h);
}

fragment float4 hv_fade_heightfield_fragment(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> dialHeightTex [[texture(0)]],
    constant HVFadeUniforms &u [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 texel = 1.0f / max(u.viewSize, float2(1.0f));

    // Sample embossed/debossed numeral heightfield + compute surface normal
    float hC = dialHeightTex.sample(s, in.uv).r;
    float hL = dialHeightTex.sample(s, in.uv - float2(texel.x * 2.0f, 0.0f)).r;
    float hR = dialHeightTex.sample(s, in.uv + float2(texel.x * 2.0f, 0.0f)).r;
    float hT = dialHeightTex.sample(s, in.uv - float2(0.0f, texel.y * 2.0f)).r;
    float hB = dialHeightTex.sample(s, in.uv + float2(0.0f, texel.y * 2.0f)).r;

    float3 normal = normalize(float3((hL - hR) * 3.6f, (hT - hB) * 3.6f, 1.0f));
    float3 light3 = normalize(float3(u.lightDir.x, u.lightDir.y, 1.35f));

    // Soft multi-sample variance shadow cast by debossed numeral walls
    float shadow = 0.0f;
    float2 stepUV = normalize(u.lightDir) * texel * 3.2f;
    for (int i = 1; i <= 5; i++) {
        float hs = dialHeightTex.sample(s, in.uv - stepUV * float(i)).r;
        shadow += saturate((hs - hC) * 1.4f) * (1.0f - float(i) * 0.15f);
    }
    shadow = saturate(shadow * 0.42f);

    float ndl = saturate(dot(normal, light3));
    float3 halfVec = normalize(light3 + float3(0.0f, 0.0f, 1.0f));
    float spec = pow(saturate(dot(normal, halfVec)), 28.0f) * 0.25f;

    // Gentle radial matte vignette across sculpted ceramic dial
    float radial = length(in.uv - 0.5f);
    float3 base = u.bgColor.rgb * (1.06f - radial * 0.22f);
    float3 col = base * (0.82f + 0.28f * ndl - shadow * 0.28f) + float3(spec);

    // Subtle specular lip along carved numeral rims
    col += float3(0.14f) * saturate(hC - 0.15f) * ndl;

    // Ray-cast soft directional drop shadows onto dial from 3D cylindrical hands
    float2 p = (in.uv - 0.5f) * 2.0f;
    float2 lOff = u.lightDir * 0.045f;
    float2 hDir = float2(sin(u.hourAngle), -cos(u.hourAngle));
    float2 mDir = float2(sin(u.minuteAngle), -cos(u.minuteAngle));
    float2 sDir = float2(sin(u.secondAngle), -cos(u.secondAngle));

    float dHSh = hv_seg_dist(p - lOff * 0.8f, -hDir * 0.04f, hDir * 0.48f);
    float dMSh = hv_seg_dist(p - lOff * 1.1f, -mDir * 0.05f, mDir * 0.72f);
    float dSSh = hv_seg_dist(p - lOff * 1.4f, -sDir * 0.12f, sDir * 0.80f);
    float handShadow = saturate(smoothstep(0.065f, 0.015f, dHSh) * 0.28f +
                                smoothstep(0.055f, 0.012f, dMSh) * 0.24f +
                                smoothstep(0.025f, 0.005f, dSSh) * 0.16f);
    col *= (1.0f - handShadow);

    // Render 3D cylindrical shaded hands (matching HourHandNew/MinuteHandNew/SecondHandNew/CenterPost)
    float dH = hv_seg_dist(p, -hDir * 0.04f, hDir * 0.48f);
    float dM = hv_seg_dist(p, -mDir * 0.05f, mDir * 0.72f);
    float dS = hv_seg_dist(p, -sDir * 0.12f, sDir * 0.80f);
    float dPost = length(p);

    // Hour hand cylinder lighting
    float rH = 0.030f;
    if (dH < rH + 0.004f) {
        float cov = smoothstep(rH + 0.004f, rH - 0.004f, dH);
        float2 perp = float2(-hDir.y, hDir.x);
        float side = clamp(dot(p, perp) / rH, -1.0f, 1.0f);
        float nz = sqrt(max(0.0f, 1.0f - side * side));
        float3 hn = normalize(float3(perp * side, nz));
        float hl = 0.55f + 0.55f * saturate(dot(hn, light3));
        float hs = pow(saturate(dot(hn, halfVec)), 36.0f) * 0.35f;
        col = mix(col, u.handColor.rgb * hl + float3(hs), cov);
    }
    // Minute hand cylinder lighting
    float rM = 0.024f;
    if (dM < rM + 0.004f) {
        float cov = smoothstep(rM + 0.004f, rM - 0.004f, dM);
        float2 perp = float2(-mDir.y, mDir.x);
        float side = clamp(dot(p, perp) / rM, -1.0f, 1.0f);
        float nz = sqrt(max(0.0f, 1.0f - side * side));
        float3 mn = normalize(float3(perp * side, nz));
        float ml = 0.58f + 0.52f * saturate(dot(mn, light3));
        float ms = pow(saturate(dot(mn, halfVec)), 40.0f) * 0.38f;
        col = mix(col, u.handColor.rgb * 1.06f * ml + float3(ms), cov);
    }
    // Second hand cylinder lighting
    float rS = 0.0085f;
    if (dS < rS + 0.003f) {
        float cov = smoothstep(rS + 0.003f, rS - 0.003f, dS);
        col = mix(col, u.accentColor.rgb, cov);
    }
    // 3D Center Post dome
    float rP = 0.044f;
    if (dPost < rP + 0.004f) {
        float cov = smoothstep(rP + 0.004f, rP - 0.004f, dPost);
        float2 pn = p / rP;
        float pz = sqrt(max(0.0f, 1.0f - saturate(dot(pn, pn))));
        float3 n3 = normalize(float3(pn, pz));
        float pl = 0.55f + 0.55f * saturate(dot(n3, light3));
        float ps = pow(saturate(dot(n3, halfVec)), 48.0f) * 0.5f;
        col = mix(col, u.handColor.rgb * pl + float3(ps), cov);
    }

    if (u.redNightMode > 0.01f) {
        float l = dot(col, float3(0.299f, 0.587f, 0.114f));
        col = mix(col, float3(l * 0.9f, 0.02f, 0.01f), u.redNightMode);
    }
    return float4(saturate(col), 1.0f);
}

// ============================================================================
// 8. WeatherUI Dynamic Sky + Droplets + Frost Foreground Shaders
//    (WeatherUI.framework/ForegroundEffectShaders.metallib)
// ============================================================================

struct HVWeatherUniforms {
    float2 viewSize;
    float time;
    int condition;          // 0=Sunny, 1=PartlyCloudy, 2=Rain, 3=Snow/Frost, 4=NightClear
    float redNightMode;
    float pad0;
    float pad1;
    float pad2;
};

static inline float hv_hash21(float2 p) {
    p = fract(p * float2(123.34f, 456.21f));
    p += dot(p, p + 45.32f);
    return fract(p.x * p.y);
}

static inline float hv_vnoise(float2 p) {
    float2 i = floor(p);
    float2 f = fract(p);
    f = f * f * (3.0f - 2.0f * f);
    float a = hv_hash21(i);
    float b = hv_hash21(i + float2(1.0f, 0.0f));
    float c = hv_hash21(i + float2(0.0f, 1.0f));
    float d = hv_hash21(i + float2(1.0f, 1.0f));
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

static inline float hv_fbm(float2 p) {
    float v = 0.0f;
    float a = 0.5f;
    for (int i = 0; i < 4; i++) {
        v += a * hv_vnoise(p);
        p = p * 2.03f + float2(13.7f, 7.1f);
        a *= 0.5f;
    }
    return v;
}

fragment float4 hv_weather_atmosphere_fragment(
    HVQuadVertexOut in [[stage_in]],
    constant HVWeatherUniforms &u [[buffer(0)]]
) {
    float2 uv = in.uv;
    float3 topCol, botCol;
    if (u.condition == 0) { // Sunny
        topCol = float3(0.14f, 0.45f, 0.85f);
        botCol = float3(0.45f, 0.72f, 0.96f);
    } else if (u.condition == 1) { // Partly Cloudy (like Apple HomeView San Francisco 54°)
        topCol = float3(0.24f, 0.50f, 0.78f);
        botCol = float3(0.42f, 0.65f, 0.86f);
    } else if (u.condition == 2) { // Rain
        topCol = float3(0.16f, 0.22f, 0.30f);
        botCol = float3(0.28f, 0.36f, 0.46f);
    } else if (u.condition == 3) { // Snow / Frost
        topCol = float3(0.32f, 0.46f, 0.64f);
        botCol = float3(0.62f, 0.74f, 0.88f);
    } else { // Night Clear
        topCol = float3(0.03f, 0.06f, 0.16f);
        botCol = float3(0.10f, 0.16f, 0.32f);
    }
    float3 col = mix(topCol, botCol, smoothstep(0.0f, 1.0f, uv.y));

    // Volumetric drifting clouds
    float c1 = hv_fbm(uv * float2(3.2f, 2.2f) + float2(u.time * 0.03f, 0.0f));
    float c2 = hv_fbm(uv * float2(6.0f, 4.0f) - float2(u.time * 0.05f, 0.2f));
    float cloud = smoothstep(0.38f, 0.82f, c1 * 0.7f + c2 * 0.3f) * smoothstep(0.85f, 0.05f, uv.y);
    float3 cloudTint = (u.condition == 2) ? float3(0.55f, 0.60f, 0.68f) :
                       (u.condition == 4) ? float3(0.22f, 0.28f, 0.42f) : float3(0.96f, 0.98f, 1.0f);
    col = mix(col, cloudTint, cloud * (u.condition == 0 ? 0.32f : 0.72f));

    // Sun glow for Sunny/Partly Cloudy
    if (u.condition <= 1) {
        float sunD = length(uv - float2(0.82f, 0.16f));
        col += float3(1.0f, 0.94f, 0.78f) * exp(-sunD * sunD * 9.0f) * (u.condition == 0 ? 0.55f : 0.28f);
    }

    // Rain droplets refraction foreground (droplets_fragment)
    if (u.condition == 2) {
        float2 grid = uv * float2(18.0f, 10.0f);
        grid.y -= u.time * 1.15f;
        float2 id = floor(grid);
        float2 gv = fract(grid) - 0.5f;
        float n = hv_hash21(id);
        float dropY = sin(u.time * 1.8f + n * 6.28f) * 0.22f;
        float d = length((gv - float2((n - 0.5f) * 0.4f, dropY)) * float2(1.0f, 1.6f));
        float dropMask = smoothstep(0.16f, 0.06f, d) * step(0.45f, n);
        float spec = smoothstep(0.08f, 0.02f, length(gv - float2((n - 0.5f) * 0.4f - 0.03f, dropY - 0.03f))) * dropMask;
        col = mix(col, col * 1.35f + float3(0.18f), dropMask * 0.65f) + float3(spec * 0.7f);
    }

    // Frost rim crystals foreground (frost_fragment)
    if (u.condition == 3) {
        float edge = length((uv - 0.5f) * 2.0f);
        float frostNoise = hv_fbm(uv * 16.0f + u.time * 0.02f);
        float frost = smoothstep(0.75f, 1.35f, edge + frostNoise * 0.45f);
        col = mix(col, float3(0.90f, 0.95f, 1.0f), frost * 0.55f);
        // Drifting snow flakes
        float2 sg = uv * 24.0f + float2(sin(u.time * 0.6f) * 1.5f, -u.time * 1.8f);
        float sn = hv_hash21(floor(sg));
        float sd = length(fract(sg) - 0.5f);
        col += float3(0.95f) * smoothstep(0.14f, 0.04f, sd) * step(0.84f, sn) * 0.75f;
    }

    // Starfield for Night Clear (aegir_starfield_fsh)
    if (u.condition == 4) {
        float2 st = uv * 42.0f;
        float h = hv_hash21(floor(st));
        float twinkle = 0.55f + 0.45f * sin(u.time * 2.5f + h * 40.0f);
        float sd = length(fract(st) - 0.5f);
        col += float3(0.92f, 0.95f, 1.0f) * smoothstep(0.11f, 0.02f, sd) * step(0.94f, h) * twinkle;
    }

    if (u.redNightMode > 0.01f) {
        float l = dot(col, float3(0.299f, 0.587f, 0.114f));
        col = mix(col, float3(l * 0.9f, 0.02f, 0.01f), u.redNightMode);
    }
    return float4(saturate(col), 1.0f);
}

// ============================================================================
// 9. HomeView Sculptural Architectural Wallpaper + Soundscapes VFX + Cerberus
// ============================================================================

struct HVWallpaperUniforms {
    float2 viewSize;
    float time;
    int style;              // 0=WarmSand(Home), 1=CobaltWave, 2=EmeraldMist, 3=RoseGold, 4=MidnightObsidian
    float redNightMode;
    float pad0;
    float pad1;
    float pad2;
};

fragment float4 hv_wallpaper_sculpt_fragment(
    HVQuadVertexOut in [[stage_in]],
    constant HVWallpaperUniforms &u [[buffer(0)]]
) {
    float2 p = in.uv * 2.0f - 1.0f;
    float t = u.time * 0.18f;

    // Sculpted 3D silk/ribbon wave folds (matching prod_highlights_dashboard & Home Modular)
    float w1 = sin(p.x * 2.3f + p.y * 1.4f + t) * 0.5f + 0.5f;
    float w2 = cos(p.x * 1.8f - p.y * 2.6f - t * 0.8f) * 0.5f + 0.5f;
    float fold = sin((p.x * 1.7f + sin(p.y * 2.1f + t) * 0.55f) * 2.5f) * 0.5f + 0.5f;
    float sphere = exp(-dot(p - float2(0.18f * cos(t), 0.14f * sin(t)), p - float2(0.18f * cos(t), 0.14f * sin(t))) * 1.9f);
    float lum = saturate(w1 * 0.30f + w2 * 0.22f + fold * 0.36f + sphere * 0.20f - 0.05f);

    float3 cDark, cMid, cLight;
    if (u.style == 0) { // Warm Architectural Sand / Champagne (Default HomeView)
        cDark  = float3(0.22f, 0.19f, 0.17f);
        cMid   = float3(0.56f, 0.51f, 0.46f);
        cLight = float3(0.88f, 0.84f, 0.79f);
    } else if (u.style == 1) { // Cobalt Sapphire Glass Wave (Home Modular Purple/Blue)
        cDark  = float3(0.08f, 0.08f, 0.32f);
        cMid   = float3(0.28f, 0.25f, 0.78f);
        cLight = float3(0.62f, 0.60f, 0.98f);
    } else if (u.style == 2) { // Emerald / Sage Architectural
        cDark  = float3(0.07f, 0.20f, 0.17f);
        cMid   = float3(0.24f, 0.52f, 0.44f);
        cLight = float3(0.72f, 0.88f, 0.80f);
    } else if (u.style == 3) { // Rose Quartz
        cDark  = float3(0.28f, 0.14f, 0.19f);
        cMid   = float3(0.68f, 0.42f, 0.48f);
        cLight = float3(0.95f, 0.82f, 0.84f);
    } else { // Midnight Obsidian
        cDark  = float3(0.03f, 0.04f, 0.07f);
        cMid   = float3(0.12f, 0.15f, 0.24f);
        cLight = float3(0.32f, 0.38f, 0.54f);
    }

    float3 col = (lum < 0.5f) ? mix(cDark, cMid, lum * 2.0f) : mix(cMid, cLight, (lum - 0.5f) * 2.0f);
    // Specular highlight along silk ribbon crest
    float crest = pow(saturate(fold * sphere * 1.8f), 2.4f);
    col += cLight * crest * 0.13f;

    if (u.redNightMode > 0.01f) {
        float l = dot(col, float3(0.299f, 0.587f, 0.114f));
        col = mix(col, float3(l * 0.75f, 0.015f, 0.01f), u.redNightMode);
    }
    return float4(saturate(col), 1.0f);
}

// Soundscapes VFX Shader (ocean, rain, fire, stream, forest, night, noise)
struct HVSoundscapeUniforms {
    float2 viewSize;
    float time;
    int scene; // 0=Rain, 1=Ocean, 2=Fire, 3=Stream, 4=Forest, 5=Night, 6=BalancedNoise, 7=DarkNoise
    float intensity;
    float redNightMode;
    float pad0;
    float pad1;
};

fragment float4 hv_soundscapes_vfx_fragment(
    HVQuadVertexOut in [[stage_in]],
    constant HVSoundscapeUniforms &u [[buffer(0)]]
) {
    float2 uv = in.uv;
    float t = u.time;
    float3 col = float3(0.05f);

    if (u.scene == 0) { // Rain
        col = mix(float3(0.06f, 0.12f, 0.20f), float3(0.14f, 0.24f, 0.36f), uv.y);
        float mist = hv_fbm(uv * 4.0f + float2(t * 0.08f, -t * 0.25f));
        col += float3(0.25f, 0.42f, 0.58f) * mist * 0.45f;
        float streak = hv_vnoise(float2(uv.x * 55.0f, uv.y * 5.0f - t * 6.5f));
        col += float3(0.55f, 0.75f, 0.95f) * smoothstep(0.78f, 0.96f, streak) * 0.35f;
    } else if (u.scene == 1) { // Ocean waves
        float wave = sin(uv.x * 5.0f + t * 0.9f + hv_fbm(uv * 3.0f + t * 0.15f) * 3.0f);
        float f = hv_fbm(uv * float2(4.0f, 6.0f) + float2(t * 0.12f, wave * 0.2f));
        col = mix(float3(0.02f, 0.14f, 0.28f), float3(0.12f, 0.52f, 0.68f), f);
        col += float3(0.75f, 0.92f, 1.0f) * smoothstep(0.68f, 0.88f, f) * 0.32f;
    } else if (u.scene == 2) { // Fireplace embers
        float2 fp = float2(uv.x * 3.5f, uv.y * 2.5f + t * 0.75f);
        float f = hv_fbm(fp);
        float flame = saturate((1.0f - uv.y) * 1.15f + (f - 0.5f) * 0.75f);
        col = mix(float3(0.08f, 0.02f, 0.01f), float3(0.95f, 0.32f, 0.05f), smoothstep(0.15f, 0.75f, flame));
        col = mix(col, float3(1.0f, 0.82f, 0.35f), smoothstep(0.70f, 1.0f, flame));
    } else if (u.scene == 3) { // Stream
        float f = hv_fbm(uv * float2(5.0f, 3.0f) + float2(-t * 0.35f, sin(uv.x * 4.0f) * 0.2f));
        col = mix(float3(0.04f, 0.24f, 0.28f), float3(0.32f, 0.72f, 0.76f), f);
    } else if (u.scene == 4) { // Forest canopy
        float f = hv_fbm(uv * 3.5f + float2(sin(t * 0.2f) * 0.3f, cos(t * 0.15f) * 0.2f));
        col = mix(float3(0.04f, 0.14f, 0.08f), float3(0.22f, 0.54f, 0.32f), f);
        col += float3(0.78f, 0.95f, 0.62f) * smoothstep(0.68f, 0.92f, f) * 0.25f;
    } else if (u.scene == 5) { // Night crickets
        col = mix(float3(0.02f, 0.03f, 0.10f), float3(0.08f, 0.12f, 0.26f), uv.y);
        float aurora = hv_fbm(uv * float2(2.5f, 4.0f) + float2(t * 0.06f, 0.0f));
        col += float3(0.16f, 0.45f, 0.55f) * smoothstep(0.45f, 0.85f, aurora) * 0.35f;
    } else { // Balanced / Dark Noise
        float f = hv_fbm(uv * 5.0f + float2(t * 0.1f, -t * 0.08f));
        float3 base = (u.scene == 6) ? float3(0.32f, 0.38f, 0.48f) : float3(0.12f, 0.13f, 0.18f);
        col = base * (0.65f + 0.65f * f);
    }

    if (u.redNightMode > 0.01f) {
        float l = dot(col, float3(0.299f, 0.587f, 0.114f));
        col = mix(col, float3(l * 0.85f, 0.02f, 0.01f), u.redNightMode);
    }
    return float4(saturate(col * u.intensity), 1.0f);
}

// Cerberus Biometric Shimmer / Proximity Handoff Shockwave-Warp Shader
struct HVShockwaveUniforms {
    float2 viewSize;
    float time;
    float progress;     // 0..1 wave radius
    float mode;         // 0 = Handoff shockwave, 1 = Cerberus biometric noise ring
    float pad0;
    float pad1;
    float pad2;
};

fragment float4 hv_shockwave_cerberus_fragment(
    HVQuadVertexOut in [[stage_in]],
    constant HVShockwaveUniforms &u [[buffer(0)]]
) {
    float2 p = (in.uv - 0.5f) * 2.0f;
    float r = length(p);
    if (u.mode < 0.5f) {
        // ProximityControlUI shockwave-warp ring
        float ring = exp(-pow((r - u.progress * 1.45f) * 9.0f, 2.0f));
        float3 col = hv_siri_palette(r * 0.6f + u.time * 0.3f) * ring * 1.25f;
        float alpha = ring * (1.0f - smoothstep(0.7f, 1.0f, u.progress)) * 0.85f;
        return float4(saturate(col), alpha);
    } else {
        // Cerberus biometric soft noise backdrop shimmer
        float n = hv_fbm(in.uv * 4.5f + float2(u.time * 0.18f, -u.time * 0.12f));
        float halo = exp(-pow((r - 0.58f) * 5.0f, 2.0f));
        float3 col = mix(float3(0.04f, 0.06f, 0.10f), float3(0.18f, 0.58f, 1.0f), halo * (0.6f + 0.4f * n));
        return float4(col, 0.88f);
    }
}

// Fast 5-tap Dual-Kawase Downsample Blur (builds backdrop mipmap pyramid for Liquid Glass)
fragment float4 hv_kawase_downsample_fragment(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> srcTex [[texture(0)]],
    constant float2 &texelSize [[buffer(0)]]
) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 o = texelSize * 1.25f;
    float4 c = srcTex.sample(s, in.uv) * 4.0f;
    c += srcTex.sample(s, in.uv + float2(-o.x, -o.y));
    c += srcTex.sample(s, in.uv + float2( o.x, -o.y));
    c += srcTex.sample(s, in.uv + float2(-o.x,  o.y));
    c += srcTex.sample(s, in.uv + float2( o.x,  o.y));
    return c * 0.125f;
}

// ============================================================================
// 19. QuartzCore CA::OGL::Metal glass pipeline — recovered from AIR bitcode
//     (System/Library/Frameworks/QuartzCore.framework/default.metallib:
//      glass_background_sdf_all_lpf/lph, glass_background_base,
//      compute_sdf_with_mode, supercircle_sdf, aberrate_texture, ring shadow CDF)
//     See RE/analysis/shaders/recovered_quartzcore_glass.metal for the full dump.
// ============================================================================

struct HVQCGlassParams {
    // float4 block
    float4 sdf_arg;              // (halfExtent.x, halfExtent.y, mode, ellipseGradMix)
    float4 sdf_tr;               // gradient -> UV transform rows (xy, zw)
    float4 sdf_arg2;             // (circularBlend.x, circularBlend.y, cornerRadius, 0)
    float4 displacement_mat;     // SDF gradient displacement matrix
    float4 face_cm0;
    float4 face_cm1;
    float4 face_cm2;
    float4 bleed_cm0;
    float4 bleed_cm1;
    float4 bleed_cm2;
    float4 shadow_cm0;
    float4 shadow_cm1;
    float4 shadow_cm2;
    float4 backdropRect;         // (x, y, w, h) normalized uv rect of layer in backdrop
    float4 tintColor;            // CoreMaterial tint overlay rgba
    // float2 block
    float2 shadow_offset;
    float2 bleed_darken;
    float2 ring_shadow_offset;
    float2 key_fill_highlight_dir;
    float2 aberration_dir;
    float2 viewSize;             // layer size (pt)
    float2 touchUV;
    float2 pad2;
    // float block
    float inner_refraction_amount;
    float inner_refraction_inv_height;
    float outer_refraction_amount;
    float outer_refraction_inv_height;
    float refraction_threshold0;
    float refraction_threshold1;
    float blur_radius;
    float edge_bleed_blur_radius;
    float edge_bleed_amount;
    float edge_bleed_inv_height;
    float shadow_amount;
    float shadow_inv_height;
    float shadow_blur_radius;
    float shadow_inv_radius;
    float shadow_contribution;
    float shadow_face_opacity;
    float blur_alpha0;
    float blur_alpha1;
    float blur_alpha2;
    float blur_alpha3;
    float blur_dist0;
    float blur_dist1;
    float blur_dist2;
    float blur_dist3;
    float edge_bleed_dist0;
    float edge_bleed_dist1;
    float edge_bleed_opacity;
    float face_opacity;
    float shadow_dist_offset;
    float shadow_opacity;
    float refraction_opacity;
    float holding_tone_opacity;
    float sdr_shadow_dist0;
    float sdr_shadow_inv;
    float ring_shadow_stroke_width;
    float ring_shadow_radius;
    float ring_shadow_opacity;
    float ring_shadow_mask;
    float key_fill_highlight_height;
    float key_fill_highlight_spread;
    float key_fill_highlight_amount;
    float key_fill_highlight_effect_offset;
    float key_fill_highlight_color_bias;
    float blur_fill_blur_radius;
    float blur_fill_lighten_opacity;
    float blur_fill_darken_opacity;
    float blur_fill_normal_opacity;
    float aberration_amount;
    float inv_aberration_height;
    float aberration_offset;
    float sdr_white_value;
    float clamp_limit;
    float face_color_matrix_max_luma_complement;
    float preserve_hue;
    float blur_fill_enabled;
    float stroke_mode;
    float highlight_extension;
    float wants_highlight_bias_correction;
    float saturation;            // CoreMaterial post filter (colorSaturate)
    float brightness;            // CoreMaterial post filter (colorBrightness)
    float pressAmount;           // interactive press lens
    float highlightIntensity;    // extra rim intensity multiplier
    float redNightMode;
    float time;
};

static inline float3 hv_qc_supercircle_sdf(float2 p, float2 halfExtent, float radius, float2 circularBlend) {
    float r = fabs(radius);
    float rExp = max(r * 1.528665f, 1e-4f);
    float2 q = p - halfExtent + float2(rExp);
    float2 a = fabs(max(float2(0.0f), q / float2(rExp)));
    float lenA = length(a);
    float maxA = max(a.x, a.y);
    float minA = min(a.x, a.y);
    float k = (maxA == 0.0f) ? 0.0f : saturate(minA / maxA);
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
    float insideEdge = min(max(q.x, q.y), 0.0f) + rExp * float(half(dCornerNorm));
    float2 posQ = max(float2(0.0f), q);
    float2 grad;
    if (posQ.x + posQ.y > 0.0f) grad = normalize(posQ);
    else grad = (q.x > q.y) ? float2(1.0f, 0.0f) : float2(0.0f, 1.0f);
    return float3(insideEdge, grad.x, grad.y);
}

static inline float4 hv_qc_compute_sdf(float2 p, int mode, constant const HVQCGlassParams &u) {
    float2 halfExt = u.sdf_arg.xy;
    if (mode == 4) {
        float3 sc = hv_qc_supercircle_sdf(fabs(p), halfExt, u.sdf_arg2.z, u.sdf_arg2.xy);
        float2 sgn = float2(p.x >= 0.0f ? 1.0f : -1.0f, p.y >= 0.0f ? 1.0f : -1.0f);
        float2 gSC = sc.yz * sgn;
        float2 eq = float2(p.x, (u.sdf_arg.x * p.y) / u.sdf_arg.y);
        float2 gEll = eq * rsqrt(max(dot(eq, eq), 1e-12f));
        float2 g = mix(gSC, gEll, u.sdf_arg.w);
        g *= rsqrt(max(dot(g, g), 1e-12f));
        float2 gt = float2(dot(g, u.sdf_tr.xy), dot(g, u.sdf_tr.zw));
        return float4(sc.x, gt.x, gt.y, 1.0f);
    }
    // mode < 4: axis-aligned rectangle / ellipse
    float2 d = fabs(p) - halfExt;
    float2 sgn = float2(p.x >= 0.0f ? 1.0f : -1.0f, p.y >= 0.0f ? 1.0f : -1.0f);
    float2 gAxis = (d.x > d.y) ? float2(1.0f, 0.0f) : float2(0.0f, 1.0f);
    gAxis *= sgn;
    float dist = max(d.x, d.y);
    float2 eq = float2(p.x, (u.sdf_arg.x * p.y) / u.sdf_arg.y);
    float2 gEll = eq * rsqrt(max(dot(eq, eq), 1e-12f));
    float2 g = mix(gAxis, gEll, u.sdf_arg.w);
    g *= rsqrt(max(dot(g, g), 1e-12f));
    float2 gt = float2(dot(g, u.sdf_tr.xy), dot(g, u.sdf_tr.zw));
    return float4(dist, gt.x, gt.y, 1.0f);
}

static inline half hv_qc_cdf_half(float z) {
    half h = half(z * 0.70709997f);
    half s = saturate(h * half(0.25f) + half(0.5f));
    half u = s * half(4.0f) + half(-2.0f);
    half u2 = u * u;
    half p = fma(half(0.002954483f), u2, half(-0.03445435f));
    p = fma(p, u2, half(0.1682129f));
    p = fma(p, u2, half(-0.5605469f));
    p = fma(p, u, half(0.5f));
    return p;
}

static inline float hv_qc_ring_shadow_factor(float d0, float d1, float radius) {
    float inv = 1.0f / max(radius, 1e-6f);
    half a = hv_qc_cdf_half(d0 * inv);
    half b = hv_qc_cdf_half(d1 * inv);
    return float(saturate(a - b));
}

static inline float hv_qc_blur_lod(float blur) {
    float r = (blur < 2.0f) ? (blur * 0.5f + 1.0f) : blur;
    return max(0.0f, log2(r));
}

static inline float4 hv_qc_aberrate(texture2d<float> tex, sampler s, float2 uv, float2 aberVec,
                                     bool normalizeColors, float blurRadius, float2 texelQuarter) {
    float4 acc = float4(0.0f);
    float w = 1.0f;
    for (int i = 0; i < 3; ++i) {
        float2 baseUV = uv + w * aberVec;
        float lod = hv_qc_blur_lod(blurRadius);
        float2 off = lod * texelQuarter;
        float4 c = (tex.sample(s, baseUV, level(lod))
                  + tex.sample(s, baseUV + float2(0.0f, -off.y), level(lod))
                  + tex.sample(s, baseUV + float2(-off.x, 0.0f), level(lod))
                  + tex.sample(s, baseUV + float2(-off.x, -off.y), level(lod))) * 0.25f;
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
        float lod = hv_qc_blur_lod(blurRadius);
        float2 off = lod * texelQuarter;
        float4 c = (tex.sample(s, baseUV, level(lod))
                  + tex.sample(s, baseUV + float2(0.0f, -off.y), level(lod))
                  + tex.sample(s, baseUV + float2(-off.x, 0.0f), level(lod))
                  + tex.sample(s, baseUV + float2(-off.x, -off.y), level(lod))) * 0.25f;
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
    if (normalizeColors) return float4(col.r * avgA, col.g * avgA, col.b, avgA * avgA);
    return float4(col.rgb, avgA);
}

static inline float4 hv_qc_glass_base(
    float2 srcUV,
    float2 shadowSdf,
    float2 ringSdf,
    float sdfDist,
    float sdfAA,
    float2 sdfGradUV,
    float coverage,
    float hasSdf,
    texture2d<float> sourceTexture,
    sampler sourceSampler,
    constant const HVQCGlassParams &g)
{
    float2 texel = float2(0.25f) / float2(sourceTexture.get_width(0), sourceTexture.get_height(0));
    float2 dispGrad = float2(dot(sdfGradUV, g.displacement_mat.xy), dot(sdfGradUV, g.displacement_mat.zw));

    // ---- key + fill highlight (exact recovered rational curve) ----
    float highlight = 0.0f;
    if (g.key_fill_highlight_height > 0.0f) {
        float off = g.key_fill_highlight_effect_offset + sdfDist;
        float neg = -off;
        float halfAA = sdfAA * 0.5f;
        bool stroke = g.stroke_mode > 0.5f;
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
            float ndl = dot(g.key_fill_highlight_dir, sdfGradUV);
            float2 dirv = float2(ndl, -ndl);
            float2 t2 = saturate((dirv - float2(g.key_fill_highlight_spread)) * invSpread) * weight;
            float2 den = max(1.0f + g.key_fill_highlight_amount * (1.0f - t2), float2(1e-6f));
            float2 spec = t2 / den;
            highlight = (spec.x + spec.y) * g.highlightIntensity;
        }
    }

    // ---- ring shadow ----
    float ringShadow = 0.0f;
    if (g.ring_shadow_opacity > 0.0f && (coverage > 0.0f || g.ring_shadow_mask < 1.0f)) {
        float invR = 1.0f / max(g.ring_shadow_radius, 1e-6f);
        float z0 = ringSdf.x * invR;
        float z1 = z0 + g.ring_shadow_stroke_width * invR;
        float f = hv_qc_ring_shadow_factor(z0, z1, g.ring_shadow_radius);
        float mask = mix(1.0f, coverage, g.ring_shadow_mask);
        ringShadow = g.ring_shadow_opacity * ringSdf.y * f * mask;
    }

    // ---- drop shadow vector (only where coverage < 1) ----
    float4 shadowColor = float4(0.0f);
    float shadowAlpha = 0.0f;
    if (coverage < 1.0f) {
        float off = g.shadow_dist_offset + sdfDist;
        float t = saturate(g.shadow_inv_height * (-off));
        float prof = g.shadow_amount * (1.0f - saturate(sqrt(saturate(t * (2.0f - t)))));
        float2 shadowUV = srcUV + prof * dispGrad;
        float z = shadowSdf.x * g.shadow_inv_radius;
        float cdf = float(hv_qc_cdf_half(z));
        shadowAlpha = g.shadow_opacity * shadowSdf.y * cdf;
        if (coverage == 0.0f && shadowAlpha < 1e-6f && highlight < 1e-6f && ringShadow < 1e-6f) {
            discard_fragment();
        }
        float4 shadowVec;
        if (g.shadow_contribution > 1e-6f) {
            float lod = hv_qc_blur_lod(g.shadow_blur_radius);
            float4 s = sourceTexture.sample(sourceSampler, shadowUV, level(lod));
            float3 rgb = s.rgb / max(s.a, 1e-6f);
            rgb = float3(fabs(rgb.x) < 1e-6f ? 0.0f : rgb.x,
                         fabs(rgb.y) < 1e-6f ? 0.0f : rgb.y,
                         fabs(rgb.z) < 1e-6f ? 0.0f : rgb.z);
            float3 cm = float3(dot(rgb, g.shadow_cm0.rgb), dot(rgb, g.shadow_cm1.rgb), dot(rgb, g.shadow_cm2.rgb));
            cm *= g.shadow_contribution;
            cm += float3(g.shadow_cm0.a, g.shadow_cm1.a, g.shadow_cm2.a);
            shadowVec = float4(cm, mix(g.shadow_face_opacity, 1.0f, g.shadow_contribution));
        } else {
            shadowVec = float4(g.shadow_cm0.a, g.shadow_cm1.a, g.shadow_cm2.a, g.shadow_face_opacity);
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
        float effBlur = max((g.blur_alpha0 - alphaSum) * g.blur_radius, 0.5f);
        float2 refrUV = srcUV + domeIn * dispGrad;

        float4 refr;
        if (g.aberration_amount == 0.0f) {
            float lod = hv_qc_blur_lod(effBlur);
            refr = sourceTexture.sample(sourceSampler, refrUV, level(lod));
        } else {
            // aberration direction: radial/tangential basis around sdfGrad (displacement_mat applied)
            float2 abDir = sdfGradUV * g.aberration_dir.x + float2(-sdfGradUV.y, sdfGradUV.x) * g.aberration_dir.y;
            abDir = float2(dot(abDir, g.displacement_mat.xy), dot(abDir, g.displacement_mat.zw));
            float tAb = saturate((-sdfDist - g.aberration_offset) * g.inv_aberration_height);
            float domeAb = (1.0f - saturate(sqrt(saturate(tAb * (2.0f - tAb))))) * g.aberration_amount;
            float2 aberVec = domeAb * abDir;
            refr = hv_qc_aberrate(sourceTexture, sourceSampler, refrUV, aberVec, true, effBlur, texel);
        }

        float3 col = refr.rgb / max(refr.a, 1e-6f);
        // Un-premultiplied backdrop: our source texture is opaque; keep col directly.
        float4 outCol = float4(col, 1.0f);

        // 2) blur fill (disabled when blur_fill_enabled == 0)
        if (g.blur_fill_enabled > 0.5f) {
            float lod = hv_qc_blur_lod(g.blur_fill_blur_radius);
            float4 s0 = sourceTexture.sample(sourceSampler, srcUV + lod * texel, level(lod));
            float4 s1 = sourceTexture.sample(sourceSampler, srcUV - lod * texel, level(lod));
            float4 avg = (s0 + s1) * 0.5f;
            float3 fill = avg.rgb / max(avg.a, 1e-6f);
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
            float effBlur2 = max((g.blur_alpha0 - dot(w3b, float3(g.blur_alpha1, g.blur_alpha2, g.blur_alpha3))) * g.blur_radius, 0.5f);
            float2 uv2 = srcUV + domeOut * dispGrad;
            float lod2 = hv_qc_blur_lod(effBlur2);
            float4 s = sourceTexture.sample(sourceSampler, uv2, level(lod2));
            float3 c2 = s.rgb / max(s.a, 1e-6f);
            float th = saturate((sdfDist - g.refraction_threshold0) * (1.0f / (g.refraction_threshold1 - g.refraction_threshold0)));
            float k = th * g.refraction_opacity;
            outCol = mix(outCol, float4(c2, s.a), k);
        }

        // 4) face color matrix & luma complement
        if (g.face_opacity > 0.0f) {
            float3 c = outCol.rgb;
            float3 pre = c;
            if (g.face_color_matrix_max_luma_complement > 0.0f) {
                float luma = dot(c, float3(0.2126f, 0.7152f, 0.0722f));
                float t = saturate(1.0f - luma * g.face_color_matrix_max_luma_complement);
                float3 tinted = c * t;
                float scale = 1.0f + (1.0f - t) * 0.3f;
                c = mix(float3(t * luma), tinted, float3(scale));
            }
            float3 m = float3(dot(c, g.face_cm0.rgb), dot(c, g.face_cm1.rgb), dot(c, g.face_cm2.rgb));
            m += float3(g.face_cm0.a, g.face_cm1.a, g.face_cm2.a);
            if (g.wants_highlight_bias_correction > 0.5f) {
                if (g.key_fill_highlight_color_bias < 0.0f) m = min(m, c);
                else m = max(m, c);
            }
            outCol.rgb = mix(pre, m, g.face_opacity);
        }

        // 4b) CoreMaterial tint (tinting.tintColor / tintAlpha)
        outCol.rgb = mix(outCol.rgb, g.tintColor.rgb, g.tintColor.a);

        // 5) edge bleed
        float tBe = saturate(-sdfDist * g.edge_bleed_inv_height);
        float domeBe = (1.0f - saturate(sqrt(saturate(tBe * (2.0f - tBe))))) * g.edge_bleed_amount;
        float2 beUV = srcUV + domeBe * dispGrad;
        float lodBe = hv_qc_blur_lod(g.edge_bleed_blur_radius);
        float4 bs = sourceTexture.sample(sourceSampler, beUV, level(lodBe));
        float3 bcol = bs.rgb / max(bs.a, 1e-6f);
        float3 bm = float3(dot(bcol, g.bleed_cm0.rgb), dot(bcol, g.bleed_cm1.rgb), dot(bcol, g.bleed_cm2.rgb));
        bm += float3(g.bleed_cm0.a, g.bleed_cm1.a, g.bleed_cm2.a);
        float fade = saturate((sdfDist - g.edge_bleed_dist0) / (g.edge_bleed_dist1 - g.edge_bleed_dist0));
        float luma = saturate(dot(outCol.rgb, float3(0.2125f, 0.7154f, 0.0721f)));
        float beMix = g.bleed_darken.x * luma + g.bleed_darken.y;
        beMix = beMix * beMix;
        beMix = beMix * fade;
        beMix = beMix * beMix;
        beMix = beMix * g.edge_bleed_opacity;
        outCol.rgb = mix(outCol.rgb, bm, clamp(beMix, 0.0f, 1.0f));
        glassCol = outCol;
    }

    // ---- composite shadow & glass, ring shadow ----
    float4 comp = mix(shadowColor, glassCol, coverage);
    comp = comp * (1.0f - clamp(ringShadow, 0.0f, 1.0f)) + float4(0.0f, 0.0f, 0.0f, clamp(ringShadow, 0.0f, 1.0f));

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
            if (g.face_color_matrix_max_luma_complement > 0.0f) {
                float lum = dot(c, float3(0.2126f, 0.7152f, 0.0722f));
                float tt = saturate(1.0f - lum * g.face_color_matrix_max_luma_complement);
                float sc = 1.0f + (1.0f - tt) * 0.3f;
                c = mix(float3(tt * lum), c * tt, float3(sc));
            }
            float3 m = float3(dot(c, g.face_cm0.rgb), dot(c, g.face_cm1.rgb), dot(c, g.face_cm2.rgb));
            m += float3(g.face_cm0.a, g.face_cm1.a, g.face_cm2.a);
            if (g.wants_highlight_bias_correction > 0.5f) {
                if (g.key_fill_highlight_color_bias < 0.0f) m = min(m, hc);
                else m = max(m, hc);
            }
            float k = g.face_opacity * highlight;
            cmColor = comp.rgb + mix(hc, m, k) * (1.0f - alpha);
        }
        float bias = g.key_fill_highlight_color_bias * highlight;
        float3 curved = cmColor * (1.0f + bias * (3.0f - 2.0f * cmColor));
        float extK = g.highlight_extension > 0.5f ? 1.0f : 0.0f;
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
        float3 nc = (g.sdr_white_value * comp.rgb * sa) / a;
        comp = mix(comp, float4(nc, sa), k);
    }

    // ---- clamp limit ----
    if (g.clamp_limit > 0.0f) {
        float a = max(comp.a, 1e-6f);
        float3 c = comp.rgb / a;
        if (g.preserve_hue > 0.5f) {
            float mx = max(max(c.x, c.y), c.z);
            if (mx > g.clamp_limit) c *= g.clamp_limit / mx;
        } else {
            c = clamp(c, float3(-0.75f), float3(g.clamp_limit));
        }
        comp = float4(c * comp.a, comp.a);
    }
    return comp;
}

fragment float4 hv_glass_qc_sdf_all(
    HVQuadVertexOut in [[stage_in]],
    texture2d<float> sourceTexture [[texture(0)]],
    constant HVQCGlassParams &u [[buffer(0)]]
) {
    constexpr sampler s4(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);
    float2 srcUV = u.backdropRect.xy + in.uv * u.backdropRect.zw;
    float2 p = (in.uv - 0.5f) * u.viewSize;

    // Interactive press lens: locally shift the source lookup (bulge) when held.
    if (u.pressAmount > 0.001f) {
        float2 touchPx = (u.touchUV - 0.5f) * u.viewSize;
        float2 ft = p - touchPx;
        float rr = length(ft) / max(min(u.viewSize.x, u.viewSize.y) * 0.30f, 1.0f);
        float lens = exp(-rr * rr * 2.4f) * u.pressAmount;
        float2 lensDir = ft * rsqrt(max(dot(ft, ft), 1e-4f));
        float2 uvPerPt = float2(u.displacement_mat.x, u.displacement_mat.w);
        srcUV += lensDir * (lens * 10.0f) * uvPerPt;
    }

    int mode = int(u.sdf_arg.z);
    float coverage = 0.0f, aa = 1e-4f, dist = 0.0f, hasSdf = 0.0f;
    float2 grad = float2(0.0f);
    if (mode >= 0) {
        float4 r = hv_qc_compute_sdf(p, mode, u);
        aa = max(fwidth(r.x), 1e-4f);
        coverage = saturate(0.5f - r.x / aa) * r.w;
        dist = r.x; grad = r.yz;
        hasSdf = 1.0f;
    }
    float2 shadowSdf = float2(0.0f, 1.0f);
    if (coverage < 1.0f) {
        float4 r = hv_qc_compute_sdf(p + u.shadow_offset, abs(mode) | 4, u);
        shadowSdf = float2(r.x, r.w);
    }
    float2 ringSdf = float2(0.0f, 1.0f);
    if (u.ring_shadow_opacity > 0.0f && (coverage > 0.0f || u.ring_shadow_mask < 1.0f)) {
        float4 r = hv_qc_compute_sdf(p + u.ring_shadow_offset, abs(mode) | 4, u);
        ringSdf = float2(r.x, r.w);
    }
    float4 comp = hv_qc_glass_base(srcUV, shadowSdf, ringSdf, dist, aa, grad, coverage, hasSdf, sourceTexture, s4, u);

    // CoreMaterial ordered filters after colorMatrix: colorSaturate, colorBrightness
    if (coverage > 0.0f) {
        float luma = dot(comp.rgb, float3(0.2126f, 0.7152f, 0.0722f));
        comp.rgb = mix(float3(luma), comp.rgb, u.saturation);
        comp.rgb += u.brightness * comp.a;
    }
    // RedModeTrait optical transform
    if (u.redNightMode > 0.5f) {
        float l = saturate(dot(comp.rgb, float3(0.2126f, 0.7152f, 0.0722f)));
        comp.rgb = float3(l * 0.96f + 0.04f, l * 0.04f, l * 0.02f);
    }
    return comp;
}
