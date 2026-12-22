// Recovered shaders from HomeView OS 27.3 (24V669) — HACU, IconRendering, Cerberus,
// ResponsiveArt (PatchworkScenes), DesignLibrary Siri fluidDots.
// Exact LLVM IR dumps: RE/analysis/shaders/ir/*.ll ; readable pseudo: pseudo/*.txt
#include <metal_stdlib>
using namespace metal;

// ============================================================================
// 1. HomeAccessoryControlUI.framework/default.metallib
//    Spectrum::colorRGBAtPosition (fragmentShader)
// ============================================================================
struct FragmentShaderArguments { ushort startColor; ushort endColor; };
static inline float4 spectrumColorRGBAtPosition(float2 normalPos, ushort startColor, ushort endColor) {
    float a = float(startColor), b = float(endColor);
    float t = (normalPos.x + 1.0f) * 0.5f;
    float temp = clamp(mix(a, b, t), 0.0f, 1000.0f);
    float x = 1.0e6f / temp;
    if (x < 1000.0f || x > 40000.0f) return float4(0.0f, 0.0f, 0.0f, 1.0f);
    float3 num, den, add;
    if (x > 6500.0f) {
        num = float3(1745.042f, 1216.617f, -8257.8f);
        den = float3(-2666.347f, -2173.101f, 2575.283f);
        add = float3(0.5599539f, 0.703812f, 1.899375f);
    } else {
        num = float3(0.0f, -2902.196f, -8257.8f);
        den = float3(0.0f, 1669.58f, 2575.283f);
        add = float3(1.0f, 1.330267f, 1.899375f);
    }
    float3 c = num / (den + float3(x)) + add;
    c = clamp(c, 0.0f, 1.0f);
    return float4(c, 1.0f);
}
fragment float4 fragmentShader(float2 normalPos [[stage_in]],
                               constant const FragmentShaderArguments &args [[buffer(0)]]) {
    return spectrumColorRGBAtPosition(normalPos, args.startColor, args.endColor);
}

// ============================================================================
// 2. IconRendering.framework/default.metallib — glassHighlight (SwiftUI stitchable)
//    inputs: position, height, inset, spread, bias_amount, curvature, light_dir,
//            color, sdfScale, sdfZero, texture t (SDF texture: r=distance, gb=normal-ish)
// ============================================================================
static inline half4 glassHighlightCore(half dist, half2 normal, float height, float inset,
                                        float spread, float biasAmount, float curvature,
                                        float2 lightDir, half4 color) {
    float d = float(dist);
    float t = saturate(d / height);
    half dh = saturate(half(d / height));
    half fw = clamp(fwidth(dist), half(0.0009765625h), half(2.0h));
    float aaW = float(fw) * 0.8330078f;
    half curv = half(curvature);
    half cs = clamp((half(height) - half(1.0h)) * half(0.5h), half(0.0h), half(1.0h));
    half smoothCurv = cs * cs * (half(3.0h) - half(2.0h) * cs) * curv;
    half fall = mix(half(1.0h), half(1.0h) - dh, smoothCurv);
    float fade = float(fall);
    half edge1 = saturate(half((height - d) / aaW) + half(0.5h));
    half edge2 = saturate(half(d / aaW) + half(0.5h));
    half edgeMask = edge1 * edge2;
    float ndl = dot(float2(lightDir), float2(normal));
    float invSpread = 1.0f / max(1.0f - spread, 0.0009765625f);
    half lit = half(saturate((ndl - spread) * invSpread) * fade);
    half h = saturate(lit * edgeMask);
    half denom = max(half(1.0h) + half(biasAmount) * (half(1.0h) - h), half(0.0009765625h));
    half spec = h / denom;
    return half4(spec) * color;
}
[[visible]] half4 glassHighlight(float2 position, float height, float inset, float spread,
                                 float bias_amount, float curvature, float2 light_dir,
                                 half4 color, float sdfScale, float sdfZero, texture2d<half> t) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    half4 smp = t.sample(s, position);
    half d = half((sdfZero - float(smp.r)) * sdfScale - inset);
    half2 n = half2(1.0h) - smp.gb * half(2.0h);
    return glassHighlightCore(d, n, height, inset, spread, bias_amount, curvature, light_dir, color);
}

