// ENB.m v39: xe chạy thì gió quét sạch hạt đọng, chỉ còn nước chảy ra sau (hết trượt lên).
// ENB.m v38: nước trên xe đang chạy bị gió tạt ra sau, tính riêng cho từng xe.
// ENB.m v37: đang chạy thì nước mặt trên chảy về đuôi xe; làm mềm viền vùng mini map.
// ENB.m v36: sửa bảng nhớ vị trí xe bị ghi đè (giọt mưa trượt khi xe chạy).
// ENB.m v35: bù vị trí xe một khung để giọt không trôi lên khi chạy.
// ENB.m v34: thêm công tắc "Dò camera (ghi log)".
// ENB.m v33: giọt mưa không trượt khỏi xe khi đang chạy.
// ENB.m v32: giọt ban đêm bớt nhựa; xe giữ nước đọng lâu hơn.
// ENB.m v31: hết khung màu quanh mini map (trời, mộng mơ, sấm chớp áp đều màn hình).
// ENB.m v30: log thêm định dạng depth.
// ENB.m v29: thêm thanh "đồng bộ khi chạy" để giọt bám theo xe.
// ENB.m v28: ban đêm giọt mưa bám trên xe hiện như ban ngày.
// ENB.m v26: thu hẹp viền vùng mini map (hết khung), bớt đọc ảnh / depth lặp lại; không đổi thông số đồ hoạ.
// ENB.m v25: thêm đường ướt phản chiếu, sấm chớp, mờ chuyển động.
// ENB.m v24: thêm 7 ô hiệu ứng nhanh, ô nào đang bật thì sáng và có viền.
// ENB.m v23: đèn gầm xe (chỉnh độ sáng, màu, chế độ 7 màu).
// ENB.m v22: thêm giọt đọng rõ hơn; tạnh mưa thì nước chảy chậm, thưa dần rồi khô từ từ.
// ENB.m v21: đỡ nhấp nháy khi xoay cam (bù trễ camera, hạt ổn định hơn).
// ENB.m v20: vệt chảy mảnh, loang nhẹ như trước; nước đọng xuống tận phần dưới thân xe.
// ENB.m v19: giọt trên thân / capo / nóc to hơn, chảy xuống cả ở mặt gần phẳng, vệt nước loang rộng dần.
// ENB.m v18: giữ đủ hiệu ứng, tối ưu: bloom nửa độ phân giải, đọc ảnh ít hơn, nhớ kích thước xe.
// ENB.m v17: giảm lag (ít lần đọc ảnh hơn cho AO, tia nắng, làm nét, bloom; bỏ bóng đổ của giọt).
// ENB.m v16: giọt mưa cỡ 0.6 đọng trên xe, to dần rồi chảy xuống, để lại vệt ướt.
// ENB.m v15: chặn hạt to sát camera, hạt không phình khi lại gần.
// ENB.m v14: hạt dày 0.7, cỡ 0.35, thu nhỏ các lớp hạt, nước loang nhẹ, hạt bắn trên nóc / capo.
// ENB.m v13: giọt chảy xuống rõ hơn (nhiều vệt, nhanh hơn), bớt dày.
// ENB.m v12: giọt ở khoảng cách thường hiện thành đốm sáng dày như ảnh mẫu.
// ENB.m v11: giọt mưa thật hơn (tụ đám, méo, đổ bóng, sơn ướt bóng).
// ENB.m v10: preset QuantV dùng số từ file cài đặt QuantV; thêm chỉnh số lượng / cỡ / tốc độ giọt.
// ENB.m v9: vẽ lại giọt mưa trên xe (li ti, dày, loé sáng) và thêm bộ màu QuantV mới.
// ENB.m v8: Photoreal iOS – mở rộng 16 preset một chạm, gồm đêm, mưa, âm u, documentary và vivid tự nhiên; giữ nút tròn opacity 5%.
// ENB.m v5 – PC-style visual suite: CAS sharpening, FXAA, deband, SSAO/GI, HDR, AgX, filmic tone, bloom, sun rays, lens flare, sky grade, depth effects.
// Thermal safety: ENB does not lower its own effect settings when hot. iOS/game thermal protection remains enabled and cannot safely be disabled here.
// Chạy riêng hoặc chung với SSR.m và RainFX.m. Thứ tự vẽ: SSR -> ENB -> RainFX.
// Build: -fobjc-arc, framework Foundation UIKit Metal QuartzCore
// Chỉnh lúc đang chơi: nút ENB trên màn hình (kéo để dời chỗ), hoặc Documents/enb.ini (mỗi dòng key=value). Log: Documents/enb.log

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#include <stddef.h>
#import <Metal/Metal.h>
#import <QuartzCore/CAMetalLayer.h>
#import <objc/runtime.h>
#import <os/lock.h>
#include <dlfcn.h>
#include <string.h>
#include <math.h>
#include <stdarg.h>
#include <stdio.h>

#define SSR_ASSUME_REVERSED_Z 1
#define SSR_MIN_SCENE_DRAWS   40
#define SSR_MAX_CAND          16
#define SSR_KEEP_FRAMES       6
#define PROBE_W 96
#define PROBE_H 54

// Phải khớp 100% với struct Params trong shader.
typedef struct {
    float time, enable, sharpen, bloom, levels, saturation, exposure, vignette, grain;
    float mapL, mapR, mapT;     // khung mini map (uv), kéo xuống tới đáy màn hình
    float filmic, temperature, vibrance, aberration, ao, aoRadius, dof, dofStart, rays, flare, adapt;
    float fxaa, clarity, streak, fog, fogStart, contrast, gammaC, shadows, highlights, tealOrange, letterbox;
    float autofocus, gi, deband, dehaze, lensDirt, nightBright, nightBloom, night, red, green, blue;
    float cas, hdr, halation, bleach, technicolor, skyBoost, sunGlow, agx;
    float lookId, lookAmt, orton, gloss, golden, carRain, carAlways, carDebug, dropAmount, dropSize, dropSpeed, carLag, underglow, glowHue, wetRoad, lightning, motionBlur;
    float nearZ, farZ, tanHalfFovY, vpW, vpH, sunX, sunY, sunK, autoExp;
    uint32_t reversedZ, hasDepth;
    float carSync;     // chỉ CPU dùng: bù lệch vị trí xe so với camera, tính bằng số khung
    float camProbe;    // chỉ CPU dùng: dò camera của game trong bộ đệm Metal, ghi ra log
} ENBParams;

static ENBParams gCfg = {
    .enable = 1, .carRain = 0.7f, .dropAmount = 0.70f, .dropSize = 0.60f, .dropSpeed = 0.80f, .carLag = 1.0f, .carSync = 1.0f, .underglow = 0.0f, .glowHue = 0.55f,
    // bộ màu dịu, hơi ấm: nét vừa, vùng tối không bị đặc
    .sharpen = 1.1f, .clarity = 0.1f, .fxaa = 0.3f, .grain = 0.0f, .aberration = 0.0f,
    .exposure = 1.02f, .adapt = 0.3f, .ao = 0.4f, .aoRadius = 0.7f, .bloom = 0.06f, .rays = 0.6f, .flare = 0.12f, .streak = 0.1f,
    .filmic = 0.15f, .contrast = 1.0f, .gammaC = 1.03f, .shadows = 0.12f, .highlights = -0.1f, .saturation = 1.02f,
    .vibrance = 0.08f, .temperature = 0.08f, .tealOrange = 0.1f, .levels = 0.5f, .vignette = 0.2f,
    .red = 0.0f, .green = 0.0f, .blue = 0.0f,
    .dof = 0.0f, .dofStart = 60.0f, .fog = 0.0f, .fogStart = 80.0f, .letterbox = 0.0f,
    .mapL = 0.087f, .mapR = 0.207f, .mapT = 0.81f,
    .nearZ = 0.1f, .farZ = 1000.0f, .autoExp = 1, .lookAmt = 1,
};
static float gFov = 55.0f;

#define ENB_MSL(...) @#__VA_ARGS__

