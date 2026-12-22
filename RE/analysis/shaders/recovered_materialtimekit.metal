// Recovered MaterialTimeKit.framework/default.metallib (tvOS 27.3 24V669)
// These are SwiftUI "stitching" layer-effect functions (visible_input metadata),
// NOT fragment entry points.  IR is in ir/MaterialTimeKit_default__*.ll
#include <metal_stdlib>
using namespace metal;

struct SwiftUILayer {
    texture2d<half> tex;
    float2 info[5];     // affine UV map: uv = p.x*info[0] + p.y*info[1] + info[2], clamp [info[3],info[4]]
};

static inline float2 layerUV(SwiftUILayer layer, float2 p) {
    return clamp(p.x * layer.info[0] + p.y * layer.info[1] + layer.info[2], layer.info[3], layer.info[4]);
}

// glassMaterialEmboss(position float2, layer, strength float, samplingVectors float4, dontMask float) -> half4
// samplingVectors = (dx, dy, sx, sy); offset samples at +/- (dx,0) weighted sx and +/- (0,dy) weighted sy.
[[visible]] half4 glassMaterialEmboss(float2 position, SwiftUILayer layer, float strength,
                                      float4 samplingVectors, float dontMask)
{
    constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
    float dx = samplingVectors.x, dy = samplingVectors.y;
    float sx = samplingVectors.z, sy = samplingVectors.w;
    float2 offX = float2(dx, 0.0f), offY = float2(0.0f, dy);
    half aPX = layer.tex.sample(s, layerUV(layer, position + offX)).a;
    half aNX = layer.tex.sample(s, layerUV(layer, position - offX)).a;
    half aPY = layer.tex.sample(s, layerUV(layer, position + offY)).a;
    half aNY = layer.tex.sample(s, layerUV(layer, position - offY)).a;
    half wPX = half(sx) * (half(1.0h) - aPX);
    half wNX = half(sx) * (half(1.0h) - aNX);
    half wPY = half(sy) * (half(1.0h) - aPY);
    half wNY = half(sy) * (half(1.0h) - aNY);
    half emboss = ((wPX + wPY) - (wNX + wNY)) * half(strength);
    half aC = layer.tex.sample(s, layerUV(layer, position)).a;
    half mask = min(aC + half(dontMask), half(1.0h));
    half3 rgb = half3(emboss) * half3(mask);
    return half4(rgb, half(1.0h));
}

// glassMaterialSheen(position, color, device const float* data, count(int, unused), sheenInstances,
//                    showDebug, springEnabled) -> half4
// Data buffer floats indexed per instance i (exact IR): base = 4*i
//   [base+0,base+1] = spring center (used if springEnabled>0.5)
//   [base+2,base+3] = static center
//   [base+4] = radius, [base+5] = weight
[[visible]] half4 glassMaterialSheen(float2 position, half4 color, device const float* data,
                                      int count, float sheenInstances, float showDebug, float springEnabled)
{
    half4 acc = half4(0.0h);
    int n = int(sheenInstances);
    if (n > 0) {
        bool spring = springEnabled > 0.5f;
        bool debug = showDebug > 0.5f;
        for (int i = 0; i < n; ++i) {
            int base = i * 4;
            float2 cStatic = float2(data[base + 2], data[base + 3]);
            float radius = data[base + 4];
            float weight = data[base + 5];
            float2 cSpring = float2(data[base + 0], data[base + 1]);
            float2 center = spring ? cSpring : cStatic;
            float dist = length(position - center);
            float t = saturate(dist / radius);
            float falloff = 1.0f - t * t * (3.0f - 2.0f * t);
            half4 v = half4(half(falloff));
            if (debug) {
                if (fabs(dist) < 15.0f) v = half4(1.0h, 0.0h, 0.0h, 1.0h);
                if (fabs(length(position - cStatic)) < 15.0f) v = half4(0.0h, 1.0h, 0.0h, 1.0h);
            }
            acc += v * half4(half(weight));
        }
    }
    return half4(acc.rgb, acc.a * color.a);
}

// glassMaterialSheenGradient(position, color, data, count, sheenInstances, viewSize,
//                            noUserTrackingProgress, showDebug, springEnabled) -> half4
[[visible]] half4 glassMaterialSheenGradient(float2 position, half4 color, device const float* data,
                                             int count, float sheenInstances, float2 viewSize,
                                             float noUserTrackingProgress, float showDebug, float springEnabled)
{
    half4 acc = half4(0.0h);
    int n = int(sheenInstances);
    if (n > 0) {
        bool debug = showDebug > 0.5f;
        bool spring = springEnabled > 0.5f;
        float halfW = 0.5f * viewSize.x;
        float fadeMul = 1.0f - 0.3f * noUserTrackingProgress;
        for (int i = 0; i < n; ++i) {
            int base = i * 4;
            float x0 = data[base + 0];
            float2 cStatic = float2(data[base + 2], data[base + 3]);
            float radius = data[base + 4];
            float weight = data[base + 5];
            float2 cSpring = float2(data[base + 0], data[base + 1]);
            float2 center = spring ? cSpring : cStatic;

            float q = (x0 - halfW) / viewSize.x;
            float s = saturate(2.0f * fabs(q));
            float sgn = (q > 0.0f) ? 1.0f : ((q < 0.0f) ? -1.0f : 0.0f);
            float ang = asin(clamp(s * s * 0.99f * sgn * (3.0f - 2.0f * s), -1.0f, 1.0f)); // exact: sin(-asin(x))
            float sn = fabs(sin(-ang));
            float bandHalfH = (0.5f * sn + 1.0f) * viewSize.y;
            float xc = (sin(-ang) + 0.5f) * viewSize.x;
            float co = cos(-ang);
            float2 p0 = float2(0.0f, xc) + float2(co * radius, sin(-ang) * radius);
            float2 p1 = float2(0.0f, xc) + float2(co * -radius, sin(-ang) * -radius);
            float2 seg = p1 - p0;
            float t = saturate(dot(position - p0, seg) / dot(seg, seg));
            float d = length(position - (p0 + t * seg));
            float u = saturate(d / bandHalfH);
            float smooth = u * u * (3.0f - 2.0f * u);
            float fade = 1.0f - smooth * fadeMul;
            half4 v = half4(half(fade));
            if (debug) {
                if (fabs(length(position - center)) < 15.0f) v = half4(1.0h, 0.0h, 0.0h, 1.0h);
                if (fabs(length(position - cStatic)) < 15.0f) v = half4(0.0h, 1.0h, 0.0h, 1.0h);
                float sraw = smooth; // IR uses %115 = smooth* (before *fadeMul) for blue debug test
                if (sraw < 0.35f && sraw > 0.3f) v = half4(0.0h, 0.0h, 1.0h, 1.0h);
            }
            acc += v * half4(half(weight));
        }
    }
    return acc * color.a; // differs from glassMaterialSheen: all 4 channels scaled by color.a
}

// specularEdgeHightlightBoxSearch: full IR is in ir/MaterialTimeKit_default__specularEdgeHightlightBoxSearch.ll
// Signature (visible inputs): (float2 p, SwiftUILayer layer, float bevelWidth, float softenRadius,
//   float bevelAlphaInnerProportion, device const float* positions, int count) -> half4
// It ray-marches outward in a box pattern calling interceptsOutsideForBevel() and accumulates a
// half4 normal-driven highlight; see pseudo/MaterialTimeKit_default__specularEdgeHightlightBoxSearch.txt.