// ============================================================================
// 3. Cerberus.app/default.metallib — noise swirl renderer
// ============================================================================
// 3D simplex-ish snoise (4D input used as 3D+time); full IR in ir/Cerberus_default__generate_noise_kernel.ll
static inline void cerberusGenerateNoise(uint3 thread_id [[thread_position_in_grid]],
                                         uint3 thread_count [[threads_per_grid]],
                                         texture3d<half, access::write> tex [[texture(0)]]) {
    uint3 sz = uint3(tex.get_width(0), tex.get_height(0), tex.get_depth(0));
    float3 p = (float3(thread_id) + 0.5f) / float3(sz);
    float a = sin(p.z * 6.283185f);
    float4 q = float4(p.x * 0.4f, p.y * 0.4f, a, cos(p.z * 6.283185f)); // feed snoise(q.xyz, q.w)
    // genThreeComponentNoise: snoise(q) + 0.5*snoise(q*2, t*1.4) + 0.25*snoise(q*4, t*2.0), all *0.7
    (void)q;
    // (Full snoise body: pseudo/Cerberus_default__generate_noise_kernel.txt)
    half v = 0.0h;
    tex.write(half4(v), thread_id);
}

kernel void generate_noise_kernel(uint3 thread_id [[thread_position_in_grid]],
                                  uint3 thread_count [[threads_per_grid]],
                                  texture3d<half, access::write> tex [[texture(0)]]) {
    cerberusGenerateNoise(thread_id, thread_count, tex);
}

// render_intermediate_kernel(time, radius, noise_tex, tex):
//   p = (float2(thread_id)+0.5)*2/extent - 1
//   if useSuperEllipse: v = ( (|p.x|^4 + |p.y|^4)^0.5 - radius ) clamped >=0 ; field = 1 - exp(-5 * v^4)
//   else: d = max(|p| - radius, 0); s = d^2; field = dot(s,s)^4 = (|d|^8)
kernel void render_intermediate_kernel(uint2 thread_id [[thread_position_in_grid]],
                                       uint2 thread_count [[threads_per_grid]],
                                       constant const float &time [[buffer(0)]],
                                       constant const float &radius [[buffer(1)]],
                                       texture3d<float> noise_tex [[texture(0)]],
                                       texture2d<half, access::write> tex [[texture(1)]]) {
    float2 extent = float2(tex.get_width(0), tex.get_height(0));
    float2 p = (float2(thread_id) + 0.5f) * 2.0f / extent - 1.0f;
    float v;
    if (useSuperEllipse) { // function constant bool @_ZL15useSuperEllipse
        float r4 = pow(fabs(p.x), 4.0f) + pow(fabs(p.y), 4.0f);
        float q = max(sqrt(r4) - radius, 0.0f);
        v = 1.0f - exp(-5.0f * pow(q, 4.0f));
    } else {
        float2 d = max(fabs(p) - float2(radius), float2(0.0f));
        float2 s = d * d;
        v = pow(dot(s, s), 4.0f);
    }
    tex.write(half4(half(v)), thread_id);
}