static NSString *shaderSource(void) {
    return [@"#include <metal_stdlib>\nusing namespace metal;\n" stringByAppendingString:ENB_MSL(
    struct Params {
        float time; float enable; float sharpen; float bloom; float levels; float saturation; float exposure; float vignette; float grain;
        float mapL; float mapR; float mapT;
        float filmic; float temperature; float vibrance; float aberration; float ao; float aoRadius; float dof; float dofStart; float rays; float flare; float adapt;
        float fxaa; float clarity; float streak; float fog; float fogStart; float contrast; float gammaC; float shadows; float highlights; float tealOrange; float letterbox;
        float autofocus; float gi; float deband; float dehaze; float lensDirt; float nightBright; float nightBloom; float night; float red; float green; float blue;
        float cas; float hdr; float halation; float bleach; float technicolor; float skyBoost; float sunGlow; float agx;
        float lookId; float lookAmt; float orton; float gloss; float golden; float carRain; float carAlways; float carDebug; float dropAmount; float dropSize; float dropSpeed; float carLag; float underglow; float glowHue; float wetRoad; float lightning; float motionBlur;
        float nearZ; float farZ; float tanHalfFovY; float vpW; float vpH; float sunX; float sunY; float sunK; float autoExp;
        uint reversedZ; uint hasDepth;
    };
    constexpr sampler smp(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);

    float luma(float3 c) { return dot(c, float3(0.2126f, 0.7152f, 0.0722f)); }
    float rawDepth(depth2d<float, access::read> d, float2 uv, constant Params &p) {
        float2 vp = float2(p.vpW, p.vpH);
        return d.read(uint2(clamp(uv * vp, float2(0.0f), vp - 1.0f)));
    }
    bool isSky(float z, constant Params &p) {
        return (p.reversedZ != 0u) ? (z <= 1e-6f) : (z >= 0.999999f);
    }
    float linDepth(float z, constant Params &p) {
        float zz = (p.reversedZ != 0u) ? (1.0f - z) : z;
        return (p.nearZ * p.farZ) / max(p.farZ - zz * (p.farZ - p.nearZ), 1e-5f);
    }
    float3 posAt(depth2d<float, access::read> d, float2 uv, float aspect, constant Params &p) {
        float L = linDepth(rawDepth(d, uv, p), p);
        float2 n = float2(uv.x * 2.0f - 1.0f, 1.0f - uv.y * 2.0f);
        return float3(n.x * p.tanHalfFovY * aspect * L, n.y * p.tanHalfFovY * L, -L);
    }

    // SSAO: điểm xung quanh nhô lên trên mặt đang xét thì che bớt ánh sáng
    float4 occlusion(depth2d<float, access::read> dep, texture2d<float, access::sample> src, float2 uv, float spin, float aspect, constant Params &p) {
        float z = rawDepth(dep, uv, p);
        if (isSky(z, p)) return float4(0.0f);
        float3 P = posAt(dep, uv, aspect, p);
        float L = -P.z;
        if (L > 60.0f) return float4(0.0f);
        float2 e = 1.5f / float2(p.vpW, p.vpH);
        float3 r = posAt(dep, uv + float2(e.x, 0.0f), aspect, p) - P;
        float3 l = P - posAt(dep, uv - float2(e.x, 0.0f), aspect, p);
        float3 d = posAt(dep, uv + float2(0.0f, e.y), aspect, p) - P;
        float3 u = P - posAt(dep, uv - float2(0.0f, e.y), aspect, p);
        float3 dx = (abs(r.z) < abs(l.z)) ? r : l;
        float3 dy = (abs(d.z) < abs(u.z)) ? d : u;
        float3 N = cross(dy, dx);
        float nl = length(N);
        if (nl < 1e-10f) return float4(0.0f);
        N /= nl;
        if (dot(N, P) > 0.0f) N = -N;
        float rad = min(p.aoRadius / (L * p.tanHalfFovY * 2.0f), 0.08f);
        float sum = 0.0f;
        float3 bounce = float3(0.0f);
        for (int i = 0; i < 6; ++i) {
            float t = (float(i) + 0.5f) / 6.0f;
            float ang = spin + float(i) * 2.39996f;
            float3 v = posAt(dep, uv + float2(cos(ang) / aspect, sin(ang)) * (rad * t), aspect, p) - P;
            float len = length(v);
            float2 at = uv + float2(cos(ang) / aspect, sin(ang)) * (rad * t);
            float w = max(dot(N, v) / (len + 1e-4f) - 0.12f, 0.0f) * (1.0f - smoothstep(p.aoRadius, p.aoRadius * 2.0f, len));
            sum += w;
            if (p.gi > 0.0f) bounce += src.sample(smp, at, level(3.0f)).rgb * w;
        }
        float fade = 1.0f - smoothstep(30.0f, 60.0f, L);
        return float4(bounce * (0.25f * fade), saturate(sum * 0.25f) * fade);
    }

// vùng mini map: 1 ở trong, nhạt dần ra ngoài để không thấy mép
float mapFade(float2 uv, constant Params &p) {
    float f = 0.045f;   // viền chuyển rộng ra ngoài để không lộ khung
    return smoothstep(p.mapL - f, p.mapL, uv.x) * (1.0f - smoothstep(p.mapR, p.mapR + f, uv.x)) * smoothstep(p.mapT - f * 2.0f, p.mapT, uv.y);
}

    float bayer4(uint2 g) {
        uint2 a = g & 1u; uint2 b = (g >> 1) & 1u;
        return float(((a.x ^ a.y) * 2u + a.y) * 4u + (b.x ^ b.y) * 2u + b.y) / 16.0f;
    }
    // xoá phông kiểu ống kính: lấy mẫu hình đĩa, đốm sáng nổi thành bokeh
    float3 discBlur(texture2d<float, access::sample> src, float2 uv, float2 rad, float lod) {
        float3 sum = float3(0.0f); float ws = 0.0f;
        for (int i = 0; i < 14; ++i) {
            float r = sqrt((float(i) + 0.5f) / 14.0f);
            float a = float(i) * 2.39996f;
            float3 s = src.sample(smp, uv + float2(cos(a), sin(a)) * rad * r, level(lod)).rgb;
            float w = 1.0f + saturate(luma(s) - 0.65f) * 4.0f;
            sum += s * w; ws += w;
        }
        return sum / ws;
    }
    // màu phim
    float3 grade(float3 c, int id) {
        float l = luma(c);
        float lo = 1.0f - smoothstep(0.0f, 0.55f, l);
        float hi = smoothstep(0.4f, 1.0f, l);
        float3 g = float3(l);
        float3 s = c * c * (3.0f - 2.0f * c);
        if (id == 1) c = mix(c, s, 0.35f) + float3(-0.07f, 0.02f, 0.08f) * lo + float3(0.09f, 0.02f, -0.08f) * hi;
        else if (id == 2) c = mix(g, mix(c, s, 0.3f), 1.08f) * float3(1.07f, 1.0f, 0.90f) + float3(0.02f, 0.008f, 0.0f) * lo;
        else if (id == 3) c = mix(g, c, 0.95f) * float3(0.96f, 1.03f, 1.0f) + float3(0.0f, 0.02f, 0.035f) * lo + float3(0.03f, 0.01f, 0.0f) * hi;
        else if (id == 4) c = mix(g, mix(c, s, 0.4f), 1.25f) + float3(0.04f, -0.05f, 0.14f) * lo + float3(0.10f, -0.03f, 0.06f) * hi;
        else if (id == 5) c = mix(g, c, 0.7f) * float3(1.05f, 0.99f, 0.88f) * 0.9f + float3(0.08f, 0.065f, 0.055f);
        else if (id == 6) c = float3(saturate((l - 0.5f) * 1.18f + 0.5f));
        else if (id == 7) c = mix(g, c, 0.75f) * float3(0.82f, 0.93f, 1.14f) + float3(0.0f, 0.01f, 0.04f) * lo;
        else if (id == 8) c = mix(g, c, 1.15f) * float3(1.08f, 1.02f, 0.92f) + float3(0.04f, 0.02f, 0.03f) * lo;
        else if (id == 9) {            // QuantV: đen sâu, môi trường lạnh và trầm, đèn neon / sơn xe rực
            float mx = max(c.r, max(c.g, c.b));
            float sat = (mx - min(c.r, min(c.g, c.b))) / max(mx, 1e-3f);
            c = mix(g, c, mix(0.84f, 1.20f, smoothstep(0.22f, 0.70f, sat)));
            c = mix(c, c * c * (3.0f - 2.0f * c), 0.22f);
            c += float3(-0.012f, 0.002f, 0.018f) * (smoothstep(0.03f, 0.20f, l) * (1.0f - smoothstep(0.30f, 0.75f, l)));
            c *= mix(float3(1.0f), float3(1.02f, 1.0f, 0.975f), hi);
        }
        return saturate(c);
    }
    kernel void enb_ao(texture2d<float, access::sample> src [[texture(0)]],
                       depth2d<float, access::read>    dep  [[texture(2)]],
                       texture2d<float, access::write> aoOut [[texture(3)]],
                       texture2d<float, access::write> rayOut [[texture(4)]],
                       texture2d<float, access::write> glowOut [[texture(5)]],
                       constant Params &p [[buffer(0)]],
                       uint2 gid [[thread_position_in_grid]])
    {
        if (gid.x >= aoOut.get_width() || gid.y >= aoOut.get_height()) return;
        float2 uv = (float2(gid) + 0.5f) / float2(aoOut.get_width(), aoOut.get_height());
        float n = float((gid.x & 1u) * 2u + ((gid.x ^ gid.y) & 1u)) * 0.25f;
        float4 o = float4(0.0f);
        if (p.hasDepth != 0u && (p.ao > 0.0f || p.gi > 0.0f)) o = occlusion(dep, src, uv, n * 6.2831853f, p.vpW / p.vpH, p);
        float acc = 0.0f;
        if (p.hasDepth != 0u && p.rays > 0.0f && p.sunK > 0.01f) {
            float2 toSun = float2(p.sunX, p.sunY) - uv;
            float w = 1.0f;
            for (int i = 0; i < 14; ++i) {
                float2 s = uv + toSun * ((float(i) + n + 0.03f) / 14.0f);
                if (isSky(rawDepth(dep, s, p), p)) acc += w * saturate((luma(src.sample(smp, s, level(3.0f)).rgb) - 0.7f) * 3.0f);
                w *= 0.888f;
            }
        }
        float3 glow = float3(0.0f);
        if (p.bloom > 0.0f || p.golden > 0.0f || p.lensDirt > 0.0f) {
            float2 px = 1.0f / float2(src.get_width(), src.get_height());
            float bias = log2(float(src.get_height()) / 1290.0f);
            for (int i = 3; i <= 6; ++i) {
                float lv = max(float(i) + bias, 1.0f);
                float2 off = px * exp2(lv) * 0.6f;
                float3 g = (src.sample(smp, uv + off, level(lv)).rgb + src.sample(smp, uv - off, level(lv)).rgb
                          + src.sample(smp, uv + float2(off.x, -off.y), level(lv)).rgb + src.sample(smp, uv - float2(off.x, -off.y), level(lv)).rgb) * 0.25f;
                glow += g * saturate((luma(g) - 0.55f) * 2.2f);
            }
        }
        glowOut.write(float4(glow, 1.0f), gid);
        aoOut.write(o, gid);
        rayOut.write(float4(acc * 0.893f), gid);
    }

    // dữ liệu xe lấy từ ScriptHookV: 3 hàng đổi toạ độ camera -> toạ độ xe
    struct Box { float4 r0; float4 r1; float4 r2; float4 bmin; float4 bmax; };
    struct Car { float4 cam; float4 info; float4 rain; float4 up; float4 motion; Box box[16]; };

    float3 posCar(depth2d<float, access::read> d, float2 uv, float aspect, constant Params &p, constant Car &car) {
        float z = rawDepth(d, uv, p);
        float zz = (p.reversedZ != 0u) ? (1.0f - z) : z;
        float L = (car.cam.y * car.cam.z) / max(car.cam.z - zz * (car.cam.z - car.cam.y), 1e-5f);
        float2 n = float2(uv.x * 2.0f - 1.0f, 1.0f - uv.y * 2.0f);
        return float3(n.x * car.cam.x * aspect * L, n.y * car.cam.x * L, -L);
    }

    // giọt đọng rồi chảy: tụ tại chỗ cho to dần -> nặng quá thì trượt xuống (nhanh dần) -> để lại vệt nước.
    // m.y tăng = hướng lên dốc, đơn vị mét. scale = 1 ứng với cỡ giọt 0.6.
    // trả về xy = toạ độ trong giọt, z = độ đậm, w = vệt ướt phía sau.
    float4 runner(float2 m, float t, float fw, float scale, float thr) {
        float colW = 0.045f, rowH = 0.30f;
        float col = floor(m.x / colW);
        float hc = fract(sin(col * 91.345f) * 43758.5453f);
        float gy = (m.y + hc * 7.0f) / rowH;                       // mỗi cột lệch một kiểu, không thẳng hàng
        float row = floor(gy);
        float h = fract(sin(dot(float2(col, row), float2(127.1f, 311.7f))) * 43758.5453f);
        float alive = smoothstep(thr - 0.05f, thr + 0.05f, h);      // ít mưa thì tắt bớt từng giọt
        if (alive <= 0.0f) return float4(0.0f);
        float h2 = fract(h * 57.31f), h3 = fract(h * 113.7f);
        float u = fract(t / (4.0f + 4.0f * h2) + h3);             // 1 chu kỳ: đọng -> chảy -> khô
        float s = saturate((u - 0.30f) / 0.60f);
        float go = s * s + 0.025f * sin(s * 19.0f + h * 6.3f) * s * (1.0f - s);   // trượt giật nhẹ
        float y = (gy - row) * rowH;
        float y0 = rowH * (0.72f + 0.16f * h2);                    // chỗ giọt đọng
        float yd = mix(y0, rowH * 0.08f, go);                      // vị trí giọt hiện tại
        float x = (fract(m.x / colW) - 0.5f) * colW - (h3 - 0.5f) * 0.008f
                  - 0.0035f * sin(m.y * 37.0f + hc * 6.3f) - 0.0012f * sin(m.y * 101.0f);
        float grow = mix(0.45f, 1.0f, smoothstep(0.0f, 0.30f, u));
        float rx = max(min(0.0095f * scale * (0.8f + 0.4f * h2) * grow, min(fw * 8.0f, 0.014f)), fw * 1.4f * grow);
        float dry = (1.0f - smoothstep(0.90f, 1.0f, u)) * alive;
        float show = smoothstep(0.0f, 0.04f, u) * dry;

        float up = y - yd;
        float moving = smoothstep(0.0f, 0.25f, s);
        float tall = up > 0.0f ? mix(1.1f, 2.1f, moving) : 1.1f;  // đứng yên thì tròn, chảy thì thành giọt lệ
        float2 d = float2(x / rx, up / (rx * tall));
        float len = length(d);

        float behind = step(0.0f, up) * step(y, y0) * step(0.001f, s);
        float tail = behind * (1.0f - smoothstep(0.03f, 0.22f, up)) * (1.0f - smoothstep(y0 - 0.05f, y0, y)) * dry;
        float wet = tail * (1.0f - smoothstep(rx * 0.6f, rx * 1.7f, abs(x)));

        if (len < 1.0f && show > 0.0f) return float4(d, (1.0f - smoothstep(0.7f, 1.0f, len)) * show, wet);
        float rt = max(rx * 0.32f, fw * 0.75f);                    // vệt giọt nhỏ còn sót lại
        float2 b = float2(x / rt, (fract(m.y / 0.011f) - 0.5f) * 0.011f / (rt * 2.2f));
        float a = (1.0f - smoothstep(0.55f, 1.0f, length(b))) * tail * 0.85f;
        return float4(b * step(0.001f, a), a, wet);
    }

    // hạt mưa đập xuống nóc / capo: vòng nước nhỏ loé lên rồi tan
    float splash(float2 m, float t) {
        float2 g = m / 0.11f;
        float2 id = floor(g);
        float h = fract(sin(dot(id, float2(41.3f, 289.1f))) * 43758.5453f);
        float life = t * (1.3f + h) + h * 11.0f;
        float n = floor(life);
        float2 o = fract(sin(float2(n * 12.99f + h * 78.2f, n * 39.35f + h * 11.1f)) * 43758.5453f);
        float f = fract(life) / 0.22f;
        if (f >= 1.0f) return 0.0f;
        float r = length(fract(g) - 0.25f - o * 0.5f) * 0.11f;
        return (1.0f - smoothstep(0.0015f, 0.004f, abs(r - 0.004f - 0.016f * f))) * (1.0f - f);
    }

    // nhiễu mịn: để giọt tụ thành đám và méo mỗi giọt một kiểu
    float vnoise(float2 v) {
        float2 i = floor(v), f = fract(v);
        f = f * f * (3.0f - 2.0f * f);
        float a = fract(sin(dot(i, float2(127.1f, 311.7f))) * 43758.5453f);
        float b = fract(sin(dot(i + float2(1.0f, 0.0f), float2(127.1f, 311.7f))) * 43758.5453f);
        float c = fract(sin(dot(i + float2(0.0f, 1.0f), float2(127.1f, 311.7f))) * 43758.5453f);
        float d = fract(sin(dot(i + float2(1.0f, 1.0f), float2(127.1f, 311.7f))) * 43758.5453f);
        return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
    }
    // một lớp hạt: cell = khoảng cách giữa các hạt, r0..r1 = bán kính (mét), fw = bề rộng 1 pixel trên xe
    float3 dropLayer(float2 m, float t, float cell, float keep, float r0, float r1, float fw) {
        float2 g = m / cell;
        float2 id = floor(g);
        float h = fract(sin(dot(id, float2(127.1f, 311.7f))) * 43758.5453f);
        if (h < keep) return float3(0.0f);
        float h2 = fract(h * 57.31f), h3 = fract(h * 113.7f), h4 = fract(h * 271.9f);
        float size = r0 + (r1 - r0) * h3 * h3 * h3 * 1.5f;                // nhiều giọt nhỏ, ít giọt to
        float re = max(min(size, fw * 5.0f), fw * 1.2f);      // trần cỡ: bán kính tối đa 5 pixel                              // ở xa vẫn còn là một chấm, không nhấp nháy
        float2 d = (fract(g) - 0.5f - (float2(h2, h4) - 0.5f) * 0.6f) * (cell / re);
        float r = length(d) * (1.0f + 0.10f * sin(atan2(d.y, d.x) * 3.0f + h * 30.0f));
        float aa = clamp(fw / re, 0.10f, 0.6f);
        float life = fract(t * (0.012f + 0.025f * h2) + h * 9.0f);
        float show = smoothstep(0.0f, 0.012f, life) * (1.0f - smoothstep(0.90f, 1.0f, life));   // rơi xuống là hiện, khô dần
        float a = (1.0f - smoothstep(1.0f - aa, 1.0f + aa * 0.5f, r)) * show * clamp(size / re, 0.35f, 1.0f);
        return float3(d * step(0.001f, a), a);
    }

    // hạt to thưa + hạt vừa + bụi nước li ti
    float3 dropCell(float2 m, float t, float fw, float amount, float scale, bool fine) {
        m += float2(vnoise(m * 190.0f), vnoise(m * 190.0f + 31.0f)) * 0.0046f - 0.0023f;   // viền méo, không tròn đều
        float keep = 1.0f - amount + (vnoise(m * 7.0f) - 0.5f) * 0.75f;                   // chỗ dày chỗ thưa
        float k = scale / 0.52f;                       // 0.52 = cỡ chuẩn của QuantV
        float3 best = dropLayer(m, t, 0.058f, keep, 0.0044f * k, 0.0068f * k, fw);
        if (best.z < 0.5f) {
            float3 mid = dropLayer(m + float2(3.17f, 1.73f), t * 1.3f, 0.024f, keep, 0.0024f * k, 0.0048f * k, fw);
            if (mid.z > best.z) best = mid;
        }
        if (best.z < 0.5f && fine && fw < 0.006f) {
            float3 mist = dropLayer(m + float2(7.71f, 5.39f), t * 1.7f, 0.0095f, keep, 0.0009f * k, 0.0022f * k, fw);
            mist.z *= 0.8f * (1.0f - smoothstep(0.0025f, 0.006f, fw));
            if (mist.z > best.z) best = mist;
        }
        return best;
    }

    kernel void enb(texture2d<float, access::sample> src [[texture(0)]],
                    texture2d<float, access::write> dst  [[texture(1)]],
                    depth2d<float, access::read>    dep  [[texture(2)]],
                    texture2d<float, access::read>  aoTex [[texture(3)]],
                    texture2d<float, access::read>  rayTex [[texture(4)]],
                    texture2d<float, access::sample> glowTex [[texture(5)]],
                    constant Params &p                   [[buffer(0)]],
                    constant Car &car                    [[buffer(1)]],
                    uint2 gid                            [[thread_position_in_grid]])
    {
        if (gid.x >= dst.get_width() || gid.y >= dst.get_height()) return;
        float2 size = float2(src.get_width(), src.get_height());
        float aspect = size.x / size.y;
        float2 px = 1.0f / size;
        float2 uv = (float2(gid) + 0.5f) * px;
        float4 base = src.read(gid);
        float3 c = float3(base.r, base.g, base.b);
        float2 q = (uv - float2(0.5f)) * 2.0f;
        float bias = log2(size.y / 1290.0f);                 // bù mip theo độ phân giải
        float z0 = rawDepth(dep, uv, p);                     // depth tại pixel này, đọc một lần
        bool sky0 = isSky(z0, p);
        float3 P0 = posCar(dep, uv, aspect, p, car);

        float3 mip4 = src.sample(smp, uv, level(max(4.0f + bias, 1.0f))).rgb;
        // quang sai màu: chỉ lệch ở gần mép
        if (p.aberration > 0.0f) {
            float2 off = q * dot(q, q) * p.aberration;
            c = float3(src.sample(smp, uv - off, level(0.0f)).r, c.y, src.sample(smp, uv + off, level(0.0f)).b);
        }

        float3 m0 = base.rgb;
        float3 t0 = src.sample(smp, uv - float2(0.0f, px.y), level(0.0f)).rgb;
        float3 t1 = src.sample(smp, uv + float2(0.0f, px.y), level(0.0f)).rgb;
        float3 t2 = src.sample(smp, uv - float2(px.x, 0.0f), level(0.0f)).rgb;
        float3 t3 = src.sample(smp, uv + float2(px.x, 0.0f), level(0.0f)).rgb;
        float l0 = luma(t0), l1 = luma(t1), l2 = luma(t2), l3 = luma(t3), lm0 = luma(m0);
        float edgeR = max(lm0, max(max(l0, l1), max(l2, l3))) - min(lm0, min(min(l0, l1), min(l2, l3)));
        // khử răng cưa (FXAA gọn): chỉ làm mềm chỗ có mép gắt
        if (p.fxaa > 0.0f && edgeR > 0.04f) {
            float3 nw = src.sample(smp, uv + float2(-px.x, -px.y) * 0.5f, level(0.0f)).rgb;
            float3 ne = src.sample(smp, uv + float2(px.x, -px.y) * 0.5f, level(0.0f)).rgb;
            float3 sw = src.sample(smp, uv + float2(-px.x, px.y) * 0.5f, level(0.0f)).rgb;
            float3 se = src.sample(smp, uv + float2(px.x, px.y) * 0.5f, level(0.0f)).rgb;
            float lnw = luma(nw); float lne = luma(ne); float lsw = luma(sw); float lse = luma(se);
            float range = max(max(lnw, lne), max(lsw, lse)) - min(min(lnw, lne), min(lsw, lse));
            if (range > 0.08f) {
                float2 dir = float2((lsw + lse) - (lnw + lne), (lnw + lsw) - (lne + lse));
                dir = clamp(dir / (max(abs(dir.x), abs(dir.y)) + 1e-3f), float2(-1.0f), float2(1.0f)) * px;
                float3 aa = (src.sample(smp, uv + dir * 0.5f, level(0.0f)).rgb + src.sample(smp, uv - dir * 0.5f, level(0.0f)).rgb) * 0.5f;
                c = mix(c, aa, p.fxaa);
            }
        }
        // khử dải màu ở vùng phẳng (bầu trời, sương)
        if (p.deband > 0.0f && edgeR < 0.06f) {
            float a0 = fract(sin(dot(float2(gid), float2(12.9898f, 78.233f))) * 43758.5453f) * 6.2831853f;
            float2 o = float2(cos(a0), sin(a0)) * px * 14.0f;
            float2 o2 = float2(-o.y, o.x) * float2(aspect, 1.0f / aspect);
            float3 m = (src.sample(smp, uv + o, level(0.0f)).rgb + src.sample(smp, uv - o, level(0.0f)).rgb
                      + src.sample(smp, uv + o2, level(0.0f)).rgb + src.sample(smp, uv - o2, level(0.0f)).rgb) * 0.25f;
            float diff = abs(luma(m) - luma(float3(base.r, base.g, base.b)));
            c = mix(c, m, p.deband * (1.0f - smoothstep(0.008f, 0.025f, diff)));
        }
        // làm nét: unsharp + CAS, bỏ qua nhiễu rất nhỏ và không cho vượt quá màu các điểm kề (hết chấm li ti)
        float3 lo = min(m0, min(min(t0, t1), min(t2, t3)));
        float3 hi = max(m0, max(max(t0, t1), max(t2, t3)));
        float3 avg = (t0 + t1 + t2 + t3) * 0.25f;
        float3 det = (m0 - avg) * p.sharpen * 0.6f;
        if (p.cas > 0.0f) {
            float3 wg = -sqrt(saturate(min(lo, 1.0f - hi) / max(hi, float3(1e-4f)))) * mix(0.125f, 0.2f, p.cas);
            float3 rs = saturate((m0 + (t0 + t1 + t2 + t3) * wg) / (1.0f + 4.0f * wg));
            det += (rs - m0) * p.cas * 1.5f;
        }
        det *= smoothstep(0.004f, 0.025f, abs(luma(m0 - avg))) * (1.0f - 0.5f * smoothstep(0.3f, 0.7f, luma(hi - lo)));
        float3 room = (hi - lo) * 0.12f + 0.006f;
        c = clamp(c + det, min(lo, c) - room, max(hi, c) + room);
        // độ trong (tương phản cục bộ)
        if (p.clarity > 0.0f) {
            float around = luma(mip4);
            c += float3(clamp((luma(base.rgb) - around) * p.clarity, -0.1f, 0.1f));
        }

        float3 beforeDepth = c;
        if (p.hasDepth != 0u) {
            float z = z0;
            // xoá phông xa
            if (p.dof > 0.0f && !isSky(z, p)) {
                float b = smoothstep(p.dofStart, p.dofStart * 3.0f, linDepth(z, p)) * p.dof;
                if (b > 0.01f) c = mix(c, discBlur(src, uv, float2(1.0f / aspect, 1.0f) * (0.012f * b), max(1.5f * b + bias, 0.0f)), saturate(b * 3.0f));
            }
            if (p.fog > 0.0f && !isSky(z, p)) {
                float far = max(linDepth(z, p) - p.fogStart, 0.0f);
                float3 skyColor = src.sample(smp, float2(uv.x, 0.08f), level(max(6.0f + bias, 1.0f))).rgb;
                c = mix(c, skyColor, p.fog * (1.0f - exp(-far / 180.0f)));
            }
            if (p.ao > 0.0f || p.gi > 0.0f) {
                // trộn 4x4 ô (đúng một chu kỳ nhiễu), chỉ lấy ô cùng độ sâu để bóng không lem qua viền đầu
                int2 ms = int2(aoTex.get_width(), aoTex.get_height());
                int2 at = int2(uv * float2(ms));
                float L = linDepth(z, p);
                float4 o = float4(0.0f); float tw = 0.0f;
                for (int y = -1; y < 1; ++y) for (int x = -1; x < 1; ++x) {
                    int2 q2 = clamp(at + int2(x, y), int2(0), ms - 1);
                    float Lq = linDepth(rawDepth(dep, (float2(q2) + 0.5f) / float2(ms), p), p);
                    float w = 1.0f / (1.0f + abs(Lq - L) / (0.02f * L + 0.05f) * 4.0f);
                    o += aoTex.read(uint2(q2)) * w; tw += w;
                }
                o /= max(tw, 1e-4f);
                if (isSky(z, p)) o = float4(0.0f);
                c *= 1.0f - p.ao * o.w * (1.0f - 0.6f * smoothstep(0.55f, 0.95f, luma(c)));
                c += o.xyz * (c + 0.08f) * p.gi;
            }
            // tự lấy nét: nét ở chỗ nhân vật / xe (giữa, hơi thấp), trước và sau đó mờ dần
            if (p.autofocus > 0.0f && !isSky(z, p)) {
                float focus = linDepth(rawDepth(dep, float2(0.5f, 0.6f), p), p);
                float b = smoothstep(0.35f, 2.5f, abs(linDepth(z, p) - focus) / (focus + 3.0f)) * p.autofocus;
                if (b > 0.01f) c = mix(c, discBlur(src, uv, float2(1.0f / aspect, 1.0f) * (0.012f * b), max(1.5f * b + bias, 0.0f)), saturate(b * 3.0f));
            }
        }

        c = mix(c, beforeDepth, mapFade(uv, p));

        // bloom nhiều tầng như ENB: đã tính sẵn ở nửa độ phân giải trong enb_ao
        float3 glow = float3(0.0f);
        if (p.bloom > 0.0f || p.golden > 0.0f || p.lensDirt > 0.0f) glow = glowTex.sample(smp, uv, level(0.0f)).rgb;
        c += glow * (p.bloom * 2.0f * (1.0f + p.night * p.nightBloom * 3.0f)) * (1.0f - saturate(c));
        if (p.lensDirt > 0.0f) {
            float2 g = float2(uv.x * aspect, uv.y) * 9.0f;
            float2 cell = floor(g);
            float h = fract(sin(dot(cell, float2(127.1f, 311.7f))) * 43758.5453f);
            float2 at = float2(0.25f + 0.5f * h, 0.25f + 0.5f * fract(h * 7.31f));
            float spot = (1.0f - smoothstep(0.08f, 0.12f + 0.2f * fract(h * 3.7f), length(fract(g) - at))) * step(0.45f, h);
            c += glow * (spot * p.lensDirt * 0.6f) * (1.0f - saturate(c));
        }

        // vệt sáng ngang kiểu ống kính điện ảnh
        if (p.streak > 0.0f) {
            float3 st = float3(0.0f);
            for (int i = -6; i <= 6; ++i) {
                float3 s = src.sample(smp, uv + float2(float(i) * 0.012f / aspect * 2.0f, 0.0f), level(max(3.0f + bias, 1.0f))).rgb;
                st += s * (saturate((luma(s) - 0.75f) * 4.0f) * (1.0f - abs(float(i)) / 7.0f));
            }
            c += st * float3(0.45f, 0.65f, 1.0f) * (0.12f * p.streak) * (1.0f - saturate(c));
        }

        // tia nắng và lóa ống kính, chỉ khi thấy mặt trời (trời âm u thì sunK = 0)
        if (p.hasDepth != 0u && p.sunK > 0.01f) {
            float2 sun = float2(p.sunX, p.sunY);
            float2 toSun = sun - uv;
            float dist = length(float2(toSun.x * aspect, toSun.y));
            if (p.rays > 0.0f && dist < 1.2f) {
                int2 ms = int2(rayTex.get_width(), rayTex.get_height());
                int2 at = int2(uv * float2(ms));
                float acc = 0.0f;
                for (int y = -1; y < 1; ++y) for (int x = -1; x < 1; ++x) acc += rayTex.read(uint2(clamp(at + int2(x, y), int2(0), ms - 1))).r;
                acc /= 4.0f;
                c += float3(1.0f, 0.90f, 0.72f) * (acc * 0.09f * p.rays * p.sunK * (1.0f - smoothstep(0.3f, 1.2f, dist))) * (1.0f - saturate(c));
            }
            if (p.flare > 0.0f && isSky(rawDepth(dep, sun, p), p)) {
                float3 f = float3(0.0f);
                for (int i = 0; i < 4; ++i) {
                    float k = 0.35f + 0.42f * float(i);
                    float2 d = uv - (sun + (float2(0.5f) - sun) * (k * 1.6f));
                    float rr = 0.025f + 0.018f * float(i);
                    float disc = 1.0f - smoothstep(rr * 0.6f, rr, length(float2(d.x * aspect, d.y)));
                    f += float3(0.5f + 0.12f * float(i), 0.7f, 1.0f - 0.14f * float(i)) * disc;
                }
                c += f * (0.12f * p.flare * p.sunK);
            }
        }

        // trời sâu màu hơn
        if (p.skyBoost > 0.0f && p.hasDepth != 0u && sky0) {
            float k = p.skyBoost;
            c = mix(float3(luma(c)), c, 1.0f + 0.35f * k);
            c *= mix(float3(1.0f), float3(0.86f, 0.94f, 1.04f), k * (1.0f - smoothstep(0.75f, 1.0f, luma(c))));
        }
        // quầng đỏ cam quanh chỗ rất sáng như phim nhựa
        if (p.halation > 0.0f) {
            float3 hs = src.sample(smp, uv, level(max(3.0f + bias, 1.0f))).rgb;
            c += float3(1.0f, 0.35f, 0.15f) * (saturate(luma(hs) - 0.65f) * 0.9f * p.halation) * (1.0f - saturate(c));
        }
        // nắng toả ấm quanh mặt trời
        if (p.sunGlow > 0.0f && p.sunK > 0.01f) {
            float2 dv = uv - float2(p.sunX, p.sunY);
            float g = exp(-length(float2(dv.x * aspect, dv.y)) * 3.0f);
            c += float3(1.0f, 0.78f, 0.52f) * (g * 0.3f * p.sunGlow * p.sunK) * (1.0f - saturate(c));
        }

        // mờ chuyển động: theo hướng xoay camera, thêm mờ toả ra khi lao nhanh
        if (p.motionBlur > 0.0f && (p.hasDepth == 0u || sky0 || linDepth(z0, p) > 4.0f)) {
            float2 v = float2(car.motion.x / aspect, car.motion.y) * 0.7f
                     + (uv - float2(0.5f)) * (saturate((car.motion.z - 18.0f) / 40.0f) * 0.035f);
            v *= p.motionBlur;
            float len = length(v);
            if (len > 0.0015f) {
                v *= min(len, 0.04f) / len;
                float3 sum = float3(0.0f);
                for (int i = 0; i < 6; ++i) sum += src.sample(smp, uv + v * ((float(i) + 0.5f) / 6.0f - 0.5f), level(0.0f)).rgb;
                c = mix(c, sum / 6.0f, smoothstep(0.0015f, 0.005f, len) * (1.0f - mapFade(uv, p)));
            }
        }

        // đường ướt: mặt nằm ngang phản chiếu cảnh phía trên (dò tia trên màn hình)
        if (p.wetRoad > 0.0f && car.up.w > 0.01f && p.hasDepth != 0u && !sky0) {
            float3 W = P0;
            float3 up = car.up.xyz;
            if (-W.z > 1.0f && -W.z < 45.0f) {
                float3 nx = posCar(dep, uv + float2(px.x * 4.0f, 0.0f), aspect, p, car) - W;
                float3 ny = posCar(dep, uv - float2(0.0f, px.y * 4.0f), aspect, p, car) - W;
                float flat1 = smoothstep(0.90f, 0.97f, dot(normalize(cross(nx, ny)), up));
                int n = min(int(car.info.x), 16);
                for (int i = 0; i < n && flat1 > 0.0f; ++i) {              // không tính trên thân xe
                    float4 P1 = float4(W, 1.0f);
                    float3 q3 = float3(dot(car.box[i].r0, P1), dot(car.box[i].r1, P1), dot(car.box[i].r2, P1));
                    float3 lo = q3 - car.box[i].bmin.xyz, hi = car.box[i].bmax.xyz - q3;
                    if (min(lo.x, lo.y) > 0.0f && min(hi.x, min(hi.y, hi.z)) > 0.0f && lo.z > 0.14f) flat1 = 0.0f;
                }
                if (flat1 > 0.0f) {
                    float3 V = normalize(W);
                    float3 Rr = reflect(V, up);
                    float t = 0.15f + 0.02f * length(W);
                    float3 refl = float3(0.0f);
                    float got = 0.0f;
                    for (int i = 0; i < 20; ++i) {
                        float3 S = W + Rr * t;
                        if (S.z > -0.2f) break;
                        float2 su = float2(S.x / (-S.z * car.cam.x * aspect), -S.y / (-S.z * car.cam.x)) * 0.5f + 0.5f;
                        if (su.x < 0.0f || su.x > 1.0f || su.y < 0.0f || su.y > 1.0f) break;
                        if (!isSky(rawDepth(dep, su, p), p)) {
                            float gap = -S.z + posCar(dep, su, aspect, p, car).z;   // >0: tia đã chui ra sau vật
                            if (gap > 0.0f && gap < 0.3f + t * 0.25f) { refl = src.sample(smp, su, level(1.0f)).rgb; got = 1.0f; break; }
                        }
                        t *= 1.25f;
                    }
                    if (got < 0.5f) refl = src.sample(smp, float2(uv.x, 0.08f), level(max(5.0f + bias, 1.0f))).rgb;   // không trúng gì thì phản trời
                    float fres = 0.08f + 0.6f * pow(1.0f - saturate(-dot(V, up)), 3.0f);
                    float w = flat1 * car.up.w * p.wetRoad * (1.0f - mapFade(uv, p));
                    c *= 1.0f - 0.22f * w;
                    c = mix(c, refl, saturate(fres * w));
                }
            }
        }

        // mưa bám trên xe: giọt nằm theo toạ độ của xe và chảy theo trọng lực
        if (car.cam.w > 0.001f && p.hasDepth != 0u && !sky0) {
            float3 P = P0;
            float4 P1 = float4(P, 1.0f);
            float3 Q = float3(0.0f);
            float m = 0.0f;
            int hit = 0;
            int count = (-P.z < 60.0f) ? min(int(car.info.x), 16) : 0;
            for (int i = 0; i < count; ++i) {
                float3 q3 = float3(dot(car.box[i].r0, P1), dot(car.box[i].r1, P1), dot(car.box[i].r2, P1));
                float3 lo = q3 - car.box[i].bmin.xyz, hi = car.box[i].bmax.xyz - q3;
                float mi = smoothstep(-0.06f, 0.0f, min(min(lo.x, lo.y), min(hi.x, min(hi.y, hi.z))))
                         * smoothstep(0.14f, 0.24f, lo.z);
                if (mi > m) { m = mi; hit = i; Q = q3; if (m >= 1.0f) break; }
            }
            m *= 1.0f - mapFade(uv, p);
            m *= smoothstep(0.9f, 1.5f, -P.z);                 // sát camera (mặt, áo, viền đen) thì không vẽ giọt
            if (car.info.y > 0.5f) c = mix(c, float3(1.0f, 0.1f, 0.1f), m * 0.6f);
            if (m > 0.001f) {
                float3 Nv = normalize(cross(posCar(dep, uv + float2(px.x * 4.0f, 0.0f), aspect, p, car) - P,
                                            posCar(dep, uv - float2(0.0f, px.y * 4.0f), aspect, p, car) - P));
                float3 N = normalize(float3(dot(car.box[hit].r0.xyz, Nv), dot(car.box[hit].r1.xyz, Nv), dot(car.box[hit].r2.xyz, Nv)));
                float3 an = abs(N);
                float tm = car.rain.x;
                float wetness = saturate(car.cam.w / max(p.carRain, 0.001f));   // 1 = ướt đẫm, 0 = khô
                float amount = p.dropAmount * mix(0.45f, 1.0f, wetness);        // khô dần: giọt biến mất từng hạt
                float still = car.rain.y;
                float dist = max(length(P), 0.3f);                               // xoay cam không đổi khoảng cách
                float fw = dist * 2.0f * car.cam.x / size.y;          // 1 pixel = bao nhiêu mét trên xe
                // chọn một mặt chiếu (trộn ba mặt làm hạt bị nhân đôi, mờ)
                bool top = an.z >= an.x && an.z >= an.y;
                float2 sq = top ? Q.xy : (an.x > an.y ? Q.yz : Q.xz);
                float szK = p.dropSize * clamp(dist / 3.0f, 0.75f, 1.0f);
                float3 dr = dropCell(sq, still, fw, amount, szK, true);
                // mặt trên: chảy theo dốc trước / sau; gần phẳng thì nửa trước chảy ra trước, nửa sau chảy ra sau
                float slope = (abs(N.y) > 0.06f ? sign(N.y) : (Q.y >= 0.0f ? 1.0f : -1.0f));
                float2 flow = top ? float2(Q.x, -Q.y * slope) : sq;
                float runScale = max(p.dropSize, 0.6f) / 0.6f;
                float thr = mix(1.06f, 0.45f, car.rain.z);
                float blow = car.box[hit].bmax.w;                  // 0 = xe đứng, 1 = xe đang chạy
                float4 run = float4(0.0f);
                if (blow < 0.999f) run = runner(flow, tm * (top ? 0.7f : 1.0f) * p.dropSpeed, fw, runScale, thr);
                if (blow > 0.001f) {
                    // gió tạt: mặt trên chảy về đuôi xe, hông xe chảy xéo ra sau.
                    // cộng thêm dòng trôi (flowV) luôn hướng ra sau, nhanh hơn độ lệch vị trí xe, để nước không bao giờ trông như leo lên
                    float2 wind = flow;
                    float flowV = 0.06f;
                    if (top) { wind = float2(Q.x + 0.006f * sin(Q.y * 23.0f), Q.y * 0.55f); flowV = 0.60f; }
                    else if (an.x > an.y) { wind = float2(Q.y * 0.6f - Q.z * 0.8f, (Q.z * 0.6f + Q.y * 0.8f) * 0.65f); flowV = 0.60f; }
                    wind.y += fmod(car.rain.w * p.dropSpeed * flowV, 300.0f);
                    float wthr = thr - 0.12f;                          // dày hơn vì hạt đọng đã bị quét đi
                    float4 gust = runner(wind, car.rain.w * p.dropSpeed, fw, runScale * 0.8f, wthr);
                    float4 g2 = runner(wind * float2(1.0f, 0.8f) + float2(0.0225f, 0.17f), car.rain.w * p.dropSpeed * 1.3f, fw, runScale * 0.55f, wthr);
                    float wide = max(gust.w, g2.w);
                    if (g2.z > gust.z) gust = g2;
                    float a = run.z * (1.0f - blow), b = gust.z * blow;
                    float trail = max(run.w * (1.0f - blow), wide * blow);
                    run = float4(b > a ? gust.xy : run.xy, max(a, b), trail);
                }
                float wetFilm = run.w;
                dr.z *= 1.0f - 0.85f * wetFilm;                    // giọt chảy quét mất giọt nhỏ trên đường đi
                dr.z *= 1.0f - blow;                               // đang chạy: gió thổi bay hạt đọng (dừng xe thì đọng lại)
                bool running = run.z > 0.18f;
                if (running) dr = run.xyz;
                float k = m * p.carRain * smoothstep(0.0f, 0.3f, wetness);
                // sơn ướt: sẫm, tương phản và bóng hơn (phản sáng gắt lên)
                float3 around = mip4;
                c = mix(c, c * c * (3.0f - 2.0f * c), 0.40f * k) * (1.0f - 0.08f * k);
                c += max(c - around, float3(0.0f)) * (0.45f * k);
                if (fw < 0.004f && dr.z < 0.99f) {                                 // ở gần: mỗi giọt đổ bóng xuống sơn
                    float sh = dropCell(sq + float2(-0.0025f, 0.0048f), still, fw, amount, szK, false).z;
                    c *= 1.0f - 0.34f * k * sh * (1.0f - saturate(dr.z)) * (1.0f - blow);
                }
                // màng nước loang: làm nhoè lượn sóng cảnh phản chiếu, hơi sẫm và bóng
                if (wetFilm > 0.01f) {
                    float2 wob = float2(vnoise(sq * 70.0f), vnoise(sq * 70.0f + 19.0f)) - 0.5f;
                    float3 sm = src.sample(smp, uv + wob * px * clamp(0.02f / fw, 2.0f, 14.0f), level(max(1.0f + bias, 0.0f))).rgb;
                    float3 sky = src.sample(smp, uv + float2(0.0f, -0.14f), level(max(3.0f + bias, 1.0f))).rgb;
                    c = mix(c, sm * 0.94f + sky * 0.10f, saturate(wetFilm * k * 0.45f));
                }
                if (top && N.z > 0.6f && fw < 0.012f) {
                    float3 air = src.sample(smp, uv + float2(0.0f, -0.14f), level(max(4.0f + bias, 1.0f))).rgb;
                    c += (air * 0.6f + 0.08f) * (splash(Q.xy, p.time) * car.rain.z * k * 0.6f * (1.0f - c.g));
                }
                if (dr.z > 0.002f) {
                    float2 d = dr.xy;
                    float r = saturate(length(d));
                    float2 bend = float2(-d.x, d.y) * (r * clamp(0.006f / fw, 1.0f, 14.0f)) * px;     // thấu kính
                    float3 lens = src.sample(smp, uv + bend, level(0.0f)).rgb;
                    float3 env = src.sample(smp, uv + float2(-d.x * 0.04f, -0.14f), level(max(3.0f + bias, 1.0f))).rgb;
                    // ban đêm: giọt bắt màu đèn quanh đó, không phủ sáng đều (nhìn như nhựa)
                    float3 lamp = src.sample(smp, uv + float2(-d.x * 0.02f, -0.05f), level(max(5.0f + bias, 1.0f))).rgb;
                    env = mix(env, max(env, lamp * 1.6f + 0.05f), p.night);
                    float edge = smoothstep(0.45f, 1.0f, r);
                    float below = smoothstep(0.15f, 0.85f, -d.y);
                    float3 water = mix(c, lens * 1.05f, 0.75f) * (1.0f - edge * (0.16f + 0.34f * below));        // viền mảnh, đáy đổ bóng
                    float caustic = 1.0f - smoothstep(0.15f, 0.55f, length(d - float2(0.12f, -0.42f)));
                    water += env * (0.30f * caustic);
                    float away = running ? 0.0f : smoothstep(0.0016f, 0.0042f, fw);                     // ở xa: cả giọt thành một đốm sáng như ảnh mẫu
                    float glint = 1.0f - smoothstep(0.04f, mix(0.40f, 1.15f, away), length(d - float2(-0.26f, 0.40f) * (1.0f - away)));
                    float spark = vnoise(sq * 55.0f);                                   // không phải giọt nào cũng loé
                    float tip = pow(glint, mix(2.0f, 5.0f, p.night));                  // đêm: đốm phản sáng nhỏ và gọn
                    water += (env * 1.3f + float3(0.08f, 0.09f, 0.11f) * (1.0f - 0.6f * p.night)) * (tip * (0.15f + 1.7f * spark * spark));
                    water += float3(0.16f, 0.17f, 0.20f) * (away * glint * spark * spark * spark * (1.0f - 0.6f * p.night));
                    float farK = mix(1.0f, 0.62f, away);
                    c = mix(c, saturate(water), saturate(dr.z * k * 1.25f * farK));
                }
            }
        }

        // đèn gầm: hắt màu xuống mặt đường và phần chân xe
        if (p.underglow > 0.0f && car.info.x > 0.5f && p.hasDepth != 0u && !sky0) {
            float3 gP = P0;
            float g = 0.0f;
            int n = (-gP.z < 60.0f) ? min(int(car.info.x), 16) : 0;
            for (int i = 0; i < n; ++i) {
                float4 P1 = float4(gP, 1.0f);
                float3 q3 = float3(dot(car.box[i].r0, P1), dot(car.box[i].r1, P1), dot(car.box[i].r2, P1));
                float2 mid = (car.box[i].bmin.xy + car.box[i].bmax.xy) * 0.5f;
                float2 ext = (car.box[i].bmax.xy - car.box[i].bmin.xy) * 0.5f;
                float outD = length(max(abs(q3.xy - mid) - ext * 0.75f, float2(0.0f)));
                float dz = q3.z - car.box[i].bmin.z;
                float low = smoothstep(-0.35f, -0.12f, dz) * (1.0f - smoothstep(0.10f, 0.34f, dz));
                g = max(g, low * exp(-outD * 3.2f) * (1.0f - smoothstep(0.7f, 1.1f, outD)));
            }
            g *= (1.0f - mapFade(uv, p)) * smoothstep(0.9f, 1.5f, -gP.z);
            float hue = p.glowHue >= 0.99f ? fract(p.time * 0.12f) : p.glowHue;      // kéo hết cỡ = đổi 7 màu
            float3 col = saturate(abs(fract(float3(hue) + float3(0.0f, 0.6667f, 0.3333f)) * 6.0f - 3.0f) - 1.0f);
            c += col * (g * p.underglow) * (c * 0.8f + 0.35f) * (1.0f - saturate(c) * 0.5f);
        }

        // bóng sơn / kim loại: làm bật các đốm phản sáng
        if (p.gloss > 0.0f) {
            float around = luma(src.sample(smp, uv, level(max(3.0f + bias, 1.0f))).rgb);
            float lc = luma(c);
            float spec = max(lc - around, 0.0f) * smoothstep(0.3f, 0.75f, lc) * (1.0f - mapFade(uv, p));
            c += (c * 0.7f + 0.3f) * (spec * p.gloss * 1.8f) * (1.0f - saturate(c));
        }
        // giờ vàng: nắng ngả cam, bóng hơi xanh, chỗ sáng toả ấm
        if (p.golden > 0.0f) {
            float lg = luma(c);
            c *= mix(float3(1.0f), float3(1.13f, 1.0f, 0.82f), p.golden * smoothstep(0.2f, 0.85f, lg));
            c += float3(-0.012f, 0.0f, 0.028f) * (p.golden * (1.0f - smoothstep(0.0f, 0.4f, lg)));
            c += float3(1.0f, 0.60f, 0.25f) * (luma(glow) * 0.22f * p.golden) * (1.0f - saturate(c));
        }
        // mộng mơ (Orton): phủ lớp mờ sáng mềm
        if (p.orton > 0.0f) {
            float ol = max(3.0f + bias, 1.0f);
            float2 o = px * exp2(ol);
            float3 soft = (src.sample(smp, uv + o, level(ol)).rgb + src.sample(smp, uv - o, level(ol)).rgb
                         + src.sample(smp, uv + float2(o.x, -o.y), level(ol)).rgb + src.sample(smp, uv - float2(o.x, -o.y), level(ol)).rgb) * 0.25f;
            float3 scr = 1.0f - (1.0f - saturate(c)) * (1.0f - soft * soft);
            c = mix(c, scr, p.orton * 0.7f);
        }

        // sấm chớp khi mưa to: mỗi khoảng 7 giây có thể loé hai nhịp
        if (p.lightning > 0.0f && car.rain.z > 0.5f) {
            float cell = floor(p.time / 7.0f);
            float h = fract(sin(cell * 91.7f) * 43758.5453f);
            float t0 = p.time - cell * 7.0f - 1.0f - 4.0f * fract(h * 17.3f);
            if (h > 0.5f && t0 > 0.0f && t0 < 0.8f) {
                float f = exp(-t0 * 18.0f) + 0.7f * step(0.22f, t0) * exp(-(t0 - 0.22f) * 10.0f);
                bool sky = p.hasDepth != 0u && sky0;
                c += float3(0.75f, 0.82f, 1.0f) * (f * p.lightning * (sky ? 0.55f : 0.20f)) * (1.0f - saturate(c));
            }
        }

        c *= p.exposure * p.autoExp;

        // tone điện ảnh (đường cong ACES), pha theo filmic
        if (p.filmic > 0.0f) {
            float3 lin = saturate(c) * saturate(c) * 0.6f;
            float3 aces = (lin * (2.51f * lin + 0.03f)) / (lin * (2.43f * lin + 0.59f) + 0.14f);
            float3 film = float3(sqrt(saturate(aces.x / 0.673f)), sqrt(saturate(aces.y / 0.673f)), sqrt(saturate(aces.z / 0.673f)));
            c = mix(c, film, p.filmic);
        }

        // tone AgX rút gọn: vùng cháy sáng chuyển màu mượt
        if (p.agx > 0.0f) {
            float3 al = pow(max(c, float3(1e-4f)), float3(2.2f));
            float3 x = saturate((log2(al) + 12.47f) / 16.5f);
            float3 x2 = x * x;
            float3 x4 = x2 * x2;
            float3 ag = 15.5f * x4 * x2 - 40.14f * x4 * x + 31.96f * x4 - 6.868f * x2 * x + 0.4298f * x2 + 0.1191f * x - 0.00232f;
            c = mix(c, saturate(ag), p.agx);
        }
        // HDR: nâng chỗ tối, ghìm chỗ sáng theo vùng xung quanh
        if (p.hdr > 0.0f) {
            float k = luma(mip4);
            c *= 1.0f + p.hdr * (0.35f * (1.0f - k) * (1.0f - k) - 0.18f * k * k);
        }

        float3 inBlack = float3(0.0314f, 0.0353f, 0.0392f);
        float3 inWhite = float3(0.9568f, 0.9353f, 0.9137f);
        float3 lv = saturate((c - inBlack) / (inWhite - inBlack));
        c = mix(saturate(c), lv, p.levels);

        c = saturate((c - 0.5f) * p.contrast + 0.5f);
        c = pow(max(c, float3(0.0f)), float3(1.0f / p.gammaC));
        float lm = luma(c);
        c += float3(p.shadows * 0.25f * (1.0f - lm) * (1.0f - lm) + p.highlights * 0.25f * lm * lm) * (c * (1.0f - c) + 0.15f);
        // bóng ngả xanh ngọc, vùng sáng ngả cam (tông phim)
        c += (float3(-0.05f, 0.015f, 0.05f) * (1.0f - smoothstep(0.1f, 0.55f, lm)) + float3(0.05f, 0.012f, -0.045f) * smoothstep(0.45f, 0.95f, lm)) * p.tealOrange;
        c *= float3(1.0f + 0.10f * p.temperature, 1.0f, 1.0f - 0.10f * p.temperature);   // ấm / lạnh
        float mx = max(c.x, max(c.y, c.z));
        float sat = mx - min(c.x, min(c.y, c.z));
        c = mix(float3(luma(c)), c, p.saturation * (1.0f + p.vibrance * (1.0f - sat)));   // vibrance: màu nhạt được đẩy nhiều hơn

        if (p.bleach > 0.0f) {
            float bl = luma(c);
            float3 ov = (bl < 0.5f) ? (2.0f * c * bl) : (1.0f - 2.0f * (1.0f - c) * (1.0f - bl));
            c = mix(c, saturate(ov), p.bleach);
        }
        if (p.technicolor > 0.0f) c = mix(c, saturate(c + (c - (c.gbr + c.brg) * 0.5f) * 0.45f), p.technicolor);

        if (p.lookId > 0.5f) c = mix(c, grade(saturate(c), int(p.lookId + 0.5f)), p.lookAmt);

        c *= 1.0f - p.vignette * smoothstep(0.2f, 2.0f, length(q));
        if (p.dehaze > 0.0f) {
            float veil = p.dehaze * 0.12f;
            c = saturate((c - veil) / (1.0f - veil));
        }
        c += c * (p.night * p.nightBright * 0.8f) * (1.0f - saturate(luma(c)));       // đêm: nâng vùng tối
        c *= float3(1.0f + 0.2f * p.red, 1.0f + 0.2f * p.green, 1.0f + 0.2f * p.blue);
        float n = fract(sin(dot(float2(gid) + fract(p.time) * 91.7f, float2(12.9898f, 78.233f))) * 43758.5453f);
        c += (n - 0.5f) * p.grain * mix(1.0f, 0.52f, p.night) * 2.0f;
        c += (fract(n * 13.37f) - 0.5f) / 255.0f;          // chống sọc dải màu
        if (uv.y < p.letterbox || uv.y > 1.0f - p.letterbox) c = float3(0.0f);
        dst.write(float4(saturate(c), base.a), gid);
    }

    // lưới 96x54: độ sáng trung bình (tự chỉnh sáng) và phần trời rất sáng (tìm mặt trời)
    kernel void enb_probe(texture2d<float, access::sample> src [[texture(0)]],
                          depth2d<float, access::read>    dep  [[texture(2)]],
                          constant Params &p                   [[buffer(0)]],
                          device float *out                    [[buffer(1)]],
                          uint2 gid                            [[thread_position_in_grid]])
    {
        if (gid.x >= 96u || gid.y >= 54u) return;
        float2 uv = (float2(gid) + 0.5f) / float2(96.0f, 54.0f);
        float l = luma(src.sample(smp, uv, level(3.0f)).rgb);
        float sun = 0.0f;
        if (p.hasDepth != 0u && isSky(rawDepth(dep, uv, p), p)) sun = max(l - 0.90f, 0.0f);
        out[gid.y * 96u + gid.x] = l;
        out[96u * 54u + gid.y * 96u + gid.x] = sun;
    }
    )];
}