// composite_kernel(decay, time, direction, src_tex, src_tex_smp, noise_tex, dst_tex_smp):
// Advects src through curl-like gradient of 3D noise with feedback blend (see pseudo file for exact).
kernel void composite_kernel(uint2 thread_id [[thread_position_in_grid]],
                             uint2 thread_count [[threads_per_grid]],
                             constant const float &decay [[buffer(0)]],
                             constant const float &time [[buffer(1)]],
                             constant const float &direction [[buffer(2)]],
                             texture2d<half, access::write> src_tex [[texture(0)]],
                             texture2d<half> src_tex_smp [[texture(1)]],
                             texture3d<float> noise_tex [[texture(2)]],
                             texture2d<half> dst_tex_smp [[texture(3)]])
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 srcExtent = float2(src_tex.get_width(0), src_tex.get_height(0));
    float2 dstExtent = float2(dst_tex_smp.get_width(0), dst_tex_smp.get_height(0));
    int2 offset = int2(dstExtent - srcExtent) / 2;
    float2 dstUV = (float2(int2(thread_id) + offset) + 0.5f) / dstExtent;
    half4 dst = dst_tex_smp.sample(s, dstUV);
    float2 uv = (float2(thread_id) + 0.5f) / srcExtent;
    float tz = fract(time * 0.01f);
    float nx1 = noise_tex.sample(s, float3(uv + float2( 0.015625f, 0.0f), tz)).r;
    float nx0 = noise_tex.sample(s, float3(uv + float2(-0.015625f, 0.0f), tz)).r;
    float ny1 = noise_tex.sample(s, float3(uv + float2(0.0f,  0.015625f), tz)).r;
    float ny0 = noise_tex.sample(s, float3(uv + float2(0.0f, -0.015625f), tz)).r;
    float2 grad = float2((ny1 - ny0) * 0.5f, (nx1 - nx0) * -0.5f);
    float2 d = uv * 0.03125f - 0.015625f;
    float2 disp = (grad + d * (-direction)) * 0.5f;
    half4 src = src_tex_smp.sample(s, uv);
    half4 srcAdv = src_tex_smp.sample(s, uv + disp);
    half4 blended = (half(1.0h) - src) * half(0.7001953h) * srcAdv + src * half(0.3000488h);
    half4 add = blended * (half(1.0h) - dst.a) * half(decay);
    dst = clamp(dst + clamp(add, half(0.0h), half(1.0h)), half(0.0h), half(1.0h));
    src_tex.write(dst, thread_id);
}

// ============================================================================
// 4. ResponsiveArt / PatchworkScenes fluid solver (half textures, exact IR formulas)
// ============================================================================
static inline float2 halfInvExtent(texture2d<half> out) {
    return float2(1.0f) / float2(out.get_width(0), out.get_height(0));
}
kernel void fluidSimVorticity(texture2d<half, access::write> output [[texture(0)]],
                              texture2d<half> u [[texture(1)]], uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    half L = u.sample(s, uv - float2(inv.x, 0.0f)).y;
    half R = u.sample(s, uv + float2(inv.x, 0.0f)).y;
    half B = u.sample(s, uv - float2(0.0f, inv.y)).x;
    half T = u.sample(s, uv + float2(0.0f, inv.y)).x;
    half curl = half(0.5f * (float(R) - float(L) - (float(T) - float(B))));
    output.write(half4(curl, 0.0h, 0.0h, 0.0h), gid);
}
kernel void fluidSimVorticityConfinement(texture2d<half, access::write> output [[texture(0)]],
                                         texture2d<half> omega [[texture(1)]], texture2d<half> u [[texture(2)]],
                                         constant const float &epsilon [[buffer(0)]],
                                         constant const float &deltaTime [[buffer(1)]],
                                         uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    half L = omega.sample(s, uv - float2(inv.x, 0.0f)).x;
    half R = omega.sample(s, uv + float2(inv.x, 0.0f)).x;
    half B = omega.sample(s, uv - float2(0.0f, inv.y)).x;
    half T = omega.sample(s, uv + float2(0.0f, inv.y)).x;
    half C = omega.sample(s, uv).x;
    half2 g = half2(half(0.5f) * (abs(R) - abs(L)), half(0.5f) * (abs(T) - abs(B)));
    g = g / half(max(float(length(g)) + 1e-4f, 0.0f));
    half2 force = half2(g.x, -g.y);
    half2 vel = u.sample(s, uv).xy;
    vel += half(epsilon) * C * half(deltaTime) * force;
    output.write(half4(vel, 0.0h, 0.0h), gid);
}
kernel void fluidSimDivergence(texture2d<half, access::write> output [[texture(0)]],
                               texture2d<half> w [[texture(1)]], uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    half L = w.sample(s, uv - float2(inv.x, 0.0f)).x;
    half R = w.sample(s, uv + float2(inv.x, 0.0f)).x;
    half B = w.sample(s, uv - float2(0.0f, inv.y)).y;
    half T = w.sample(s, uv + float2(0.0f, inv.y)).y;
    half div = clamp(half(0.5f * (float(R) - float(L) + float(T) - float(B))), half(-65504.0h), half(65504.0h));
    output.write(half4(div, 0.0h, 0.0h, 0.0h), gid);
}
kernel void fluidSimJacobiPressure(texture2d<half, access::write> output [[texture(0)]],
                                   texture2d<half> x [[texture(1)]], texture2d<half> b [[texture(2)]],
                                   constant const float &alpha [[buffer(0)]],
                                   constant const float &rBeta [[buffer(1)]],
                                   uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    half L = x.sample(s, uv - float2(inv.x, 0.0f)).x;
    half R = x.sample(s, uv + float2(inv.x, 0.0f)).x;
    half B = x.sample(s, uv - float2(0.0f, inv.y)).x;
    half T = x.sample(s, uv + float2(0.0f, inv.y)).x;
    half bc = b.sample(s, uv).x;
    float sum = float(L) + float(R) + float(B) + float(T) + alpha * float(bc);
    half outv = clamp(half(sum * rBeta), half(-65504.0h), half(65504.0h));
    output.write(half4(outv, 0.0h, 0.0h, 0.0h), gid);
}
kernel void fluidSimJacobi(texture2d<half, access::write> output [[texture(0)]],
                           texture2d<half> x [[texture(1)]], texture2d<half> b [[texture(2)]],
                           constant const float &alpha [[buffer(0)]],
                           constant const float &rBeta [[buffer(1)]],
                           uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    float4 sum = float4(x.sample(s, uv - float2(inv.x, 0.0f))) + float4(x.sample(s, uv + float2(inv.x, 0.0f)))
               + float4(x.sample(s, uv - float2(0.0f, inv.y))) + float4(x.sample(s, uv + float2(0.0f, inv.y)));
    sum += alpha * float4(b.sample(s, uv));
    half4 hv = half4(clamp(sum * rBeta, float4(-65504.0f), float4(65504.0f)));
    output.write(hv, gid);
}
kernel void fluidSimGradient(texture2d<half, access::write> output [[texture(0)]],
                             texture2d<half> w [[texture(1)]], texture2d<half> p [[texture(2)]],
                             uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    half L = p.sample(s, uv - float2(inv.x, 0.0f)).x;
    half R = p.sample(s, uv + float2(inv.x, 0.0f)).x;
    half B = p.sample(s, uv - float2(0.0f, inv.y)).x;
    half T = p.sample(s, uv + float2(0.0f, inv.y)).x;
    float2 wv = float2(w.sample(s, uv).xy);
    float2 grad = float2(float(R) - float(L), float(T) - float(B)) * 0.5f;
    float2 res = clamp(wv - grad, float2(-65504.0f), float2(65504.0f));
    output.write(half4(half2(res), 0.0h, 0.0h), gid);
}
kernel void fluidSimBoundaryVelocity(texture2d<half, access::write> output [[texture(0)]],
                                     texture2d<half> x [[texture(1)]], texture2d<half> boundary [[texture(2)]],
                                     uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s0(coord::normalized, address::clamp_to_edge, filter::linear);
    constexpr sampler s1(coord::normalized, address::clamp_to_edge, filter::nearest);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    half4 b = boundary.sample(s0, uv);
    half2 dir = select(half2(-1.0h), half2(1.0h), b.xy == half2(0.0h));
    half2 v = x.sample(s1, uv + float2(b.xy) * inv).xy * dir;
    half gate = (b.z == 0.0h) ? 1.0h : 0.0h; // IR: (!bool(b.z)) ? 1 : 0
    v *= gate;
    output.write(half4(v, 0.0h, 0.0h), gid);
}
kernel void fluidSimBoundaryPressure(texture2d<half, access::write> output [[texture(0)]],
                                     texture2d<half> x [[texture(1)]], texture2d<half> boundary [[texture(2)]],
                                     uint2 gid [[thread_position_in_grid]]) {
    constexpr sampler s0(coord::normalized, address::clamp_to_edge, filter::linear);
    constexpr sampler s1(coord::normalized, address::clamp_to_edge, filter::nearest);
    float2 inv = halfInvExtent(output);
    float2 uv = (float2(gid) + 0.5f) * inv;
    half2 bo = boundary.sample(s0, uv).xy;
    half p = x.sample(s1, uv + float2(bo) * inv).x;
    output.write(half4(p, p, p, p), gid);
}
// fluidSimAdvect: semi-Lagrangian; optional cubic interpolation (half precision Catmull-Rom-ish
// weights with 0.166626 = 1/6); see pseudo/ResponsiveArt_binary__fluidSimAdvect.txt for full IR.