typedef struct {
    __unsafe_unretained id<MTLTexture> key;
    uint32_t draws;
    float vpW, vpH;
    BOOL rev;
} CandInfo;

static id<MTLDevice>               gDev;
static id<MTLComputePipelineState> gPSO, gProbe, gAOPSO;
static id<MTLTexture>              gAO, gRays, gGlow;
static volatile BOOL               gHasDepth, gWorking;
static volatile int                gDepthFmt;   // 260 = có stencil, 252 / 250 = không
static id<MTLBuffer>               gProbeBuf[3];
static id<MTLTexture>              gScratch, gDepthCopy, gNoDepth, gSnap, gLast;
static id<MTLTexture>              gCandTex[SSR_MAX_CAND];
static CandInfo                    gCand[SSR_MAX_CAND], gSnapInfo, gLastInfo;
static int                         gCandCount;
static uint32_t                    gGen = 1, gDrawW, gDrawH, gFrame, gLastFrame;
static volatile uint32_t           gMatchFrame;           // frame gần nhất thấy cảnh trùng tỉ lệ màn hình
static os_unfair_lock              gLock = OS_UNFAIR_LOCK_INIT;
static BOOL                        gHooked, gEncoderHooked, gSawDraws;
static char                        kDrawKey;
static volatile float              gSunX = 0.5f, gSunY = 0.2f, gSunK, gExp = 1, gNight;

static __thread __unsafe_unretained id tEnc;
static __thread int      tSlot;
static __thread uint32_t tGen;

static NSString *docDir(void) {
    return NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
}
static void ENBLog(NSString *fmt, ...) NS_FORMAT_FUNCTION(1, 2);
static void ENBLog(NSString *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    NSString *msg = [[NSString alloc] initWithFormat:fmt arguments:ap];
    va_end(ap);
    NSLog(@"[ENB] %@", msg);
    FILE *f = fopen([docDir() stringByAppendingPathComponent:@"enb.log"].fileSystemRepresentation, "a");
    if (f) { fprintf(f, "%s\n", msg.UTF8String); fclose(f); }
}

#pragma mark - Cấu hình

static float clampf(float v, float lo, float hi) { return fmaxf(lo, fminf(hi, v)); }