// ============================================================================
// 5. DesignLibrary.framework — siriEffect (mode 0 = siriWaveCore, mode 1 = siriFluidDotsCore)
//    Exact structs (272 bytes total; wrapped to 272 with 4 bytes padding):
// ============================================================================
struct SiriEffectUniforms {        // 40 bytes @0
    float time; float resolved; float unresolvedScale; float power; float scale; float pad0;
    float2 size; float2 anchor;
};
struct WaveUniforms {              // 144 bytes @40
    float amplitude, freq, aberrationFreq, speed, phase, scale, aberration;
    float centerThickness, aberrationThickness, intensity, falloff;
    float edgeMask, edgeMaskInset, bandFill, bandFillThickness, bloom, bloomThickness;
    float redChannelShift, greenChannelShift, chromaBoost, waveSaturation;
    float amplitudeTaper, aberrationAmplitudeTaper, aberrationTaper, freqTaper;
    float low, mid, high;
    float lowAmplitude, lowIntensity, lowAberration, lowAberrationThickness, lowAberrationIntensity;
    float midAberration, midBandFill, highAberration;
};
struct FluidDotsUniforms {         // 84 bytes @184
    float rotation, ringRadius, dotRadius, pairOffset, pairSmoothness, smoothness;
    float progress0, progress1, progress2, progress3, progress4, progress5;
    float scaleDuration, scaleStagger, scaleMin, scaleMax, glowRadius, glowStrength;
    float scale, appear, useBlack;
};
struct SiriWaveUniforms { SiriEffectUniforms effect; WaveUniforms wave; FluidDotsUniforms fluidDots; float pad; };

// siriEffect entry: switch(function constant siriEffectMode) { 0: siriWaveCore; 1: siriFluidDotsCore; }
// Wave core: 4 directional offsets {(-.125,-.375),(.375,-.125),(-.375,.125),(.125,.375)} and
// 3 channel taper rows {0.14, 0.075, 0.302} mixed by resolved, 3-channel offsets {-0.6, 0, 1}
// multiplied into wavelength; see pseudo/DesignLibrary_default__siriEffect.txt lines 432-819.
kernel void siriEffect(texture2d<half, access::write> out [[texture(0)]],
                       constant const SiriWaveUniforms &u [[buffer(0)]],
                       uint2 gid [[thread_position_in_grid]]) {
    // Dispatch implemented by Apple via function constant (MTL_FC_INIT) — compile two variants.
}