// ---------- Cầu nối ScriptHookV: lấy xe + camera cho mưa bám xe ----------
#define ENB_MAX_CARS 16
typedef struct { float r0[4], r1[4], r2[4], bmin[4], bmax[4]; } ENBBox;
typedef struct { float cam[4], info[4], rain[4], up[4], motion[4]; ENBBox box[ENB_MAX_CARS]; } ENBCar;
typedef struct { float x; uint32_t p0; float y; uint32_t p1; float z; uint32_t p2; } V3;

static os_unfair_lock gCarLock = OS_UNFAIR_LOCK_INIT;
static ENBCar gHist[8];          // vài khung gần nhất, để khớp camera với hình đang vẽ
static unsigned gHead;
static CFTimeInterval gCarAt, gShvAt;
static int gShvState;   // 0 chưa thấy, 1 đã đăng ký

static void (*shvWait)(uint32_t);
static void (*shvInit)(uint64_t);
static void (*shvPush)(uint64_t);
static uint64_t *(*shvCall)(void);
static int (*shvAllCars)(int *, int);

static float asF(uint64_t v) { float f; memcpy(&f, &v, 4); return f; }
static uint64_t *nat(uint64_t hash, int n, const uint64_t *args) {
    shvInit(hash);
    for (int i = 0; i < n; i++) shvPush(args[i]);
    return shvCall();
}
#define N0(h) nat(h, 0, NULL)
#define NV(h, ...) nat(h, (int)(sizeof((uint64_t[]){__VA_ARGS__}) / 8), (uint64_t[]){__VA_ARGS__})
static float dot3(V3 a, float x, float y, float z) { return a.x * x + a.y * y + a.z * z; }

// camera mà ScriptHookV báo (vị trí, phải, trên, hướng nhìn): dùng làm mẫu để tìm bản gốc trong bộ đệm của game
static float gCamRef[12];
static volatile BOOL gCamRefOK;

static void carScript(void) {
    float wet = 0, flow = 0, flowT = 0, stillT = 0;   // flow: còn mưa bao nhiêu; hai đồng hồ cho giọt chảy / giọt đọng
    CFTimeInterval last = CACurrentMediaTime();
    ENBLog(@"mưa xe: script đã chạy");
    for (;;) {
        CFTimeInterval now = CACurrentMediaTime();
        float dt = (float)(now - last); last = now; gShvAt = now;
        ENBCar out = {0};
        if (gCfg.carRain > 0 || gCfg.underglow > 0 || gCfg.wetRoad > 0 || gCfg.lightning > 0 || gCfg.motionBlur > 0) {
            float rain = gCfg.carAlways > 0.2f ? 1.0f : clampf(asF(*N0(0x96695E368AD855F3ULL)) * 1.6f, 0, 1);
            wet += clampf(rain - wet, -dt / 300.0f, dt / 2.0f);        // ướt nhanh, khô hẳn sau khoảng 5 phút
            flow += clampf(rain - flow, -dt / 30.0f, dt / 3.0f);       // tạnh mưa: nước còn chảy thêm khoảng 30 giây
            flowT = fmodf(flowT + dt * (0.25f + 0.75f * flow), 3600.0f);   // càng ít mưa chảy càng chậm
            stillT = fmodf(stillT + dt * flow, 3600.0f);               // hết mưa thì giọt đọng đứng yên
            static float runT;
            runT = fmodf(runT + dt * 2.2f * flow, 3600.0f);            // đồng hồ riêng, nhanh hơn, cho nước lúc xe chạy
            out.rain[0] = flowT; out.rain[1] = stillT; out.rain[2] = flow; out.rain[3] = runT;
            const float D = (float)M_PI / 180.0f;
            uint64_t *v = N0(0xA200EB1EE790F448ULL);
            float cx = asF(v[0]), cy = asF(v[1]), cz = asF(v[2]);
            v = NV(0x5B4E4C817FCC2DFBULL, 2);
            float px = asF(v[0]) * D, ry = asF(v[1]) * D, yz = asF(v[2]) * D;
            // hướng nhìn, phải, trên của camera
            float F[3] = { -sinf(yz) * cosf(px), cosf(yz) * cosf(px), sinf(px) };
            float R0[3] = { cosf(yz), sinf(yz), 0 };
            float U0[3] = { R0[1] * F[2] - R0[2] * F[1], R0[2] * F[0] - R0[0] * F[2], R0[0] * F[1] - R0[1] * F[0] };
            float R[3], U[3];
            for (int i = 0; i < 3; i++) R[i] = R0[i] * cosf(ry) - U0[i] * sinf(ry);
            U[0] = R[1] * F[2] - R[2] * F[1];
            U[1] = R[2] * F[0] - R[0] * F[2];
            U[2] = R[0] * F[1] - R[1] * F[0];

            { const float ref[12] = { cx, cy, cz, R[0], R[1], R[2], U[0], U[1], U[2], F[0], F[1], F[2] };
              memcpy(gCamRef, ref, sizeof(ref)); gCamRefOK = YES; }

            // lấy mọi xe game đang có, giữ 16 xe gần camera nhất trong tầm nhìn
            static int all[512];
            int total = (wet > 0.01f || gCfg.underglow > 0) ? shvAllCars(all, 512) : 0;
            int near[ENB_MAX_CARS]; float dist[ENB_MAX_CARS]; int count = 0;
            for (int k = 0; k < total && k < 512; k++) {
                v = NV(0x3FEF770D40960D5AULL, (uint32_t)all[k], 1);
                float dx = asF(v[0]) - cx, dy = asF(v[1]) - cy, dz = asF(v[2]) - cz;
                float d = sqrtf(dx * dx + dy * dy + dz * dz);
                if (d > 50.0f || dx * F[0] + dy * F[1] + dz * F[2] < -6.0f) continue;
                if (count == ENB_MAX_CARS && d >= dist[count - 1]) continue;   // đầy chỗ, xe này xa hơn
                int j = count < ENB_MAX_CARS ? count++ : ENB_MAX_CARS - 1;
                while (j > 0 && dist[j - 1] > d) { dist[j] = dist[j - 1]; near[j] = near[j - 1]; j--; }
                dist[j] = d; near[j] = all[k];
            }
            for (int n = 0; n < count; n++) {
                uint64_t veh = (uint32_t)near[n];
                V3 f = {0}, r = {0}, u = {0}, pos = {0}, mn = {0}, mx = {0};
                NV(0xECB2FC7235A7D137ULL, veh, (uint64_t)&f, (uint64_t)&r, (uint64_t)&u, (uint64_t)&pos);
                uint64_t model = *NV(0x9F47B058362C84B5ULL, veh);
                static struct { uint64_t model; V3 mn, mx; } dims[64];
                unsigned slot = (unsigned)(model % 64);
                if (model && dims[slot].model == model) { mn = dims[slot].mn; mx = dims[slot].mx; }
                else {
                    NV(0x03E8D3D5F549087AULL, model, (uint64_t)&mn, (uint64_t)&mx);
                    dims[slot].model = model; dims[slot].mn = mn; dims[slot].mx = mx;
                }
                ENBBox *b = &out.box[n];
                // game cập nhật xe và camera lệch nhịp: khi chạy nhanh, hộp xe trượt khỏi thân xe
                static struct { uint64_t veh; V3 pos; CFTimeInterval at; float speed, wind; } prev[256];
                unsigned pi = (unsigned)((veh >> 8) % 256);   // byte thấp của handle hay trùng nhau, phải lấy chỉ số xe
                V3 now_pos = pos, mv = {0};      // mv: xe đi được bao xa trong một nhịp
                BOOL seen = prev[pi].veh == veh && now - prev[pi].at < 0.1;
                if (seen) {
                    float mx_ = pos.x - prev[pi].pos.x, my_ = pos.y - prev[pi].pos.y, mz_ = pos.z - prev[pi].pos.z;
                    if (mx_ * mx_ + my_ * my_ + mz_ * mz_ < 25.0f) {
                        mv.x = mx_; mv.y = my_; mv.z = mz_;
                        pos.x -= gCfg.carSync * mx_; pos.y -= gCfg.carSync * my_; pos.z -= gCfg.carSync * mz_;
                    }
                }
                if (!seen) { prev[pi].speed = 0; prev[pi].wind = 0; }
                else if (dt > 0.001f) prev[pi].speed += (sqrtf(mv.x * mv.x + mv.y * mv.y + mv.z * mv.z) / dt - prev[pi].speed) * fminf(dt * 4.0f, 1.0f);
                float target = prev[pi].speed > 3.0f ? 1.0f : prev[pi].speed < 1.0f ? 0.0f : (prev[pi].wind > 0.5f ? 1.0f : 0.0f);
                prev[pi].wind += clampf(target - prev[pi].wind, -dt * 0.8f, dt * 1.6f);   // chuyển dần, không giật
                b->bmax[3] = prev[pi].wind;
                prev[pi].veh = veh; prev[pi].pos = now_pos; prev[pi].at = now;
                V3 ax[3] = { r, f, u };
                float *rows[3] = { b->r0, b->r1, b->r2 };
                for (int i = 0; i < 3; i++) {
                    rows[i][0] = dot3(ax[i], R[0], R[1], R[2]);
                    rows[i][1] = dot3(ax[i], U[0], U[1], U[2]);
                    rows[i][2] = -dot3(ax[i], F[0], F[1], F[2]);
                    rows[i][3] = dot3(ax[i], cx - pos.x, cy - pos.y, cz - pos.z);
                }
                // xe đang chạy: nới hộp theo hướng chạy để vùng phủ mưa không trượt khỏi thân xe
                float gx = fminf(fabsf(dot3(r, mv.x, mv.y, mv.z)), 1.2f);
                float gy = fminf(fabsf(dot3(f, mv.x, mv.y, mv.z)), 1.2f);
                b->bmin[0] = mn.x - gx; b->bmin[1] = mn.y - gy; b->bmin[2] = mn.z;
                b->bmax[0] = mx.x + gx; b->bmax[1] = mx.y + gy; b->bmax[2] = mx.z;
            }
            out.cam[0] = tanf(asF(*N0(0x80EC114669DAEFF4ULL)) * D * 0.5f);
            out.cam[1] = asF(*N0(0xD0082607100D7193ULL));
            out.cam[2] = asF(*N0(0xDFC8CBC606FDB0FCULL));
            // hướng "lên" của thế giới theo camera (cho đường ướt) và chuyển động camera (cho mờ chuyển động)
            out.up[0] = R[2]; out.up[1] = U[2]; out.up[2] = -F[2]; out.up[3] = wet;
            static float lastYaw, lastPitch, lx, ly, lz;
            float dyaw = remainderf(yz - lastYaw, 2.0f * (float)M_PI), dpitch = px - lastPitch;
            float fwd = (cx - lx) * F[0] + (cy - ly) * F[1] + (cz - lz) * F[2];
            lastYaw = yz; lastPitch = px; lx = cx; ly = cy; lz = cz;
            if (fabsf(dyaw) < 0.5f && fabsf(dpitch) < 0.5f && fabsf(fwd) < 5.0f && dt > 0.001f && out.cam[0] > 0.01f) {   // đổi góc máy đột ngột thì bỏ qua
                out.motion[0] = dyaw / (2.0f * out.cam[0]);
                out.motion[1] = dpitch / (2.0f * out.cam[0]);
                out.motion[2] = fwd / dt;
            }
            if (count) {
                out.cam[3] = wet * gCfg.carRain;
                out.info[0] = count;
                out.info[1] = gCfg.carDebug > 0.2f ? 1.0f : 0.0f;
            }
            static CFTimeInterval logged;
            if (now - logged > 5) {
                logged = now;
                ENBLog(@"mưa xe: mưa %.2f, ướt %.2f, tổng %d xe, đang phủ %d, depth %d, dạng depth %d, carrain %.2f", rain, wet, total, count, (int)gHasDepth, gDepthFmt, gCfg.carRain);
            }
        }
        os_unfair_lock_lock(&gCarLock);
        gHist[gHead++ & 7] = out; gCarAt = now;
        os_unfair_lock_unlock(&gCarLock);
        shvWait(0);
    }
}

static void carConnect(void) {
    if (gShvState) return;
    void (*reg)(void *, void (*)(void)) = (void (*)(void *, void (*)(void)))dlsym(RTLD_DEFAULT, "scriptRegister");
    shvWait = (void (*)(uint32_t))dlsym(RTLD_DEFAULT, "scriptWait");
    shvInit = (void (*)(uint64_t))dlsym(RTLD_DEFAULT, "nativeInit");
    shvPush = (void (*)(uint64_t))dlsym(RTLD_DEFAULT, "nativePush64");
    shvCall = (uint64_t *(*)(void))dlsym(RTLD_DEFAULT, "nativeCall");
    shvAllCars = (int (*)(int *, int))dlsym(RTLD_DEFAULT, "worldGetAllVehicles");
    if (!reg || !shvAllCars || !shvWait || !shvInit || !shvPush || !shvCall) return;
    Dl_info di = {0};
    dladdr((const void *)&carScript, &di);
    reg(di.dli_fbase, carScript);
    gShvState = 1;
    ENBLog(@"mưa xe: đã đăng ký script với ScriptHookV");
}

static ENBCar carSnapshot(void) {
    ENBCar c;
    os_unfair_lock_lock(&gCarLock);
    unsigned lag = (unsigned)(gCfg.carLag + 0.5f);
    c = gHist[(gHead - 1 - (lag > 6 ? 6 : lag)) & 7];
    if (CACurrentMediaTime() - gCarAt > 0.3) { c.cam[3] = 0; c.info[0] = 0; c.rain[2] = 0; c.up[3] = 0; memset(c.motion, 0, sizeof(c.motion)); }
    os_unfair_lock_unlock(&gCarLock);
    return c;
}
static NSString *carStatus(void) {
    if (!gShvState) return @"Mưa xe: chưa thấy ScriptHookV";
    return CACurrentMediaTime() - gShvAt > 2 ? @"Mưa xe: script chưa chạy" : @"Mưa xe: đã nối";
}

static BOOL gMapUserX;    // người dùng tự đặt mapleft/mapright thì giữ nguyên số đó
// mini map của game co theo chiều cao màn hình: quy đổi số đo (máy tỉ lệ 2796x1290) sang tỉ lệ đang chạy
static float mapScale(float aspect) { return gMapUserX ? 1.0f : (2796.0f / 1290.0f) / aspect; }

static ENBParams gDefault;      // để mỗi lần đọc lại file thì quay về mặc định trước

// 1 tự nhiên, 2 điện ảnh, 3 rực rỡ, 4 ngày mưa lạnh, 5 giống PC
static void applyPreset(int n) {
    if (n == 2) { gCfg.filmic = 0.55f; gCfg.tealOrange = 0.6f; gCfg.contrast = 1.08f; gCfg.vignette = 0.38f; gCfg.streak = 0.4f; gCfg.saturation = 0.95f; }
    else if (n == 3) { gCfg.vibrance = 0.35f; gCfg.saturation = 1.1f; gCfg.clarity = 0.35f; gCfg.contrast = 1.05f; }
    else if (n == 4) { gCfg.temperature = -0.3f; gCfg.saturation = 0.9f; gCfg.fog = 0.3f; gCfg.bloom = 0.1f; gCfg.shadows = 0.1f; }
    else if (n == 5) { gCfg.sharpen = 0.5f; gCfg.cas = 0.6f; gCfg.hdr = 0.4f; gCfg.halation = 0.25f; gCfg.skyBoost = 0.5f; gCfg.sunGlow = 0.5f; gCfg.agx = 0.25f; gCfg.ao = 0.55f; gCfg.bloom = 0.09f; }
    else if (n == 6) { // Photoreal iOS: ưu tiên màu và ánh sáng tự nhiên, tránh hiệu ứng phô
        gCfg.sharpen = 0.72f; gCfg.cas = 0.52f; gCfg.clarity = 0.12f; gCfg.fxaa = 0.22f;
        gCfg.exposure = 1.00f; gCfg.adapt = 0.22f; gCfg.contrast = 1.02f; gCfg.gammaC = 1.0f;
        gCfg.shadows = 0.05f; gCfg.highlights = -0.22f; gCfg.hdr = 0.16f; gCfg.agx = 0.38f;
        gCfg.filmic = 0.16f; gCfg.saturation = 1.00f; gCfg.vibrance = 0.07f; gCfg.temperature = 0.025f;
        gCfg.tealOrange = 0.015f; gCfg.levels = 0.30f; gCfg.ao = 0.34f; gCfg.aoRadius = 0.72f; gCfg.gi = 0.08f;
        gCfg.bloom = 0.042f; gCfg.rays = 0.24f; gCfg.flare = 0.025f; gCfg.streak = 0.0f;
        gCfg.sunGlow = 0.16f; gCfg.halation = 0.025f; gCfg.skyBoost = 0.18f;
        gCfg.bleach = 0.0f; gCfg.technicolor = 0.0f; gCfg.vignette = 0.045f; gCfg.grain = 0.0f;
        gCfg.deband = 0.35f; gCfg.nightBright = 0.10f; gCfg.nightBloom = 0.12f;
        gCfg.golden = 0.0f; gCfg.gloss = 0.0f; gCfg.orton = 0.0f;
    }
    else if (n == 8) { applyPreset(6); gCfg.golden = 0.7f; gCfg.lookId = 8; gCfg.lookAmt = 0.45f; gCfg.bloom = 0.1f; gCfg.rays = 0.9f; gCfg.sunGlow = 0.55f; }   // giờ vàng
    else if (n == 9) { applyPreset(7); gCfg.gloss = 0.7f; gCfg.contrast = 1.09f; gCfg.vibrance = 0.2f; gCfg.vignette = 0.28f; gCfg.autofocus = 0.35f; }          // showroom
    else if (n == 10) { applyPreset(6); gCfg.orton = 0.45f; gCfg.sharpen = 0.8f; gCfg.bloom = 0.11f; gCfg.halation = 0.25f; gCfg.lookId = 3; gCfg.lookAmt = 0.5f; }  // mộng mơ
    else if (n == 11) { applyPreset(6); gCfg.lookId = 4; gCfg.lookAmt = 0.85f; gCfg.bloom = 0.13f; gCfg.streak = 0.6f; gCfg.nightBloom = 0.6f; gCfg.gloss = 0.4f; }   // cyberpunk
    else if (n == 12) { // đêm tự nhiên: giữ chi tiết tối, không nâng sáng quá tay
        applyPreset(6); gCfg.night = 1.0f; gCfg.nightBright = 0.16f; gCfg.nightBloom = 0.10f;
        gCfg.exposure = 0.98f; gCfg.highlights = -0.24f; gCfg.bloom = 0.035f; gCfg.rays = 0.08f;
        gCfg.temperature = -0.015f; gCfg.saturation = 0.96f; gCfg.vignette = 0.035f;
    }
    else if (n == 13) { // mưa chân thực: tông lạnh vừa, phản chiếu xe khi mưa
        applyPreset(6); gCfg.temperature = -0.055f; gCfg.saturation = 0.94f; gCfg.vibrance = 0.04f;
        gCfg.bloom = 0.055f; gCfg.nightBloom = 0.16f; gCfg.carRain = 0.85f;
        gCfg.highlights = -0.28f; gCfg.fog = 0.08f; gCfg.dehaze = 0.08f;
    }
    else if (n == 14) { // trời âm u: tương phản dịu, giữ màu cây và vùng sáng
        applyPreset(6); gCfg.temperature = -0.025f; gCfg.contrast = 0.98f; gCfg.saturation = 0.96f;
        gCfg.highlights = -0.30f; gCfg.shadows = 0.09f; gCfg.bloom = 0.025f; gCfg.fog = 0.06f;
    }
    else if (n == 15) { // documentary: màu trung tính, gần máy ảnh đời thực
        applyPreset(6); gCfg.filmic = 0.10f; gCfg.agx = 0.30f; gCfg.contrast = 1.015f;
        gCfg.saturation = 0.97f; gCfg.vibrance = 0.035f; gCfg.temperature = 0.0f;
        gCfg.sharpen = 0.68f; gCfg.cas = 0.46f; gCfg.bloom = 0.025f; gCfg.vignette = 0.015f;
    }
    else if (n == 16) { // vivid tự nhiên: màu tươi nhưng tránh neon
        applyPreset(6); gCfg.saturation = 1.045f; gCfg.vibrance = 0.16f;
        gCfg.contrast = 1.035f; gCfg.clarity = 0.18f; gCfg.sharpen = 0.82f;
        gCfg.highlights = -0.20f; gCfg.bloom = 0.04f;
    }
    else if (n == 17) { // QuantV: lấy số từ file cài đặt của QuantV (enbseries.ini và enbseries/*.fx.ini)
        applyPreset(6); gCfg.lookId = 0;
        // màu đậm và ấm hơn bản gốc của QuantV (bản gốc nhìn nhợt trên máy này)
        gCfg.exposure = 0.98f; gCfg.adapt = 0.0f; gCfg.contrast = 1.10f; gCfg.gammaC = 1.0f; gCfg.shadows = -0.04f; gCfg.highlights = -0.18f;
        gCfg.saturation = 1.12f; gCfg.vibrance = 0.28f; gCfg.temperature = 0.08f; gCfg.tealOrange = 0.14f; gCfg.levels = 0.25f;
        gCfg.filmic = 0.20f; gCfg.agx = 0.0f; gCfg.hdr = 0.20f; gCfg.halation = 0.0f; gCfg.skyBoost = 0.55f; gCfg.sunGlow = 0.25f;
        gCfg.nightBright = 0.0f; gCfg.nightBloom = 0.15f;
        gCfg.sharpen = 1.5f; gCfg.cas = 0.0f; gCfg.clarity = 0.15f; gCfg.fxaa = 0.7f;      // Sharpen Day=1.8, FXAA SubPixel=0.7
        gCfg.grain = 0.002f; gCfg.vignette = 0.18f;
        gCfg.bloom = 0.067f; gCfg.rays = 1.0f; gCfg.flare = 0.0f; gCfg.streak = 0.0f;      // Bloom 0.067, GodRays 1.0
        gCfg.ao = 0.5f; gCfg.gi = 0.2f;                                                    // AO 0.7 x 0.7, IL đêm 0.2
        gCfg.carRain = 0.85f; gCfg.dropAmount = 0.70f; gCfg.dropSize = 0.60f; gCfg.dropSpeed = 0.80f;
    }
    else if (n >= 18 && n <= 23) {   // 6 mức của QuantV: Hyper, Ultra, VeryHigh, High, Medium, Low
        static const float ao[]   = { 0.60f, 0.55f, 0.50f, 0.45f, 0.35f, 0.0f };   // độ phân giải SSAO 1.0 -> 0.25, Low tắt
        static const float gi[]   = { 0.28f, 0.24f, 0.20f, 0.16f, 0.10f, 0.0f };
        static const float rays[] = { 1.0f, 1.0f, 1.0f, 1.0f, 0.8f, 0.0f };
        static const float aa[]   = { 0.90f, 0.80f, 0.70f, 0.60f, 0.50f, 0.40f };  // Hyper / Ultra bật MSAA
        static const float drop[] = { 0.70f, 0.70f, 0.70f, 0.65f, 0.50f, 0.35f };
        int i = n - 18;
        applyPreset(17);
        gCfg.ao = ao[i]; gCfg.gi = gi[i]; gCfg.rays = rays[i]; gCfg.fxaa = aa[i]; gCfg.dropAmount = drop[i];
        if (i >= 4) { gCfg.hdr = 0.0f; gCfg.clarity = 0.0f; }          // máy yếu: bỏ bớt lượt đọc ảnh
        if (i == 5) { gCfg.bloom = 0.04f; gCfg.nightBloom = 0.0f; }
    }
    else if (n == 24) {   // Siêu mượt: màu QuantV + giọt mưa, tắt các hiệu ứng tốn máy
        applyPreset(17);
        gCfg.ao = 0.0f; gCfg.gi = 0.0f; gCfg.rays = 0.0f; gCfg.bloom = 0.0f; gCfg.nightBloom = 0.0f;
        gCfg.fxaa = 0.0f; gCfg.deband = 0.0f; gCfg.clarity = 0.0f; gCfg.hdr = 0.0f;
        gCfg.flare = 0.0f; gCfg.streak = 0.0f; gCfg.lensDirt = 0.0f; gCfg.dof = 0.0f; gCfg.autofocus = 0.0f;
    }
    else if (n == 7) { applyPreset(6); gCfg.sharpen = 1.15f; gCfg.cas = 0.78f; gCfg.clarity = 0.28f; gCfg.fxaa = 0.12f; gCfg.deband = 0.38f; }   // PC crisp: nét rõ, hạn chế viền giả
}

static void applyText(NSString *t) {
    gCfg = gDefault;
    gFov = 55.0f;
    gMapUserX = NO;
    // preset đọc trước để các dòng khác luôn đè lên được
    for (NSString *line in [t componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
        NSArray<NSString *> *kv = [line componentsSeparatedByString:@"="];
        if (kv.count == 2 && [[kv[0] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet].lowercaseString isEqualToString:@"preset"])
            applyPreset(kv[1].intValue);
    }
    for (NSString *line in [t componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
        NSArray<NSString *> *kv = [line componentsSeparatedByString:@"="];
        if (kv.count != 2) continue;
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet].lowercaseString;
        float v = kv[1].floatValue;
        if ([k isEqualToString:@"enable"]) gCfg.enable = v > 0.5f;
        else if ([k isEqualToString:@"sharpen"]) gCfg.sharpen = clampf(v, 0, 3);
        else if ([k isEqualToString:@"bloom"]) gCfg.bloom = clampf(v, 0, 1);
        else if ([k isEqualToString:@"levels"]) gCfg.levels = clampf(v, 0, 1);
        else if ([k isEqualToString:@"saturation"]) gCfg.saturation = clampf(v, 0, 2);
        else if ([k isEqualToString:@"exposure"]) gCfg.exposure = clampf(v, 0.3f, 2);
        else if ([k isEqualToString:@"vignette"]) gCfg.vignette = clampf(v, 0, 1);
        else if ([k isEqualToString:@"grain"]) gCfg.grain = clampf(v, 0, 0.05f);
        else if ([k isEqualToString:@"filmic"]) gCfg.filmic = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"temperature"]) gCfg.temperature = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"vibrance"]) gCfg.vibrance = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"aberration"]) gCfg.aberration = clampf(v, 0.0f, 0.01f);
        else if ([k isEqualToString:@"ao"]) gCfg.ao = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"aoradius"]) gCfg.aoRadius = clampf(v, 0.1f, 3.0f);
        else if ([k isEqualToString:@"dof"]) gCfg.dof = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dofstart"]) gCfg.dofStart = clampf(v, 5.0f, 500.0f);
        else if ([k isEqualToString:@"rays"]) gCfg.rays = clampf(v, 0.0f, 2.0f);
        else if ([k isEqualToString:@"flare"]) gCfg.flare = clampf(v, 0.0f, 2.0f);
        else if ([k isEqualToString:@"adapt"]) gCfg.adapt = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"fov"]) gFov = clampf(v, 20, 110);
        else if ([k isEqualToString:@"fxaa"]) gCfg.fxaa = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"clarity"]) gCfg.clarity = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"streak"]) gCfg.streak = clampf(v, 0.0f, 2.0f);
        else if ([k isEqualToString:@"fog"]) gCfg.fog = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"fogstart"]) gCfg.fogStart = clampf(v, 5.0f, 500.0f);
        else if ([k isEqualToString:@"contrast"]) gCfg.contrast = clampf(v, 0.7f, 1.5f);
        else if ([k isEqualToString:@"gamma"]) gCfg.gammaC = clampf(v, 0.6f, 1.6f);
        else if ([k isEqualToString:@"shadows"]) gCfg.shadows = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"highlights"]) gCfg.highlights = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"tealorange"]) gCfg.tealOrange = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"letterbox"]) gCfg.letterbox = clampf(v, 0.0f, 0.15f);
        else if ([k isEqualToString:@"autofocus"]) gCfg.autofocus = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"gi"]) gCfg.gi = clampf(v, 0.0f, 2.0f);
        else if ([k isEqualToString:@"deband"]) gCfg.deband = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dehaze"]) gCfg.dehaze = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"lensdirt"]) gCfg.lensDirt = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"nightbright"]) gCfg.nightBright = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"nightbloom"]) gCfg.nightBloom = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"red"]) gCfg.red = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"green"]) gCfg.green = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"blue"]) gCfg.blue = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"cas"]) gCfg.cas = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"hdr"]) gCfg.hdr = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"halation"]) gCfg.halation = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"bleach"]) gCfg.bleach = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"technicolor"]) gCfg.technicolor = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"skyboost"]) gCfg.skyBoost = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"sunglow"]) gCfg.sunGlow = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"agx"]) gCfg.agx = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"look"]) gCfg.lookId = clampf(v, 0.0f, 9.0f);
        else if ([k isEqualToString:@"lookamt"]) gCfg.lookAmt = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"orton"]) gCfg.orton = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dropamount"]) gCfg.dropAmount = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dropsize"]) gCfg.dropSize = clampf(v, 0.2f, 1.5f);
        else if ([k isEqualToString:@"dropspeed"]) gCfg.dropSpeed = clampf(v, 0.0f, 2.0f);
        else if ([k isEqualToString:@"glow"]) gCfg.underglow = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"glowhue"]) gCfg.glowHue = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"wetroad"]) gCfg.wetRoad = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"lightning"]) gCfg.lightning = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"motionblur"]) gCfg.motionBlur = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"camprobe"]) gCfg.camProbe = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"carsync2"]) gCfg.carSync = clampf(v, -2.0f, 2.0f);
        else if ([k isEqualToString:@"carlag"]) gCfg.carLag = clampf(v, 0.0f, 4.0f);
        else if ([k isEqualToString:@"carraindebug"]) gCfg.carDebug = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"carrainalways"]) gCfg.carAlways = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"carrain"]) gCfg.carRain = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"gloss"]) gCfg.gloss = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"golden"]) gCfg.golden = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"mapleft"]) { gCfg.mapL = v; gMapUserX = YES; }
        else if ([k isEqualToString:@"mapright"]) { gCfg.mapR = v; gMapUserX = YES; }
        else if ([k isEqualToString:@"maptop"]) { gCfg.mapT = v;  }
    }
}
static void reloadConfig(void) {
    applyText([NSString stringWithContentsOfFile:[docDir() stringByAppendingPathComponent:@"enb.ini"]
                                        encoding:NSUTF8StringEncoding error:nil]);
}

#pragma mark - Bắt depth, chọn depth

static BOOL swizzle(Class cls, SEL sel, IMP imp, IMP *orig) {
    if (*orig) return YES;
    Method m = class_getInstanceMethod(cls, sel);
    if (!m) return NO;
    IMP old = method_getImplementation(m);
    if (old == imp) return YES;
    *orig = old;
    class_replaceMethod(cls, sel, imp, method_getTypeEncoding(m));
    return YES;
}

static id<MTLTexture> makeTex(MTLPixelFormat f, NSUInteger w, NSUInteger h, MTLTextureUsage use, BOOL mips) {
    MTLTextureDescriptor *td = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:f width:w height:h mipmapped:mips];
    td.usage = use;
    td.storageMode = MTLStorageModePrivate;
    return [gDev newTextureWithDescriptor:td];
}

static BOOL sameShape(id<MTLTexture> t, id<MTLTexture> u) {
    return t && u && t.width == u.width && t.height == u.height && t.pixelFormat == u.pixelFormat;
}

static BOOL copyDepth(id<MTLCommandBuffer> cb, id<MTLTexture> from, id<MTLTexture> __strong *to) {
    if (!sameShape(from, *to)) *to = makeTex(from.pixelFormat, from.width, from.height, MTLTextureUsageShaderRead, NO);
    if (!*to) return NO;
    id<MTLBlitCommandEncoder> b = [cb blitCommandEncoder];
    [b copyFromTexture:from toTexture:*to];
    [b endEncoding];
    return b != nil;
}

#pragma mark - Dò camera trong bộ đệm (chỉ đọc, chỉ ghi log)

static NSHashTable *gBufs;       // giữ yếu: không làm bộ đệm sống lâu hơn
static os_unfair_lock gBufLock = OS_UNFAIR_LOCK_INIT;
static void trackBuffer(id b) {
    if (!b) return;
    os_unfair_lock_lock(&gBufLock);
    [gBufs addObject:b];
    os_unfair_lock_unlock(&gBufLock);
}
typedef id (*NewBufIMP)(id, SEL, NSUInteger, MTLResourceOptions) __attribute__((ns_returns_retained));
static NewBufIMP o_newBuf;
__attribute__((ns_returns_retained)) static id h_newBuf(id s, SEL c, NSUInteger len, MTLResourceOptions opt) {
    id b = o_newBuf(s, c, len, opt);
    trackBuffer(b);
    return b;
}
typedef id (*NoCopyIMP)(id, SEL, void *, NSUInteger, MTLResourceOptions, id) __attribute__((ns_returns_retained));
static NoCopyIMP o_noCopy;
__attribute__((ns_returns_retained)) static id h_noCopy(id s, SEL c, void *ptr, NSUInteger len, MTLResourceOptions opt, id dealloc) {
    id b = o_noCopy(s, c, ptr, len, opt, dealloc);
    trackBuffer(b);
    return b;
}
static void hookBuffers(void) {
    gBufs = [NSHashTable weakObjectsHashTable];
    Class k = object_getClass(MTLCreateSystemDefaultDevice());
    swizzle(k, @selector(newBufferWithLength:options:), (IMP)h_newBuf, (IMP *)&o_newBuf);
    swizzle(k, @selector(newBufferWithBytesNoCopy:length:options:deallocator:), (IMP)h_noCopy, (IMP *)&o_noCopy);
}

// m trỏ tới 12 số: ma trận nghịch đảo view, xếp hàng (step = 1) hoặc xếp cột (step = 4)
static BOOL matchAxis(const float *m, int step, const float *ref) {
    float x = m[0], y = m[step], z = m[2 * step];
    float len = x * x + y * y + z * z;
    if (!(len > 0.98f && len < 1.02f)) return NO;
    return fabsf(x * ref[0] + y * ref[1] + z * ref[2]) > 0.97f;
}
static void scanCamera(void) {
    if (!gCamRefOK) { ENBLog(@"dò camera: chưa có camera từ ScriptHookV (cần bật Mưa trên xe)"); return; }
    float ref[12];
    memcpy(ref, gCamRef, sizeof(ref));
    os_unfair_lock_lock(&gBufLock);
    NSArray *all = gBufs.allObjects;
    os_unfair_lock_unlock(&gBufLock);
    NSUInteger bytes = 0, scanned = 0;
    int hits = 0;
    for (id<MTLBuffer> b in all) {
        if (b.storageMode != MTLStorageModeShared || b.length < 64 || b.length > 64u << 20) continue;
        const float *f = (const float *)b.contents;
        if (!f) continue;
        if (bytes + b.length > 256u << 20) break;
        bytes += b.length; scanned++;
        NSUInteger n = b.length / 4;
        for (NSUInteger i = 3; i + 4 <= n && hits < 40; i++) {
            // vị trí camera lệch không quá 3 m so với mẫu
            if (!(fabsf(f[i] - ref[0]) < 3.0f)) continue;
            const char *layout = NULL;
            if (i >= 12 && i + 3 <= n && fabsf(f[i + 1] - ref[1]) < 3.0f && fabsf(f[i + 2] - ref[2]) < 3.0f &&
                matchAxis(f + i - 12, 1, ref + 3) && matchAxis(f + i - 8, 1, ref + 6) && matchAxis(f + i - 4, 1, ref + 9))
                layout = "hang";
            else if (i + 9 <= n && fabsf(f[i + 4] - ref[1]) < 3.0f && fabsf(f[i + 8] - ref[2]) < 3.0f &&
                matchAxis(f + i - 3, 4, ref + 3) && matchAxis(f + i - 2, 4, ref + 6) && matchAxis(f + i - 1, 4, ref + 9))
                layout = "cot";
            if (!layout) continue;
            hits++;
            NSUInteger at = layout[0] == 'h' ? i - 12 : i - 3;
            ENBLog(@"dò camera: TRÚNG %s buf=%p len=%lu off=%lu nhãn=%@ lệch=%.3f", layout, b.contents,
                   (unsigned long)b.length, (unsigned long)(at * 4), b.label, f[i] - ref[0]);
        }
    }
    ENBLog(@"dò camera: xét %lu/%lu bộ đệm (%lu MB), trúng %d", (unsigned long)scanned, (unsigned long)all.count,
           (unsigned long)(bytes >> 20), hits);
}
static void probeCamera(void) {          // gọi mỗi giây từ menu; quét 3 giây một lần, tối đa 20 lần
    static int tick, runs;
    static volatile BOOL busy;
    if (gCfg.camProbe < 0.5f) { runs = 0; return; }
    if (busy || runs >= 20 || ++tick % 3) return;
    busy = YES; runs++;
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{ @autoreleasepool { scanCamera(); } busy = NO; });
}

#pragma mark - Đếm draw và viewport

static inline void countDraw(__unsafe_unretained id enc) {
    if (enc == tEnc && tGen == gGen) gCand[tSlot].draws++;
}

static void (*o_dp)(id, SEL, MTLPrimitiveType, NSUInteger, NSUInteger);
static void h_dp(id s, SEL c, MTLPrimitiveType t, NSUInteger a, NSUInteger n) { countDraw(s); o_dp(s, c, t, a, n); }
static void (*o_dpi)(id, SEL, MTLPrimitiveType, NSUInteger, NSUInteger, NSUInteger);
static void h_dpi(id s, SEL c, MTLPrimitiveType t, NSUInteger a, NSUInteger n, NSUInteger i) { countDraw(s); o_dpi(s, c, t, a, n, i); }
static void (*o_di)(id, SEL, MTLPrimitiveType, NSUInteger, MTLIndexType, id, NSUInteger);
static void h_di(id s, SEL c, MTLPrimitiveType t, NSUInteger n, MTLIndexType it, id b, NSUInteger o) { countDraw(s); o_di(s, c, t, n, it, b, o); }
static void (*o_dii)(id, SEL, MTLPrimitiveType, NSUInteger, MTLIndexType, id, NSUInteger, NSUInteger);
static void h_dii(id s, SEL c, MTLPrimitiveType t, NSUInteger n, MTLIndexType it, id b, NSUInteger o, NSUInteger i) { countDraw(s); o_dii(s, c, t, n, it, b, o, i); }
static void (*o_diib)(id, SEL, MTLPrimitiveType, NSUInteger, MTLIndexType, id, NSUInteger, NSUInteger, NSInteger, NSUInteger);
static void h_diib(id s, SEL c, MTLPrimitiveType t, NSUInteger n, MTLIndexType it, id b, NSUInteger o, NSUInteger i, NSInteger bv, NSUInteger bi) {
    countDraw(s); o_diib(s, c, t, n, it, b, o, i, bv, bi);
}
static void (*o_vp)(id, SEL, MTLViewport);
static void h_vp(id s, SEL c, MTLViewport v) {
    if (s == tEnc && tGen == gGen) {
        // scaling / dynamic resolution: cảnh chỉ vẽ vào một phần depth texture
        if (v.originX < 1 && v.originY < 1 && v.width > gCand[tSlot].vpW) {
            gCand[tSlot].vpW = v.width;
            gCand[tSlot].vpH = fabs(v.height);
        }
    }
    o_vp(s, c, v);
}

static void hookEncoder(id enc) {
    Class k = object_getClass(enc);
    swizzle(k, @selector(drawPrimitives:vertexStart:vertexCount:), (IMP)h_dp, (IMP *)&o_dp);
    swizzle(k, @selector(drawPrimitives:vertexStart:vertexCount:instanceCount:), (IMP)h_dpi, (IMP *)&o_dpi);
    swizzle(k, @selector(drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:), (IMP)h_di, (IMP *)&o_di);
    swizzle(k, @selector(drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:), (IMP)h_dii, (IMP *)&o_dii);
    swizzle(k, @selector(drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:baseVertex:baseInstance:), (IMP)h_diib, (IMP *)&o_diib);
    swizzle(k, @selector(setViewport:), (IMP)h_vp, (IMP *)&o_vp);
}

static id (*o_rce)(id, SEL, MTLRenderPassDescriptor *);
static id h_rce(id self, SEL _c, MTLRenderPassDescriptor *d) {
    MTLRenderPassDepthAttachmentDescriptor *da = d.depthAttachment;
    id<MTLTexture> t = da.texture;
    int slot = -1;
    if (t && gDrawW && gDrawH && t.textureType == MTLTextureType2D && t.storageMode != MTLStorageModeMemoryless &&
        (t.pixelFormat == MTLPixelFormatDepth32Float || t.pixelFormat == MTLPixelFormatDepth32Float_Stencil8 ||
         t.pixelFormat == MTLPixelFormatDepth16Unorm)) {
        double sc = (double)t.width / gDrawW;
        double ar = ((double)t.width / t.height) / ((double)gDrawW / gDrawH);
        double own = (double)t.width / t.height;
        BOOL match = fabs(ar - 1.0) < 0.18;
        BOOL other = t.width != t.height && own >= 0.75 && own <= 2.6 && gFrame - gMatchFrame > 30;   // không lấy bóng đổ
        if (sc >= 0.1 && sc <= 8.0 && (match || other)) {
            if (da.storeAction == MTLStoreActionDontCare) da.storeAction = MTLStoreActionStore;
            os_unfair_lock_lock(&gLock);
            for (int i = 0; i < gCandCount; i++) if (gCand[i].key == t) { slot = i; break; }
            if (slot < 0 && gCandCount < SSR_MAX_CAND) {
                slot = gCandCount++;
                gCandTex[slot] = t;
                gCand[slot] = (CandInfo){ .key = t, .rev = SSR_ASSUME_REVERSED_Z };
            }
            if (slot >= 0 && da.loadAction == MTLLoadActionClear) {
                // Điện thoại / menu 3D hay xoá lại depth của cảnh: chụp lại trước khi mất.
                if (gCand[slot].draws >= SSR_MIN_SCENE_DRAWS && gCand[slot].draws > gSnapInfo.draws &&
                    copyDepth(self, t, &gSnap)) gSnapInfo = gCand[slot];
                gCand[slot].draws = 0;
                gCand[slot].vpW = gCand[slot].vpH = 0;
                gCand[slot].rev = da.clearDepth < 0.5;
            }
            os_unfair_lock_unlock(&gLock);
        }
    }
    id enc = o_rce(self, _c, d);
    if (enc && !gEncoderHooked) { hookEncoder(enc); gEncoderHooked = YES; }
    tEnc = slot >= 0 ? enc : nil;
    tSlot = slot >= 0 ? slot : 0;
    tGen = gGen;
    return enc;
}

static int chooseDepth(void) {
    int best = -1, prev = -1;
    double bestScore = -1;
    for (int i = 0; i < gCandCount; i++) {
        id<MTLTexture> t = gCandTex[i];
        // số draw là chính; nếu bằng nhau thì ưu tiên 32-bit và kích thước lớn
        double score = gCand[i].draws * 1e9 + (t.pixelFormat != MTLPixelFormatDepth16Unorm ? 5e8 : 0) + t.width * t.height;
        if (score > bestScore) { bestScore = score; best = i; }
        if (t == gLast) prev = i;
    }
    // tránh nhảy qua lại giữa hai depth
    if (prev >= 0 && gCand[prev].draws >= SSR_MIN_SCENE_DRAWS && gCand[best].draws < gCand[prev].draws * 3 / 2) return prev;
    return best;
}

#pragma mark - Vẽ

static void probeConsume(uint32_t idx) {
    const float *d = (const float *)gProbeBuf[idx].contents;
    const int n = PROBE_W * PROBE_H;
    double lum = 0, w = 0, x = 0, y = 0, xx = 0, yy = 0;
    for (int i = 0; i < n; i++) {
        lum += d[i];
        double s = d[n + i];
        if (s <= 0) continue;
        double u = (i % PROBE_W + 0.5) / PROBE_W, v = (i / PROBE_W + 0.5) / PROBE_H;
        w += s; x += s * u; y += s * v; xx += s * u * u; yy += s * v * v;
    }
    lum /= n;
    float target = fmaxf(0.85f, fminf(1.18f, 0.42f / (float)(lum + 0.02)));
    gExp += (target - gExp) * 0.03f;               // mắt thích nghi từ từ
    float dark = fmaxf(0, fminf(1, (0.30f - (float)lum) / 0.18f));
    gNight += (dark - gNight) * 0.03f;             // trời tối dần thì tăng các thông số ban đêm
    float k = 0;
    if (w > 0.05) {
        x /= w; y /= w;
        double spread = sqrt(fmax(0.0, xx / w - x * x) + fmax(0.0, yy / w - y * y));
        k = fmaxf(0, fminf(1, (float)(1.0 - (spread - 0.05) * 8.0)));   // sáng gom một chỗ mới là mặt trời
        gSunX += ((float)x - gSunX) * 0.15f;
        gSunY += ((float)y - gSunY) * 0.15f;
    }
    gSunK += (k - gSunK) * 0.08f;
}