// Fluid dots core (transcribed from IR):
static inline void siriFluidDotsCore(texture2d<half, access::write> out,
                                     constant const SiriWaveUniforms &u, uint2 gid)
{
    const SiriEffectUniforms &e = u.effect;
    const FluidDotsUniforms &f = u.fluidDots;
    if (float(gid.x) >= e.size.x || float(gid.y) >= e.size.y) return;
    float halfDim = 0.5f * min(e.size.x, e.size.y);
    float2 pix = float2(gid);
    float2 anchorOff = float2((e.size.x / halfDim) * (e.anchor.x - 0.5f), 2.0f * (e.anchor.y - 0.5f));
    float sc = max(f.scale * e.scale, 0.001f);
    float timeMod = fmod(e.time, 62.83185f);       // 20*pi
    float rot = timeMod * f.rotation;
    float2 centerA[6], centerB[6];
    float radius[6];
    float prog[6] = {f.progress0, f.progress1, f.progress2, f.progress3, f.progress4, f.progress5};
    for (int i = 0; i < 6; ++i) {
        float ang = float(i) * 1.047198f + rot;     // pi/3
        float2 dir = float2(cos(ang), sin(ang));
        float2 perp = float2(-dir.y, dir.x);
        float phase = (float(i) * f.scaleStagger + e.time) / max(f.scaleDuration, 0.001f);
        float w = fract(phase);
        float mixT = 0.5f - 0.5f * cos(w * 6.283185f);
        float s = mix(f.scaleMin, f.scaleMax, mixT);
        float2 radial = dir * (f.ringRadius * f.appear * (1.0f - 2.0f * prog[i]));
        float2 pairOff = perp * (f.pairOffset * f.appear * s);
        centerA[i] = radial - pairOff;
        centerB[i] = radial + pairOff;
        radius[i] = s * f.dotRadius;
    }
    float2 q = ((pix + 1.0f - 0.5f * e.size) / halfDim - anchorOff) / sc;
    bool usePS = f.pairSmoothness > 1e-4f;
    bool useS = f.smoothness > 1e-4f;
    float minD = 1e9f;
    float glow = 0.0f;
    float psK = max(f.pairSmoothness, 1e-4f);
    float sK = max(f.smoothness, 1e-4f);
    for (int i = 0; i < 6; ++i) {
        float dA = length(q - centerA[i]) - radius[i];
        float dB = length(q - centerB[i]) - radius[i];
        float d = min(dA, dB);
        if (usePS) {
            float h = max(psK - fabs(dA - dB), 0.0f) / psK;
            d -= h * h * psK * 0.25f;
        }
        if (useS) {
            float h = max(sK - fabs(minD - d), 0.0f) / sK;
            minD = min(minD, d) - h * h * sK * 0.25f;
        } else {
            minD = min(minD, d);
        }
        // glow contribution from both dots
        float rglow = max(radius[i] * f.glowRadius, 1e-4f);
        float xA = max(dA, 0.0f) / rglow;
        float tA = xA + 1.0f;
        float uA = saturate(xA * 0.1666667f);
        float u2A = uA * uA; float u4A = u2A * u2A;
        float fA = (1.0f - u4A) / tA; float fA2 = fA * fA;
        float xB = max(dB, 0.0f) / rglow;
        float tB = xB + 1.0f;
        float uB = saturate(xB * 0.1666667f);
        float u2B = uB * uB; float u4B = u2B * u2B;
        float fB = (1.0f - u4B) / tB; float fB2 = fB * fB;
        glow += fA2 + fB2;
    }
    float soft = 2.0f / (sc * min(e.size.x, e.size.y)); // %138 = 2 / (sc * 0.5*min? %58 = sc*min*0.5)
    // IR: %58 = sc * halfDim ; %138 = 2 / %58 ; %139 = minD + %138 ; %141 = %139 / (2*%138)
    soft = 2.0f / (sc * halfDim);
    float t = saturate((minD + soft) / (2.0f * soft));
    float mask = saturate(1.0f - (t * t * (3.0f - 2.0f * t)));
    if (f.useBlack > 0.5f) {
        out.write(half4(0.0h, 0.0h, 0.0h, half(mask)), gid);
    } else {
        half v = half(1.0f - exp(-(mask * 4.0f + glow * f.glowStrength)));
        out.write(half4(v, v, v, v), gid);
    }
}

// siriEffect_wave / siriEffect_fluidDots archive entry points call the cores directly.
kernel void siriEffect_fluidDots(texture2d<half, access::write> out [[texture(0)]],
                                 constant const SiriWaveUniforms &u [[buffer(0)]],
                                 uint2 gid [[thread_position_in_grid]]) {
    siriFluidDotsCore(out, u, gid);
}