static void encodeENB(id<MTLCommandBuffer> cb, id<CAMetalDrawable> drawable) {
    gFrame++;

    id<MTLTexture> depth = nil;
    CandInfo info = {0};
    os_unfair_lock_lock(&gLock);
    int i = gCandCount ? chooseDepth() : -1;
    if (i >= 0 && gCand[i].draws >= SSR_MIN_SCENE_DRAWS) gSawDraws = YES;
    if (i >= 0 && gCand[i].draws >= SSR_MIN_SCENE_DRAWS && gDrawW && gDrawH &&
        fabs(((double)gCandTex[i].width / gCandTex[i].height) / ((double)gDrawW / gDrawH) - 1.0) < 0.18) gMatchFrame = gFrame;
    BOOL snap = NO;
    if (gSnapInfo.draws && (i < 0 || gSnapInfo.draws > gCand[i].draws)) { depth = gSnap; info = gSnapInfo; snap = YES; }
    else if (i >= 0 && (gCand[i].draws >= SSR_MIN_SCENE_DRAWS || !gLast)) { depth = gCandTex[i]; info = gCand[i]; }
    if (depth) { gLast = depth; gLastInfo = info; gLastFrame = gFrame; }
    else if (gLast && gFrame - gLastFrame <= SSR_KEEP_FRAMES) { depth = gLast; info = gLastInfo; }
    else if (i >= 0 && !gSawDraws) { depth = gCandTex[i]; info = gCand[i]; }   // game vẽ kiểu indirect, không đếm được draw
    for (int j = 0; j < gCandCount; j++) gCandTex[j] = nil;
    gCandCount = 0;
    gSnapInfo.draws = 0;
    gGen++;
    os_unfair_lock_unlock(&gLock);


    if (gCfg.enable < 0.5f) return;
    id<MTLTexture> color = drawable.texture;
    if (!color || color.isFramebufferOnly || !(color.usage & MTLTextureUsageShaderWrite)) { gWorking = NO; return; }

    if (!sameShape(color, gScratch))
        gScratch = makeTex(color.pixelFormat, color.width, color.height,
                           MTLTextureUsageShaderRead | MTLTextureUsageRenderTarget, YES);
    if (!gScratch) return;

    id<MTLBlitCommandEncoder> bl = [cb blitCommandEncoder];
    [bl copyFromTexture:color sourceSlice:0 sourceLevel:0 sourceOrigin:MTLOriginMake(0, 0, 0)
             sourceSize:MTLSizeMake(color.width, color.height, 1)
              toTexture:gScratch destinationSlice:0 destinationLevel:0 destinationOrigin:MTLOriginMake(0, 0, 0)];
    [bl generateMipmapsForTexture:gScratch];
    [bl endEncoding];

    if (depth && !(depth.usage & MTLTextureUsageShaderRead))
        depth = copyDepth(cb, depth, &gDepthCopy) ? gDepthCopy : nil;

    ENBParams p = gCfg;
    float asp = (float)color.width / (float)color.height;
    p.mapL *= mapScale(asp);
    p.mapR *= mapScale(asp);
    p.time = (float)fmod(CACurrentMediaTime(), 3600.0);
    p.hasDepth = depth != nil;
    p.reversedZ = info.rev;
    p.vpW = !depth ? 1 : info.vpW > 0 ? MIN(info.vpW, (float)depth.width) : depth.width;
    p.vpH = !depth ? 1 : info.vpH > 0 ? MIN(info.vpH, (float)depth.height) : depth.height;
    p.tanHalfFovY = tanf(gFov * (float)M_PI / 360.0f);
    p.sunX = gSunX; p.sunY = gSunY; p.sunK = gSunK;
    p.night = gNight;
    p.autoExp = 1.0f + (gExp - 1.0f) * p.adapt;
    gWorking = YES; gHasDepth = depth != nil;
    gDepthFmt = depth ? (int)depth.pixelFormat : 0;

    uint32_t idx = gFrame % 3;
    id<MTLComputeCommandEncoder> pe = [cb computeCommandEncoder];
    [pe setComputePipelineState:gProbe];
    [pe setTexture:gScratch atIndex:0];
    [pe setTexture:(depth ?: gNoDepth) atIndex:2];
    [pe setBytes:&p length:sizeof(p) atIndex:0];
    [pe setBuffer:gProbeBuf[idx] offset:0 atIndex:1];
    [pe dispatchThreadgroups:MTLSizeMake(12, 7, 1) threadsPerThreadgroup:MTLSizeMake(8, 8, 1)];
    [pe endEncoding];
    [cb addCompletedHandler:^(id<MTLCommandBuffer> c) { probeConsume(idx); }];

    NSUInteger hw = (color.width + 1) / 2, hh = (color.height + 1) / 2;
    if (!gAO || gAO.width != hw || gAO.height != hh) {
        gAO = makeTex(MTLPixelFormatRGBA16Float, hw, hh, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
        gRays = makeTex(MTLPixelFormatR16Float, hw, hh, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
        gGlow = makeTex(MTLPixelFormatRGBA16Float, hw, hh, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
    }
    if (!gAO || !gRays || !gGlow) return;
    if (p.bloom > 0.0f || p.golden > 0.0f || p.lensDirt > 0.0f || (depth && (p.ao > 0.0f || p.gi > 0.0f || (p.rays > 0.0f && p.sunK > 0.01f)))) {
        id<MTLComputeCommandEncoder> ae = [cb computeCommandEncoder];
        [ae setComputePipelineState:gAOPSO];
        [ae setTexture:gScratch atIndex:0];
        [ae setTexture:(depth ?: gNoDepth) atIndex:2];
        [ae setTexture:gAO atIndex:3];
        [ae setTexture:gRays atIndex:4];
        [ae setTexture:gGlow atIndex:5];
        [ae setBytes:&p length:sizeof(p) atIndex:0];
        [ae dispatchThreadgroups:MTLSizeMake((hw + 7) / 8, (hh + 3) / 4, 1) threadsPerThreadgroup:MTLSizeMake(8, 4, 1)];
        [ae endEncoding];
    }

    id<MTLComputeCommandEncoder> ce = [cb computeCommandEncoder];
    [ce setComputePipelineState:gPSO];
    [ce setTexture:gScratch atIndex:0];
    [ce setTexture:color atIndex:1];
    [ce setTexture:(depth ?: gNoDepth) atIndex:2];
    [ce setTexture:gAO atIndex:3];
    [ce setTexture:gRays atIndex:4];
    [ce setTexture:gGlow atIndex:5];
    [ce setBytes:&p length:sizeof(p) atIndex:0];
    ENBCar car = carSnapshot();
    [ce setBytes:&car length:sizeof(car) atIndex:1];
    NSUInteger tw = gPSO.threadExecutionWidth;
    NSUInteger th = MAX(gPSO.maxTotalThreadsPerThreadgroup / tw, (NSUInteger)1);
    [ce dispatchThreadgroups:MTLSizeMake((color.width + tw - 1) / tw, (color.height + th - 1) / th, 1)
       threadsPerThreadgroup:MTLSizeMake(tw, th, 1)];
    [ce endEncoding];
}

#pragma mark - Hook

static void (*o_present)(id, SEL, id);
static void h_present(id s, SEL c, id d) {
    objc_setAssociatedObject(s, &kDrawKey, d, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    o_present(s, c, d);
}
static void (*o_presentAt)(id, SEL, id, CFTimeInterval);
static void h_presentAt(id s, SEL c, id d, CFTimeInterval t) {
    objc_setAssociatedObject(s, &kDrawKey, d, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    o_presentAt(s, c, d, t);
}
static void (*o_presentAfter)(id, SEL, id, CFTimeInterval);
static void h_presentAfter(id s, SEL c, id d, CFTimeInterval t) {
    objc_setAssociatedObject(s, &kDrawKey, d, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    o_presentAfter(s, c, d, t);
}
static void (*o_commit)(id, SEL);
static void h_commit(id s, SEL c) {
    id d = objc_getAssociatedObject(s, &kDrawKey);
    if (d) {
        objc_setAssociatedObject(s, &kDrawKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        encodeENB(s, d);
    }
    o_commit(s, c);
}
static void (*o_setFBO)(id, SEL, BOOL);
static void h_setFBO(id s, SEL c, BOOL v) { o_setFBO(s, c, NO); }
static id (*o_next)(id, SEL);
static id h_next(CAMetalLayer *s, SEL c) {
    if (s.framebufferOnly) s.framebufferOnly = NO;
    CGSize sz = s.drawableSize;
    gDrawW = (uint32_t)sz.width;
    gDrawH = (uint32_t)sz.height;
    return o_next(s, c);
}

static NSDate *iniDate(void);
static void install(void) {
    if (gHooked) return;
    gDev = MTLCreateSystemDefaultDevice();
    NSError *err = nil;
    id<MTLLibrary> lib = [gDev newLibraryWithSource:shaderSource() options:nil error:&err];
    id<MTLFunction> fn = [lib newFunctionWithName:@"enb"];
    if (fn) gPSO = [gDev newComputePipelineStateWithFunction:fn error:&err];
    id<MTLFunction> pf = [lib newFunctionWithName:@"enb_probe"];
    if (pf) gProbe = [gDev newComputePipelineStateWithFunction:pf error:&err];
    id<MTLFunction> af = [lib newFunctionWithName:@"enb_ao"];
    if (af) gAOPSO = [gDev newComputePipelineStateWithFunction:af error:&err];
    if (!gPSO || !gProbe || !gAOPSO) { ENBLog(@"lỗi shader: %@", err); return; }
    for (int i = 0; i < 3; i++)
        gProbeBuf[i] = [gDev newBufferWithLength:PROBE_W * PROBE_H * 2 * sizeof(float) options:MTLResourceStorageModeShared];
    gNoDepth = makeTex(MTLPixelFormatDepth32Float, 1, 1, MTLTextureUsageShaderRead, NO);   // dùng khi chưa có depth (menu)
    gDefault = gCfg;
    if (iniDate()) reloadConfig();
    else applyPreset(17);   // chưa có enb.ini thì vào sẵn bộ QuantV
    id<MTLCommandBuffer> cb = [[gDev newCommandQueue] commandBuffer];
    Class k = object_getClass(cb);
    swizzle(k, @selector(renderCommandEncoderWithDescriptor:), (IMP)h_rce, (IMP *)&o_rce);
    swizzle(k, @selector(commit), (IMP)h_commit, (IMP *)&o_commit);
    swizzle(k, @selector(presentDrawable:), (IMP)h_present, (IMP *)&o_present);
    swizzle(k, @selector(presentDrawable:atTime:), (IMP)h_presentAt, (IMP *)&o_presentAt);
    swizzle(k, @selector(presentDrawable:afterMinimumDuration:), (IMP)h_presentAfter, (IMP *)&o_presentAfter);
    [cb commit];
    gHooked = YES;
    ENBLog(@"đã chạy trên %@", gDev.name);
}

#pragma mark - Menu trong game

// Lấy lớp UIKit lúc chạy: lệnh build không cần -framework UIKit
#define UIK(n) NSClassFromString(@#n)

typedef struct { const char *key, *title; size_t off; float lo, hi; int cat; } MenuItem;
#define ITEM(k, t, f, lo, hi, c) { k, t, offsetof(ENBParams, f), lo, hi, c }
static const MenuItem kItems[] = {
    ITEM("sharpen", "Độ nét", sharpen, 0, 3, 0),          ITEM("clarity", "Độ trong", clarity, 0, 1, 0),
    ITEM("fxaa", "Khử răng cưa", fxaa, 0, 1, 0),          ITEM("exposure", "Độ sáng", exposure, 0.3f, 2, 2),
    ITEM("adapt", "Tự chỉnh sáng", adapt, 0, 1, 2),       ITEM("contrast", "Tương phản", contrast, 0.7f, 1.5f, 2),
    ITEM("gamma", "Gamma", gammaC, 0.6f, 1.6f, 2),        ITEM("shadows", "Vùng tối", shadows, -1, 1, 2),
    ITEM("highlights", "Vùng sáng", highlights, -1, 1, 2), ITEM("saturation", "Bão hoà", saturation, 0, 2, 1),
    ITEM("vibrance", "Màu nhạt", vibrance, 0, 1, 1),      ITEM("temperature", "Ấm / lạnh", temperature, -1, 1, 1),
    ITEM("filmic", "Điện ảnh", filmic, 0, 1, 1),          ITEM("tealorange", "Tông phim", tealOrange, 0, 1, 1),
    ITEM("levels", "Mức đen trắng", levels, 0, 1, 1),     ITEM("ao", "Bóng SSAO", ao, 0, 1, 2),
    ITEM("aoradius", "Cỡ bóng", aoRadius, 0.1f, 3, 2),    ITEM("bloom", "Bloom", bloom, 0, 1, 3),
    ITEM("rays", "Tia nắng", rays, 0, 2, 3),              ITEM("flare", "Lóa ống kính", flare, 0, 2, 3),
    ITEM("streak", "Vệt sáng", streak, 0, 2, 3),          ITEM("fog", "Sương", fog, 0, 1, 3),
    ITEM("fogstart", "Sương từ xa", fogStart, 5, 500, 3), ITEM("dof", "Xoá phông", dof, 0, 1, 3),
    ITEM("dofstart", "Phông từ xa", dofStart, 5, 500, 3), ITEM("vignette", "Tối viền", vignette, 0, 1, 3),
    ITEM("grain", "Hạt nhiễu", grain, 0, 0.05f, 0),       ITEM("aberration", "Viền màu", aberration, 0, 0.01f, 0),
    ITEM("letterbox", "Viền đen", letterbox, 0, 0.15f, 3),
    ITEM("autofocus", "Tự lấy nét", autofocus, 0, 1, 3),  ITEM("gi", "Ánh sáng hắt", gi, 0, 2, 2),
    ITEM("deband", "Khử dải màu", deband, 0, 1, 0),       ITEM("dehaze", "Khử mù", dehaze, 0, 1, 3),
    ITEM("lensdirt", "Bụi ống kính", lensDirt, 0, 1, 3),  ITEM("nightbright", "Đêm: sáng", nightBright, 0, 1, 2),
    ITEM("nightbloom", "Đêm: bloom", nightBloom, 0, 1, 3), ITEM("red", "Đỏ", red, -1, 1, 1),
    ITEM("green", "Xanh lá", green, -1, 1, 1),            ITEM("blue", "Xanh dương", blue, -1, 1, 1),
    ITEM("cas", "Nét CAS", cas, 0, 1, 0),
    ITEM("hdr", "HDR", hdr, 0, 1, 2),
    ITEM("halation", "Quầng phim", halation, 0, 1, 3),
    ITEM("bleach", "Bleach bypass", bleach, 0, 1, 1),
    ITEM("technicolor", "Technicolor", technicolor, 0, 1, 1),
    ITEM("skyboost", "Trời sâu màu", skyBoost, 0, 1, 3),
    ITEM("sunglow", "Nắng toả", sunGlow, 0, 1, 3),
    ITEM("agx", "Tone AgX", agx, 0, 1, 1),
    ITEM("lookamt", "Độ đậm màu phim", lookAmt, 0, 1, 1),
    ITEM("golden", "Giờ vàng", golden, 0, 1, 2),
    ITEM("gloss", "Bóng sơn xe", gloss, 0, 1, 2),
    ITEM("carrain", "Mưa trên xe", carRain, 0, 1, 3),
    ITEM("dropamount", "Giọt: số lượng", dropAmount, 0, 1, 3),
    ITEM("dropsize", "Giọt: cỡ", dropSize, 0.2f, 1.5f, 3),
    ITEM("dropspeed", "Giọt: tốc độ chảy", dropSpeed, 0, 2, 3),
    ITEM("glow", "Đèn gầm xe", underglow, 0, 1.5f, 3),
    ITEM("glowhue", "Đèn gầm: màu (hết cỡ = 7 màu)", glowHue, 0, 1, 3),
    ITEM("wetroad", "Đường ướt phản chiếu", wetRoad, 0, 1, 3),
    ITEM("lightning", "Sấm chớp", lightning, 0, 1, 3),
    ITEM("motionblur", "Mờ chuyển động", motionBlur, 0, 1.5f, 3),
    ITEM("carlag", "Giọt: bù trễ xoay cam", carLag, 0, 4, 3),
    ITEM("carsync2", "Giọt: đồng bộ khi chạy", carSync, -2, 2, 3),
    ITEM("camprobe", "Dò camera (ghi log)", camProbe, 0, 1, 3),
    ITEM("carrainalways", "Mưa xe: luôn bật", carAlways, 0, 1, 3),
    ITEM("carraindebug", "Mưa xe: tô đỏ vùng xe", carDebug, 0, 1, 3),
    ITEM("orton", "Mộng mơ", orton, 0, 1, 3),
};
#define ITEM_N ((int)(sizeof(kItems) / sizeof(kItems[0])))

static float *itemValue(int i) { return (float *)((char *)&gCfg + kItems[i].off); }
static NSString *iniPath(void) { return [docDir() stringByAppendingPathComponent:@"enb.ini"]; }
static NSDate *iniDate(void) {
    return [NSFileManager.defaultManager attributesOfItemAtPath:iniPath() error:nil].fileModificationDate;
}

// Đổi enbseries.ini của PC sang thông số ở đây. Chỉ lấy được vài mục cơ bản; shader .fx không chạy được.
static NSString *convertPC(NSString *text, int *count) {
    NSMutableString *out = [NSMutableString string];
    NSString *sec = @"";
    *count = 0;
    for (NSString *raw in [text componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
        NSString *line = [raw stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        if ([line hasPrefix:@"["] && [line hasSuffix:@"]"]) { sec = line.lowercaseString; continue; }
        NSArray<NSString *> *kv = [line componentsSeparatedByString:@"="];
        if (kv.count != 2) continue;
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet].lowercaseString;
        NSString *val = [kv[1] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet].lowercaseString;
        float v = val.floatValue;
        BOOL off = [val isEqualToString:@"false"];
        NSString *add = nil;
        if ([sec isEqualToString:@"[colorcorrection]"]) {
            if ([k isEqualToString:@"brightness"]) add = [NSString stringWithFormat:@"exposure=%f", v];
            else if ([k isEqualToString:@"gammacurve"] && v > 0.1f) add = [NSString stringWithFormat:@"gamma=%f", 1.0f / v];
        } else if ([sec isEqualToString:@"[bloom]"]) {
            if ([k isEqualToString:@"amountday"] || [k isEqualToString:@"amount"]) add = [NSString stringWithFormat:@"bloom=%f", v * 0.067f];
        } else if ([sec isEqualToString:@"[effect]"] && off) {
            if ([k isEqualToString:@"enablebloom"]) add = @"bloom=0";
            else if ([k isEqualToString:@"enableambientocclusion"]) add = @"ao=0";
            else if ([k isEqualToString:@"enablelens"]) add = @"flare=0";
            else if ([k isEqualToString:@"enablesunrays"]) add = @"rays=0";
            else if ([k isEqualToString:@"enabledepthoffield"]) add = @"autofocus=0";
        }
        if (add) { [out appendFormat:@"%@\n", add]; (*count)++; }
    }
    return out;
}

// File .fx / .fx.ini của PC: không chạy được shader DirectX, chỉ lấy các con số có tên quen thuộc.
static void takeFX(NSString *name, float v, NSMutableString *out, NSMutableSet *used, int *count) {
    NSString *n = name.lowercaseString;
    NSString *key = nil;
    float x = v;
    if ([n containsString:@"night"] || [n containsString:@"interior"]) return;     // chỉ lấy giá trị ban ngày
    if ([n hasPrefix:@"rain"] || [n containsString:@"lens"]) return;               // thông số của hiệu ứng mưa / ống kính riêng
    if ([n containsString:@"saturation"] && v >= 0 && v <= 2) key = @"saturation";
    else if ([n containsString:@"contrast"] && v >= 0.7f && v <= 1.5f) key = @"contrast";
    else if (([n containsString:@"exposure"] || [n containsString:@"brightness"]) && v >= 0.5f && v <= 1.8f) key = @"exposure";
    else if ([n containsString:@"gamma"] && v >= 0.65f && v <= 1.6f) { key = @"gamma"; x = 1.0f / v; }
    else if ([n containsString:@"sharp"] && v >= 0 && v <= 3) key = @"sharpen";
    else if ([n containsString:@"vignette"] && v >= 0 && v <= 1) key = @"vignette";
    else if ([n containsString:@"vibrance"] && v >= 0 && v <= 1) key = @"vibrance";
    else if ([n containsString:@"grain"] && v >= 0 && v <= 0.05f) key = @"grain";
    else if ([n containsString:@"bloom"] && ([n containsString:@"amount"] || [n containsString:@"intensity"]) && v >= 0 && v <= 5) {
        key = @"bloom"; x = v <= 0.3f ? v : v * 0.067f;     // số nhỏ là đã cùng thang với bản này
    }
    if (!key || [used containsObject:key]) return;
    [used addObject:key];
    [out appendFormat:@"%@=%f\n", key, x];
    (*count)++;
}
static NSString *convertFX(NSString *text, int *count) {
    NSMutableString *out = [NSMutableString string];
    NSMutableSet *used = [NSMutableSet set];
    *count = 0;
    // bỏ chú thích
    NSRegularExpression *com = [NSRegularExpression regularExpressionWithPattern:@"/\\*.*?\\*/|//[^\\n]*"
                                   options:NSRegularExpressionDotMatchesLineSeparators error:nil];
    text = [com stringByReplacingMatchesInString:text options:0 range:NSMakeRange(0, text.length) withTemplate:@""];
    // dạng trong file .fx:  float TenBien <string UIName="..."; ...> = {1.0};
    NSRegularExpression *decl = [NSRegularExpression regularExpressionWithPattern:
        @"\\b(?:float|int)\\s+(\\w+)\\s*(?:<([^>]*)>)?\\s*=\\s*\\{?\\s*(-?[0-9]*\\.?[0-9]+)" options:0 error:nil];
    NSRegularExpression *ui = [NSRegularExpression regularExpressionWithPattern:@"UIName\\s*=\\s*\"([^\"]*)\"" options:0 error:nil];
    for (NSTextCheckingResult *m in [decl matchesInString:text options:0 range:NSMakeRange(0, text.length)]) {
        NSString *name = [text substringWithRange:[m rangeAtIndex:1]];
        if ([m rangeAtIndex:2].location != NSNotFound) {
            NSString *note = [text substringWithRange:[m rangeAtIndex:2]];
            NSTextCheckingResult *u = [ui firstMatchInString:note options:0 range:NSMakeRange(0, note.length)];
            if (u) name = [note substringWithRange:[u rangeAtIndex:1]];
        }
        takeFX(name, [text substringWithRange:[m rangeAtIndex:3]].floatValue, out, used, count);
    }
    // dạng trong file .fx.ini:  Ten=1.0
    if ([text.lowercaseString containsString:@".fx]"]) {
        for (NSString *line in [text componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
            NSArray<NSString *> *kv = [line componentsSeparatedByString:@"="];
            if (kv.count == 2) takeFX(kv[0], kv[1].floatValue, out, used, count);
        }
    }
    return out;
}

static float gStash[96];
// giá trị "tắt" của từng mục; NAN = mục khoảng cách / cỡ, không có công tắc
static float neutral(int i) {
    NSString *k = @(kItems[i].key);
    if ([@[@"aoradius", @"dofstart", @"fogstart", @"dropamount", @"dropsize", @"dropspeed", @"carlag", @"carsync2", @"glowhue"] containsObject:k]) return NAN;
    return [@[@"contrast", @"gamma", @"exposure", @"saturation"] containsObject:k] ? 1 : 0;
}

@interface ENBMenu : NSObject <UIDocumentPickerDelegate>
@property (nonatomic, strong) UILabel *status;
@property (nonatomic, strong) UIButton *button;
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UISwitch *power;
@property (nonatomic, strong) UILabel *info, *hint;
@property (nonatomic, strong) NSMutableArray<UIScrollView *> *pages;
@property (nonatomic, strong) NSMutableArray<UIButton *> *tabs;
@property (nonatomic, strong) NSMutableArray<UISlider *> *sliders;
@property (nonatomic, strong) NSMutableArray<UILabel *> *values;
@property (nonatomic, strong) NSMutableArray<UISwitch *> *switches;
@property (nonatomic, strong) NSDate *seen;     // ngày sửa enb.ini đã đọc
@property (nonatomic, strong) NSMutableArray<UIButton *> *presetTiles, *lookTiles, *fxTiles;
@property (nonatomic) CGSize built;
@end

@implementation ENBMenu

- (UIColor *)mint:(CGFloat)a { return [UIK(UIColor) colorWithRed:0.36 green:0.92 blue:0.76 alpha:a]; }

- (UILabel *)label:(NSString *)text frame:(CGRect)f {
    UILabel *l = [[UIK(UILabel) alloc] initWithFrame:f];
    l.text = text;
    l.textColor = [UIK(UIColor) whiteColor];
    l.font = [UIK(UIFont) systemFontOfSize:13];
    return l;
}

- (UIButton *)buttonTitle:(NSString *)title frame:(CGRect)f action:(SEL)sel {
    UIButton *b = [UIK(UIButton) buttonWithType:UIButtonTypeCustom];
    b.frame = f;
    [b setTitle:title forState:UIControlStateNormal];
    [b setTitleColor:[UIK(UIColor) whiteColor] forState:UIControlStateNormal];
    b.titleLabel.font = [UIK(UIFont) boldSystemFontOfSize:12];
    b.backgroundColor = [UIK(UIColor) colorWithWhite:1 alpha:0.08];
    b.layer.cornerRadius = 10;
    [b addTarget:self action:sel forControlEvents:UIControlEventTouchUpInside];
    return b;
}

// ảnh một màu cho thanh trượt; bar > 0 thì chỉ tô một vạch ở giữa (núm kéo)
- (UIImage *)image:(UIColor *)color size:(CGSize)sz bar:(CGFloat)bar {
    UIGraphicsImageRenderer *r = [[UIK(UIGraphicsImageRenderer) alloc] initWithSize:sz];
    return [r imageWithActions:^(UIGraphicsImageRendererContext *x) {
        [color setFill];
        [x fillRect:bar > 0 ? CGRectMake((sz.width - bar) / 2, 7, bar, sz.height - 14) : CGRectMake(0, 0, sz.width, sz.height)];
    }];
}

- (UIColor *)rgb:(uint32_t)h a:(CGFloat)a {
    return [UIK(UIColor) colorWithRed:((h >> 16) & 255) / 255.0 green:((h >> 8) & 255) / 255.0 blue:(h & 255) / 255.0 alpha:a];
}
- (void)gradient:(UIView *)v from:(uint32_t)a to:(uint32_t)b radius:(CGFloat)r {
    CAGradientLayer *g = [CAGradientLayer layer];
    g.frame = v.bounds;
    g.colors = @[(__bridge id)[self rgb:a a:1].CGColor, (__bridge id)[self rgb:b a:1].CGColor];
    g.startPoint = CGPointMake(0, 0);
    g.endPoint = CGPointMake(1, 1);
    g.cornerRadius = r;
    [v.layer insertSublayer:g atIndex:0];
}
- (UIButton *)tile:(NSString *)name sub:(NSString *)sub frame:(CGRect)f from:(uint32_t)a to:(uint32_t)c action:(SEL)sel {
    UIButton *b = [self buttonTitle:sub ? [NSString stringWithFormat:@"%@\n%@", name, sub] : name frame:f action:sel];
    b.titleLabel.numberOfLines = 2;
    b.titleLabel.textAlignment = NSTextAlignmentCenter;
    b.titleLabel.font = [UIK(UIFont) boldSystemFontOfSize:14];
    b.titleLabel.adjustsFontSizeToFitWidth = YES;
    b.titleLabel.layer.shadowOpacity = 0.7;
    b.titleLabel.layer.shadowRadius = 2;
    b.titleLabel.layer.shadowOffset = CGSizeMake(0, 1);
    b.layer.cornerRadius = 14;
    [self gradient:b from:a to:c radius:14];
    return b;
}
- (UILabel *)section:(NSString *)text y:(CGFloat)y width:(CGFloat)w {
    UILabel *l = [self label:text frame:CGRectMake(4, y, w - 8, 22)];
    l.font = [UIK(UIFont) boldSystemFontOfSize:12];
    l.textColor = [self mint:1];
    return l;
}

// một lớp chuyển màu cho quả cầu; radial = toả tròn từ điểm a
- (CAGradientLayer *)orbLayer:(CGRect)f colors:(NSArray *)colors from:(CGPoint)a to:(CGPoint)b radial:(BOOL)radial {
    CAGradientLayer *g = [CAGradientLayer layer];
    g.frame = f;
    g.colors = colors;
    g.startPoint = a;
    g.endPoint = b;
    if (radial) g.type = @"radial";
    g.cornerRadius = MIN(f.size.width, f.size.height) / 2;
    return g;
}

// nút kiểu render 3D: thân cầu, ánh phản chiếu, viền sáng và bóng đổ
- (UIButton *)orbButton:(CGRect)f {
    UIButton *b = [UIK(UIButton) buttonWithType:UIButtonTypeCustom];
    b.frame = f;
    [b addTarget:self action:@selector(toggle) forControlEvents:UIControlEventTouchUpInside];
    CGFloat n = MIN(f.size.width, f.size.height);
    b.backgroundColor = [UIK(UIColor) colorWithWhite:0.08 alpha:0.05];
    b.layer.cornerRadius = n / 2.0;
    b.layer.borderWidth = 1.2;
    b.layer.borderColor = [UIK(UIColor) colorWithWhite:1 alpha:0.05].CGColor;
    b.layer.shadowColor = [UIK(UIColor) blackColor].CGColor;
    b.layer.shadowOpacity = 0.35;
    b.layer.shadowRadius = 4;
    b.layer.shadowOffset = CGSizeMake(0, 2);
    b.layer.shadowPath = [UIK(UIBezierPath) bezierPathWithOvalInRect:b.bounds].CGPath;
    b.accessibilityLabel = @"Mở menu chỉnh sửa ENB";
    // Biểu tượng ba thanh tinh chỉnh, không dùng chữ.
    CGFloat w = f.size.width, h = f.size.height;
    UIBezierPath *lines = [UIK(UIBezierPath) bezierPath];
    UIBezierPath *knobs = [UIK(UIBezierPath) bezierPath];
    CGFloat positions[3] = {0.40, 0.63, 0.46};
    for (int i = 0; i < 3; i++) {
        CGFloat y = h * (0.32 + i * 0.18);
        CGFloat x = w * positions[i];
        CGFloat r = n * 0.065;
        [lines moveToPoint:CGPointMake(w * 0.24, y)];
        [lines addLineToPoint:CGPointMake(x - r, y)];
        [lines moveToPoint:CGPointMake(x + r, y)];
        [lines addLineToPoint:CGPointMake(w * 0.76, y)];
        [knobs appendPath:[UIK(UIBezierPath) bezierPathWithOvalInRect:CGRectMake(x-r, y-r, 2*r, 2*r)]];
    }
    CAShapeLayer *icon = [CAShapeLayer layer];
    icon.frame = b.bounds;
    icon.path = lines.CGPath;
    icon.fillColor = nil;
    icon.strokeColor = [UIK(UIColor) whiteColor].CGColor;
    icon.lineWidth = n * 0.035;
    icon.lineCap = kCALineCapRound;
    [b.layer addSublayer:icon];
    CAShapeLayer *dots = [CAShapeLayer layer];
    dots.frame = b.bounds;
    dots.path = knobs.CGPath;
    dots.fillColor = [UIK(UIColor) whiteColor].CGColor;
    [b.layer addSublayer:dots];
    return b;
}

- (void)buildInWindow:(UIWindow *)win {
    CGFloat ww = win.bounds.size.width, wh = win.bounds.size.height;
    self.built = win.bounds.size;
    UIEdgeInsets safe = win.safeAreaInsets;
    CGFloat W = MIN(ww - 2 * MAX(8, MAX(safe.left, safe.right) * 0.7), 880);
    CGFloat H = MIN(wh - 2 * MAX(8, safe.top), 620);

    self.button = [self orbButton:CGRectMake(ww - 60, 9, 50, 50)];
    float bx = [NSUserDefaults.standardUserDefaults floatForKey:@"enbButtonX"];
    float by = [NSUserDefaults.standardUserDefaults floatForKey:@"enbButtonY"];
    if (bx > 0 && by > 0 && bx < ww && by < wh) self.button.center = CGPointMake(bx, by);
    [self.button addGestureRecognizer:[[UIK(UIPanGestureRecognizer) alloc] initWithTarget:self action:@selector(drag:)]];

    self.panel = [[UIK(UIView) alloc] initWithFrame:CGRectMake((ww - W) / 2, (wh - H) / 2, W, H)];
    [self gradient:self.panel from:0x101828 to:0x05080f radius:24];
    self.panel.layer.cornerRadius = 24;
    self.panel.layer.borderWidth = 1;
    self.panel.layer.borderColor = [[self mint:0.45] CGColor];
    self.panel.layer.shadowOpacity = 0.55;
    self.panel.layer.shadowRadius = 24;
    self.panel.layer.shadowOffset = CGSizeMake(0, 10);
    self.panel.alpha = 0.97;
    self.panel.hidden = YES;

    // thanh tiêu đề
    self.info = [self label:@"ENB" frame:CGRectMake(18, 8, W - 170, 26)];
    self.info.font = [UIK(UIFont) boldSystemFontOfSize:20];
    self.hint = [self label:@"" frame:CGRectMake(18, 34, W - 170, 18)];
    self.hint.font = [UIK(UIFont) systemFontOfSize:12];
    self.hint.textColor = [self mint:1];
    self.hint.adjustsFontSizeToFitWidth = YES;
    self.power = [[UIK(UISwitch) alloc] initWithFrame:CGRectMake(W - 130, 14, 51, 31)];
    self.power.onTintColor = [self mint:0.85];
    [self.power addTarget:self action:@selector(powerChanged) forControlEvents:UIControlEventValueChanged];
    UIButton *close = [self buttonTitle:@"✕" frame:CGRectMake(W - 62, 8, 48, 44) action:@selector(toggle)];
    close.titleLabel.font = [UIK(UIFont) boldSystemFontOfSize:20];
    close.layer.cornerRadius = 14;
    for (UIView *v in @[self.info, self.hint, self.power, close]) [self.panel addSubview:v];

    // cột tab bên trái
    CGFloat side = W < 560 ? 96 : 150, top = 60;
    CGFloat cx = side + 12, cw = W - cx - 10, ch = H - top - 10;
    CGFloat th = MIN(58, (ch - 56) / 5);
    NSArray<NSString *> *tabNames = @[@"✦  Phong cách", @"◎  Độ nét", @"◐  Màu sắc", @"☀  Ánh sáng", @"❖  Hiệu ứng"];
    self.pages = [NSMutableArray array];
    self.tabs = [NSMutableArray array];
    for (int t = 0; t < 5; t++) {
        UIButton *b = [self buttonTitle:tabNames[t] frame:CGRectMake(10, top + t * th, side - 8, th - 6) action:@selector(tab:)];
        b.titleLabel.font = [UIK(UIFont) boldSystemFontOfSize:side < 120 ? 11 : 15];
        b.titleLabel.adjustsFontSizeToFitWidth = YES;
        b.layer.cornerRadius = 14;
        b.tag = t;
        [self.panel addSubview:b];
        [self.tabs addObject:b];
        UIScrollView *pg = [[UIK(UIScrollView) alloc] initWithFrame:CGRectMake(cx, top, cw, ch)];
        [self.panel addSubview:pg];
        [self.pages addObject:pg];
    }
    UIButton *cmp = [self buttonTitle:@"Giữ: hình gốc" frame:CGRectMake(10, H - 56, side - 8, 46) action:@selector(compareEnd)];
    cmp.layer.cornerRadius = 14;
    cmp.layer.borderWidth = 1;
    cmp.layer.borderColor = [[self mint:0.5] CGColor];
    cmp.titleLabel.adjustsFontSizeToFitWidth = YES;
    [cmp addTarget:self action:@selector(compareStart) forControlEvents:UIControlEventTouchDown];
    [cmp addTarget:self action:@selector(compareEnd) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [self.panel addSubview:cmp];

    // thẻ chỉnh: 2 cột khi đủ rộng
    int cols = cw >= 500 ? 2 : 1;
    CGFloat kw = (cw - (cols - 1) * 8) / cols;
    int count[5] = {0};
    self.sliders = [NSMutableArray array];
    self.values = [NSMutableArray array];
    self.switches = [NSMutableArray array];
    for (int i = 0; i < ITEM_N; i++) {
        int t = kItems[i].cat + 1, n = count[t]++;
        UIView *card = [[UIK(UIView) alloc] initWithFrame:CGRectMake((n % cols) * (kw + 8), (n / cols) * 100, kw, 92)];
        card.backgroundColor = [self rgb:0x1a2436 a:0.92];
        card.layer.cornerRadius = 16;
        card.layer.borderWidth = 0.8;
        card.layer.borderColor = [[self mint:0.14] CGColor];
        [self.pages[t] addSubview:card];
        UILabel *name = [self label:@(kItems[i].title) frame:CGRectMake(14, 8, kw - 140, 30)];
        name.font = [UIK(UIFont) boldSystemFontOfSize:15];
        name.adjustsFontSizeToFitWidth = YES;
        [card addSubview:name];
        UILabel *v = [self label:@"" frame:CGRectMake(kw - 130, 8, 58, 30)];
        v.textAlignment = NSTextAlignmentRight;
        v.font = [UIK(UIFont) boldSystemFontOfSize:14];
        v.textColor = [self mint:1];
        [card addSubview:v];
        UISwitch *sw = [[UIK(UISwitch) alloc] initWithFrame:CGRectMake(kw - 62, 8, 51, 31)];
        sw.tag = i;
        sw.onTintColor = [self mint:0.85];
        sw.hidden = isnan(neutral(i));
        [sw addTarget:self action:@selector(toggleItem:) forControlEvents:UIControlEventValueChanged];
        [card addSubview:sw];
        UIButton *minus = [self buttonTitle:@"−" frame:CGRectMake(8, 44, 44, 40) action:@selector(step:)];
        UIButton *plus = [self buttonTitle:@"+" frame:CGRectMake(kw - 52, 44, 44, 40) action:@selector(step:)];
        minus.titleLabel.font = plus.titleLabel.font = [UIK(UIFont) boldSystemFontOfSize:22];
        minus.tag = -(i + 1); plus.tag = i + 1;
        [card addSubview:minus];
        [card addSubview:plus];
        UISlider *s = [[UIK(UISlider) alloc] initWithFrame:CGRectMake(60, 48, kw - 120, 32)];
        s.minimumValue = kItems[i].lo;
        s.maximumValue = kItems[i].hi;
        s.tag = i;
        s.minimumTrackTintColor = [self mint:1];
        s.maximumTrackTintColor = [UIK(UIColor) colorWithWhite:1 alpha:0.14];
        [s addTarget:self action:@selector(slideStart) forControlEvents:UIControlEventTouchDown];
        [s addTarget:self action:@selector(slide:) forControlEvents:UIControlEventValueChanged];
        [s addTarget:self action:@selector(slideEnd) forControlEvents:UIControlEventTouchUpInside | UIControlEventTouchUpOutside | UIControlEventTouchCancel];
        [card addSubview:s];
        [self.sliders addObject:s];
        [self.values addObject:v];
        [self.switches addObject:sw];
    }
    for (int t = 1; t < 5; t++) self.pages[t].contentSize = CGSizeMake(cw, ((count[t] + cols - 1) / cols) * 100);

    // trang Phong cách
    UIScrollView *home = self.pages[0];
    [home addSubview:[self section:@"BỘ CÀI SẴN" y:0 width:cw]];
    static const struct { const char *name, *sub; uint32_t a, b; } pre[] = {
        {"Tự nhiên", "dịu mắt", 0x3f7d5a, 0x1f3d34}, {"Điện ảnh", "tông Hollywood", 0x1f6f8b, 0xb5653a},
        {"Sống động", "màu tươi", 0xd9468f, 0x6a3fd0}, {"Mưa lạnh", "âm u", 0x4a6a8a, 0x1c2a3e},
        {"PC Real", "HDR, bóng", 0x8a7a5a, 0x3a3428}, {"Photoreal iOS", "chân thực tự nhiên", 0x2f8f83, 0x1a3f5c},
        {"PC Crisp", "nét nhất", 0x2563eb, 0x0f2460}, {"Giờ vàng", "nắng chiều", 0xf59e0b, 0xb0392b},
        {"Showroom", "sơn xe bóng", 0x52525b, 0x0b0b12}, {"Mộng mơ", "sáng mềm", 0xc084fc, 0xf0a6b8},
        {"Cyberpunk", "đêm neon", 0xe11d74, 0x0891b2},
        {"Đêm tự nhiên", "đèn rõ, tối sâu", 0x1e3a5f, 0x080d18},
        {"Mưa chân thực", "đường ướt, tông lạnh", 0x647f98, 0x243746},
        {"Trời âm u", "ánh sáng dịu", 0x94a3b8, 0x475569},
        {"Documentary", "màu máy ảnh thật", 0x64745f, 0x343b32},
        {"Vivid tự nhiên", "tươi nhưng không gắt", 0x65a30d, 0x1e5260},
        {"QuantV", "số từ file gốc", 0x0f766e, 0x831843},
        {"QV Hyper", "đẹp nhất, nặng", 0x7c3aed, 0x1e1033}, {"QV Ultra", "rất đẹp", 0x4f46e5, 0x14123a},
        {"QV Very High", "mặc định", 0x0f766e, 0x0b2b2a}, {"QV High", "cân bằng", 0x15803d, 0x0c2a17},
        {"QV Medium", "nhẹ hơn", 0xb45309, 0x2c1606}, {"QV Low", "mượt", 0x64748b, 0x1e293b},
        {"Siêu mượt", "nhẹ nhất, giữ mưa", 0x059669, 0x064e3b},
    };
    int pc = cw >= 500 ? 4 : 2, np = (int)(sizeof(pre) / sizeof(pre[0]));
    CGFloat pw = (cw - (pc - 1) * 8) / pc, y = 24;
    self.presetTiles = [NSMutableArray array];
    for (int i = 0; i < np; i++) {
        UIButton *b = [self tile:@(pre[i].name) sub:@(pre[i].sub) frame:CGRectMake((i % pc) * (pw + 8), y + (i / pc) * 68, pw, 60)
                            from:pre[i].a to:pre[i].b action:@selector(preset:)];
        b.tag = i + 1;
        [home addSubview:b];
        [self.presetTiles addObject:b];
    }
    y += ((np + pc - 1) / pc) * 68 + 8;
    [home addSubview:[self section:@"LẤY NÉT / XOÁ PHÔNG" y:y width:cw]];
    y += 26;
    UIButton *dofToggle = [self buttonTitle:@"Xoá phông: BẬT / TẮT" frame:CGRectMake(0, y, cw / 2 - 4, 46) action:@selector(toggleDOF:)];
    UIButton *dofApply = [self buttonTitle:@"Áp dụng ngay" frame:CGRectMake(cw / 2 + 4, y, cw / 2 - 4, 46) action:@selector(applyDOFNow:)];
    [home addSubview:dofToggle];
    [home addSubview:dofApply];
    y += 54;
    UILabel *dofNote = [self label:@"Làm mờ hậu cảnh theo depth của game; cần depth hợp lệ để hoạt động." frame:CGRectMake(4, y, cw - 8, 32)];
    dofNote.numberOfLines = 2;
    [home addSubview:dofNote];
    y += 36;

    // Hiệu ứng nhanh: tên ở dòng trên, mô tả chức năng ở dòng dưới.
    [home addSubview:[self section:@"HIỆU ỨNG NÂNG CAO  ·  CHẠM ĐỂ BẬT / TẮT" y:y width:cw]];
    y += 28;
    static const struct { const char *name, *sub; uint32_t a, b; } fx[] = {
        {"Volumetric Light Rays", "Tia nắng xuyên cảnh", 0x9a7136, 0x49351e},
        {"SSAO + GI", "Bóng tiếp xúc, ánh sáng hắt", 0x526b70, 0x26383d},
        {"Anamorphic Flare", "Lóa ngang kiểu điện ảnh", 0x4b6b9a, 0x202b49},
        {"Cinematic Bokeh", "Xoá phông, đốm sáng mềm", 0x916b91, 0x49324f},
        {"Auto Exposure", "Tự cân bằng sáng", 0x8b8050, 0x484126},
        {"Film Grain", "Hạt phim tinh tế", 0x77716a, 0x393632},
        {"Highlight Halation", "Quầng sáng mềm", 0xa45e48, 0x512e28},
        {"Chromatic Aberration", "Viền màu ở rìa ảnh", 0x72558e, 0x382b4b},
        {"Đèn gầm xe", "Hắt màu xuống đường", 0x0ea5e9, 0x3b1d6e},
        {"HDR", "Rõ vùng tối và sáng", 0x6b7f3f, 0x2d381b},
        {"Bloom", "Đèn toả sáng", 0xb08a3c, 0x4a3915},
        {"Sương mù", "Mờ xa như sáng sớm", 0x7b8794, 0x39424c},
        {"Giờ vàng", "Nắng chiều ấm", 0xd97706, 0x6e2f16},
        {"Mộng mơ", "Phủ sáng mềm", 0xa76bbf, 0x4b2a58},
        {"Bóng sơn xe", "Phản sáng gắt hơn", 0x52607a, 0x161b29},
        {"Đường ướt", "Phản chiếu như PC", 0x1d6f8f, 0x0e2433},
        {"Sấm chớp", "Loé sáng khi mưa to", 0x6366f1, 0x1e1b4b},
        {"Mờ chuyển động", "Khi xoay cam, chạy nhanh", 0x78716c, 0x292524},
    };
    int fc = cw >= 500 ? 4 : 2;
    CGFloat fw = (cw - (fc - 1) * 8) / fc;
    self.fxTiles = [NSMutableArray array];
    int nf = (int)(sizeof(fx) / sizeof(fx[0]));
    for (int i = 0; i < nf; i++) {
        UIButton *b = [self tile:@(fx[i].name) sub:@(fx[i].sub)
                           frame:CGRectMake((i % fc) * (fw + 8), y + (i / fc) * 62, fw, 56)
                            from:fx[i].a to:fx[i].b action:@selector(quickEffect:)];
        b.tag = i + 1;
        [home addSubview:b];
        [self.fxTiles addObject:b];
    }
    y += ((nf + fc - 1) / fc) * 62 + 8;
    UILabel *fxNote = [self label:@"Tia nắng là hiệu ứng screen-space; các hiệu ứng dựa trên chiều sâu cần depth hợp lệ từ game." frame:CGRectMake(4, y, cw - 8, 34)];
    fxNote.numberOfLines = 2;
    [home addSubview:fxNote];
    y += 38;

    [home addSubview:[self section:@"MÀU PHIM  (chỉnh độ đậm ở tab Màu sắc)" y:y width:cw]];
    y += 24;
    static const struct { const char *name; uint32_t a, b; } lk[] = {
        {"Gốc", 0x475569, 0x334155}, {"Teal Orange", 0x0e7490, 0xea7a2f}, {"Kodak", 0xd97706, 0x7c4a1e},
        {"Fuji", 0x10b981, 0x1e5f74}, {"Neon", 0xdb2777, 0x0ea5e9}, {"Hoài cổ", 0xb08968, 0x6b5b4d},
        {"Đen trắng", 0xd4d4d8, 0x18181b}, {"Đêm xanh", 0x1d4ed8, 0x0b1026}, {"Nắng Cali", 0xfbbf24, 0xf97373}, {"Đêm mưa", 0x0f766e, 0x831843},
    };
    int lc = cw >= 500 ? 5 : 3, nl = (int)(sizeof(lk) / sizeof(lk[0]));
    CGFloat lw = (cw - (lc - 1) * 8) / lc;
    self.lookTiles = [NSMutableArray array];
    for (int i = 0; i < nl; i++) {
        UIButton *b = [self tile:@(lk[i].name) sub:nil frame:CGRectMake((i % lc) * (lw + 8), y + (i / lc) * 56, lw, 48)
                            from:lk[i].a to:lk[i].b action:@selector(look:)];
        b.tag = i;
        [home addSubview:b];
        [self.lookTiles addObject:b];
    }
    y += ((nl + lc - 1) / lc) * 56 + 10;
    UIButton *imp = [self buttonTitle:@"Nhập file PC" frame:CGRectMake(0, y, cw / 2 - 4, 46) action:@selector(pickFile)];
    UIButton *def = [self buttonTitle:@"Mặc định" frame:CGRectMake(cw / 2 + 4, y, cw / 2 - 4, 46) action:@selector(reset)];
    [home addSubview:imp];
    [home addSubview:def];
    self.status = [self label:@"" frame:CGRectMake(4, y + 52, cw - 8, 22)];
    [home addSubview:self.status];
    home.contentSize = CGSizeMake(cw, y + 78);
    [self tab:self.tabs[0]];
    [self refresh];
}

- (void)tab:(UIButton *)b {
    for (int t = 0; t < 5; t++) {
        BOOL on = t == b.tag;
        self.pages[t].hidden = !on;
        self.tabs[t].backgroundColor = on ? [self mint:0.95] : [UIK(UIColor) colorWithWhite:1 alpha:0.06];
        [self.tabs[t] setTitleColor:on ? [UIK(UIColor) blackColor] : [UIK(UIColor) whiteColor] forState:UIControlStateNormal];
    }
}
// menu to nên lúc kéo thanh trượt / xem gốc thì làm trong suốt để thấy hình
- (void)compareStart { gCfg.enable = 0; self.panel.alpha = 0.08; }
- (void)compareEnd { gCfg.enable = self.power.on ? 1 : 0; self.panel.alpha = 0.97; }
- (void)slideStart { self.panel.alpha = 0.4; }
- (void)slideEnd { self.panel.alpha = 0.97; [self save]; }
- (void)look:(UIButton *)b {
    gCfg.lookId = (float)b.tag;
    if (gCfg.lookAmt < 0.05f) gCfg.lookAmt = 1;
    [self refresh];
    [self save];
}
- (void)status_tick {
    static uint32_t last; static CFTimeInterval at;
    CFTimeInterval now = CACurrentMediaTime();
    double fps = at > 0 ? (gFrame - last) / (now - at) : 0;
    last = gFrame; at = now;
    self.info.text = [NSString stringWithFormat:@"ENB  •  %.0f FPS", fps];
    // Chỉ đọc trạng thái nhiệt để hiển thị; tuyệt đối không can thiệp thermal throttling của iOS.
    BOOL hot = NSProcessInfo.processInfo.thermalState >= NSProcessInfoThermalStateSerious;
    self.hint.text = !self.power.on ? @"ENB đang tắt" : !gWorking ? @"ENB chưa xử lý được khung hình"
        : !gHasDepth ? @"Không có depth: bóng, tia nắng, xoá phông chưa chạy"
        : hot ? @"Máy nóng: ENB không tự hạ hiệu ứng • iOS vẫn bảo vệ nhiệt" : @"Đang chạy • PC visual suite";
}

- (NSString *)format:(int)i {
    return [NSString stringWithFormat:kItems[i].hi < 0.1f ? @"%.4f" : kItems[i].hi > 50 ? @"%.0f" : @"%.2f", *itemValue(i)];
}
- (void)show:(int)i {
    self.sliders[i].value = *itemValue(i);
    self.values[i].text = [self format:i];
    self.switches[i].on = fabsf(*itemValue(i) - neutral(i)) > 1e-5f;
}
// ô hiệu ứng nào đang bật (theo đúng thông số hiện tại, kể cả khi đổi preset)
- (BOOL)fxOn:(int)tag {
    switch (tag) {
        case 1: return gCfg.rays > 0.01f;
        case 2: return gCfg.ao > 0.01f || gCfg.gi > 0.01f;
        case 3: return gCfg.flare > 0.01f || gCfg.streak > 0.01f;
        case 4: return gCfg.dof > 0.01f || gCfg.autofocus > 0.01f;
        case 5: return gCfg.adapt > 0.01f;
        case 6: return gCfg.grain > 0.0001f;
        case 7: return gCfg.halation > 0.01f;
        case 8: return gCfg.aberration > 0.0001f;
        case 9: return gCfg.underglow > 0.01f;
        case 10: return gCfg.hdr > 0.01f;
        case 11: return gCfg.bloom > 0.001f;
        case 12: return gCfg.fog > 0.01f;
        case 13: return gCfg.golden > 0.01f;
        case 14: return gCfg.orton > 0.01f;
        case 15: return gCfg.gloss > 0.01f;
        case 16: return gCfg.wetRoad > 0.01f;
        case 17: return gCfg.lightning > 0.01f;
        case 18: return gCfg.motionBlur > 0.01f;
        default: return NO;
    }
}
- (void)refresh {
    for (UIButton *b in self.fxTiles) {
        BOOL on = [self fxOn:(int)b.tag];
        b.layer.borderWidth = on ? 3 : 0;
        b.layer.borderColor = [self mint:1].CGColor;
        b.alpha = on ? 1.0 : 0.5;
    }
    self.power.on = gCfg.enable > 0.5f;
    for (int i = 0; i < (int)self.sliders.count; i++) [self show:i];
    for (UIButton *b in self.lookTiles) {
        BOOL on = b.tag == (int)(gCfg.lookId + 0.5f);
        b.layer.borderWidth = on ? 3 : 0;
        b.layer.borderColor = [UIK(UIColor) whiteColor].CGColor;
    }
}
- (void)slide:(UISlider *)s {
    int i = (int)s.tag;
    *itemValue(i) = s.value;
    [self show:i];
}
- (void)step:(UIButton *)b {
    int i = (int)labs((long)b.tag) - 1;
    float d = (kItems[i].hi - kItems[i].lo) / 20.0f;
    *itemValue(i) = clampf(*itemValue(i) + (b.tag > 0 ? d : -d), kItems[i].lo, kItems[i].hi);
    [self show:i];
    [self save];
}
- (void)toggleItem:(UISwitch *)sw {
    int i = (int)sw.tag;
    float n = neutral(i);
    if (sw.on) *itemValue(i) = fabsf(gStash[i] - n) > 1e-5f && gStash[i] != 0 ? gStash[i] : n + (kItems[i].hi - n) * 0.4f;
    else { gStash[i] = *itemValue(i); *itemValue(i) = n; }
    self.sliders[i].value = *itemValue(i);
    self.values[i].text = [self format:i];
    [self save];
}
- (void)save {
    NSMutableString *t = [NSMutableString stringWithFormat:@"enable=%d\nfov=%.1f\n", gCfg.enable > 0.5f, gFov];
    for (int i = 0; i < ITEM_N; i++) [t appendFormat:@"%s=%.4f\n", kItems[i].key, *itemValue(i)];
    if (gMapUserX) [t appendFormat:@"mapleft=%.4f\nmapright=%.4f\n", gCfg.mapL, gCfg.mapR];
    [t appendFormat:@"maptop=%.4f\nlook=%d\n", gCfg.mapT, (int)(gCfg.lookId + 0.5f)];
    NSError *err = nil;
    if (![t writeToFile:iniPath() atomically:YES encoding:NSUTF8StringEncoding error:&err]) ENBLog(@"không lưu được enb.ini: %@", err);
    self.seen = iniDate();
}
- (void)powerChanged { gCfg.enable = self.power.on ? 1 : 0; [self save]; }
- (void)preset:(UIButton *)b {
    float on = gCfg.enable;
    gCfg = gDefault;
    applyPreset((int)b.tag);
    gCfg.enable = on;
    for (UIButton *x in self.presetTiles) { x.layer.borderWidth = x == b ? 3 : 0; x.layer.borderColor = [UIK(UIColor) whiteColor].CGColor; }
    [self refresh];
    [self save];
}
- (void)toggleDOF:(UIButton *)b {
    BOOL wasOn = gCfg.dof > 0.01f || gCfg.autofocus > 0.01f;
    if (wasOn) { gCfg.dof = 0.0f; gCfg.autofocus = 0.0f; }
    else { gCfg.dof = 0.62f; gCfg.dofStart = 28.0f; gCfg.autofocus = 0.28f; }
    b.layer.borderWidth = wasOn ? 0 : 2;
    b.layer.borderColor = [UIK(UIColor) whiteColor].CGColor;
    self.status.text = !gHasDepth ? @"Đã lưu xoá phông; hiệu ứng chỉ hiện khi game cung cấp depth." : (wasOn ? @"Đã tắt xoá phông." : @"Đã bật xoá phông theo chiều sâu.");
    [self refresh]; [self save];
}
- (void)applyDOFNow:(UIButton *)b {
    gCfg.dof = 0.78f;
    gCfg.dofStart = 24.0f;
    gCfg.autofocus = 0.42f;
    gCfg.bloom = MIN(gCfg.bloom, 0.055f);
    gCfg.halation = MIN(gCfg.halation, 0.06f);
    self.status.text = !gHasDepth ? @"Đã áp dụng; chờ depth hợp lệ để thấy xoá phông." : @"Đã áp dụng xoá phông điện ảnh ngay.";
    [self refresh]; [self save];
}
- (void)quickEffect:(UIButton *)b {
    BOOL turningOff = NO;
    switch ((int)b.tag) {
        case 1: turningOff = gCfg.rays > 0.01f; gCfg.rays = turningOff ? 0.0f : 0.85f; break;
        case 2: turningOff = gCfg.ao > 0.01f || gCfg.gi > 0.01f; gCfg.ao = turningOff ? 0.0f : 0.62f; gCfg.gi = turningOff ? 0.0f : 0.22f; break;
        case 3: turningOff = gCfg.flare > 0.01f || gCfg.streak > 0.01f; gCfg.flare = turningOff ? 0.0f : 0.55f; gCfg.streak = turningOff ? 0.0f : 0.48f; break;
        case 4: turningOff = gCfg.dof > 0.01f || gCfg.autofocus > 0.01f; gCfg.dof = turningOff ? 0.0f : 0.58f; gCfg.dofStart = 28.0f; gCfg.autofocus = turningOff ? 0.0f : 0.30f; break;
        case 5: turningOff = gCfg.adapt > 0.01f; gCfg.adapt = turningOff ? 0.0f : 0.42f; gCfg.autoExp = 1.0f; break;
        case 6: turningOff = gCfg.grain > 0.0001f; gCfg.grain = turningOff ? 0.0f : 0.008f; break;
        case 7: turningOff = gCfg.halation > 0.01f; gCfg.halation = turningOff ? 0.0f : 0.18f; break;
        case 8: turningOff = gCfg.aberration > 0.0001f; gCfg.aberration = turningOff ? 0.0f : 0.0025f; break;
        case 9: turningOff = gCfg.underglow > 0.01f; gCfg.underglow = turningOff ? 0.0f : 0.8f; break;
        case 10: turningOff = gCfg.hdr > 0.01f; gCfg.hdr = turningOff ? 0.0f : 0.3f; break;
        case 11: turningOff = gCfg.bloom > 0.001f; gCfg.bloom = turningOff ? 0.0f : 0.08f; break;
        case 12: turningOff = gCfg.fog > 0.01f; gCfg.fog = turningOff ? 0.0f : 0.2f; break;
        case 13: turningOff = gCfg.golden > 0.01f; gCfg.golden = turningOff ? 0.0f : 0.6f; break;
        case 14: turningOff = gCfg.orton > 0.01f; gCfg.orton = turningOff ? 0.0f : 0.35f; break;
        case 15: turningOff = gCfg.gloss > 0.01f; gCfg.gloss = turningOff ? 0.0f : 0.6f; break;
        case 16: turningOff = gCfg.wetRoad > 0.01f; gCfg.wetRoad = turningOff ? 0.0f : 0.8f; break;
        case 17: turningOff = gCfg.lightning > 0.01f; gCfg.lightning = turningOff ? 0.0f : 0.7f; break;
        case 18: turningOff = gCfg.motionBlur > 0.01f; gCfg.motionBlur = turningOff ? 0.0f : 0.8f; break;
        default: return;
    }
    NSArray *names = @[@"", @"Volumetric Light Rays", @"SSAO + GI", @"Anamorphic Flare", @"Cinematic Bokeh", @"Auto Exposure", @"Film Grain", @"Highlight Halation", @"Chromatic Aberration", @"Đèn gầm xe", @"HDR", @"Bloom", @"Sương mù", @"Giờ vàng", @"Mộng mơ", @"Bóng sơn xe", @"Đường ướt", @"Sấm chớp", @"Mờ chuyển động"];
    NSString *name = names[(NSUInteger)b.tag];
    if ((b.tag == 1 || b.tag == 2 || b.tag == 4) && !gHasDepth)
        self.status.text = [NSString stringWithFormat:@"%@ đã %@; cần depth hợp lệ để hiển thị đầy đủ.", name, turningOff ? @"tắt" : @"bật"];
    else
        self.status.text = [NSString stringWithFormat:@"%@ đã %@.", name, turningOff ? @"tắt" : @"bật"];
    [self refresh];
    [self save];
}

- (void)reset {
    gCfg = gDefault;
    gFov = 55.0f;
    gMapUserX = NO;
    [self refresh];
    [self save];
}
- (void)pickFile {
    UIViewController *top = self.button.window.rootViewController;
    while (top.presentedViewController) top = top.presentedViewController;
    if (!top) { self.status.text = @"Game không mở được bảng chọn file"; return; }
    UIDocumentPickerViewController *picker =
        [[UIK(UIDocumentPickerViewController) alloc] initWithDocumentTypes:@[@"public.item"] inMode:UIDocumentPickerModeImport];
    picker.delegate = self;
    [top presentViewController:picker animated:YES completion:nil];
}
- (void)documentPicker:(UIDocumentPickerViewController *)picker didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
    NSURL *url = urls.firstObject;
    NSNumber *size = nil;
    [url getResourceValue:&size forKey:NSURLFileSizeKey error:nil];
    NSData *data = url && size.unsignedLongLongValue < 2 * 1024 * 1024 ? [NSData dataWithContentsOfURL:url] : nil;
    NSString *text = data ? [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] : nil;
    if (!text && data) text = [[NSString alloc] initWithData:data encoding:NSISOLatin1StringEncoding];
    if (!text) { self.status.text = @"Không đọc được file"; return; }

    int n = 0;
    NSString *low = text.lowercaseString;
    NSString *ext = url.pathExtension.lowercaseString;
    if ([ext isEqualToString:@"fx"] || [ext isEqualToString:@"fxh"] || [low containsString:@".fx]"]) {
        text = convertFX(text, &n);
    } else if ([low containsString:@"[colorcorrection]"] || [low containsString:@"[effect]"] || [low containsString:@"[bloom]"]) {
        text = convertPC(text, &n);
    } else {
        for (NSString *line in [low componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
            NSString *k = [[line componentsSeparatedByString:@"="].firstObject stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
            if (![line containsString:@"="]) continue;
            if ([k isEqualToString:@"preset"] || [k isEqualToString:@"enable"] || [k isEqualToString:@"look"]) n++;
            for (int i = 0; i < ITEM_N; i++) if ([k isEqualToString:@(kItems[i].key)]) n++;
        }
    }
    if (n == 0) { self.status.text = @"File không có thông số dùng được"; return; }
    applyText(text);
    [self refresh];
    [self save];
    self.status.text = [NSString stringWithFormat:@"Đã nhập %d thông số", n];
}
- (void)toggle {
    self.panel.hidden = !self.panel.hidden;
    self.button.hidden = !self.panel.hidden;           // menu đang mở thì giấu nút cho khỏi che
    self.panel.alpha = 0.97;
    if (gCfg.enable < 0.5f && self.panel.hidden && self.power.on) gCfg.enable = 1;
    [self refresh];
}
- (void)drag:(UIPanGestureRecognizer *)g {
    CGPoint d = [g translationInView:self.button.superview];
    self.button.center = CGPointMake(self.button.center.x + d.x, self.button.center.y + d.y);
    [g setTranslation:CGPointMake(0, 0) inView:self.button.superview];
    if (g.state == UIGestureRecognizerStateEnded) {
        [NSUserDefaults.standardUserDefaults setFloat:self.button.center.x forKey:@"enbButtonX"];
        [NSUserDefaults.standardUserDefaults setFloat:self.button.center.y forKey:@"enbButtonY"];
    }
}

// mỗi giây: gắn menu vào cửa sổ game và đọc lại enb.ini nếu vừa được sửa bên ngoài
- (void)tick {
    NSDate *date = iniDate();
    if (date && ![date isEqualToDate:self.seen]) {
        self.seen = date;
        reloadConfig();
        if (!self.panel.hidden) [self refresh];
    }
    carConnect();
    probeCamera();
    if (self.panel && !self.panel.hidden) {
        [self status_tick];
        if (gCfg.carRain > 0) self.hint.text = carStatus();
    }
    UIWindow *win = nil;
    for (UIScene *s in ((UIApplication *)[UIK(UIApplication) sharedApplication]).connectedScenes) {
        if (![s isKindOfClass:UIK(UIWindowScene)]) continue;
        for (UIWindow *w in ((UIWindowScene *)s).windows) if (w.isKeyWindow) win = w;
    }
    if (!win) win = ((UIApplication *)[UIK(UIApplication) sharedApplication]).windows.firstObject;
    if (!win) return;
    if (self.button && (self.built.width != win.bounds.size.width || self.built.height != win.bounds.size.height)) {      // xoay máy / đổi tỉ lệ: dựng lại
        BOOL open = !self.panel.hidden;
        [self.panel removeFromSuperview]; [self.button removeFromSuperview];
        self.button = nil;
        [self buildInWindow:win];
        self.panel.hidden = !open; self.button.hidden = open;
    }
    if (!self.button) [self buildInWindow:win];
    if (self.button.superview != win) { [win addSubview:self.panel]; [win addSubview:self.button]; }
    [win bringSubviewToFront:self.panel];
    [win bringSubviewToFront:self.button];
}
@end

static ENBMenu *gMenu;
static void startMenu(void) {
    if (gMenu || !gHooked) return;
    gMenu = [ENBMenu new];
    gMenu.seen = iniDate();
    [NSTimer scheduledTimerWithTimeInterval:1.0 repeats:YES block:^(NSTimer *t) { [gMenu tick]; }];
}

__attribute__((constructor)) static void enb_init(void) {
    Class l = [CAMetalLayer class];
    swizzle(l, @selector(setFramebufferOnly:), (IMP)h_setFBO, (IMP *)&o_setFBO);
    swizzle(l, @selector(nextDrawable), (IMP)h_next, (IMP *)&o_next);
    hookBuffers();     // phải gắn sớm, trước khi game tạo bộ đệm
    // cài sau RainFX (1.5 giây) và trước SSR (3 giây): chỉnh màu sau phản chiếu, trước giọt mưa
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 9 * NSEC_PER_SEC / 4), dispatch_get_main_queue(), ^{ install(); startMenu(); });
}
