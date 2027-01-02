// ENB.m v57 QuantV Metal Native: weather LUT 3D native + preset; các pass ReShade DirectX không được giả nhận là port 1:1.
// ENB.m v56 PC Ultra Realism: SSR phản chiếu thân xe, bóng mặt trời SSDS, tán xạ khí quyển; bỏ hoàn toàn trình chỉnh cài đặt đồ hoạ game.
// ENB.m v55: nước mưa không còn bám vào trong khoang xe.
// ENB.m v54: xử lý ở độ phân giải thấp hơn rồi ghép lại (nhẹ máy), giọt mưa bám xe làm lại, khung mini map sát bản đồ, menu nhiều màu.
// ENB.m v53 Ultimate Master Edition: 13 hiệu ứng shader Metal, tìm kiếm menu, chia sẻ/copy cấu hình.
// ENB.m v53 Ultimate Master Edition (Metal/iOS; hiệu ứng screen-space, không phải DLSS phần cứng):
// ENB.m v52 DLSS 5 Max: bắt chuyển động nhỏ, dựng chi tiết đa tầng, khử răng cưa cạnh chéo, 4 nhóm vật liệu, bóng khe, sửa vùng mini map.
// ENB.m v50 Ultimate + DLSS 5 (giả lập bằng shader, không phải DLSS của NVIDIA): vũng nước, phản chiếu đường khô, đo sáng trung tâm,
//   tông theo trời, bokeh xoáy, độ sáng từng màu, nét vùng giữa, bóng tiếp xúc mềm, 3 lớp DLSS 5; bỏ mờ chuyển động.
// ENB.m v49: vệt đèn đêm, lấp lánh mặt đường, tia nắng mịn, ống kính góc rộng, bokeh lục giác; menu kính mờ mới.
// ENB.m v48: ngày / đêm / trong nhà, bầu trời & chân trời, sương mặt đất, nắng xuyên lá, sơn xe phản chiếu, ánh sáng vòm 3 hướng.
// ENB.m v47: bóng tiếp xúc, viền sáng ngược, ánh trời vùng tối, bokeh đèn, preset tối đa.
// ENB.m v46: LUT ngày / đêm, so sánh chia đôi, tốc độ, hơi nóng, VHS, chụp ảnh, 3 ô lưu, kiểu QuantV / NVE.
// ENB.m v45: độ nét / CAS / khử răng cưa mạnh hơn khi kéo cao; nạp lại đúng cài đặt đã lưu.
// ENB.m v44: thêm HDR cục bộ, tách tông, màu trời / cây / đỏ, thu nhỏ, đêm ngả xanh, giữ đỏ, truyện tranh.
// ENB.m v43: nạp LUT kiểu PC (.png dải / ô vuông, .cube).
// ENB.m v42: bớt hạt li ti khi làm nét; vùng mini map bầu dục (không còn cạnh khung); nhẹ máy hơn.
// ENB.m v41: thanh Độ nét có tác dụng tới 3.0 (trước đó kịch trần từ khoảng 1.0).
// ENB.m v40: bỏ mưa bám xe; thêm Chi tiết bề mặt, Màu sâu, Không khí xa, Đèn toả sao, preset Siêu nét.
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
// Build: -fobjc-arc -lz; frameworks Foundation UIKit Metal QuartzCore
// Chỉnh lúc đang chơi: nút ENB trên màn hình (kéo để dời chỗ), hoặc Documents/enb.ini (mỗi dòng key=value). Log: Documents/enb.log

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#include <stddef.h>
#include <stdint.h>
#import <Metal/Metal.h>
#include <simd/simd.h>
#import <QuartzCore/CAMetalLayer.h>
#import <objc/runtime.h>
#import <os/lock.h>
#include <dlfcn.h>
#include <zlib.h>
#import <objc/message.h>
#include <mach-o/dyld.h>
#include <mach/mach.h>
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
    float lookId, lookAmt, orton, gloss, golden, carRain, carAlways, carDebug, dropAmount, dropSize, dropSpeed, carLag, underglow, glowHue, wetRoad, lightning, detail, density, air, star;
    float lutAmt, localTone, splitShadow, shadowHue, splitHigh, highHue, skyColorSat, leafSat, redSat, tilt, nightBlue, colorPop, toon, split, speedFx, heat, vhs, lutDay, lutNight, lutWeatherMix, contact, rim, skyAmb, bokehLight;
    float nightContrast, nightSat, intExposure, intAO, skyZenith, horizonGlow, horizonHeight, heightFog, heightFogTop, foliageSSS, envRefl;
    float nightTrails, roadSparkle, lensDistort, bokehHex;
    float spotMeter, dryRoadRefl, weatherTint, swirlBokeh, skyLum, leafLum, warmLum, foveatedSharp, trailDecay, dlssFirefly, dlssMaterial, dlssGI, dlssTemporal, dlssSkin, dlssOpticalFlow, dlssSuperRes, dlssEdge, dlssMicroShadow;
    float carHeadlightPool, ssrtgi, skyExposure, groundContrast, nightStars, aurora, rainbow, carFocus, dashGlow, impactFx, waterDepthTint, cloudContrast, sodiumFix, underLift;
    float lumaDetail, edgeCrisp, antiRing, texClarity, charDetail;
    float dlssColorBleed, dlssPBR, dlssDepthLight, dlssCinemaTone;
    float dlssTemporalSharp, dlssDirSharp, dlssRayRecon;
    float flirMode;
    float rsCurves, rsLift, rsGain, rsDpx, rsSepia, rsMono, rsPoster, rsCrt;
    float dlssGeoSharp, dlssSubTex;
    float depthSharp, sharpenPlus, smaaEdge;
    float sunShadow, aerialDepth;
    float nearZ, farZ, tanHalfFovY, vpW, vpH, sunX, sunY, sunK, autoExp;
    uint32_t reversedZ, hasDepth, historyOK;   // historyOK: khung trước còn dùng được
    float carSync;     // chỉ CPU dùng: bù lệch vị trí xe so với camera, tính bằng số khung
    float camProbe;    // chỉ CPU dùng: dò camera của game trong bộ đệm Metal, ghi ra log
    float renderScale; // chỉ CPU dùng: tỉ lệ độ phân giải xử lý
    float perfMode;    // chỉ CPU dùng: bỏ các lớp trùng lặp, tốn máy
    float optimize;    // chỉ CPU dùng: 1 = tối ưu cho MỌI bộ màu (xử lý 66%, bỏ lớp nặng, làm nét lại trên ảnh gốc)
} ENBParams;

static ENBParams gCfg = {
    .enable = 1, .renderScale = 1.0f, .perfMode = 0.0f, .optimize = 0.0f, .carRain = 1.00f, .dropAmount = 1.00f, .dropSize = 0.60f, .dropSpeed = 0.90f, .wetRoad = 0.80f, .carLag = 0.0f, .carSync = 1.0f, .underglow = 0.0f, .glowHue = 0.55f,
    // bộ màu dịu, hơi ấm: nét vừa, vùng tối không bị đặc
    .sharpen = 1.1f, .clarity = 0.1f, .fxaa = 0.35f, .grain = 0.0f, .aberration = 0.0f,
    .exposure = 1.02f, .adapt = 0.3f, .ao = 0.4f, .aoRadius = 0.7f, .bloom = 0.06f, .rays = 0.6f, .flare = 0.12f, .streak = 0.1f,
    .filmic = 0.15f, .contrast = 1.0f, .gammaC = 1.03f, .shadows = 0.12f, .highlights = -0.1f, .saturation = 1.02f,
    .vibrance = 0.08f, .temperature = 0.08f, .tealOrange = 0.1f, .levels = 0.5f, .vignette = 0.2f,
    .red = 0.0f, .green = 0.0f, .blue = 0.0f,
    .dof = 0.0f, .dofStart = 60.0f, .fog = 0.0f, .fogStart = 80.0f, .letterbox = 0.0f,
    .mapL = 0.0f, .mapR = 0.0f, .mapT = 1.0f,
    .trailDecay = 0.5f,
    .skyExposure = 1.0f, .groundContrast = 1.0f,
    .carHeadlightPool = 0.0f, .ssrtgi = 0.0f, .nightStars = 0.0f, .aurora = 0.0f, .rainbow = 0.0f, .carFocus = 0.0f, .dashGlow = 0.0f, .impactFx = 0.0f, .waterDepthTint = 0.0f, .cloudContrast = 0.0f, .sodiumFix = 0.0f, .underLift = 0.00f,
    .lumaDetail = 0.0f, .edgeCrisp = 0.0f, .antiRing = 0.90f, .dlssEdge = 0.85f, .texClarity = 0.0f, .charDetail = 0.65f,
    .depthSharp = 0.0f, .sharpenPlus = 0.0f, .smaaEdge = 0.85f,
    .nearZ = 0.1f, .farZ = 1000.0f, .autoExp = 1, .nightContrast = 1, .nightSat = 1, .intExposure = 1, .intAO = 1, .horizonHeight = 0.2f, .lookAmt = 1,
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
        float lookId; float lookAmt; float orton; float gloss; float golden; float carRain; float carAlways; float carDebug; float dropAmount; float dropSize; float dropSpeed; float carLag; float underglow; float glowHue; float wetRoad; float lightning; float detail; float density; float air; float star;
        float lutAmt; float localTone; float splitShadow; float shadowHue; float splitHigh; float highHue; float skyColorSat; float leafSat; float redSat; float tilt; float nightBlue; float colorPop; float toon; float split; float speedFx; float heat; float vhs; float lutDay; float lutNight; float lutWeatherMix; float contact; float rim; float skyAmb; float bokehLight; float nightContrast; float nightSat; float intExposure; float intAO; float skyZenith; float horizonGlow; float horizonHeight; float heightFog; float heightFogTop; float foliageSSS; float envRefl; float nightTrails; float roadSparkle; float lensDistort; float bokehHex;
        float spotMeter; float dryRoadRefl; float weatherTint; float swirlBokeh; float skyLum; float leafLum; float warmLum; float foveatedSharp; float trailDecay; float dlssFirefly; float dlssMaterial; float dlssGI; float dlssTemporal; float dlssSkin; float dlssOpticalFlow; float dlssSuperRes; float dlssEdge; float dlssMicroShadow;
        float carHeadlightPool; float ssrtgi; float skyExposure; float groundContrast; float nightStars; float aurora; float rainbow; float carFocus; float dashGlow; float impactFx; float waterDepthTint; float cloudContrast; float sodiumFix; float underLift;
        float lumaDetail; float edgeCrisp; float antiRing; float texClarity; float charDetail;
        float dlssColorBleed; float dlssPBR; float dlssDepthLight; float dlssCinemaTone;
        float dlssTemporalSharp; float dlssDirSharp; float dlssRayRecon;
        float flirMode;
        float rsCurves; float rsLift; float rsGain; float rsDpx; float rsSepia; float rsMono; float rsPoster; float rsCrt;
        float dlssGeoSharp; float dlssSubTex;
        float depthSharp; float sharpenPlus; float smaaEdge;
        float sunShadow; float aerialDepth;
        float nearZ; float farZ; float tanHalfFovY; float vpW; float vpH; float sunX; float sunY; float sunK; float autoExp;
        uint reversedZ; uint hasDepth; uint historyOK;
    };
    constexpr sampler smp(coord::normalized, address::clamp_to_edge, filter::linear, mip_filter::linear);

    float luma(float3 c) { return dot(c, float3(0.2126f, 0.7152f, 0.0722f)); }
    float depthHudMask(float2 uv, constant Params &p);
    float rawRead(depth2d<float, access::read> d, float2 uv, constant Params &p) {
        float2 vp = float2(p.vpW, p.vpH);
        return d.read(uint2(clamp(uv * vp, float2(0.0f), vp - 1.0f)));
    }
    // Game ghi đè depth trong ô quanh mini map: nội suy từ hai bên ô cùng hàng (không để trống, tránh lộ khung).
    float rawDepth(depth2d<float, access::read> d, float2 uv, constant Params &p) {
        float wide = 1290.0f * p.vpW / p.vpH;
        float2 at = float2(uv.x * wide, uv.y * 1290.0f);
        if (p.mapL > -0.5f && at.y > 1006.0f && at.x > 172.0f && at.x < 800.0f) {
            // mặt đường là mặt phẳng nên depth thô biến đổi đều theo chiều dọc: kéo tiếp từ 2 điểm ngay trên ô
            float za = rawRead(d, float2(uv.x, 940.0f / 1290.0f), p);
            float zb = rawRead(d, float2(uv.x, 1000.0f / 1290.0f), p);
            float step = (p.reversedZ != 0u) ? max(zb - za, 0.0f) : min(zb - za, 0.0f);
            if (fabs(step) > 0.25f * fabs((p.reversedZ != 0u) ? zb : 1.0f - zb)) step = 0.0f;   // mép vật thể: giữ nguyên độ sâu
            float vert = clamp(zb + step * (at.y - 1000.0f) / 60.0f, 0.0f, 1.0f);
            float zl = rawRead(d, float2(166.0f / wide, uv.y), p);
            float zr = rawRead(d, float2(808.0f / wide, uv.y), p);
            float horz = mix(zl, zr, saturate((at.x - 166.0f) / 642.0f));
            float raw = rawRead(d, uv, p);
            // lấy trung vị: depth thật còn tốt thì giữ (không lộ mép ô), bị HUD ghi đè thì dùng số ước lượng
            return max(min(raw, vert), min(max(raw, vert), horz));
        }
        return rawRead(d, uv, p);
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

    float mapFade(float2 uv, constant Params &p);

    // Vùng depth bị game xoá quanh HUD mini map lớn hơn phần bản đồ nhìn thấy.
    // Mặt nạ này CHỈ dùng cho hiệu ứng cần depth; không chặn màu/nét 2D.
    float depthHudMask(float2 uv, constant Params &p) {
        return 0.0f;   // depth vùng này đã được nội suy trong rawDepth, không cần chặn hiệu ứng nữa
    }
    bool depthSampleValid(float2 uv, constant Params &p) {
        return all(uv >= float2(0.0f)) && all(uv <= float2(1.0f)) && depthHudMask(uv, p) <= 0.001f;
    }

    // SSAO: điểm xung quanh nhô lên trên mặt đang xét thì che bớt ánh sáng
    float4 occlusion(depth2d<float, access::read> dep, texture2d<float, access::sample> src, float2 uv, float spin, float aspect, constant Params &p) {
        if (depthHudMask(uv, p) > 0.001f) return float4(0.0f);
        float z = rawDepth(dep, uv, p);
        if (isSky(z, p)) return float4(0.0f);
        float3 P = posAt(dep, uv, aspect, p);
        float L = -P.z;
        if (L > 60.0f) return float4(0.0f);
        float2 e = 1.5f / float2(p.vpW, p.vpH);
        float2 ur = uv + float2(e.x, 0.0f), ul = uv - float2(e.x, 0.0f);
        float2 ud = uv + float2(0.0f, e.y), uu = uv - float2(0.0f, e.y);
        if (!depthSampleValid(ur, p) || !depthSampleValid(ul, p) || !depthSampleValid(ud, p) || !depthSampleValid(uu, p)) return float4(0.0f);
        float3 r = posAt(dep, ur, aspect, p) - P;
        float3 l = P - posAt(dep, ul, aspect, p);
        float3 d = posAt(dep, ud, aspect, p) - P;
        float3 u = P - posAt(dep, uu, aspect, p);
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
            float2 at = uv + float2(cos(ang) / aspect, sin(ang)) * (rad * t);
            if (!depthSampleValid(at, p)) continue;
            float3 v = posAt(dep, at, aspect, p) - P;
            float len = length(v);
            float w = max(dot(N, v) / (len + 1e-4f) - 0.12f, 0.0f) * (1.0f - smoothstep(p.aoRadius, p.aoRadius * 2.0f, len));
            sum += w;
            if (p.gi > 0.0f) bounce += src.sample(smp, at, level(3.0f)).rgb * w;
        }
        float fade = 1.0f - smoothstep(30.0f, 60.0f, L);
        return float4(bounce * (0.25f * fade), saturate(sum * 0.25f) * fade);
    }

// Bảo vệ mini map khỏi các lớp hậu kỳ để không tạo khung chữ nhật quanh HUD.
float mapFade(float2 uv, constant Params &p) {
    if (p.mapL < -0.5f) return 0.0f;   // bản đồ đang ẩn: xử lý cả màn hình
    // Vung bao ve rong hon khung minimap that, co feather de tranh lo vien hinh chu nhat.
    // He toa do chuan 2796x1290; mo rong ca trai/phai/phia tren va lam mem 18px.
    float2 at = float2(uv.x * p.vpW / p.vpH, uv.y) * 1290.0f;
    float2 lo = float2(250.0f, 1090.0f);
    float2 hi = float2(555.0f, 1290.0f);
    float2 outside = max(max(lo - at, at - hi), float2(0.0f));
    return 1.0f - smoothstep(0.0f, 70.0f, length(outside));   // chuyển rất mềm, không thấy mép
}

// Toạ độ HUD: đổi uv sang "điểm chuẩn" theo chiều cao 1290. HUD co theo chiều cao màn hình,
// nên đúng với mọi độ phân giải, mọi mức frame scaling và mọi tỉ lệ ngang.
float2 hudPos(float2 uv, float aspect) { return float2(uv.x * aspect, uv.y) * 1290.0f; }
// góc mini map: hình gốc + chỉnh màu (xem bước cuối). Viền ôm sát bản đồ và thanh máu / giáp
float mapCore(float2 uv, float aspect) {
    return 0.0f;
}
float hudCalm(float2 uv) { return 0.0f; }

    float bayer4(uint2 g) {
        uint2 a = g & 1u; uint2 b = (g >> 1) & 1u;
        return float(((a.x ^ a.y) * 2u + a.y) * 4u + (b.x ^ b.y) * 2u + b.y) / 16.0f;
    }
    // xoá phông kiểu ống kính: lấy mẫu hình đĩa, đốm sáng nổi thành bokeh
    float3 discBlur(texture2d<float, access::sample> src, float2 uv, float2 rad, float lod, float swirl) {
        float3 sum = float3(0.0f); float ws = 0.0f;
        // Petzval: càng xa tâm, đốm càng kéo dài theo vòng tròn và xoay nhẹ
        float aspect = float(src.get_width()) / float(src.get_height());
        float2 fromC = (uv - float2(0.5f)) * float2(aspect, 1.0f);
        float dc = length(uv - float2(0.5f));
        float k = swirl * smoothstep(0.08f, 0.6f, dc);
        float2 radial = fromC / max(length(fromC), 1e-4f);
        float2 tang = float2(-radial.y, radial.x);
        for (int i = 0; i < 14; ++i) {
            float r = sqrt((float(i) + 0.5f) / 14.0f);
            float a = float(i) * 2.39996f;
            float2 dv = float2(cos(a), sin(a));
            if (k > 0.001f) {
                a += k * dc * 1.6f;
                dv = tang * (cos(a) * (1.0f + 0.9f * k)) + radial * (sin(a) * (1.0f - 0.65f * k));
            }
            float3 s = src.sample(smp, uv + dv * rad * r, level(lod)).rgb;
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
        else if (id >= 10 && id <= 13) {
            // 10 trong trẻo, 11 ấm áp, 12 điện ảnh, 13 đêm sâu. Chung: tương phản chữ S mềm, giữ vùng chói,
            // cỏ cây bớt gắt, chỉ đẩy màu ở chỗ còn nhạt (chỗ đã rực không cháy thêm).
            float k = id == 12 ? 0.34f : (id == 13 ? 0.28f : (id == 11 ? 0.20f : 0.16f));
            c = mix(c, c * c * (3.0f - 2.0f * c), k);
            float3 over = max(c - 0.72f, float3(0.0f));
            c -= over * over * 0.55f;
            float l2 = luma(c);
            float sh = 1.0f - smoothstep(0.05f, 0.50f, l2);
            float hl = smoothstep(0.45f, 0.95f, l2);
            float leaf = saturate((c.g - max(c.r, c.b)) * 5.0f);
            c = mix(c, c * float3(1.06f, 0.94f, 0.92f), leaf);
            if (id == 10)      { c = (c + float3(0.012f) * sh) * float3(1.0f, 1.0f, 1.015f); }
            else if (id == 11) { c *= mix(float3(1.02f, 1.0f, 0.97f), float3(1.07f, 1.01f, 0.91f), hl); }
            else if (id == 12) { c *= mix(float3(1.0f), float3(1.07f, 1.0f, 0.90f), hl);
                                 c *= mix(float3(1.0f), float3(0.88f, 1.02f, 1.10f), sh); }
            else               { c *= mix(float3(1.0f), float3(0.90f, 0.97f, 1.12f), sh);
                                 c *= mix(float3(1.0f), float3(1.05f, 1.0f, 0.93f), hl); }
            float mx = max(c.r, max(c.g, c.b));
            float sat = (mx - min(c.r, min(c.g, c.b))) / max(mx, 1e-3f);
            float vib = id == 10 ? 0.22f : (id == 11 ? 0.18f : (id == 12 ? 0.08f : 0.12f));
            c = mix(float3(luma(c)), c, 1.0f + vib * (1.0f - sat) - (id == 12 ? 0.06f : 0.0f));
        }
        else if (id == 14) {   // Đời thực đậm: tối hơn, màu dày, đen sâu nhưng còn chi tiết, trời không cháy
            c = pow(max(c, float3(0.0f)), float3(1.24f));
            c = mix(c, c * c * (3.0f - 2.0f * c), 0.20f);
            float3 over = max(c - 0.62f, float3(0.0f));
            c -= over * over * 0.70f;
            float l2 = luma(c);
            float leaf = saturate((c.g - max(c.r, c.b)) * 5.0f);
            c = mix(c, c * float3(1.04f, 0.90f, 0.90f), leaf);
            c += float3(0.004f, 0.006f, 0.010f) * (1.0f - smoothstep(0.0f, 0.25f, l2));
            c *= mix(float3(1.0f), float3(1.04f, 1.0f, 0.95f), smoothstep(0.40f, 0.90f, l2));
            float mx = max(c.r, max(c.g, c.b));
            float sat = (mx - min(c.r, min(c.g, c.b))) / max(mx, 1e-3f);
            c = mix(float3(luma(c)), c, 1.04f + 0.14f * (1.0f - sat));
        }
        else if (id == 15) {   // Chân thực đậm chuẩn: đen chắc, màu sơn sâu, giữ nguyên sắc độ thật
            c = pow(max(c, float3(0.0f)), float3(1.12f));
            c = mix(c, c * c * (3.0f - 2.0f * c), 0.18f);
            float3 over = max(c - 0.72f, float3(0.0f));
            c -= over * over * 0.45f;
            float l2 = luma(c);
            float leaf = saturate((c.g - max(c.r, c.b)) * 5.0f);
            c = mix(c, c * float3(1.03f, 0.92f, 0.92f), leaf);
            float mx = max(c.r, max(c.g, c.b));
            float sat = (mx - min(c.r, min(c.g, c.b))) / max(mx, 1e-3f);
            c = mix(float3(l2), c, 1.08f + 0.16f * (1.0f - sat));
        }
        else if (id >= 16 && id <= 20) {   // bộ màu phim đậm: 16 chân thực, 17 trầm, 18 lạnh, 19 ấm, 20 chiếu rạp
            float gm = id == 16 ? 1.06f : (id == 17 ? 1.12f : (id == 18 ? 1.14f : (id == 19 ? 1.10f : (1.12f))));
            float st = id == 16 ? 0.90f : (id == 17 ? 0.88f : (id == 18 ? 0.84f : (id == 19 ? 0.94f : (0.92f))));
            float3 sh = id == 16 ? float3(1.000f, 1.000f, 1.000f) : (id == 17 ? float3(1.000f, 1.000f, 1.000f) : (id == 18 ? float3(0.920f, 1.000f, 1.080f) : (id == 19 ? float3(1.030f, 1.000f, 0.940f) : (float3(0.880f, 1.030f, 1.090f)))));
            float3 hl = id == 16 ? float3(1.035f, 1.005f, 0.955f) : (id == 17 ? float3(1.020f, 1.000f, 0.970f) : (id == 18 ? float3(0.970f, 1.000f, 1.030f) : (id == 19 ? float3(1.080f, 1.010f, 0.890f) : (float3(1.090f, 1.000f, 0.890f)))));
            float ks = id == 16 ? 0.16f : (id == 20 ? 0.24f : 0.22f);
            c = pow(max(c, float3(0.0f)), float3(gm));
            c = mix(c, c * c * (3.0f - 2.0f * c), ks);
            float3 over = max(c - 0.66f, float3(0.0f));
            c -= over * over * 0.65f;
            float l2 = luma(c);
            float sky = saturate((c.b - max(c.r, c.g)) * 3.0f);
            c = mix(float3(l2), c, st - 0.12f * sky);                  // trời xanh bớt gắt
            c *= mix(sh, hl, smoothstep(0.10f, 0.70f, l2) * (1.0f - 0.6f * sky));
        }
        return saturate(c);
    }
    // game vẽ bóng/kính bằng lưới chấm 2x2; làm nét sẽ khuếch đại thành sạn khắp màn hình
    kernel void enb_dedot(texture2d<float, access::read>  raw [[texture(0)]],
                          texture2d<float, access::write> out [[texture(1)]],
                          uint2 gid [[thread_position_in_grid]])
    {
        int2 size = int2(raw.get_width(), raw.get_height());
        if (int(gid.x) >= size.x || int(gid.y) >= size.y) return;
        int2 g = int2(int(gid.x), int(gid.y));
        float4 m = raw.read(gid);
        if (g.x < 2 || g.y < 2 || g.x >= size.x - 2 || g.y >= size.y - 2) { out.write(m, gid); return; }
        float3 third = float3(0.333f);
        float3 sum = m.rgb * 4.0f;                       // lọc 3x3 kiểu lều: triệt đúng các lưới lặp 2 điểm
        for (int i = -1; i <= 1; ++i) for (int j = -1; j <= 1; ++j) {
            if (i == 0 && j == 0) continue;
            sum += raw.read(uint2(g + int2(i, j))).rgb * ((i == 0 || j == 0) ? 2.0f : 1.0f);
        }
        float3 tent = sum / 16.0f;
        float dev = dot(abs(m.rgb - tent), third);
        if (dev > 0.006f && dev < 0.26f) {
            float ne = 0.25f * (dot(abs(m.rgb - raw.read(uint2(g + int2(-1, 0))).rgb), third) + dot(abs(m.rgb - raw.read(uint2(g + int2(1, 0))).rgb), third) +
                                dot(abs(m.rgb - raw.read(uint2(g + int2(0, -1))).rgb), third) + dot(abs(m.rgb - raw.read(uint2(g + int2(0, 1))).rgb), third));
            float low1 = 9.0f, low2 = 9.0f;              // hai điểm cách 2 pixel giống nó nhất
            for (int i = -1; i <= 1; ++i) for (int j = -1; j <= 1; ++j) {
                if (i == 0 && j == 0) continue;
                float d = dot(abs(m.rgb - raw.read(uint2(g + int2(i * 2, j * 2))).rgb), third);
                if (d < low1) { low2 = low1; low1 = d; } else if (d < low2) low2 = d;
            }
            float again = 0.5f * (low1 + low2);
            float k = smoothstep(0.006f, 0.016f, dev) * (1.0f - smoothstep(0.45f, 0.85f, again / max(ne, 1e-4f))) *
                      (1.0f - smoothstep(0.16f, 0.26f, dev));
            m.rgb = mix(m.rgb, tent, k);
        }
        out.write(m, gid);
    }
    kernel void enb_down(texture2d<float, access::sample> raw [[texture(0)]],
                         texture2d<float, access::write>  out [[texture(1)]],
                         uint2 gid [[thread_position_in_grid]])
    {
        if (gid.x >= out.get_width() || gid.y >= out.get_height()) return;
        float2 px = 1.0f / float2(out.get_width(), out.get_height());
        float2 uv = (float2(gid) + 0.5f) * px;
        float2 o = px * 0.25f;
        float4 s = raw.sample(smp, uv + o, level(0.0f)) + raw.sample(smp, uv - o, level(0.0f))
                 + raw.sample(smp, uv + float2(o.x, -o.y), level(0.0f)) + raw.sample(smp, uv - float2(o.x, -o.y), level(0.0f));
        out.write(s * 0.25f, gid);
    }
    // ghép: ảnh gốc đủ nét + phần ENB đã thay đổi (tính ở độ phân giải thấp). Mini map giữ nguyên bản gốc.
    kernel void enb_apply(texture2d<float, access::read>   raw  [[texture(0)]],
                          texture2d<float, access::sample> proc [[texture(1)]],
                          texture2d<float, access::sample> base [[texture(2)]],
                          texture2d<float, access::write>  dst  [[texture(3)]],
                          constant float3 &info       [[buffer(0)]],
                          uint2 gid [[thread_position_in_grid]])
    {
        if (gid.x >= dst.get_width() || gid.y >= dst.get_height()) return;
        float2 size = float2(dst.get_width(), dst.get_height());
        float2 uv = (float2(gid) + 0.5f) / size;
        float4 r = raw.read(gid);
        float2 at = float2(uv.x * size.x / size.y, uv.y) * 1290.0f;
        float2 outside = max(max(float2(250.0f, 1060.0f) - at, at - float2(575.0f, 1290.0f)), float2(0.0f));
        float letterbox = info.x;
        bool mapOff = info.y > 0.5f;
        float w = mapOff ? 1.0f : smoothstep(0.0f, 3.0f, length(outside));
        float3 delta = proc.sample(smp, uv, level(0.0f)).rgb - base.sample(smp, uv, level(0.0f)).rgb;
        // Ô depth quanh mini map bị game ghi đè: không dùng kết quả tính trong ô, mượn phần chỉnh màu
        // của các điểm ngay ngoài mép trái / phải / trên để không còn lộ khung.
        if (!mapOff && w > 0.0f && at.x > 172.0f && at.x < 800.0f && at.y > 1006.0f) {
            float k = 1290.0f;
            float wide = k * size.x / size.y;
            float3 dL = float3(0.0f), dR = float3(0.0f), dT = float3(0.0f);
            for (int i = -3; i <= 3; ++i) {
                float o = float(i) * 9.0f;
                float2 qL = float2(166.0f / wide, (at.y + o) / k);
                float2 qR = float2(806.0f / wide, (at.y + o) / k);
                float2 qT = float2((at.x + o) / wide, 998.0f / k);
                dL += proc.sample(smp, qL, level(0.0f)).rgb - base.sample(smp, qL, level(0.0f)).rgb;
                dR += proc.sample(smp, qR, level(0.0f)).rgb - base.sample(smp, qR, level(0.0f)).rgb;
                dT += proc.sample(smp, qT, level(0.0f)).rgb - base.sample(smp, qT, level(0.0f)).rgb;
            }
            float wl = 1.0f / (at.x - 171.0f), wr = 1.0f / (801.0f - at.x), wt = 1.0f / (at.y - 1005.0f);
            wl *= wl; wr *= wr; wt *= wt;
            delta = (dL * wl + dR * wr + dT * wt) / (7.0f * (wl + wr + wt));
        }
        float3 c = saturate(r.rgb + delta * w);
        if (info.z > 0.001f && w > 0.0f) {   // làm nét trên ảnh gốc đủ điểm ảnh: xử lý ENB ở độ phân giải thấp vẫn không mờ
            uint2 hiP = uint2(dst.get_width() - 1u, dst.get_height() - 1u);
            float3 a = raw.read(uint2(gid.x, max(gid.y, 1u) - 1u)).rgb;
            float3 b = raw.read(min(gid + uint2(0u, 1u), hiP)).rgb;
            float3 l = raw.read(uint2(max(gid.x, 1u) - 1u, gid.y)).rgb;
            float3 e = raw.read(min(gid + uint2(1u, 0u), hiP)).rgb;
            float3 mn = min(r.rgb, min(min(a, b), min(l, e)));
            float3 mx = max(r.rgb, max(max(a, b), max(l, e)));
            float3 d = (r.rgb - (a + b + l + e) * 0.25f) * info.z;
            d *= 1.0f - smoothstep(0.25f, 0.60f, mx - mn);                 // cạnh đã gắt thì thôi, tránh viền trắng
            c = saturate(c + clamp(d, mn - r.rgb - 0.02f, mx - r.rgb + 0.02f) * w);
        }
        if (uv.y < letterbox || uv.y > 1.0f - letterbox) c = float3(0.0f);
        dst.write(float4(c, r.a), gid);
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
        uint bx = gid.x & 3u, by = gid.y & 3u;
        float bayer = float((((bx ^ by) & 1u) << 3) | ((by & 1u) << 2) | (((bx ^ by) & 2u)) | ((by & 2u) >> 1)) / 16.0f;
        float4 o = float4(0.0f);
        if (p.hasDepth != 0u && (p.ao > 0.0f || p.gi > 0.0f || p.dlssGI > 0.001f)) o = occlusion(dep, src, uv, n * 6.2831853f, p.vpW / p.vpH, p);
        float acc = 0.0f;
        if (p.hasDepth != 0u && depthSampleValid(uv, p) && p.rays > 0.0f && p.sunK > 0.01f) {
            float2 toSun = float2(p.sunX, p.sunY) - uv;
            float w = 1.0f;
            for (int i = 0; i < 14; ++i) {
                float2 s = uv + toSun * ((float(i) + bayer + 0.03f) / 14.0f);
                if (depthSampleValid(s, p) && isSky(rawDepth(dep, s, p), p)) acc += w * saturate((luma(src.sample(smp, s, level(3.0f)).rgb) - 0.7f) * 3.0f);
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
    struct Car { float4 cam; float4 info; float4 rain; float4 up; float4 motion; float4 wx; float4 wy; float4 sea; Box box[16]; float4 ped[8]; };

    // điểm W (toạ độ camera) có nằm trên thân xe không
    bool onCarBody(float3 W, constant Car &car) {
        int n = min(int(car.info.x), 16);
        float4 P1 = float4(W, 1.0f);
        for (int i = 0; i < n; ++i) {
            float3 q3 = float3(dot(car.box[i].r0, P1), dot(car.box[i].r1, P1), dot(car.box[i].r2, P1));
            float3 lo = q3 - car.box[i].bmin.xyz, hi = car.box[i].bmax.xyz - q3;
            if (min(lo.x, lo.y) > 0.0f && min(hi.x, min(hi.y, hi.z)) > 0.0f && lo.z > 0.14f) return true;
        }
        return false;
    }
    // 1 = mặt đường ở dưới gầm hoặc sát thân xe: không vẽ phản chiếu ở đó (tránh in gầm xe thành mảng răng cưa)
    float underCar(float3 W, constant Car &car) {
        int n = min(int(car.info.x), 8);
        float4 P1 = float4(W, 1.0f);
        float u = 0.0f;
        for (int i = 0; i < n; ++i) {
            float3 q3 = float3(dot(car.box[i].r0, P1), dot(car.box[i].r1, P1), dot(car.box[i].r2, P1));
            float2 mid = (car.box[i].bmin.xy + car.box[i].bmax.xy) * 0.5f;
            float2 ext = (car.box[i].bmax.xy - car.box[i].bmin.xy) * 0.5f;
            float2 away = max(abs(q3.xy - mid) - (ext - float2(0.15f)), float2(0.0f));
            float low = 1.0f - smoothstep(car.box[i].bmin.z + 0.20f, car.box[i].bmin.z + 0.45f, q3.z);
            u = max(u, (1.0f - smoothstep(0.00f, 0.12f, length(away))) * low);
        }
        return u;
    }
    float hash21(float2 i) {
        uint2 u = uint2(int2(i));
        uint h = u.x * 1597334677u ^ u.y * 3812015801u;
        h *= 1597334677u;
        return float(h >> 8) * (1.0f / 16777216.0f);
    }
    float vnoise(float2 x) {
        float2 i = floor(x), f = fract(x);
        f = f * f * (3.0f - 2.0f * f);
        return mix(mix(hash21(i), hash21(i + float2(1.0f, 0.0f)), f.x),
                   mix(hash21(i + float2(0.0f, 1.0f)), hash21(i + float2(1.0f, 1.0f)), f.x), f.y);
    }

    float3 posCar(depth2d<float, access::read> d, float2 uv, float aspect, constant Params &p, constant Car &car) {
        float z = rawDepth(d, uv, p);
        float zz = (p.reversedZ != 0u) ? (1.0f - z) : z;
        float L = (car.cam.y * car.cam.z) / max(car.cam.z - zz * (car.cam.z - car.cam.y), 1e-5f);
        float2 n = float2(uv.x * 2.0f - 1.0f, 1.0f - uv.y * 2.0f);
        return float3(n.x * car.cam.x * aspect * L, n.y * car.cam.x * L, -L);
    }

    // QuantV-compatible independent MSL stages. These functions are called by
    // the live enb kernel below (not dead/reference-only shader entry points).
    float3 qv_lut_pass_weather(float3 c, texture3d<float, access::sample> lutA,
                               texture3d<float, access::sample> lutB,
                               constant Params &p, bool enabled) {
        if (!enabled || p.lutAmt <= 0.0001f) return c;
        float3 u = saturate(c);
        float na = float(max(lutA.get_width(), 2u));
        float nb = float(max(lutB.get_width(), 2u));
        float3 a = lutA.sample(smp, u * ((na - 1.0f) / na) + 0.5f / na).rgb;
        float3 b = lutB.sample(smp, u * ((nb - 1.0f) / nb) + 0.5f / nb).rgb;
        return mix(c, mix(a, b, saturate(p.lutWeatherMix)), saturate(p.lutAmt));
    }
    float3 qv_lut_pass_interior(float3 c, texture3d<float, access::sample> lutA,
                                texture3d<float, access::sample> lutB,
                                constant Params &p, bool enabled) {
        if (!enabled) return c;
        float3 u = saturate(c);
        float n = float(max(lutA.get_width(), 2u));
        float3 interior = lutA.sample(smp, u * ((n - 1.0f) / n) + 0.5f / n).rgb;
        float blend = saturate(p.intExposure - 1.0f) * 0.35f;
        return mix(c, interior, blend * saturate(p.lutAmt));
    }
    float3 qv_color_pass_balance(float3 c, constant Params &p, bool enabled) {
        if (!enabled) return c;
        float3 warm = c * float3(1.035f, 1.0f, 0.965f);
        float y = luma(c);
        float3 sat = y + (warm - y) * (1.0f + 0.08f * p.vibrance);
        return mix(c, sat, 0.28f);
    }
    float3 qv_color_pass_curves(float3 c, bool enabled) {
        if (!enabled) return c;
        float3 x = saturate(c);
        float3 curve = x * x * (3.0f - 2.0f * x);
        return mix(c, curve, 0.16f);
    }
    float3 qv_color_pass_tonemap(float3 c, bool enabled) {
        if (!enabled) return c;
        float3 x = max(c, float3(0.0f));
        float3 aces = (x * (2.51f * x + 0.03f)) / (x * (2.43f * x + 0.59f) + 0.14f);
        return mix(c, saturate(aces), 0.20f);
    }
    float3 qv_color_pass_bloom(float3 c, texture2d<float, access::sample> src,
                               float2 uv, float2 px, float amount, bool enabled) {
        if (!enabled || amount <= 0.001f) return c;
        float3 b0 = src.sample(smp, uv, level(2.0f)).rgb;
        float3 b1 = src.sample(smp, uv, level(4.0f)).rgb;
        float3 b2 = src.sample(smp, uv, level(6.0f)).rgb;
        float3 glow = (b0 * 0.50f + b1 * 0.32f + b2 * 0.18f);
        glow *= smoothstep(0.48f, 0.92f, luma(glow));
        return c + glow * min(amount, 1.5f) * 0.11f;
    }
    float3 qv_color_pass_lighting(float3 c, constant Params &p, bool enabled) {
        if (!enabled) return c;
        float y = max(luma(c), 1.0e-4f);
        float3 local = (c - 0.18f) * 1.035f + 0.18f;
        float exposure = clamp(p.exposure * 0.98f, 0.85f, 1.15f);
        return mix(c, max(local * exposure, float3(0.0f)), 0.22f);
    }
    float3 qv_color_pass_dirt(float3 c, texture2d<float, access::sample> dirtA,
                              texture2d<float, access::sample> dirtB,
                              float2 uv, float strength, bool enabled) {
        if (!enabled || strength <= 0.001f) return c;
        float2 centered = (uv - 0.5f) * float2(1.0f, 1.0f);
        float4 d0 = dirtA.sample(smp, uv);
        float4 d1 = dirtB.sample(smp, uv * 0.73f + 0.135f);
        float mask = saturate(max(d0.r, d0.a) * 0.55f + max(d1.r, d1.a) * 0.45f);
        float radial = 1.0f - smoothstep(0.20f, 0.95f, length(centered));
        return c + c * mask * radial * min(strength, 1.0f) * 0.035f;
    }
    float3 qv_color_pass_distortion(float3 c, texture2d<float, access::sample> dxTex,
                                    texture2d<float, access::sample> auxA,
                                    texture2d<float, access::sample> auxB,
                                    texture2d<float, access::sample> src,
                                    float2 uv, float2 px, float strength, bool enabled) {
        if (!enabled || strength <= 0.001f) return c;
        float2 noise = dxTex.sample(smp, uv * 1.7f).rg - 0.5f;
        float2 a = auxA.sample(smp, uv * 0.61f).rg - 0.5f;
        float2 b = auxB.sample(smp, uv * 1.31f).rg - 0.5f;
        float2 off = (noise * 0.55f + a * 0.25f + b * 0.20f) * px * (2.0f * strength);
        float3 warped = src.sample(smp, clamp(uv + off, float2(0.001f), float2(0.999f))).rgb;
        return mix(c, warped, min(strength * 0.08f, 0.08f));
    }
    float3 qv_post_pass_colAA(float3 c, texture2d<float, access::sample> src,
                              float2 uv, float2 px, bool enabled) {
        if (!enabled) return c;
        float3 n = src.sample(smp, uv + float2(0.0f, -px.y)).rgb;
        float3 s = src.sample(smp, uv + float2(0.0f,  px.y)).rgb;
        float3 e = src.sample(smp, uv + float2( px.x, 0.0f)).rgb;
        float3 w = src.sample(smp, uv + float2(-px.x, 0.0f)).rgb;
        float range = max(max(luma(n), luma(s)), max(luma(e), luma(w))) -
                      min(min(luma(n), luma(s)), min(luma(e), luma(w)));
        return mix(c, (n + s + e + w) * 0.25f, smoothstep(0.035f, 0.16f, range) * 0.18f);
    }
    float3 qv_post_pass_fxaa(float3 c, texture2d<float, access::sample> src,
                             float2 uv, float2 px, float strength, bool enabled) {
        if (!enabled || strength <= 0.001f) return c;
        float3 nw = src.sample(smp, uv + px * float2(-1.0f, -1.0f)).rgb;
        float3 ne = src.sample(smp, uv + px * float2( 1.0f, -1.0f)).rgb;
        float3 sw = src.sample(smp, uv + px * float2(-1.0f,  1.0f)).rgb;
        float3 se = src.sample(smp, uv + px * float2( 1.0f,  1.0f)).rgb;
        float range = max(max(luma(nw), luma(ne)), max(luma(sw), luma(se))) -
                      min(min(luma(nw), luma(ne)), min(luma(sw), luma(se)));
        float3 edge = (nw + ne + sw + se) * 0.25f;
        return mix(c, edge, smoothstep(0.045f, 0.20f, range) * saturate(strength) * 0.32f);
    }
    float3 qv_post_pass_cas(float3 c, texture2d<float, access::sample> src,
                            float2 uv, float2 px, float strength, bool enabled) {
        if (!enabled || strength <= 0.001f) return c;
        float3 n = src.sample(smp, uv + float2(0.0f, -px.y)).rgb;
        float3 s = src.sample(smp, uv + float2(0.0f,  px.y)).rgb;
        float3 e = src.sample(smp, uv + float2( px.x, 0.0f)).rgb;
        float3 w = src.sample(smp, uv + float2(-px.x, 0.0f)).rgb;
        float3 mn = min(c, min(min(n, s), min(e, w)));
        float3 mx = max(c, max(max(n, s), max(e, w)));
        float3 detail = c - (n + s + e + w) * 0.25f;
        float3 limit = min(c - mn, mx - c);
        float3 sharpened = c + detail * min(strength, 1.0f) * 0.55f;
        return clamp(sharpened, mn - limit * 0.15f, mx + limit * 0.15f);
    }
    float qv_dof_pass_coc(depth2d<float, access::read> dep, float2 uv,
                          constant Params &p, bool enabled) {
        if (!enabled || p.dof <= 0.001f) return 0.0f;
        float raw = rawDepth(dep, uv, p);
        if (isSky(raw, p)) return 0.0f;
        float z = linDepth(raw, p);
        float focus = max(p.dofStart, 0.1f);
        return saturate(abs(z - focus) / max(focus, 1.0f) * p.dof * 0.22f);
    }
    float3 qv_dof_pass_bokeh(float3 c, texture2d<float, access::sample> src,
                             float2 uv, float2 px, float coc, bool enabled) {
        if (!enabled || coc <= 0.001f) return c;
        float2 r = px * (1.0f + coc * 8.0f);
        float3 sum = c * 0.20f;
        sum += src.sample(smp, uv + r * float2( 0.0f, -1.0f)).rgb * 0.10f;
        sum += src.sample(smp, uv + r * float2( 0.866f, -0.5f)).rgb * 0.10f;
        sum += src.sample(smp, uv + r * float2( 0.866f,  0.5f)).rgb * 0.10f;
        sum += src.sample(smp, uv + r * float2( 0.0f,  1.0f)).rgb * 0.10f;
        sum += src.sample(smp, uv + r * float2(-0.866f, 0.5f)).rgb * 0.10f;
        sum += src.sample(smp, uv + r * float2(-0.866f,-0.5f)).rgb * 0.10f;
        sum += src.sample(smp, uv + r * float2( 0.0f,  0.0f)).rgb * 0.20f;
        return sum;
    }
    float3 qv_dof_pass_smooth(float3 c, float3 blurred, float coc, bool enabled) {
        if (!enabled) return c;
        float w = smoothstep(0.04f, 0.75f, coc) * 0.72f;
        return mix(c, blurred, w);
    }
    float3 qv_dof_pass_compose(float3 sharp, float3 blur, float coc, bool enabled) {
        if (!enabled) return sharp;
        return mix(sharp, blur, saturate(coc * 0.82f));
    }
    float3 qv_dof_pass_highlights(float3 c, float3 blur, float coc, bool enabled) {
        if (!enabled || coc <= 0.001f) return c;
        float h = smoothstep(0.72f, 1.25f, luma(blur));
        return c + blur * h * coc * 0.035f;
    }

    kernel void enb(texture2d<float, access::sample> src [[texture(0)]],
                    texture2d<float, access::write> dst  [[texture(1)]],
                    depth2d<float, access::read>    dep  [[texture(2)]],
                    texture2d<float, access::read>  aoTex [[texture(3)]],
                    texture2d<float, access::read>  rayTex [[texture(4)]],
                    texture2d<float, access::sample> glowTex [[texture(5)]],
                    texture3d<float, access::sample> lutTex [[texture(6)]],
                    texture3d<float, access::sample> lutNightTex [[texture(7)]],
                    texture2d<float, access::sample> histIn  [[texture(8)]],
                    texture2d<float, access::write>  histOut [[texture(9)]],
                    texture2d<float, access::sample> qvLensRain [[texture(10)]],
                    texture2d<float, access::sample> qvDX [[texture(11)]],
                    texture2d<float, access::sample> qv18673 [[texture(12)]],
                    texture2d<float, access::sample> qv18690 [[texture(13)]],
                    constant Params &p                   [[buffer(0)]],
                    constant Car &car                    [[buffer(1)]],
                    constant uint &qvEnabled             [[buffer(3)]],
                    uint2 gid                            [[thread_position_in_grid]])
    {
        if (gid.x >= dst.get_width() || gid.y >= dst.get_height()) return;
        float2 size = float2(src.get_width(), src.get_height());
        float aspect = size.x / size.y;
        float2 px = 1.0f / size;
        float2 uv = (float2(gid) + 0.5f) * px;
        float lensEdge = 0.0f;
        if (p.lensDistort != 0.0f) {   // bẻ cong mép, giữ nguyên vùng mini map
            float2 d = uv - 0.5f;
            float r2 = dot(d, d) * 2.0f;
            float2 bent = 0.5f + d * ((1.0f + p.lensDistort * r2) / (1.0f + max(p.lensDistort, 0.0f)));
            lensEdge = smoothstep(0.55f, 0.95f, r2) * saturate(abs(p.lensDistort) * 6.0f);
            uv = mix(bent, uv, mapFade(uv, p));
        }
        float4 base = p.lensDistort != 0.0f ? src.sample(smp, uv, level(0.0f)) : src.read(gid);
        if (lensEdge > 0.0f) base.rgb = mix(base.rgb, src.sample(smp, uv, level(1.3f)).rgb, lensEdge * 0.7f);
        float3 c = float3(base.r, base.g, base.b);
        float2 q = (uv - float2(0.5f)) * 2.0f;
        float bias = log2(size.y / 1290.0f);                 // bù mip theo độ phân giải
        float hudDepthMask = depthHudMask(uv, p);
        bool depthOK = p.hasDepth != 0u && hudDepthMask < 0.001f;
        float z0 = depthOK ? rawDepth(dep, uv, p) : (p.reversedZ != 0u ? 0.0f : 1.0f);
        bool sky0 = depthOK && isSky(z0, p);
        float3 P0 = depthOK ? posCar(dep, uv, aspect, p, car) : float3(0.0f);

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
        float lmRaw = lm0;
        // Bảo vệ HUD mini map khỏi toàn bộ các lớp tăng nét: preset Ultra Sharp
        // không được khuếch đại sai khác depth/texture quanh ô HUD thành một khung chữ nhật.
        // mapFade dùng cùng hệ tọa độ HUD đã hiệu chỉnh cho mọi tỉ lệ màn hình.
        float calm = hudCalm(float2(uv.x * aspect * (1290.0f / 2796.0f), uv.y));   // nét đều cả màn hình: không tạo khung
        float3 nw = m0, ne = m0, sw = m0, se = m0;   // 4 góc chéo, đọc một lần cho cả 3 lớp DLSS
        bool needDiag = p.dlssEdge > 0.001f || p.dlssSuperRes > 0.001f || p.smaaEdge > 0.001f || p.sharpenPlus > 0.001f || ((p.dlssTemporal * (1.0f - calm)) > 0.001f && p.historyOK != 0u);
        if (needDiag) {
            nw = src.sample(smp, uv + float2(-px.x, -px.y), level(0.0f)).rgb;
            ne = src.sample(smp, uv + float2( px.x, -px.y), level(0.0f)).rgb;
            sw = src.sample(smp, uv + float2(-px.x,  px.y), level(0.0f)).rgb;
            se = src.sample(smp, uv + float2( px.x,  px.y), level(0.0f)).rgb;
        }
        // DLSS 5 (1): kìm điểm loé đơn lẻ TRƯỚC khi làm nét, để bước nét không khuếch đại lại
        if ((p.dlssFirefly * (1.0f - calm)) > 0.001f) {
            float over = lm0 - max(max(l0, l1), max(l2, l3));
            float k = (p.dlssFirefly * (1.0f - calm)) * smoothstep(0.025f, 0.14f, over);
            if (k > 0.0f) {
                float3 mean = (t0 + t1 + t2 + t3) * 0.25f;
                c = mix(c, mean, k);
                m0 = mix(m0, mean, k);
                lm0 = luma(m0);
            }
        }
        float edgeR = max(lm0, max(max(l0, l1), max(l2, l3))) - min(lm0, min(min(l0, l1), min(l2, l3)));
        // khử răng cưa (FXAA gọn): chỉ làm mềm chỗ có mép gắt
        if (p.fxaa > 0.0f && edgeR > mix(0.06f, 0.02f, p.fxaa)) {
            float3 nw = src.sample(smp, uv + float2(-px.x, -px.y) * 0.5f, level(0.0f)).rgb;
            float3 ne = src.sample(smp, uv + float2(px.x, -px.y) * 0.5f, level(0.0f)).rgb;
            float3 sw = src.sample(smp, uv + float2(-px.x, px.y) * 0.5f, level(0.0f)).rgb;
            float3 se = src.sample(smp, uv + float2(px.x, px.y) * 0.5f, level(0.0f)).rgb;
            float lnw = luma(nw); float lne = luma(ne); float lsw = luma(sw); float lse = luma(se);
            float range = max(max(lnw, lne), max(lsw, lse)) - min(min(lnw, lne), min(lsw, lse));
            if (range > mix(0.10f, 0.025f, p.fxaa)) {
                float2 dir = float2((lsw + lse) - (lnw + lne), (lnw + lsw) - (lne + lse));
                dir = clamp(dir / (max(abs(dir.x), abs(dir.y)) + 1e-3f), float2(-1.0f - 2.0f * p.fxaa), float2(1.0f + 2.0f * p.fxaa)) * px;
                float3 aa = (src.sample(smp, uv + dir * 0.5f, level(0.0f)).rgb + src.sample(smp, uv - dir * 0.5f, level(0.0f)).rgb) * 0.5f;
                c = mix(c, aa, saturate(p.fxaa * 1.5f));
            }
        }
        // DLSS 5: khử răng cưa cạnh 8 hướng (4 trục). Chọn trục giống điểm giữa nhất nên dây mảnh không bị xoá
        float edgeW = 0.0f;
        if ((p.dlssEdge * (1.0f - calm)) > 0.001f && edgeR > 0.05f) {
            float lnw = luma(nw), lne = luma(ne), lsw = luma(sw), lse = luma(se);
            float3 along = (t2 + t3) * 0.5f;
            float best = abs(l2 - lm0) + abs(l3 - lm0), sc = abs(l0 - lm0) + abs(l1 - lm0);
            if (sc < best) { best = sc; along = (t0 + t1) * 0.5f; }
            sc = abs(lnw - lm0) + abs(lse - lm0);
            if (sc < best) { best = sc; along = (nw + se) * 0.5f; }
            sc = abs(lne - lm0) + abs(lsw - lm0);
            if (sc < best) { best = sc; along = (ne + sw) * 0.5f; }
            edgeW = (p.dlssEdge * (1.0f - calm)) * smoothstep(0.06f, 0.18f, edgeR);
            float3 delta = (along - m0) * (0.6f * edgeW);
            c += delta;
            m0 += delta;
            lm0 = luma(m0);
        }
        // SMAA-style directional edge smoothing: làm mượt dọc tiếp tuyến cạnh,
        // chỉ tác động pixel biên; giữ nguyên vùng bề mặt phẳng và bảo vệ HUD.
        if ((p.smaaEdge * (1.0f - calm)) > 0.001f) {
            float lnw = luma(nw), lne = luma(ne), lsw = luma(sw), lse = luma(se);
            float gH  = abs(l2 - l3);
            float gV  = abs(l0 - l1);
            float gD1 = abs(lnw - lse);
            float gD2 = abs(lne - lsw);
            float gMax = max(max(gH, gV), max(gD1, gD2));
            float gMin = min(min(gH, gV), min(gD1, gD2));
            float edgeGate = smoothstep(0.014f, 0.085f, gMax)
                           * (1.0f - smoothstep(0.16f, 0.38f, gMax))
                           * smoothstep(0.010f, 0.045f, gMax - gMin);
            float3 tangent = (t2 + t3) * 0.5f;
            float bestGrad = gH;
            if (gV < bestGrad) { bestGrad = gV; tangent = (t0 + t1) * 0.5f; }
            if (gD1 < bestGrad) { bestGrad = gD1; tangent = (nw + se) * 0.5f; }
            if (gD2 < bestGrad) { bestGrad = gD2; tangent = (ne + sw) * 0.5f; }
            float smaaW = p.smaaEdge * (1.0f - calm) * edgeGate;
            float3 smoothed = mix(m0, tangent, 0.58f);
            c = mix(c, smoothed, saturate(smaaW));
            m0 = mix(m0, smoothed, saturate(smaaW));
            lm0 = luma(m0);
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
        // DLSS 5: ổn định theo thời gian. Lịch sử lưu trước bước làm nét / chỉnh màu nên so được với màu frame hiện tại
        if (p.dlssTemporal > 0.001f || p.dlssTemporalSharp > 0.001f) {
            if (p.historyOK != 0u) {
                float2 screen = (float2(gid) + 0.5f) * px;
                float2 vel = float2(car.motion.x / aspect, car.motion.y);      // cảnh dời bao nhiêu từ khung trước
                // lịch sử nằm theo toạ độ MÀN HÌNH, còn uv là toạ độ đã bẻ cong: dời từ screen và đổi vel theo độ giãn của ống kính.
                // lensDistort = 0 thì screen == uv, tức là đúng bằng uv - vel.
                float2 dc = screen - float2(0.5f);
                float stretch = (1.0f + p.lensDistort * dot(dc, dc) * 2.0f) / (1.0f + max(p.lensDistort, 0.0f));
                float2 prevUV = screen - vel / stretch;
                if (all(prevUV >= float2(0.0f)) && all(prevUV <= float2(1.0f))) {
                    float3 hist = histIn.sample(smp, prevUV, level(0.0f)).rgb;
                    // dò 4 hướng ±2px, lấy điểm khớp màu nhất cho vật tự di chuyển
                    if ((p.dlssOpticalFlow * (1.0f - calm)) > 0.001f) {
                        float3 bestH = hist;
                        float bestE = dot(abs(hist - m0), float3(0.333f)) - 0.01f;     // ưu tiên vị trí giữa khi ngang nhau
                        for (int i = 0; i < 4; ++i) {
                            float2 o = (i < 2 ? float2(2.0f * px.x, 0.0f) : float2(0.0f, 2.0f * px.y)) * ((i & 1) != 0 ? -1.0f : 1.0f);
                            float3 h = histIn.sample(smp, prevUV + o, level(0.0f)).rgb;
                            float e = dot(abs(h - m0), float3(0.333f));
                            if (e < bestE) { bestE = e; bestH = h; }
                        }
                        hist = mix(hist, bestH, (p.dlssOpticalFlow * (1.0f - calm)));
                    }
                    float lumaDiff = abs(luma(hist) - lm0);                     // đo TRƯỚC khi kẹp màu
                    // đủ 9 điểm: chữ thập + 4 góc chéo đã đọc ở trên
                    float3 mean = (m0 + t0 + t1 + t2 + t3 + nw + ne + sw + se) / 9.0f;
                    float3 sq = m0 * m0 + t0 * t0 + t1 * t1 + t2 * t2 + t3 * t3 + nw * nw + ne * ne + sw * sw + se * se;
                    float3 sigma = sqrt(max(sq / 9.0f - mean * mean, float3(0.0f)));
                    // hộp kẹp = chữ thập giao với (trung bình ± độ lệch của 9 điểm): không bao giờ rộng hơn hộp 5 điểm
                    float3 boxLo = max(lo, mean - sigma);
                    float3 boxHi = max(min(hi, mean + sigma), boxLo);
                    hist = clamp(hist, boxLo, boxHi);
                    float w = (p.dlssTemporal * (1.0f - calm)) * mix(0.80f, 0.35f, smoothstep(0.002f, 0.03f, length(vel)));
                    if (car.cam.x < 0.01f) w *= 0.5f;                           // không có chuyển động camera: trộn nhẹ thôi
                    w *= 1.0f - smoothstep(0.04f, 0.16f, lumaDiff);             // bị che / lộ đột ngột: bỏ lịch sử
                    if (p.lensDistort != 0.0f) w *= 1.0f - lensEdge;            // 4 góc ống kính: trộn ít lại
                    float3 delta = (hist - c) * w;
                    c += delta;
                    m0 += delta;
                    lm0 = luma(m0);
                }
            }
            histOut.write(float4(saturate(c), 1.0f), gid);
        }

        // DLSS 5 Temporal Sharp: chỉ tăng chi tiết khi pixel hiện tại khớp lịch sử.
        // Dùng cùng phép bù chuyển động như temporal accumulation; vùng đổi cảnh/che khuất sẽ tự bị loại.
        if (p.dlssTemporalSharp > 0.001f && p.historyOK != 0u && !sky0) {
            float2 screenTS = (float2(gid) + 0.5f) * px;
            float2 velTS = float2(car.motion.x / aspect, car.motion.y);
            float2 dcTS = screenTS - float2(0.5f);
            float stretchTS = (1.0f + p.lensDistort * dot(dcTS, dcTS) * 2.0f) / (1.0f + max(p.lensDistort, 0.0f));
            float2 prevTS = screenTS - velTS / stretchTS;
            if (all(prevTS >= float2(0.0f)) && all(prevTS <= float2(1.0f))) {
                float3 histTS = histIn.sample(smp, prevTS, level(0.0f)).rgb;
                float temporalError = length(histTS - m0);
                float stableTS = (1.0f - smoothstep(0.018f, 0.085f, temporalError))
                               * (1.0f - smoothstep(0.025f, 0.12f, abs(luma(histTS) - lm0)))
                               * (1.0f - calm);
                float3 localTS = (t0 + t1 + t2 + t3) * 0.25f;
                float3 detailTS = m0 - localTS;
                float textureGateTS = smoothstep(0.004f, 0.026f, abs(luma(detailTS)))
                                    * (1.0f - smoothstep(0.10f, 0.24f, abs(luma(detailTS))));
                c += detailTS * (p.dlssTemporalSharp * 0.42f * stableTS * textureGateTS);
            }
        }

        // DLSS 5: nhận da người (YCbCr) ở cảnh gần và trung
        float skin = 0.0f;
        if ((p.dlssSkin * (1.0f - calm)) > 0.001f && depthOK && !sky0) {
            float y = dot(m0, float3(0.299f, 0.587f, 0.114f));
            float cb = (m0.b - y) * 0.564f + 0.5f;
            float cr = (m0.r - y) * 0.713f + 0.5f;
            skin = smoothstep(0.30f, 0.35f, cb) * (1.0f - smoothstep(0.47f, 0.50f, cb))
                 * smoothstep(0.525f, 0.55f, cr) * (1.0f - smoothstep(0.64f, 0.69f, cr))
                 * smoothstep(0.10f, 0.22f, y) * smoothstep(0.0f, 0.04f, m0.r - m0.g)
                 * (1.0f - smoothstep(15.0f, 30.0f, linDepth(z0, p))) * (p.dlssSkin * (1.0f - calm));
        }
        // Mask da doc lap voi thanh dlssSkin; chi la uoc luong mau, khong phai segmentation.
        float sharpSkin = 0.0f;
        if (!sky0 && (p.lumaDetail > 0.0f || p.edgeCrisp > 0.0f || p.texClarity > 0.0f || p.dlssGeoSharp > 0.0f || p.dlssSubTex > 0.0f)) {
            float sy = dot(base.rgb, float3(0.299f, 0.587f, 0.114f));
            float scb = (base.b - sy) * 0.564f + 0.5f;
            float scr = (base.r - sy) * 0.713f + 0.5f;
            sharpSkin = smoothstep(0.30f, 0.35f, scb) * (1.0f - smoothstep(0.47f, 0.50f, scb))
                      * smoothstep(0.525f, 0.55f, scr) * (1.0f - smoothstep(0.64f, 0.69f, scr))
                      * smoothstep(0.10f, 0.22f, sy) * smoothstep(0.0f, 0.04f, base.r - base.g);
            if (depthOK) sharpSkin *= 1.0f - smoothstep(15.0f, 30.0f, linDepth(z0, p));
        }
        float3 avg = (t0 + t1 + t2 + t3) * 0.25f;
        float boost = max(p.sharpen - 1.0f, 0.0f);
        float3 det = (m0 - avg) * p.sharpen * (0.6f + 0.25f * boost);
        if (p.cas > 0.0f) {
            float3 wg = -sqrt(saturate(min(lo, 1.0f - hi) / max(hi, float3(1e-4f)))) * mix(0.125f, 0.2f, saturate(p.cas));
            float3 rs = saturate((m0 + (t0 + t1 + t2 + t3) * wg) / (1.0f + 4.0f * wg));
            det += (rs - m0) * p.cas * 1.5f;
        }
        float push = boost + max(p.cas - 0.5f, 0.0f) * 2.0f;          // kéo quá 1.0: nới giới hạn, nếu không thì 1 và 3 nhìn như nhau
        det *= smoothstep(0.006f, 0.030f, abs(luma(m0 - avg)))
             * (1.0f - 0.5f * (1.0f - 0.6f * saturate(push * 0.5f)) * smoothstep(0.3f, 0.7f, luma(hi - lo)));
        // chấm lẻ (sáng / tối hơn hẳn cả bốn điểm kề) là hạt li ti: không làm nét thêm
        float alone = max(lm0 - max(max(l0, l1), max(l2, l3)), min(min(l0, l1), min(l2, l3)) - lm0);
        float speck = smoothstep(0.015f, 0.07f, alone);
        det *= 1.0f - 0.85f * speck;
        if (p.foveatedSharp > 0.001f) det *= 1.0f - 0.8f * p.foveatedSharp * smoothstep(0.35f, 1.6f, dot(q, q));
        // DLSS 5 Directional Sharp: xác định gradient rồi lấy mẫu dọc theo tiếp tuyến cạnh.
        // Tăng vi tiết theo hướng cạnh xe/kiến trúc, tránh kéo nét vuông góc qua biên.
        if (p.dlssDirSharp > 0.001f && edgeR > 0.025f && !sky0) {
            float gxDS = (l3 - l2);
            float gyDS = (l1 - l0);
            float2 tangentDS = normalize(float2(-gyDS, gxDS) + float2(1e-5f, 0.0f));
            float2 offsetDS = tangentDS * px * 1.65f;
            float3 alongDS = 0.5f * (src.sample(smp, uv + offsetDS, level(0.0f)).rgb
                                   + src.sample(smp, uv - offsetDS, level(0.0f)).rgb);
            float3 edgeDetailDS = m0 - alongDS;
            float edgeGateDS = smoothstep(0.025f, 0.11f, edgeR) * (1.0f - smoothstep(0.20f, 0.42f, edgeR));
            float amountDS = p.dlssDirSharp * edgeGateDS * (1.0f - calm);
            det += clamp(edgeDetailDS * (0.48f * amountDS), float3(-0.045f), float3(0.045f));
        }
        float3 room = (hi - lo) * (0.12f + 0.40f * push) + 0.006f + 0.015f * push;
        det *= 1.0f - 0.9f * p.fxaa * smoothstep(0.08f, 0.22f, edgeR);
        det *= 1.0f - 0.6f * edgeW;
        det *= 1.0f - calm;
        c = clamp(c + det, min(lo, c) - room, max(hi, c) + room);
        // DLSS 5: dựng chi tiết 2 tầng (vân 1px và 3px), bỏ hạt li ti và mép gắt để không viền
        if ((p.dlssSuperRes * (1.0f - calm)) > 0.001f && !sky0) {
            float2 o = px * 3.0f;
            float d1 = lm0 - (l0 + l1 + l2 + l3 + luma(nw) + luma(ne) + luma(sw) + luma(se)) * 0.125f;
            float d3 = lm0 - (luma(src.sample(smp, uv + o, level(0.0f)).rgb) + luma(src.sample(smp, uv - o, level(0.0f)).rgb)
                            + luma(src.sample(smp, uv + float2(o.x, -o.y), level(0.0f)).rgb) + luma(src.sample(smp, uv - float2(o.x, -o.y), level(0.0f)).rgb)) * 0.25f;
            float g1 = smoothstep(0.006f, 0.025f, abs(d1)) * (1.0f - smoothstep(0.10f, 0.25f, abs(d1)));
            float g3 = smoothstep(0.008f, 0.030f, abs(d3)) * (1.0f - smoothstep(0.10f, 0.28f, abs(d3)));
            float add = clamp(d1 * g1 * 0.9f + d3 * g3 * 0.45f, -0.06f, 0.06f);
            c += float3(add * (p.dlssSuperRes * (1.0f - calm)) * (1.0f - speck) * (1.0f - skin));
        }
        // Ultra Sharp: chi tiet luminance 1 / 2.5 / 5 pixel, khong tang chroma.
        float sharpKeep = (1.0f - sharpSkin) * (1.0f - calm);
        if (sky0) sharpKeep = 0.0f;
        if (p.lumaDetail > 0.001f && sharpKeep > 0.001f) {
            float d1 = lm0 - (l0 + l1 + l2 + l3) * 0.25f;
            float2 o2 = px * 2.5f, o5 = px * 5.0f;
            float d2 = lm0 - 0.25f * (luma(src.sample(smp, uv + float2(o2.x,0), level(0.0f)).rgb) + luma(src.sample(smp, uv - float2(o2.x,0), level(0.0f)).rgb)
                         + luma(src.sample(smp, uv + float2(0,o2.y), level(0.0f)).rgb) + luma(src.sample(smp, uv - float2(0,o2.y), level(0.0f)).rgb));
            float d5 = lm0 - 0.25f * (luma(src.sample(smp, uv + float2(o5.x,0), level(0.0f)).rgb) + luma(src.sample(smp, uv - float2(o5.x,0), level(0.0f)).rgb)
                         + luma(src.sample(smp, uv + float2(0,o5.y), level(0.0f)).rgb) + luma(src.sample(smp, uv - float2(0,o5.y), level(0.0f)).rgb));
            float d = 0.50f*d1 + 0.30f*d2 + 0.20f*d5;
            float gate = smoothstep(0.003f, 0.018f, abs(d)) * (1.0f - smoothstep(0.08f, 0.22f, abs(d)));
            c += float3(clamp(d * gate * p.lumaDetail * sharpKeep * (1.0f - speck), -0.035f, 0.035f));
        }
        if (p.edgeCrisp > 0.001f && depthOK && sharpKeep > 0.001f) {
            float zc = linDepth(z0, p);
            float dz = max(max(abs(linDepth(rawDepth(dep, uv + float2(px.x,0), p), p) - zc),
                               abs(linDepth(rawDepth(dep, uv - float2(px.x,0), p), p) - zc)),
                           max(abs(linDepth(rawDepth(dep, uv + float2(0,px.y), p), p) - zc),
                               abs(linDepth(rawDepth(dep, uv - float2(0,px.y), p), p) - zc)));
            float boundary = smoothstep(0.015f, 0.08f, dz / max(zc, 0.1f));
            float local = lm0 - (l0 + l1 + l2 + l3) * 0.25f;
            c += float3(clamp(local, -0.04f, 0.04f) * boundary * p.edgeCrisp * sharpKeep * (1.0f - speck) * 0.45f);
        }
        // Depth Sharp: tăng vi tiết theo khoảng cách thực; giảm dần trước hậu cảnh xa.
        // Chỉ xử lý depth hợp lệ, loại trừ bầu trời, hạt đơn lẻ và vùng HUD.
        if (p.depthSharp > 0.001f && depthOK && !sky0 && (1.0f - calm) > 0.001f) {
            float distM = linDepth(z0, p);
            float depthMask = 1.0f - smoothstep(45.0f, 95.0f, distM);
            float avgCross = 0.25f * (l0 + l1 + l2 + l3);
            float detailDepth = lm0 - avgCross;
            float detailGate = smoothstep(0.0025f, 0.014f, abs(detailDepth))
                             * (1.0f - smoothstep(0.075f, 0.18f, abs(detailDepth)));
            float depthAmount = p.depthSharp * depthMask * (1.0f - speck)
                              * (1.0f - calm) * detailGate;
            float depthDelta = clamp(detailDepth * depthAmount * 0.95f, -0.055f, 0.055f);
            c += float3(depthDelta);
        }

        // DLSS 5 Geo Sharp: depth discontinuity + local contrast voor panelen, architectuur en wegmarkeringen.
        // Alleen dichtbij/middenafstand; sky0 en de huidmasker worden expliciet uitgesloten.
        if (p.dlssGeoSharp > 0.001f && depthOK && !sky0 && sharpSkin < 0.98f) {
            float zGeo = linDepth(z0, p);
            if (zGeo < 55.0f) {
                float zR = linDepth(rawDepth(dep, uv + float2(px.x,0.0f), p), p);
                float zL = linDepth(rawDepth(dep, uv - float2(px.x,0.0f), p), p);
                float zD = linDepth(rawDepth(dep, uv + float2(0.0f,px.y), p), p);
                float zU = linDepth(rawDepth(dep, uv - float2(0.0f,px.y), p), p);
                float depthEdgeGeo = max(max(abs(zR-zGeo), abs(zL-zGeo)), max(abs(zD-zGeo), abs(zU-zGeo))) / max(zGeo, 0.1f);
                float localGeo = lm0 - 0.25f * (l0+l1+l2+l3);
                float contrastGeo = smoothstep(0.004f, 0.028f, abs(localGeo));
                float edgeGeo = smoothstep(0.008f, 0.055f, depthEdgeGeo);
                float rangeGeo = 1.0f - smoothstep(38.0f, 55.0f, zGeo);
                float skinGeo = smoothstep(0.05f, 0.35f, 1.0f-sharpSkin);
                float geoAmount = p.dlssGeoSharp * contrastGeo * edgeGeo * rangeGeo * skinGeo * (1.0f-speck) * (1.0f-calm);
                c += float3(clamp(localGeo * geoAmount * 0.72f, -0.055f, 0.055f));
            }
        }
        // độ trong (tương phản cục bộ)
        if (p.clarity > 0.0f) {
            float around = luma(mip4);
            c += float3(clamp((luma(base.rgb) - around) * p.clarity, -0.1f, 0.1f) * (1.0f - calm));
        }

        // chi tiết bề mặt: làm rõ vân đường, gạch, lá (cỡ vài pixel, giữa độ nét và độ trong)
        if (p.detail > 0.0f && !sky0) {
            float2 o = px * 3.0f;
            float wide = luma(src.sample(smp, uv + o, level(0.0f)).rgb) + luma(src.sample(smp, uv - o, level(0.0f)).rgb)
                       + luma(src.sample(smp, uv + float2(o.x, -o.y), level(0.0f)).rgb) + luma(src.sample(smp, uv - float2(o.x, -o.y), level(0.0f)).rgb);
            float d = lm0 - wide * 0.25f;
            d *= (1.0f - speck) * smoothstep(0.008f, 0.028f, abs(d)) * (1.0f - smoothstep(0.08f, 0.28f, abs(d)));   // bỏ nhiễu và mép gắt
            c += float3(d * p.detail * 0.8f * (1.0f - skin) * (1.0f - calm));
        }

        // Texture clarity: midtone local contrast, khong thay doi mau truc tiep.
        if (p.texClarity > 0.001f && sharpKeep > 0.001f) {
            float y = luma(base.rgb);
            float mid = smoothstep(0.08f, 0.28f, y) * (1.0f - smoothstep(0.70f, 0.92f, y));
            float d = y - luma(mip4);
            float textureGate = smoothstep(0.004f, 0.025f, abs(d)) * (1.0f - smoothstep(0.10f, 0.30f, abs(d)));
            c += float3(clamp(d * p.texClarity * 0.35f, -0.035f, 0.035f) * mid * textureGate * sharpKeep * (1.0f - speck));
        }
        // DLSS 5 SubTex: hai dải tần luma 1.5px / 3.5px, chạy trước antiRing để không sinh viền trắng.
        // Hạt đơn lẻ bị loại hoàn toàn qua (1-speck); không tác động bầu trời hay vùng da.
        if (p.dlssSubTex > 0.001f && sharpKeep > 0.001f) {
            float2 s15 = px * 1.5f;
            float2 s35 = px * 3.5f;
            float y15 = 0.25f * (luma(src.sample(smp, uv+float2(s15.x,0), level(0.0f)).rgb)
                               + luma(src.sample(smp, uv-float2(s15.x,0), level(0.0f)).rgb)
                               + luma(src.sample(smp, uv+float2(0,s15.y), level(0.0f)).rgb)
                               + luma(src.sample(smp, uv-float2(0,s15.y), level(0.0f)).rgb));
            float y35 = 0.25f * (luma(src.sample(smp, uv+float2(s35.x,0), level(0.0f)).rgb)
                               + luma(src.sample(smp, uv-float2(s35.x,0), level(0.0f)).rgb)
                               + luma(src.sample(smp, uv+float2(0,s35.y), level(0.0f)).rgb)
                               + luma(src.sample(smp, uv-float2(0,s35.y), level(0.0f)).rgb));
            float h15 = lm0-y15, h35 = lm0-y35;
            float g15 = smoothstep(0.0035f,0.020f,abs(h15)) * (1.0f-smoothstep(0.075f,0.20f,abs(h15)));
            float g35 = smoothstep(0.0045f,0.024f,abs(h35)) * (1.0f-smoothstep(0.085f,0.23f,abs(h35)));
            float microTex = 0.62f*h15*g15 + 0.38f*h35*g35;
            float speckBlock = 1.0f-smoothstep(0.015f,0.07f,alone);
            c += float3(clamp(microTex * p.dlssSubTex * sharpKeep * speckBlock * 1.05f, -0.060f, 0.060f));
        }
        // Sharpen+ 8 hướng: 4 điểm chữ thập trọng số 2 và 4 góc trọng số 1.
        // Loại trừ bầu trời, da, HUD và nhiễu đơn lẻ; chỉ cộng chi tiết luminance.
        if (p.sharpenPlus > 0.001f && !sky0 && sharpKeep > 0.001f) {
            float lnw = luma(nw), lne = luma(ne), lsw = luma(sw), lse = luma(se);
            float avg8 = (2.0f * (l0 + l1 + l2 + l3) + lnw + lne + lsw + lse) / 12.0f;
            float highFreq = lm0 - avg8;
            float hfGate = smoothstep(0.0025f, 0.016f, abs(highFreq))
                         * (1.0f - smoothstep(0.11f, 0.25f, abs(highFreq)));
            float amount8 = p.sharpenPlus * sharpKeep * (1.0f - speck) * hfGate;
            c += float3(clamp(highFreq * amount8 * 0.72f, -0.045f, 0.045f));
        }
        // Character detail: khắc nét vi tiết nhân vật độc lập với nhận diện màu da.
        // Làm nét trang phục/giáp/mặt nạ trực tiếp; maskSkin chỉ điều khiển lớp làm mịn da.
        if (!sky0 && depthOK && (p.dlssSkin > 0.001f || p.charDetail > 0.001f)) {
            float zc = linDepth(z0, p);
            float nearChar = 1.0f - smoothstep(20.0f, 32.0f, zc);

            // Character/clothing detail: không phụ thuộc màu da, phù hợp trang phục kín và mặt nạ.
            if (p.charDetail > 0.001f && nearChar > 0.001f) {
                float2 o = px * 1.8f;
                float low = 0.25f * (luma(src.sample(smp,uv+float2(o.x,0),level(0.0f)).rgb)
                         + luma(src.sample(smp,uv-float2(o.x,0),level(0.0f)).rgb)
                         + luma(src.sample(smp,uv+float2(0,o.y),level(0.0f)).rgb)
                         + luma(src.sample(smp,uv-float2(0,o.y),level(0.0f)).rgb));
                float d = lm0 - low;
                float gate = smoothstep(0.0025f, 0.014f, abs(d))
                           * (1.0f - smoothstep(0.09f, 0.22f, abs(d)));
                float detailChar = clamp(d * gate * p.charDetail * nearChar * (1.0f - speck) * 1.15f, -0.055f, 0.055f);
                c += float3(detailChar);
            }

            // Nhận diện màu da chỉ được dùng cho làm mịn/ánh sáng da, không khóa nét trang phục.
            float sy = dot(m0, float3(0.299f, 0.587f, 0.114f));
            float cb = (m0.b - sy) * 0.564f + 0.5f;
            float cr = (m0.r - sy) * 0.713f + 0.5f;
            float maskSkin = smoothstep(0.30f, 0.35f, cb) * (1.0f - smoothstep(0.47f, 0.50f, cb))
                           * smoothstep(0.525f, 0.55f, cr) * (1.0f - smoothstep(0.64f, 0.69f, cr))
                           * smoothstep(0.10f, 0.22f, sy) * smoothstep(0.0f, 0.04f, m0.r - m0.g);

            if (p.dlssSkin > 0.001f && nearChar > 0.001f && maskSkin > 0.001f) {
                float2 o = px * 2.5f;
                float low = 0.25f * (luma(src.sample(smp,uv+float2(o.x,0),level(0.0f)).rgb)
                         + luma(src.sample(smp,uv-float2(o.x,0),level(0.0f)).rgb)
                         + luma(src.sample(smp,uv+float2(0,o.y),level(0.0f)).rgb)
                         + luma(src.sample(smp,uv-float2(0,o.y),level(0.0f)).rgb));
                float3 lowColor = src.sample(smp,uv,level(1.3f)).rgb;
                float skinAmt = nearChar * maskSkin * p.dlssSkin * (1.0f-calm);
                float flat = 1.0f-smoothstep(0.025f,0.10f,edgeR);
                c += (lowColor-m0)*(0.12f*skinAmt*flat*(1.0f-speck));
                // Am nhe o midtone va glint gioi han o highlight; chi ap dung tren vung da.
                float y = saturate(lm0);
                float warm = skinAmt*smoothstep(0.10f,0.30f,y)*(1.0f-smoothstep(0.55f,0.85f,y));
                c += float3(0.012f,0.004f,0.001f)*warm;
                float glint = skinAmt*smoothstep(0.65f,0.90f,y)*smoothstep(0.01f,0.06f,lm0-low)*(1.0f-speck);
                c += float3(0.012f,0.011f,0.009f)*glint;
            }
        }

                // Chroma-Safe Micro-Contrast: phục hồi sắc độ gốc theo luminance sau toàn bộ lớp làm nét.
        // Giữ hue/chroma của màu sơn và trang phục rực; chỉ giữ lại thay đổi độ sáng do detail.
        {
            float3 chromaSafe = base.rgb * (luma(c) / max(lmRaw, 1e-4f));
            c = mix(c, chromaSafe, 0.65f);
        }
        // Clamp luma after all existing sharpening and the new detail passes.
        if (p.antiRing > 0.001f) {
            float lowY = min(min(l0,l1), min(l2,l3));
            float highY = max(max(l0,l1), max(l2,l3));
            float cy = luma(c), bounded = clamp(cy, min(lowY, lm0) - 0.022f, max(highY, lm0) + 0.022f);
            c += float3((bounded - cy) * p.antiRing * (1.0f - calm));
        }
// DLSS 5 (2): phân 4 nhóm vật liệu theo màu + vân (nhựa đường còn được nhận thêm theo pháp tuyến ở dưới)
        float matGloss = 0.0f, matStone = 0.0f, matLeaf = 0.0f;
        float matLocal = lm0;
        if ((p.dlssMaterial > 0.001f || (p.dlssMicroShadow * (1.0f - calm)) > 0.001f) && depthOK && !sky0) {
            float out1 = (1.0f - skin);               // nhóm 1 (da) xử lý riêng bên trên
            float chroma = max(m0.r, max(m0.g, m0.b)) - min(m0.r, min(m0.g, m0.b));
            matLeaf = saturate((m0.g - max(m0.r * 0.92f, m0.b)) * 9.0f) * out1;
            matStone = (1.0f - smoothstep(0.10f, 0.22f, chroma)) * smoothstep(0.02f, 0.05f, edgeR) * (1.0f - matLeaf) * out1;
            matGloss = (1.0f - smoothstep(0.025f, 0.07f, edgeR)) * (1.0f - matLeaf) * (1.0f - matStone) * out1;
            matLocal = luma(src.sample(smp, uv, level(max(2.0f + bias, 1.0f))).rgb);
        }
        if ((p.dlssMaterial * (1.0f - calm)) > 0.001f) {
            float m = (p.dlssMaterial * (1.0f - calm));
            float d = clamp(lm0 - matLocal, -0.12f, 0.12f);
            // sơn xe / kính / kim loại: sâu tương phản
            c = mix(c, saturate(c) * saturate(c) * (3.0f - 2.0f * saturate(c)), 0.16f * m * matGloss);
            c += float3(d * 0.35f * m * matGloss);
            // cây cỏ: trong hơn khi có nắng, kẽ lá sẫm lại
            c += float3(d * 0.45f * m * matLeaf);
            c += float3(0.045f, 0.065f, 0.008f) * (m * matLeaf * p.sunK * (1.0f - p.night) * smoothstep(0.15f, 0.5f, lm0)) * (1.0f - saturate(c));
            // nhựa đường / bê tông: lì và nổi hạt
            c *= 1.0f - clamp(d * 1.4f, 0.0f, 0.16f) * matStone * smoothstep(0.45f, 0.8f, lm0) * m;
            c += float3(clamp((lm0 - (l0 + l1 + l2 + l3) * 0.25f) * 0.7f, -0.04f, 0.04f) * matStone * m * (1.0f - calm));
        }

        // hệ toạ độ camera; không có ScriptHookV thì tự dựng từ depth và coi camera nằm ngang
        bool shv = car.cam.x > 0.01f;
        float tanF = shv ? car.cam.x : p.tanHalfFovY;
        float3 upW = dot(car.up.xyz, car.up.xyz) > 0.25f ? normalize(car.up.xyz) : float3(0.0f, 1.0f, 0.0f);
        float3 Pw = depthOK ? (shv ? P0 : posAt(dep, uv, aspect, p)) : float3(0.0f);
        float3 rd = normalize(float3((uv.x * 2.0f - 1.0f) * tanF * aspect, (1.0f - uv.y * 2.0f) * tanF, -1.0f));

        float3 beforeDepth = c;
        float coc = 0.0f;   // độ mờ của pixel, dùng cho bokeh
        float aoOpen = 1.0f;   // độ thoáng từ AO, dùng cho DLSS GI
        if (depthOK) {
            float z = z0;
            // xoá phông xa
            if ((p.dof > 0.0f || p.carFocus > 0.0f) && !isSky(z, p)) {
                float b = smoothstep(p.dofStart, p.dofStart * 3.0f, linDepth(z, p)) * max(p.dof, p.carFocus);
                if (p.carFocus > 0.0f && onCarBody(Pw, car)) b = 0.0f;
                coc = max(coc, b);
                if (b > 0.01f) c = mix(c, discBlur(src, uv, float2(1.0f / aspect, 1.0f) * (0.012f * b), max(1.5f * b + bias, 0.0f), p.swirlBokeh), saturate(b * 3.0f));
            }
            if (p.fog > 0.0f && !isSky(z, p)) {
                float far = max(linDepth(z, p) - p.fogStart, 0.0f);
                float3 skyColor = src.sample(smp, float2(uv.x, 0.08f), level(max(6.0f + bias, 1.0f))).rgb;
                c = mix(c, skyColor, p.fog * (1.0f - exp(-far / 180.0f)));
            }
            // không khí xa: cảnh xa ngả xanh nhạt, mềm tương phản, tạo chiều sâu
            if (p.air > 0.0f && !isSky(z, p)) {
                float a = smoothstep(40.0f, 450.0f, linDepth(z, p)) * p.air;
                c = mix(c, c * float3(0.84f, 0.90f, 0.98f) + float3(0.06f, 0.09f, 0.14f) * (1.0f - 0.8f * p.night), a);
            }
            // Tán xạ khí quyển theo chiều sâu thực, có quầng ấm quanh hướng mặt trời.
            if (p.aerialDepth > 0.001f && !isSky(z, p)) {
                float distM = linDepth(z, p);
                float scatter = (1.0f - exp(-max(distM - 18.0f, 0.0f) / 220.0f)) * p.aerialDepth;
                float3 skyC = src.sample(smp, float2(uv.x, 0.075f), level(max(6.0f + bias, 1.0f))).rgb;
                float toSunGlow = exp(-length((uv - float2(p.sunX, p.sunY)) * float2(aspect, 1.0f)) * 2.6f) * p.sunK * (1.0f - p.night);
                float3 airCol = mix(skyC, float3(0.76f, 0.85f, 0.96f), 0.22f * (1.0f - p.night));
                airCol += float3(0.22f, 0.13f, 0.04f) * toSunGlow;
                c = mix(c, airCol, saturate(scatter * 0.75f));
            }
            // DLSS Real: chiều sâu khí quyển screen-space, chỉ làm mềm hậu cảnh.
            if (p.dlssDepthLight > 0.001f && !isSky(z, p)) {
                float depthMeters = linDepth(z, p);
                float farWeight = smoothstep(28.0f, 260.0f, depthMeters) * p.dlssDepthLight;
                float3 atmospheric = src.sample(smp, uv, level(max(2.0f + bias, 1.0f))).rgb;
                float3 horizon = src.sample(smp, float2(uv.x, 0.075f), level(max(6.0f + bias, 1.0f))).rgb;
                float3 airColor = mix(atmospheric, horizon, 0.24f * (1.0f - p.night));
                float localContrast = smoothstep(0.02f, 0.20f, abs(luma(c) - luma(atmospheric)));
                c = mix(c, mix(airColor, c, 0.30f + 0.30f * localContrast), farWeight * 0.42f);
            }
            if (p.ao > 0.0f || p.gi > 0.0f || (p.dlssGI * (1.0f - calm)) > 0.001f) {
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
                float gam = (car.cam.x > 0.01f && L < 40.0f && o.w > 0.02f) ? underCar(P0, car) : 0.0f;
                c *= 1.0f - p.ao * o.w * (1.0f - 0.6f * smoothstep(0.55f, 0.95f, luma(c))) * (1.0f - 0.85f * gam);
                c += o.xyz * (c + 0.08f) * p.gi;
                aoOpen = 1.0f - o.w;
            }
            // tự lấy nét: nét ở chỗ nhân vật / xe (giữa, hơi thấp), trước và sau đó mờ dần
            if (p.autofocus > 0.0f && !isSky(z, p)) {
                float focus = linDepth(rawDepth(dep, float2(0.5f, 0.6f), p), p);
                float b = smoothstep(0.35f, 2.5f, abs(linDepth(z, p) - focus) / (focus + 3.0f)) * p.autofocus;
                coc = max(coc, b);
                if (b > 0.01f) c = mix(c, discBlur(src, uv, float2(1.0f / aspect, 1.0f) * (0.012f * b), max(1.5f * b + bias, 0.0f), p.swirlBokeh), saturate(b * 3.0f));
            }
        }

        // thu nhỏ (tilt-shift): mờ phần trên và dưới
        if (p.tilt > 0.0f) {
            float b = smoothstep(0.14f, 0.45f, abs(uv.y - 0.55f)) * p.tilt;
            if (b > 0.01f) c = mix(c, discBlur(src, uv, float2(1.0f / aspect, 1.0f) * (0.012f * b), max(1.5f * b + bias, 0.0f), p.swirlBokeh), saturate(b * 3.0f));
        }

        // bokeh: đèn ở vùng mờ nở thành đốm tròn
        float bokehAmt = max(p.bokehLight, p.bokehHex);
        if (bokehAmt > 0.0f && coc > 0.05f) {
            float3 glow = float3(0.0f);
            for (int i = 0; i < 16; ++i) {
                float r = sqrt((float(i) + 0.5f) / 16.0f) * 0.016f * coc;
                float a = float(i) * 2.39996f;
                // bán kính tới cạnh lục giác theo góc: 1 ở đỉnh, 0.866 giữa cạnh
                float seg = a - 1.0471976f * floor(a / 1.0471976f) - 0.5235988f;
                r *= mix(1.0f, 0.8660254f / cos(seg) * 1.1f, p.bokehHex);
                float3 s = src.sample(smp, uv + float2(cos(a) / aspect, sin(a)) * r, level(0.0f)).rgb;
                glow += s * smoothstep(0.7f, 1.0f, luma(s));
            }
            c += glow * (bokehAmt * 0.14f) * (1.0f - saturate(c));
        }
        if (depthOK && !sky0) {
            float L = linDepth(z0, p);
            // bóng tiếp xúc: dò ngắn về phía mặt trời (không thấy mặt trời thì dò lên trên)
            if (p.contact > 0.0f && L < 60.0f) {
                float2 to = p.sunK > 0.01f ? float2(p.sunX, p.sunY) - uv : float2(0.0f, -1.0f);
                float2 stepUV = normalize(to + float2(0.0f, -1e-4f)) * float2(1.0f / aspect, 1.0f) * 0.004f;
                float jit = fract(sin(dot(float2(gid), float2(12.9898f, 78.233f))) * 43758.5453f);
                float shade = 0.0f;
                float2 side = float2(-stepUV.y * aspect, stepUV.x / aspect);      // vuông góc với tia, đúng tỉ lệ màn hình
                float cone = (bayer4(gid) - 0.47f) * 0.45f;
                for (int i = 0; i < 8; ++i) {
                    float2 at = uv + stepUV * (float(i) + 0.5f + jit) + side * (cone * float(i));
                    if (at.x < 0.0f || at.x > 1.0f || at.y < 0.0f || at.y > 1.0f) break;
                    if (!depthSampleValid(at, p)) continue;
                    float diff = L - linDepth(rawDepth(dep, at, p), p);   // dương: có vật che phía trước
                    if (diff > 0.03f + L * 0.004f && diff < 0.6f) shade = max(shade, (1.0f - float(i) / 8.0f) * (1.0f - 0.65f * smoothstep(0.06f, 0.6f, diff)));   // che càng cao càng mờ
                }
                if (shade > 0.0f && car.cam.x > 0.01f) shade *= 1.0f - underCar(P0, car);
                c *= 1.0f - 0.55f * p.contact * shade * (1.0f - p.night) * (1.0f - smoothstep(30.0f, 60.0f, L));
            }
            // Bóng đổ hướng mặt trời (SSDS): dò depth theo hướng nắng, làm mềm bằng Bayer.
            if (p.sunShadow > 0.001f && depthOK && !sky0 && L < 75.0f && p.night < 0.85f) {
                float2 toSun = p.sunK > 0.01f ? float2(p.sunX, p.sunY) - uv : float2(0.15f, -1.0f);
                float2 stepUV = normalize(toSun + float2(0.0f, -1e-4f)) * float2(1.0f / aspect, 1.0f) * 0.0065f;
                float2 sideUV = float2(-stepUV.y * aspect, stepUV.x / aspect);
                float jitter = (bayer4(gid) - 0.5f) * 0.65f;
                float dirShade = 0.0f;
                for (int i = 0; i < 12; ++i) {
                    float2 rayUV = uv + stepUV * (float(i) + 0.5f + jitter);
                    float lateralShade = 0.0f;
                    for (int j = -1; j <= 1; ++j) {
                        float2 at = rayUV + sideUV * (float(j) * 0.0015f);
                        if (at.x <= 0.0f || at.x >= 1.0f || at.y <= 0.0f || at.y >= 1.0f) continue;
                        if (!depthSampleValid(at, p)) continue;
                        float diff = L - linDepth(rawDepth(dep, at, p), p);
                        if (diff > 0.06f + L * 0.006f && diff < 1.8f) {
                            float nearBlock = smoothstep(0.06f + L * 0.006f, 0.22f + L * 0.008f, diff);
                            float softBlock = 1.0f - smoothstep(0.65f, 1.8f, diff);
                            lateralShade += nearBlock * softBlock;
                        }
                    }
                    lateralShade *= (1.0f / 3.0f);
                    float stepWeight = 1.0f - float(i) / 12.0f;
                    dirShade += lateralShade * stepWeight * 0.16f;
                }
                dirShade = saturate(dirShade);
                if (shv) dirShade *= 1.0f - underCar(P0, car);
                c *= 1.0f - 0.42f * p.sunShadow * dirShade * (1.0f - p.night) * (1.0f - smoothstep(45.0f, 75.0f, L));
            }
            // viền sáng: mép vật đứng trước nền xa được hắt sáng
            if (p.rim > 0.0f && L < 80.0f) {
                float2 o = px * 3.0f;
                float farL = max(linDepth(rawDepth(dep, uv - float2(0.0f, o.y), p), p),
                             max(linDepth(rawDepth(dep, uv - float2(o.x, 0.0f), p), p), linDepth(rawDepth(dep, uv + float2(o.x, 0.0f), p), p)));
                float e = smoothstep(0.5f, 2.0f, farL - L);
                float3 sky = src.sample(smp, float2(uv.x, 0.08f), level(max(6.0f + bias, 1.0f))).rgb;
                c += sky * (e * p.rim * 0.35f) * (1.0f - saturate(c));
            }
        }
        // pháp tuyến từ depth, dùng chung cho phản chiếu và ánh sáng vòm
        if (depthOK && !sky0 && (p.envRefl > 0.0f || p.skyAmb > 0.0f || p.roadSparkle > 0.0f || p.dryRoadRefl > 0.001f || p.dlssMaterial > 0.001f || p.dlssMicroShadow > 0.001f || (p.dlssGI * (1.0f - calm)) > 0.001f)) {
            float L = linDepth(z0, p);
            float2 o = px * 2.0f;
            float Lr = linDepth(rawDepth(dep, uv + float2(o.x, 0.0f), p), p), Ll = linDepth(rawDepth(dep, uv - float2(o.x, 0.0f), p), p);
            float Lu = linDepth(rawDepth(dep, uv - float2(0.0f, o.y), p), p), Ld = linDepth(rawDepth(dep, uv + float2(0.0f, o.y), p), p);
            // lấy phía có độ sâu gần pixel hơn để pháp tuyến không vỡ ở viền vật
            float sx = abs(Lr - L) < abs(Ll - L) ? 1.0f : -1.0f, sy = abs(Lu - L) < abs(Ld - L) ? 1.0f : -1.0f;
            float2 ux = uv + float2(o.x * sx, 0.0f), uy = uv - float2(0.0f, o.y * sy);
            float Lx = sx > 0.0f ? Lr : Ll, Ly = sy > 0.0f ? Lu : Ld;
            float2 k = float2(tanF * aspect, tanF);
            float3 V0 = float3(float2(uv.x * 2.0f - 1.0f, 1.0f - uv.y * 2.0f) * k * L, -L);
            float3 Vx = float3(float2(ux.x * 2.0f - 1.0f, 1.0f - ux.y * 2.0f) * k * Lx, -Lx);
            float3 Vy = float3(float2(uy.x * 2.0f - 1.0f, 1.0f - uy.y * 2.0f) * k * Ly, -Ly);
            float3 N = normalize(cross((Vx - V0) * sx, (Vy - V0) * sy));

            float underC = shv ? underCar(Pw, car) : 0.0f;
            // hạt sáng li ti lấy từ chính vân mặt đường nên bám theo đường, không trôi
            if (p.roadSparkle > 0.0f && L < 30.0f) {
                float flat1 = smoothstep(0.90f, 0.97f, dot(N, upW));
                float speck = smoothstep(0.008f, 0.045f, lmRaw - (l0 + l1 + l2 + l3) * 0.25f);
                float lamp = p.night * smoothstep(0.12f, 0.45f, luma(mip4));
                float noon = (1.0f - p.night) * p.sunK * smoothstep(0.45f, 0.7f, luma(mip4));
                c += float3(1.0f, 0.93f, 0.8f) * (flat1 * speck * saturate(lamp + noon) * p.roadSparkle * 0.6f * (1.0f - smoothstep(18.0f, 30.0f, L))) * (1.0f - saturate(c));
            }
            // DLSS 5 (3): màu ánh sáng hắt theo hướng mặt: ngửa lên nhận trời, úp xuống nhận mặt đường
            if ((p.dlssGI * (1.0f - calm)) > 0.001f) {
                float fadeGI = (p.dlssGI * (1.0f - calm)) * aoOpen * (1.0f - underC) * (1.0f - smoothstep(60.0f, 120.0f, L));
                if (fadeGI > 0.001f) {
                    float3 skyL = src.sample(smp, float2(0.5f, 0.06f), level(max(7.0f + bias, 1.0f))).rgb;
                    float3 gndL = src.sample(smp, float2(0.5f, 0.88f), level(max(6.0f + bias, 1.0f))).rgb;
                    float3 dirL = mix(gndL, skyL, smoothstep(-0.7f, 0.7f, dot(N, upW)));
                    float dark = 1.0f - saturate(luma(c));
                    c += mix(mip4, dirL, 0.65f) * (c + 0.06f) * (0.55f * fadeGI * dark * dark);
                    c += (dirL - luma(dirL)) * (0.12f * fadeGI * dark);
                    c = max(c, float3(0.0f));
                }
            }
            // DLSS Real Color Bleed: hắt màu môi trường theo pháp tuyến và độ thoáng AO.
            if (p.dlssColorBleed > 0.001f && L < 90.0f) {
                float upFacing = saturate(dot(N, upW) * 0.5f + 0.5f);
                bool colorBleedOnCar = shv && onCarBody(Pw, car);
                if (colorBleedOnCar) upFacing *= 0.28f;
                float2 sideUV = clamp(uv + N.xy * float2(0.035f / aspect, 0.035f), float2(0.002f), float2(0.998f));
                float3 neighborColor = src.sample(smp, sideUV, level(max(4.0f + bias, 2.0f))).rgb;
                float3 skyColor = src.sample(smp, float2(uv.x, 0.055f), level(max(6.0f + bias, 2.0f))).rgb;
                float3 groundColor = src.sample(smp, float2(uv.x, 0.90f), level(max(5.0f + bias, 2.0f))).rgb;
                float3 bounceColor = mix(groundColor, skyColor, upFacing * 0.72f);
                bounceColor = mix(bounceColor, neighborColor, 0.42f);
                float darkReceiver = 1.0f - smoothstep(0.08f, 0.38f, luma(c));
                float bleedGate = aoOpen * darkReceiver * (1.0f - underC) * (1.0f - smoothstep(55.0f, 90.0f, L));
                float3 chromaBounce = bounceColor - luma(bounceColor);
                c += (bounceColor * 0.20f + chromaBounce * 0.16f) * (p.dlssColorBleed * bleedGate * 0.10f);
            }
            // DLSS Real PBR: specular edge cho sơn/kim loại, diffuse roughness cho nền đường.
            if (p.dlssPBR > 0.001f && L < 100.0f) {
                float pbr = p.dlssPBR;
                float viewFacing = saturate(abs(dot(N, normalize(-Pw))));
                float glossMask = matGloss * (1.0f - skin);
                float stoneMask = matStone;
                float specLuma = luma(mip4);
                float specSignal = smoothstep(0.34f, 0.82f, specLuma) * (1.0f - smoothstep(0.10f, 0.35f, edgeR));
                float specWeight = pbr * glossMask * specSignal * (0.10f + 0.12f * viewFacing);
                c = mix(c, c + (mip4 - c) * 0.28f, saturate(specWeight));
                float roughSignal = smoothstep(0.015f, 0.065f, edgeR) * stoneMask * pbr;
                float3 roughBase = src.sample(smp, uv, level(max(2.8f + bias, 1.0f))).rgb;
                c = mix(c, mix(c, roughBase, 0.18f), saturate(roughSignal * 0.48f));
                float skinScatter = skin * pbr * (1.0f - smoothstep(35.0f, 65.0f, L));
                c = mix(c, mix(c, src.sample(smp, uv, level(1.6f)).rgb, 0.12f), saturate(skinScatter * 0.35f));
            }
            if (p.skyAmb > 0.0f) {
                float dark = 1.0f - smoothstep(0.05f, 0.45f, luma(c));
                if (dark > 0.0f) {
                    float upDot = dot(N, upW);
                    float3 side = src.sample(smp, float2(uv.x, 0.45f), level(max(6.0f + bias, 1.0f))).rgb;
                    float3 other = upDot > 0.0f ? src.sample(smp, float2(0.5f, 0.06f), level(max(7.0f + bias, 1.0f))).rgb
                                                : src.sample(smp, float2(0.5f, 0.88f), level(max(6.0f + bias, 1.0f))).rgb;
                    float3 amb = mix(side, other, saturate(abs(upDot)));
                    c += (amb - luma(amb) * 0.6f) * (0.16f * p.skyAmb * dark);
                }
            }
            if (p.envRefl > 0.0f && L < 60.0f) {
                float fres = pow(1.0f - saturate(dot(-rd, N)), 3.5f);
                float3 Rr = reflect(rd, N);
                bool carBodyReceiver = shv && onCarBody(Pw, car);
                if (fres > 0.01f && carBodyReceiver) {
                    float3 env = src.sample(smp, float2(uv.x, 0.12f), level(max(3.0f + bias, 1.0f))).rgb;
                    float3 reflected = env;
                    if (Rr.z < -0.02f) {
                        float t = 0.12f;
                        for (int ri = 0; ri < 12; ++ri) {
                            float3 S = Pw + N * 0.04f + Rr * t;
                            float denomX = max(-S.z * tanF * aspect, 1e-4f);
                            float denomY = max(-S.z * tanF, 1e-4f);
                            float2 su = float2(S.x / denomX, -S.y / denomY) * 0.5f + 0.5f;
                            if (all(su > float2(0.02f)) && all(su < float2(0.98f)) &&
                                !isSky(rawDepth(dep, su, p), p)) {
                                float gap = -S.z + posCar(dep, su, aspect, p, car).z;
                                if (gap >= 0.0f && gap <= 0.4f + t * 0.3f) {
                                    float3 hitColor = src.sample(smp, su, level(max(1.2f + bias, 0.0f))).rgb;
                                    float edge = min(min(su.x, 1.0f - su.x), min(su.y, 1.0f - su.y));
                                    float edgeFade = smoothstep(0.02f, 0.12f, edge);
                                    reflected = mix(env, hitColor, edgeFade);
                                    break;
                                }
                            }
                            t *= 1.28f;
                        }
                    }
                    float w = p.envRefl * fres * (1.0f - 0.35f * p.night);
                    c = mix(c, reflected, saturate(w * 0.72f));
                } else if (fres > 0.01f) {
                    float upR = dot(Rr, upW);
                    if (upR > -0.1f) {
                        float2 eu = float2(saturate(0.5f + Rr.x * 0.45f + (uv.x - 0.5f) * 0.4f), clamp(0.2f - upR * 0.18f, 0.03f, 0.35f));
                        float3 env = src.sample(smp, eu, level(max(3.0f + bias, 1.0f))).rgb;
                        float w = p.envRefl * fres * 0.2f * smoothstep(-0.1f, 0.2f, upR) * (1.0f - 0.6f * p.night);
                        c = mix(c, env, saturate(w * 0.75f));
                    }
                }
            }
            // mặt phẳng ngửa lên (đường, vỉa hè) chắc chắn là nhóm nhựa / bê tông, không phải sơn bóng
            float ground = smoothstep(0.90f, 0.97f, dot(N, upW));
            if (ground > 0.0f && shv && onCarBody(Pw, car)) ground = 0.0f;   // nóc, capo phẳng vẫn là sơn xe
            float stone = max(matStone, ground * (1.0f - matLeaf) * (1.0f - skin));
            float gloss = matGloss * (1.0f - ground);
            // DLSS 5 Ray Reconstruction (screen-space approximation): lọc nhiễu riêng cho vùng sơn bóng/đường phản chiếu,
            // giữ luminance detail nhưng làm sạch chroma lấm tấm và tái nhấn chi tiết phản xạ.
            if (p.dlssRayRecon > 0.001f && L < 85.0f) {
                float roadReflectMask = ground * saturate(p.wetRoad * 0.75f + p.dryRoadRefl * 0.25f);
                float vehicleReflectMask = gloss * (shv && onCarBody(Pw, car) ? 1.0f : 0.45f);
                float reflectMask = saturate(max(roadReflectMask * (1.0f - underC), vehicleReflectMask))
                                  * (1.0f - smoothstep(55.0f, 85.0f, L));
                if (reflectMask > 0.001f) {
                    float3 reflectMean = (t0 + t1 + t2 + t3) * 0.25f;
                    float3 chromaNow = c - luma(c);
                    float3 chromaMean = reflectMean - luma(reflectMean);
                    float3 denoisedReflect = float3(luma(c)) + mix(chromaNow, chromaMean, 0.32f);
                    float3 reflectDetail = c - src.sample(smp, uv, level(2.2f + bias)).rgb;
                    float detailGateRR = 1.0f - smoothstep(0.10f, 0.28f, length(reflectDetail));
                    float rr = p.dlssRayRecon * reflectMask;
                    c = mix(c, denoisedReflect, rr * 0.34f);
                    c += reflectDetail * (rr * 0.22f * detailGateRR);
                }
            }
            // bóng khe gạch / kẽ đá
            if ((p.dlssMicroShadow * (1.0f - calm)) > 0.001f && stone > 0.0f && L < 60.0f) {
                float cavity = clamp((matLocal - lm0 - 0.012f) * 1.8f, 0.0f, 0.18f);
                c *= 1.0f - cavity * (p.dlssMicroShadow * (1.0f - calm)) * stone * (1.0f - smoothstep(40.0f, 60.0f, L));
            }
            if ((p.dlssMaterial * (1.0f - calm)) > 0.001f && gloss > 0.0f && L < 60.0f) {   // viền Fresnel cho sơn xe, kính, nước
                float fres = pow(1.0f - saturate(dot(-rd, N)), 4.0f);
                if (fres > 0.01f) {
                    float3 env = src.sample(smp, float2(uv.x, 0.12f), level(max(4.0f + bias, 1.0f))).rgb;
                    c += env * (fres * gloss * (p.dlssMaterial * (1.0f - calm)) * 0.22f * (1.0f - 0.6f * p.night)) * (1.0f - saturate(c));
                }
            }
            // đường khô: nhìn càng là là mặt đường càng phản mờ trời / đèn phố
            if (p.dryRoadRefl > 0.001f && L < 60.0f) {
                float flatD = smoothstep(0.90f, 0.97f, dot(N, upW));
                float fres = pow(1.0f - saturate(-dot(rd, upW)), 5.0f);
                float dry = 1.0f - saturate(car.up.w * p.wetRoad * 1.6f);       // đã ướt thì nhường cho đường ướt
                float w = p.dryRoadRefl * flatD * fres * dry * (1.0f - smoothstep(40.0f, 60.0f, L)) * (shv ? 1.0f - underCar(Pw, car) : 1.0f);
                if (w > 0.002f && !(shv && onCarBody(Pw, car))) {
                    float3 Rr = reflect(rd, upW);
                    float2 eu = float2(uv.x, 0.3f);
                    if (Rr.z < -0.05f) eu = clamp(float2(Rr.x / (-Rr.z * tanF * aspect), -Rr.y / (-Rr.z * tanF)) * 0.5f + 0.5f, float2(0.0f), float2(1.0f));
                    float3 env = src.sample(smp, eu, level(max(4.0f + bias, 1.0f))).rgb;
                    c = mix(c, env, saturate(w * 0.7f));
                }
            }
        }
        // sương bám thấp: dày ở dưới heightFogTop (mét, so với camera), tan dần khi lên cao
        if (p.heightFog > 0.0f && depthOK && !sky0) {
            float low = saturate((p.heightFogTop - dot(Pw, upW)) / 6.0f);
            float amt = p.heightFog * low * (1.0f - exp(-max(length(Pw) - 10.0f, 0.0f) / 90.0f));
            if (amt > 0.001f) {
                float3 fogC = src.sample(smp, float2(uv.x, 0.08f), level(max(6.0f + bias, 1.0f))).rgb;
                fogC = mix(fogC, float3(0.72f, 0.75f, 0.8f), 0.35f * (1.0f - p.night));
                float toSun = 1.0f - smoothstep(0.0f, 0.8f, length((uv - float2(p.sunX, p.sunY)) * float2(aspect, 1.0f)));
                fogC += float3(0.22f, 0.13f, 0.04f) * (toSun * p.sunK * (1.0f - p.night));
                fogC += mip4 * (0.5f * p.night);                       // đêm: sương bắt màu đèn
                c = mix(c, saturate(fogC), saturate(amt) * 0.85f);
            }
        }


        // bloom nhiều tầng như ENB: đã tính sẵn ở nửa độ phân giải trong enb_ao
        float3 glow = float3(0.0f);
        if (p.bloom > 0.0f || p.golden > 0.0f || p.lensDirt > 0.0f) glow = glowTex.sample(smp, uv, level(0.0f)).rgb;
        c += (glow / (1.0f + 1.5f * glow)) * (p.bloom * 2.0f * (1.0f - 0.90f * p.night)) * (1.0f - saturate(c));   // đêm: gần như không thêm quầng quanh đèn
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
            c += st * float3(0.45f, 0.65f, 1.0f) * (0.12f * p.streak * (1.0f - p.night)) * (1.0f - saturate(c));
        }

        // đèn toả sao: tia chéo quanh đốm sáng nhỏ (đèn đường, đèn xe), rõ nhất ban đêm
        if (p.star > 0.0f && p.night > 0.15f) {
            float3 around = src.sample(smp, uv, level(max(4.0f + bias, 1.0f))).rgb;
            float3 acc = float3(0.0f);
            for (int i = 1; i <= 3; ++i) {
                float2 o = float2(1.0f / aspect, 1.0f) * (0.007f * float(i));
                float fade = 1.0f - float(i) / 4.0f;
                for (int k = 0; k < 4; ++k) {
                    float2 dir = float2((k & 1) != 0 ? 1.0f : -1.0f, (k & 2) != 0 ? 1.0f : -1.0f);
                    float3 h = src.sample(smp, uv + o * dir, level(1.0f)).rgb;
                    acc += h * (saturate((luma(h) - 0.72f) * 5.0f) * saturate((luma(h) - luma(around) - 0.25f) * 4.0f) * fade);
                }
            }
            c += acc * (0.32f * p.star * p.night) * (1.0f - saturate(c));
        }

        // tia nắng và lóa ống kính, chỉ khi thấy mặt trời (trời âm u thì sunK = 0)
        if (depthOK && p.sunK > 0.01f) {
            float2 sun = float2(p.sunX, p.sunY);
            float2 toSun = sun - uv;
            float dist = length(float2(toSun.x * aspect, toSun.y));
            if (p.rays > 0.0f && dist < 1.2f) {
                int2 ms = int2(rayTex.get_width(), rayTex.get_height());
                int2 at = int2(uv * float2(ms));
                float acc = 0.0f;
                for (int y = -2; y < 2; ++y) for (int x = -2; x < 2; ++x) acc += rayTex.read(uint2(clamp(at + int2(x, y), int2(0), ms - 1))).r;
                acc /= 16.0f;
                c += mix(float3(1.0f, 0.90f, 0.72f), float3(1.0f, 0.76f, 0.46f), saturate(1.0f - dist * 1.8f)) * (acc * 0.09f * p.rays * p.sunK * (1.0f - smoothstep(0.3f, 1.2f, dist))) * (1.0f - saturate(c));
            }
            if (p.flare > 0.0f && depthSampleValid(sun, p) && isSky(rawDepth(dep, sun, p), p)) {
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
        if (p.skyBoost > 0.0f && depthOK && sky0) {
            float k = p.skyBoost;
            c = mix(float3(luma(c)), c, 1.0f + 0.35f * k);
            c *= mix(float3(1.0f), float3(0.86f, 0.94f, 1.04f), k * (1.0f - smoothstep(0.75f, 1.0f, luma(c))));
        }
        // đỉnh trời sâu màu, đường chân trời ấm
        if (sky0 && depthOK && (p.skyZenith > 0.0f || p.horizonGlow > 0.0f)) {
            float el = dot(rd, upW);
            float keep = 1.0f - mapFade(uv, p);
            float zen = smoothstep(p.horizonHeight, p.horizonHeight + 0.55f, el) * p.skyZenith * keep;
            c = mix(c, saturate(mix(float3(luma(c)), c, 1.3f) * float3(0.66f, 0.77f, 0.96f)), zen);
            float t = max(el, 0.0f) / max(p.horizonHeight, 0.02f);
            float band = exp(-t * t) * p.horizonGlow * keep * (1.0f - 0.8f * p.night);
            c += float3(0.30f, 0.17f, 0.07f) * band * (1.0f - saturate(c) * 0.6f);
        }
        // ánh sáng xuyên tán lá khi ngược nắng
        if (p.foliageSSS > 0.0f && depthOK && !sky0 && p.sunK > 0.01f) {
            float leaf = saturate((c.g - max(c.r * 0.92f, c.b)) * 7.0f);
            float toSun = 1.0f - smoothstep(0.1f, 0.75f, length((uv - float2(p.sunX, p.sunY)) * float2(aspect, 1.0f)));
            float w = leaf * toSun * p.sunK * (1.0f - p.night) * p.foliageSSS;
            c += float3(0.34f, 0.40f, 0.06f) * (w * (0.35f + luma(c))) * (1.0f - saturate(c));
        }
        // quầng đỏ cam quanh chỗ rất sáng như phim nhựa
        if (p.halation > 0.0f) {
            float3 hs = src.sample(smp, uv, level(max(3.0f + bias, 1.0f))).rgb;
            c += float3(1.0f, 0.35f, 0.15f) * (saturate(luma(hs) - 0.65f) * 0.9f * p.halation * (1.0f - 0.70f * p.night)) * (1.0f - saturate(c));
        }
        // nắng toả ấm quanh mặt trời
        if (p.sunGlow > 0.0f && p.sunK > 0.01f) {
            float2 dv = uv - float2(p.sunX, p.sunY);
            float g = exp(-length(float2(dv.x * aspect, dv.y)) * 3.0f);
            c += float3(1.0f, 0.78f, 0.52f) * (g * 0.3f * p.sunGlow * p.sunK) * (1.0f - saturate(c));
        }

        // đường ướt: vũng nước đọng (phản chiếu nét) và viền ẩm (phản chiếu mờ), bám theo toạ độ thế giới
        if (p.wetRoad > 0.001f && car.up.w > 0.01f && depthOK && !sky0) {
            float3 W = P0;
            float3 up = car.up.xyz;
            float keep = 1.0f - mapFade(uv, p);
            if (-W.z > 1.0f && -W.z < 45.0f && keep > 0.0f) {
                float3 nx = posCar(dep, uv + float2(px.x * 4.0f, 0.0f), aspect, p, car) - W;
                float3 ny = posCar(dep, uv - float2(0.0f, px.y * 4.0f), aspect, p, car) - W;
                float flat1 = smoothstep(0.90f, 0.97f, dot(normalize(cross(nx, ny)), up));
                if (flat1 > 0.0f && onCarBody(W, car)) flat1 = 0.0f;
                // mặt biển (cao độ 0) không phải đường: sóng làm mặt nạ vũng đổi liên tục => nhấp nháy
                if (car.sea.y > 0.5f) flat1 *= smoothstep(0.9f, 1.6f, abs(car.sea.x + dot(up, W)));
                if (flat1 > 0.0f) {
                    float2 ground = float2(dot(car.wx.xyz, W) + car.wx.w, dot(car.wy.xyz, W) + car.wy.w);
                    float n = vnoise(ground * 0.23f) * 0.68f + vnoise(ground * 0.81f + float2(17.3f, 5.1f)) * 0.32f;
                    float thr = mix(0.76f, 0.54f, saturate(car.up.w));           // mưa lâu thì vũng loang rộng ra
                    float pud = smoothstep(thr, thr + 0.06f, n);
                    float damp = smoothstep(thr - 0.20f, thr, n);
                    float wet = flat1 * keep * saturate(car.up.w * p.wetRoad * 1.7f) * (1.0f - smoothstep(35.0f, 45.0f, -W.z));

                    float cover = shv ? underCar(W, car) : 0.0f;
                    for (int j = 1; j <= 8; ++j) {   // dự phòng khi không có dữ liệu xe: nhìn lên trên màn hình tìm vật che sát
                        float2 qu = uv - float2(0.0f, float(j) * 0.018f);
                        if (qu.y <= 0.0f) break;
                        float3 D = posCar(dep, qu, aspect, p, car) - W;
                        cover = max(cover, smoothstep(0.12f, 0.30f, dot(D, up)) * (1.0f - smoothstep(0.9f, 1.6f, length(D))));
                    }
                    wet *= 1.0f - cover;

                    float3 V = normalize(W);
                    float3 Rr = reflect(V, up);
                    float t = 0.15f + 0.02f * length(W);
                    float prevT = 0.0f;
                    float2 hit = float2(-1.0f);
                    for (int i = 0; i < 14; ++i) {
                        float3 S = W + Rr * t;
                        if (S.z > -0.2f) break;
                        float2 su = float2(S.x / (-S.z * car.cam.x * aspect), -S.y / (-S.z * car.cam.x)) * 0.5f + 0.5f;
                        if (su.x < 0.0f || su.x > 1.0f || su.y < 0.0f || su.y > 1.0f) break;
                        if (!isSky(rawDepth(dep, su, p), p)) {
                            float gap = -S.z + posCar(dep, su, aspect, p, car).z;   // >0: tia đã chui ra sau vật
                            if (gap > 0.0f && gap < 0.3f + t * 0.25f) {
                                hit = su;
                                if (pud > 0.01f) {                                   // chia đôi vài lần cho hình trong vũng được nét
                                    float a = prevT, b = t;
                                    for (int j = 0; j < 4; ++j) {
                                        float m = (a + b) * 0.5f;
                                        float3 M = W + Rr * m;
                                        float2 mu = float2(M.x / (-M.z * car.cam.x * aspect), -M.y / (-M.z * car.cam.x)) * 0.5f + 0.5f;
                                        if (-M.z + posCar(dep, mu, aspect, p, car).z > 0.0f) { b = m; hit = mu; } else a = m;
                                    }
                                }
                                break;
                            }
                        }
                        prevT = t;
                        t *= 1.25f;
                    }
                    if (hit.x < 0.0f) {          // không trúng vật: lấy trời đúng theo hướng phản xạ
                        hit = float2(uv.x, 0.08f);
                        if (Rr.z < -0.05f) {
                            float2 far = float2(Rr.x / (-Rr.z * car.cam.x * aspect), -Rr.y / (-Rr.z * car.cam.x)) * 0.5f + 0.5f;
                            if (far.x >= 0.0f && far.x <= 1.0f && far.y >= 0.0f && far.y <= 1.0f && isSky(rawDepth(dep, far, p), p)) hit = far;
                        }
                    }
                    float3 soft = src.sample(smp, hit, level(max(3.5f + bias, 1.0f))).rgb;
                    float3 refl = soft;
                    if (pud > 0.0f) refl = mix(soft, src.sample(smp, hit, level(0.0f)).rgb, pud);

                    float graze = pow(1.0f - saturate(-dot(V, up)), 3.0f);
                    float fres = mix(0.04f + 0.35f * graze, 0.16f + 0.74f * graze, pud);
                    c *= mix(1.0f, mix(mix(1.0f, 0.86f, damp), 0.62f, pud), wet);   // ẩm hơi sẫm, lòng vũng sẫm hẳn
                    c = mix(c, refl, saturate(fres * wet * max(damp, pud)));
                    float grain = smoothstep(0.006f, 0.040f, lmRaw - (l0 + l1 + l2 + l3) * 0.25f);
                    c += (soft * 0.6f + 0.12f) * (grain * damp * (1.0f - pud) * wet * 0.5f) * (1.0f - saturate(c));
                }
            }
        }

        // Mưa bám thân xe: tọa độ local lấy từ bounding box ScriptHookV.
        // Giọt nước pha lê: ba tầng hạt đọng bám chặt trên sơn, vệt chảy chỉ có ở mặt đứng.
        if (p.carRain > 0.001f && car.up.w > 0.001f && depthOK && !sky0 && shv && -P0.z < 75.0f) {
            float keepCarRain = 1.0f - mapFade(uv, p);
            float3 pedUp = normalize(car.up.xyz + float3(0.0f, 1e-4f, 0.0f));
            int pedN = min(int(car.info.z), 8);
            for (int k = 0; k < pedN; ++k) {
                float3 dp = P0 - car.ped[k].xyz;
                float h = dot(dp, pedUp);
                if (h > -1.15f && h < 1.05f) keepCarRain *= smoothstep(0.40f, 0.55f, length(dp - pedUp * h));
            }
            // Nhận diện vùng đèn xe để xử lý khúc xạ ánh sáng riêng, không tắt hẳn nước
            float mxL = max(c.r, max(c.g, c.b));
            float satL = (mxL - min(c.r, min(c.g, c.b))) / max(mxL, 1e-3f);
            float isLamp = saturate(smoothstep(0.62f, 0.85f, mxL) * smoothstep(0.55f, 0.80f, satL) + smoothstep(0.80f, 0.94f, luma(c)));
            keepCarRain *= mix(1.0f, 0.90f, isLamp);
            if (keepCarRain > 0.001f) {
                float4 carP = float4(P0, 1.0f);
                float rainFlow = saturate(max(car.rain.z, smoothstep(0.0f, 0.5f, car.up.w)));   // tạnh mưa nước còn chảy chậm
                float wetBody = saturate(car.up.w * p.carRain) * keepCarRain;
                int carN = min(int(car.info.x), 16);
                float2 ex = float2(px.x, 0.0f), ey = float2(0.0f, px.y);
                float3 xr = posCar(dep, uv + ex, aspect, p, car) - P0, xl = P0 - posCar(dep, uv - ex, aspect, p, car);
                float3 yd = posCar(dep, uv + ey, aspect, p, car) - P0, yu = P0 - posCar(dep, uv - ey, aspect, p, car);
                float3 nS = cross(abs(yd.z) < abs(yu.z) ? yd : yu, abs(xr.z) < abs(xl.z) ? xr : xl);
                nS = nS / max(length(nS), 1e-9f);
                if (dot(nS, P0) > 0.0f) nS = -nS;
                for (int ci = 0; ci < carN; ++ci) {
                    float3 q3 = float3(dot(car.box[ci].r0, carP), dot(car.box[ci].r1, carP), dot(car.box[ci].r2, carP));
                    float3 lo = q3 - car.box[ci].bmin.xyz;
                    float3 hi = car.box[ci].bmax.xyz - q3;
                    if (lo.x > -0.30f && lo.y > -0.40f && lo.z > -0.05f &&
                        hi.x > -0.30f && hi.y > -0.40f && hi.z > -0.25f && lo.z > 0.16f) {
                        float pxM = max(-P0.z, 0.5f) * car.cam.x * 2.0f * px.y;
                        float amount = saturate(p.dropAmount);
                        float size = max(p.dropSize, 0.60f);
                        float farK = clamp(pxM / 0.0045f, 1.0f, 1.5f);   // camera ở xa: nới hạt để còn nhìn thấy
                        float wind = saturate(car.box[ci].bmax.w);
                        float3 nC = abs(float3(dot(car.box[ci].r0.xyz, nS), dot(car.box[ci].r1.xyz, nS), dot(car.box[ci].r2.xyz, nS)));
                        float side = 1.0f - smoothstep(0.45f, 0.85f, nC.z);
                        // Không cho nước bám trong khoang lái (ghế, taplo, người lái, mặt trong cửa; xe mui trần / nhìn xuyên kính)
                        {
                            float3 bMin = car.box[ci].bmin.xyz, bMax = car.box[ci].bmax.xyz;
                            float3 mid = (bMin + bMax) * 0.5f;
                            float3 halfB = max((bMax - bMin) * 0.5f, float3(0.3f));
                            float3 rel = (q3 - mid) / halfB;                     // -1..1 theo ngang, dọc, cao
                            float3 nL = float3(dot(car.box[ci].r0.xyz, nS), dot(car.box[ci].r1.xyz, nS), dot(car.box[ci].r2.xyz, nS));
                            float3 camL = float3(car.box[ci].r0.w, car.box[ci].r1.w, car.box[ci].r2.w);   // vị trí camera trong hệ xe
                            bool twoWheel = bMax.x - bMin.x < 1.25f;             // xe máy, xe đạp: không có cabin, nước bám cả xe
                            bool camInside = !twoWheel && all(camL > bMin - 0.05f) && all(camL < bMax + 0.10f);
                            if (camInside) {                                     // góc nhìn trong xe: chỉ còn nước trên nắp capo
                                if (!(rel.y > 0.48f && nL.z > 0.6f && rel.z < 0.45f)) break;
                            } else if (!twoWheel) {
                                bool cabinY = rel.y > -0.42f && rel.y < 0.32f;
                                bool roof = nL.z > 0.80f && rel.z > 0.35f;
                                bool inner = abs(rel.x) < 0.35f && hi.z > 0.38f && rel.z > -0.35f && !roof;
                                bool backFace = abs(nL.x) > 0.82f && nL.x * rel.x < 0.0f && abs(rel.x) > 0.55f && rel.z < 0.05f;
                                if (cabinY && (inner || backFace)) break;
                            }
                        }
                        float2 sideUV = nC.x >= nC.y ? q3.yz : q3.xz;
                        float2 face = (nC.z >= nC.x && nC.z >= nC.y) ? q3.xy : sideUV;
                        float bead = 0.0f, rad = 0.0f, tw = 0.5f;   // tw: giọt này bắt sáng mạnh hay yếu
                        float2 nd = float2(0.0f);
                        float roofWind = 1.0f - 0.65f * wind * (1.0f - side);

                        // Hạt đọng đứng yên, khô dần rồi có giọt mới. Chỉ vài "giọt chạy" riêng lẻ (bên dưới) mới trôi:
                        // cho cả đám trôi cùng lúc nhìn như tấm nhựa trượt trên xe.
                        bool topFace = nC.z >= nC.x && nC.z >= nC.y;
                        // vị trí dọc thân xe: -1 đuôi, 0 giữa, +1 mũi
                        float along = (q3.y - 0.5f * (car.box[ci].bmin.y + car.box[ci].bmax.y)) /
                                      max(0.5f * (car.box[ci].bmax.y - car.box[ci].bmin.y), 0.5f);
                        float slope = along > 0.15f ? 1.0f : (along < -0.45f ? -1.0f : 0.0f);   // +1 xuôi về mũi, -1 về đuôi

                        // Hai lớp rãnh chảy: mặt đứng chảy xuống; capo và nắp cốp bò chậm xuôi dốc. Vệt loang kéo dài sau giọt.
                        float trail = 0.0f, edgeT = 0.0f, across = 0.0f, sweep = 0.0f;
                        bool onTop = topFace && slope != 0.0f;
                        if ((onTop || (!topFace && side > 0.45f)) && rainFlow > 0.01f) {
                            float sideFade = onTop ? 1.0f : smoothstep(0.45f, 0.75f, side);
                            // đứng yên: chảy thẳng xuống; chạy: rãnh ở hông xe nghiêng về đuôi
                            float slant = (!onTop && nC.x >= nC.y && wind > 0.1f) ? 0.30f * smoothstep(0.1f, 0.7f, wind) : 0.0f;
                            float su = onTop ? q3.x : sideUV.x - slant * (sideUV.y - car.box[ci].bmin.z);
                            float sv = onTop ? -slope * q3.y : sideUV.y;       // v giảm dần theo hướng nước chảy
                            float maxLen = onTop ? 0.25f : 0.55f;
                            float period = maxLen * 1.2f;
                            for (int stream = 0; stream < 2; ++stream) {
                                float laneW = stream == 0 ? 0.052f : 0.074f;
                                float colW = su / laneW + float(stream) * 0.47f;
                                float colId = floor(colW) + float(ci) * 13.0f + (onTop ? 97.0f : 0.0f) + float(stream) * 271.0f;
                                float ch = hash21(float2(colId, 61.3f));
                                if (hash21(float2(colId, 5.7f)) >= (onTop ? 0.65f : 0.94f) * amount) continue;
                                // cộng theo mét/giây rồi đổi ra chu kỳ, nên tốc độ không đổi khi vệt dài hơn
                                float x = car.rain.w * p.dropSpeed * (0.12f + 0.22f * ch) * (onTop ? 0.22f : 1.0f) * (0.55f / period) + ch * 7.0f;
                                float run = x + 0.06f * sin(x * 12.566f);      // khựng rồi trôi tiếp, không bao giờ đi ngược
                                float dz = (fract(sv / period + run) - 0.12f) * period;
                                float ac = (fract(colW) - (0.38f + 0.24f * ch)) * laneW
                                           - laneW * (0.050f * sin(sv * 37.0f + ch * 30.0f) + 0.022f * sin(sv * 91.0f + ch * 11.0f));
                                float rh = min(size * (onTop ? 0.019f : 0.024f) * mix(0.8f, 1.2f, ch), laneW * 0.26f);
                                float2 d = float2(ac, dz * (dz > 0.0f ? 0.70f : 1.10f)) / rh;
                                float dn = length(d);
                                float aa = clamp(pxM / rh * 0.8f, 0.04f, 0.6f);
                                float visibility = 1.0f - smoothstep(2.4f, 4.5f, pxM / rh);
                                float m = (1.0f - smoothstep(1.0f - aa, 1.0f + aa, dn)) * sideFade * visibility * (onTop ? 0.85f : 0.95f);
                                if (m > bead) { bead = m; nd = d / max(1.0f, dn); rad = rh; tw = ch; }
                                if (dz > 0.0f && dz < maxLen) {
                                    float wT = min(rh * (0.75f + 0.75f * smoothstep(0.0f, 0.22f, dz)), laneW * 0.31f);
                                    float a = fabs(ac) / wT;
                                    float tail = 1.0f - smoothstep(maxLen * 0.45f, maxLen, dz);
                                    float t = (1.0f - smoothstep(0.55f, 1.0f, a)) * tail * sideFade * rainFlow * visibility;
                                    if (t > trail) { trail = t; across = ac; edgeT = t * smoothstep(0.40f, 0.80f, a); }
                                    // dòng chảy cuốn trôi hạt đọng nằm trên đường đi
                                    sweep = max(sweep, (1.0f - smoothstep(0.85f, 1.35f, a)) * tail * sideFade * rainFlow * visibility);
                                }
                            }
                        }

                        // Hạt đọng đứng yên, khô dần rồi có giọt mới; chỉ các giọt trong rãnh mới trôi.
                        float dayK = 1.0f - smoothstep(0.15f, 0.70f, p.night);   // 1 = ban ngày, 0 = ban đêm
                        for (int layer = 0; layer < 3; ++layer) {
                            float scale = layer == 0 ? 16.0f : (layer == 1 ? 31.0f : 56.0f);
                            float2 cell = face * scale + float(layer) * 17.3f;
                            float2 id = floor(cell);
                            id.y = fmod(id.y, 512.0f);
                            float2 key = id + float2(float(ci) * 7.0f, float(layer) * 31.0f);
                            float fade = 1.0f, shrink = 1.0f;
                            {                                    // vòng đời: rơi xuống - đọng - khô dần
                                float lh = hash21(key + 91.3f);
                                float age = car.rain.y * (0.06f + 0.09f * lh) * (layer == 2 ? 1.6f : 1.0f) + lh * 7.0f;
                                float ph = fract(age);
                                key += float2(13.1f, 7.9f) * fmod(floor(age), 64.0f);
                                fade = smoothstep(0.0f, 0.03f, ph) * (1.0f - smoothstep(0.72f, 1.0f, ph));
                                shrink = 1.0f - 0.35f * smoothstep(0.55f, 1.0f, ph);
                            }
                            float clump = vnoise(face * (layer == 0 ? 4.5f : (layer == 1 ? 8.0f : 14.0f)) + float(layer) * 9.0f);
                            float density = (layer == 0 ? 0.52f : (layer == 1 ? 0.86f : 0.85f)) * amount *
                                            (0.25f + 1.60f * clump) * mix(1.0f, roofWind, layer == 0 ? 1.0f : 0.55f);
                            density *= (layer == 0 ? 0.40f : (layer == 1 ? 0.80f : 0.90f)) * (topFace ? 1.15f : 0.50f);   // capo, cốp, nóc nhiều hơn hông
                            if (hash21(key + float2(19.7f, 8.1f)) > density) continue;
                            float rm = size * (layer == 0 ? 0.033f : (layer == 1 ? 0.020f : 0.012f));
                            rm *= 0.72f * mix(0.45f, 1.10f, hash21(key + 57.2f)) * farK * (topFace ? 0.80f : 1.0f);
                            float r = min(rm * scale, 0.33f) * shrink;
                            float2 d = fract(cell) - (0.34f + 0.32f * float2(hash21(key + 7.1f), hash21(key + 31.7f)));
                            if (side > 0.5f) d.y *= d.y > 0.0f ? 0.84f : 1.10f;
                            float wob = 1.0f + 0.10f * sin(atan2(d.y, d.x + 1e-5f) * 3.0f + 40.0f * hash21(key + 3.3f));
                            float dn = length(d) / r * wob;
                            float aa = clamp(pxM * scale / r * 0.8f, 0.04f, 0.6f);
                            float visibility = 1.0f - smoothstep(2.4f, 4.5f, pxM * scale / max(r, 1e-5f));
                            float m = (1.0f - smoothstep(1.0f - aa, 1.0f + aa, dn)) * visibility * fade * (1.0f - 0.9f * sweep);
                            if (m > bead) { bead = m; nd = d / r; rad = r / scale; tw = hash21(key + 44.4f); }
                        }

                        // Ngày / đêm
                        float nk = smoothstep(0.15f, 0.70f, p.night);
                        float dayMask = 1.0f - nk;
                        float3 skySpec = max(mip4 - 0.48f, float3(0.0f));

                        // Màng nước Fresnel nhẹ: lớp sơn sẫm bóng khi mưa (không làm sẫm đèn xe).
                        float sheenNoise = vnoise(face * 6.0f + car.rain.x * 0.02f);
                        float wetSheen = (0.55f + 0.45f * smoothstep(0.42f, 0.82f, sheenNoise)) *
                                         (0.05f + 0.16f * (1.0f - abs(dot(nS, normalize(-P0))))) * wetBody * (1.0f - isLamp) *
                                         (1.0f - smoothstep(0.25f, 0.50f, luma(c)));
                        c = mix(c, c * 0.92f + mip4 * 0.035f, wetSheen);
                        {
                            float up = saturate(dot(nS, pedUp));
                            float fres = pow(1.0f - saturate(abs(dot(nS, normalize(-P0)))), 3.0f);
                            float3 env = src.sample(smp, float2(uv.x, max(uv.y - 0.22f, 0.01f)), level(2.0f)).rgb;
                            float k = saturate(0.05f + 0.16f * up + 0.45f * fres) * wetBody * (1.0f - isLamp) * (1.0f - 0.7f * smoothstep(0.25f, 0.50f, luma(c)));
                            float3 wetPaint = saturate((c - 0.5f) * 1.10f + 0.5f) * 0.90f;   // sẫm và tương phản hơn
                            c = mix(c, wetPaint, 0.70f * wetBody * (1.0f - isLamp));
                            c += max(env - c, float3(0.0f)) * k;
                        }
                        if (trail > 0.0f) {
                            float2 uvW = uv + float2(across * (0.30f + 0.25f * isLamp) / max(-P0.z, 1.0f), 0.0f);
                            if (abs(posCar(dep, uvW, aspect, p, car).z - P0.z) > 0.06f) uvW = uv;
                            float3 wetC = src.sample(smp, uvW, level(0.0f)).rgb;
                            c = mix(c, wetC * mix(0.90f, 1.02f, isLamp), trail * wetBody * 0.60f * (1.0f - 0.7f * smoothstep(0.25f, 0.50f, luma(c))));
                            c += (skySpec * 0.26f + 0.040f) * (edgeT * wetBody * dayMask * (1.0f - isLamp) * (1.0f - 0.8f * smoothstep(0.30f, 0.70f, luma(c))));
                            c += normalize(max(c, float3(0.01f))) * (0.14f * edgeT * wetBody * isLamp);
                        }

                        if (bead > 0.0f || edgeT > 0.0f) {
                            // Ban đêm chỉ lấy màu từ nguồn sáng thật quanh xe, kẹp ngưỡng để không bệt trắng.
                            float3 lampSample = src.sample(smp, uv + float2(nd.x * 0.16f / aspect, -0.10f + nd.y * 0.10f), level(2.5f)).rgb;
                            float lampEnergy = saturate((luma(lampSample) - 0.16f) * 2.2f);
                            float3 lampColor = min(max(lampSample - 0.12f, float3(0.0f)), float3(0.55f));
                            float nightLamp = nk * lampEnergy;
                            c += lampColor * (0.28f * lampEnergy) * edgeT * wetBody * nk * (1.0f - smoothstep(0.25f, 0.50f, luma(c)));

                            if (bead > 0.0f) {
                                float dn = saturate(length(nd));
                                float rpx = min(rad / max(pxM, 1e-5f), 12.0f);
                                float soft = clamp(pxM / max(rad, 1e-5f) * 0.6f, 0.0f, 0.22f);   // hạt nhỏ: nới các dải cho vẫn thấy khối
                                // Lòng giọt: thấu kính cong, ảnh lật ngược, pha 82% lên sơn.
                                float lensCurve = (1.0f - dn * dn) * 1.15f;
                                float3 lens = src.sample(smp, uv + float2(-nd.x, nd.y) * rpx * (0.9f + 1.9f * lensCurve) * px, level(0.0f)).rgb;
                                lens *= min(1.0f, (luma(c) + 0.22f) / max(luma(lens), 1e-3f));   // không hút vùng cháy của đèn
                                float3 drop = mix(c, lens, 0.82f);
                                float spread = min(0.55f * pxM / max(rad, 1e-5f), 0.22f);   // đốm sáng không nhỏ hơn 1 pixel
                                float glint1 = 1.0f - smoothstep(0.03f, mix(0.20f, 0.13f, nk) + spread, length(nd - float2(-0.28f, 0.44f)));
                                float glint2 = 1.0f - smoothstep(0.04f, 0.18f + spread, length(nd - float2(0.22f, -0.48f)));
                                float rimL = smoothstep(0.66f - soft, 0.90f, dn) * (1.0f - smoothstep(0.92f, 1.0f, dn));
                                float edgeDark = smoothstep(0.64f - soft, 0.94f, dn);
                                float bottomShadow = smoothstep(0.72f - soft, 0.98f, dn) * smoothstep(0.15f, 0.85f, -nd.y);
                                float caustic = smoothstep(0.30f - soft, 0.56f, dn) * (1.0f - smoothstep(0.70f, 0.90f + soft * 0.4f, dn)) *
                                                smoothstep(0.20f, 0.85f, -nd.y);
                                float paleDay = smoothstep(0.25f, 0.50f, luma(c)) * (1.0f - isLamp);   // sơn đang sáng: trắng hoặc bị đèn chiếu   // sơn sáng ban ngày: viền bớt đen
                                edgeDark *= 1.0f - 0.75f * paleDay;
                                bottomShadow *= 1.0f - 0.65f * paleDay;
                                drop *= 1.0f - edgeDark * mix(0.34f, 0.26f, nk) * (0.65f + 0.35f * smoothstep(-0.6f, 0.7f, nd.y)) * (1.0f - 0.55f * isLamp);
                                drop *= 1.0f - bottomShadow * mix(0.30f, 0.20f, nk) * (1.0f - 0.55f * isLamp);
                                float room = mix(1.0f - 0.85f * smoothstep(0.40f, 0.75f, luma(c)), 0.35f, isLamp);
                                drop += (c * 0.34f + skySpec * 0.26f + 0.045f) * (caustic * dayMask * room);
                                drop += (c * 0.22f + lampColor * 0.60f * lampEnergy + 0.028f) * (caustic * nk * room);
                                // mỗi giọt sáng một kiểu: đa số chỉ lờ mờ, vài giọt lóe mạnh (tránh đều tăm tắp như nhựa)
                                float spark = smoothstep(0.30f, 1.0f, tw);
                                spark *= spark;
                                drop += room * (skySpec * 0.80f + 0.20f) * (glint1 * (0.50f + 0.90f * spark) * dayMask)
                                      + (skySpec * 0.35f + 0.06f) * glint2 * dayMask
                                      + (skySpec * 0.32f + 0.045f) * rimL * dayMask;
                                drop += room * float3(0.36f, 0.39f, 0.46f) * ((glint1 * (0.24f + 0.80f * spark) + 0.15f * glint2 + 0.07f * rimL) * nk);   // chấm sáng ánh trời đêm
                                drop += room * lampColor * (glint1 * 1.35f * spark + glint2 * 0.18f + rimL * 0.16f) * nightLamp * (1.0f - 0.6f * isLamp);
                                // Hiệu ứng thấu kính bẻ cong ánh sáng đèn qua giọt nước trong suốt
                                float3 lampLens = src.sample(smp, uv + float2(-nd.x, nd.y) * rpx * (3.5f + 4.5f * lensCurve) * px, level(0.0f)).rgb;
                                float coreClip = smoothstep(0.65f, 0.95f, luma(c));
                                float3 lampCore = min(lampLens, float3(mix(0.95f, 0.58f, coreClip)));
                                float rim3D = 1.0f - (edgeDark * 0.58f + bottomShadow * 0.42f) * (0.55f + 0.45f * coreClip);
                                float3 lampHighlight = float3(1.0f) * (glint1 * 0.45f + rimL * 0.20f) + normalize(max(c, float3(0.01f))) * (caustic * 0.35f);
                                float3 lampDrop = clamp(lampCore * rim3D + lampHighlight, float3(0.0f), float3(1.05f));
                                drop = mix(drop, lampDrop, isLamp * 0.95f);
                                // sơn sáng ban ngày: hạt trong suốt, chỉ có bóng mảnh phía dưới và chấm sáng, không phủ xám
                                float3 clearDrop = c * (1.0f - 0.22f * bottomShadow - 0.05f * edgeDark) + (1.0f - saturate(c)) * (0.90f * glint1 + 0.30f * caustic + lampColor * (0.80f * glint1 * nightLamp));
                                drop = mix(drop, clearDrop, paleDay);
                                c = mix(c, drop, bead * wetBody * mix(0.80f, 1.0f, tw) * mix(1.0f, 0.70f, dayMask * (1.0f - paleDay)));
                            }
                        }
                        if (car.info.y > 0.5f) c = mix(c, float3(0.1f, 1.0f, 0.2f), 0.45f);
                        break;
                    }
                }
            }
        }

        // Đèn gầm bị vô hiệu hóa vĩnh viễn: không tạo quầng/vệt màu dưới xe.
        if (false && p.underglow > 0.0f && car.info.x > 0.5f && depthOK && !sky0) {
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
            g *= smoothstep(0.9f, 1.5f, -gP.z);
            float hue = p.glowHue >= 0.99f ? fract(p.time * 0.12f) : p.glowHue;      // kéo hết cỡ = đổi 7 màu
            float3 col = saturate(abs(fract(float3(hue) + float3(0.0f, 0.6667f, 0.3333f)) * 6.0f - 3.0f) - 1.0f);
            c += col * (g * p.underglow) * (c * 0.8f + 0.35f) * (1.0f - saturate(c) * 0.5f);
        }

        // bóng sơn / kim loại: làm bật các đốm phản sáng
        if (p.gloss > 0.0f) {
            float around = luma(src.sample(smp, uv, level(max(3.0f + bias, 1.0f))).rgb);
            float lc = luma(c);
            float spec = max(lc - around, 0.0f) * smoothstep(0.3f, 0.75f, lc);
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
                bool sky = depthOK && sky0;
                c += float3(0.75f, 0.82f, 1.0f) * (f * p.lightning * (sky ? 0.55f : 0.20f)) * (1.0f - saturate(c));
            }
        }

        if (p.spotMeter > 0.001f && p.autoExp > 1.0f)     // nâng sáng nhưng giữ lại chỗ đã chói
            c *= p.exposure * mix(p.autoExp, 1.0f, smoothstep(0.65f, 1.0f, luma(c)));
        else c *= p.exposure * p.autoExp;

        // tông theo bầu trời: âm u / mưa ngả lạnh, trời nắng ngả ấm
        if (p.weatherTint > 0.001f) {
            float3 skyC = src.sample(smp, float2(0.5f, 0.08f), level(max(7.0f + bias, 1.0f))).rgb;
            float sl = luma(skyC);
            float chroma = max(skyC.r, max(skyC.g, skyC.b)) - min(skyC.r, min(skyC.g, skyC.b));
            float grey = 1.0f - smoothstep(0.05f, 0.18f, chroma);
            float cool = max(grey * (1.0f - smoothstep(0.60f, 0.85f, sl)), saturate(car.rain.z));
            float warm = (1.0f - cool) * smoothstep(0.35f, 0.70f, sl);
            float3 tint = mix(float3(1.0f), float3(0.94f, 0.99f, 1.05f), cool);
            tint = mix(tint, float3(1.045f, 1.01f, 0.95f), warm);
            c *= mix(float3(1.0f), tint, p.weatherTint * (1.0f - p.night));
        }

        // tone điện ảnh (đường cong ACES), pha theo filmic
        if (p.filmic > 0.0f) {
            float3 lin = saturate(c) * saturate(c) * 0.6f;
            float3 aces = (lin * (2.51f * lin + 0.03f)) / (lin * (2.43f * lin + 0.59f) + 0.14f);
            float3 film = float3(sqrt(saturate(aces.x / 0.673f)), sqrt(saturate(aces.y / 0.673f)), sqrt(saturate(aces.z / 0.673f)));
            c = mix(c, film, p.filmic);
        }

        // tone AgX rút gọn: vùng cháy sáng chuyển màu mượt
        float agxAmt = max(p.agx, 0.3f * (p.dlssGI * (1.0f - calm)));   // ánh sáng nảy của DLSS 5 cần vai cong mềm
        if (agxAmt > 0.0f) {
            float3 al = pow(max(c, float3(1e-4f)), float3(2.2f));
            float3 x = saturate((log2(al) + 12.47f) / 16.5f);
            float3 x2 = x * x;
            float3 x4 = x2 * x2;
            float3 ag = 15.5f * x4 * x2 - 40.14f * x4 * x + 31.96f * x4 - 6.868f * x2 * x + 0.4298f * x2 + 0.1191f * x - 0.00232f;
            c = mix(c, saturate(ag), agxAmt);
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

        if (p.density > 0.0f) {   // màu sâu: màu càng đậm càng trầm xuống và đầy hơn, da trời / xám giữ nguyên
            float hiC = max(c.x, max(c.y, c.z));
            float sv = saturate((hiC - min(c.x, min(c.y, c.z))) / max(hiC, 0.05f));
            c = mix(float3(luma(c)), c, 1.0f + 0.22f * p.density * sv * (1.0f - sv)) * (1.0f - 0.20f * p.density * sv);
        }
        if (p.bleach > 0.0f) {
            float bl = luma(c);
            float3 ov = (bl < 0.5f) ? (2.0f * c * bl) : (1.0f - 2.0f * (1.0f - c) * (1.0f - bl));
            c = mix(c, saturate(ov), p.bleach);
        }
        if (p.technicolor > 0.0f) c = mix(c, saturate(c + (c - (c.gbr + c.brg) * 0.5f) * 0.45f), p.technicolor);

        // HDR cục bộ: nâng vùng khuất, dịu vùng chói theo độ sáng xung quanh
        if (p.localTone > 0.0f) {
            float around = luma(mip4);
            float gain = 1.0f + p.localTone * (1.0f - calm) * (0.7f * (1.0f - smoothstep(0.0f, 0.5f, around)) - 0.25f * smoothstep(0.55f, 1.0f, around));
            c *= mix(gain, 1.0f, smoothstep(0.7f, 1.0f, luma(c)));
        }
        // chỉnh riêng màu trời / cây / đỏ
        if (p.skyColorSat != 0.0f || p.leafSat != 0.0f || p.redSat != 0.0f) {
            float y = luma(c);
            float blueW  = saturate((c.b - max(c.r, c.g * 0.85f)) * 5.0f);
            float greenW = saturate((c.g - max(c.r * 0.92f, c.b)) * 7.0f);
            float redW   = saturate((c.r - max(c.g, c.b) * 1.25f) * 5.0f);
            float k = p.skyColorSat * blueW + p.leafSat * greenW + p.redSat * redW;
            c = saturate(mix(float3(y), c, max(1.0f + k, 0.0f)));
        }
        // độ sáng riêng: trời / lá / màu ấm
        if (abs(p.skyLum) > 0.001f || abs(p.leafLum) > 0.001f || abs(p.warmLum) > 0.001f) {
            float skyW = depthOK ? (sky0 ? 1.0f : 0.0f) : saturate((c.b - max(c.r, c.g * 0.85f)) * 5.0f);
            float leafW = saturate((c.g - max(c.r * 0.92f, c.b)) * 7.0f);
            float warmW = saturate((c.r - c.b) * 4.0f) * saturate((c.r - c.g * 0.95f) * 8.0f) * (1.0f - skyW);
            float k = dot(float3(p.skyLum, p.leafLum, p.warmLum), float3(skyW, leafW, warmW));
            c = saturate(c * max(1.0f + 0.35f * k, 0.0f));
        }
        // tách tông: màu riêng cho vùng tối và vùng sáng
        if (p.splitShadow > 0.0f || p.splitHigh > 0.0f) {
            float y = luma(saturate(c));
            float3 a = saturate(abs(fract(p.shadowHue + float3(1.0f, 0.6667f, 0.3333f)) * 6.0f - 3.0f) - 1.0f);
            float3 b = saturate(abs(fract(p.highHue + float3(1.0f, 0.6667f, 0.3333f)) * 6.0f - 3.0f) - 1.0f);
            c += (a - luma(a)) * (0.14f * p.splitShadow * (1.0f - smoothstep(0.0f, 0.65f, y)));
            c += (b - luma(b)) * (0.14f * p.splitHigh * smoothstep(0.35f, 1.0f, y));
            c = saturate(c);
        }
        // đêm ngả xanh
        if (p.nightBlue > 0.0f) {
            float dusk = p.night * (1.0f - smoothstep(0.0f, 0.5f, luma(c)));
            c = mix(c, luma(c) * float3(0.7f, 0.88f, 1.3f), p.nightBlue * dusk);
        }
        // đen trắng, chỉ giữ màu đỏ
        if (p.colorPop > 0.0f) {
            float keep = saturate((c.r - max(c.g, c.b) * 1.3f) * 6.0f);
            c = mix(c, float3(luma(c)), p.colorPop * (1.0f - keep));
        }
        // viền truyện tranh: tô đậm mép, gom màu thành mảng
        if (p.toon > 0.0f) {
            float3 flat6 = floor(saturate(c) * 6.0f + 0.5f) / 6.0f;
            c = mix(c, flat6 * (1.0f - 0.85f * smoothstep(0.08f, 0.3f, edgeR)), p.toon);
        }

        if (p.lookId > 0.5f) c = mix(c, grade(saturate(c), int(p.lookId + 0.5f)), p.lookAmt);

        // vệt đèn đêm: kéo theo chuyển động của camera
        if (p.nightTrails > 0.0f && p.night > 0.25f) {
            float2 dir = car.motion.xy + (uv - 0.5f) * min(car.motion.z * 0.0025f, 0.08f);
            float len = length(dir);
            if (len > 0.002f) {
                dir *= min(len, 0.05f) / len * p.nightTrails * (0.4f + 1.2f * p.trailDecay);
                float3 trail = float3(0.0f);
                for (int i = 1; i <= 5; ++i) {
                    float3 s = src.sample(smp, uv - dir * (float(i) / 5.0f), level(max(1.0f + bias, 0.0f))).rgb;
                    trail = max(trail, s * smoothstep(0.78f, 0.92f, luma(s)) * max(1.0f - float(i) / 6.0f * (1.5f - p.trailDecay), 0.0f));
                }
                c += trail * (smoothstep(0.25f, 0.5f, p.night)) * (1.0f - saturate(c));
            }
        }
        // hơi nóng: cảnh xa rung nhẹ vào ban ngày
        if (p.heat > 0.0f && !sky0 && depthOK) {
            float w = smoothstep(30.0f, 120.0f, linDepth(z0, p)) * (1.0f - p.night) * p.heat;
            if (w > 0.0f) {
                float2 off = float2(sin(uv.y * 420.0f + p.time * 9.0f), sin(uv.x * 260.0f - p.time * 7.0f)) * px * 2.5f * w;
                c += src.sample(smp, uv + off, level(0.0f)).rgb - base.rgb;
            }
        }
        // chạy nhanh: mép màn hình kéo mờ về phía ngoài, tối viền nhẹ
        if (p.speedFx > 0.0f) {
            float w = smoothstep(10.0f, 35.0f, car.motion.z) * p.speedFx * smoothstep(0.25f, 0.9f, length(q));
            if (w > 0.0f) {
                float3 sum = float3(0.0f);
                for (int i = 1; i <= 6; ++i) sum += src.sample(smp, uv - (uv - 0.5f) * (0.012f * float(i) * w), level(0.0f)).rgb;
                c += (sum / 6.0f - base.rgb) * saturate(w * 2.0f);
                c *= 1.0f - 0.2f * w;
            }
        }
        // LUT kiểu PC, tự chuyển giữa file ngày và file đêm
        if (p.lutAmt > 0.0f && qvEnabled == 0u) {
            float3 in3 = saturate(c);
            float3 day = c;
            if (p.lutDay > 0.5f) {
                float ln = float(lutTex.get_width());
                day = lutTex.sample(smp, in3 * ((ln - 1.0f) / ln) + 0.5f / ln, level(0.0f)).rgb;
            }
            float3 dark = day;
            if (p.lutNight > 0.5f) {
                float ln = float(lutNightTex.get_width());
                dark = lutNightTex.sample(smp, in3 * ((ln - 1.0f) / ln) + 0.5f / ln, level(0.0f)).rgb;
            }
            c = mix(c, mix(day, dark, saturate(p.lutWeatherMix)), p.lutAmt);
        }
        // máy quay cũ: lệch màu, sọc ngang, dải nhiễu trôi
        if (p.vhs > 0.0f) {
            float2 off = float2(px.x * 6.0f * p.vhs, 0.0f);
            c.r += (src.sample(smp, uv + off, level(0.0f)).r - base.r) * p.vhs;
            c.b += (src.sample(smp, uv - off, level(0.0f)).b - base.b) * p.vhs;
            float band = smoothstep(0.03f, 0.0f, abs(fract(uv.y - p.time * 0.12f) - 0.5f));
            float grit = fract(sin(dot(floor(float2(gid) / 3.0f) + fract(p.time) * 37.0f, float2(12.9898f, 78.233f))) * 43758.5453f);
            c *= 1.0f - 0.12f * p.vhs * (0.5f + 0.5f * sin(uv.y * size.y * 1.6f));
            c += (grit - 0.5f) * p.vhs * (0.05f + 0.2f * band);
        }
        // v53: các hiệu ứng screen-space mới. Tất cả đều giới hạn trước bước mapCore cuối.
        if (p.skyExposure != 1.0f || p.groundContrast != 1.0f) {
            if (sky0) c *= p.skyExposure;
            else c = (c - 0.18f) * p.groundContrast + 0.18f;
        }
        if (sky0 && depthOK && p.night > 0.35f && p.nightStars > 0.001f) {
            float2 cam = float2(car.wx.x + car.wy.y, car.wx.y - car.wy.x);
            float ca = atan2(cam.y, cam.x);
            float2 st = uv - 0.5f;
            float2 rot = float2(st.x * cos(ca) - st.y * sin(ca), st.x * sin(ca) + st.y * cos(ca));
            float2 cell = floor(rot * float2(520.0f, 300.0f));
            float rnd = hash21(cell);
            float starDot = 1.0f - smoothstep(0.02f, 0.18f, length(fract(rot * float2(520.0f,300.0f))-0.5f));
            float twinkle = 0.72f + 0.28f * sin(p.time * (1.2f + rnd * 2.5f) + rnd * 40.0f);
            float milky = exp(-pow((rot.y + 0.10f * sin(rot.x * 8.0f)) * 9.0f, 2.0f)) * 0.10f;
            c += (float3(0.72f,0.82f,1.0f) * starDot * step(0.994f,rnd) * twinkle + float3(0.20f,0.25f,0.42f)*milky) * p.nightStars * smoothstep(0.2f,0.8f,p.night);
        }
        if (sky0 && p.night > 0.4f && p.aurora > 0.001f) {
            float wave = sin(uv.x * 13.0f + p.time * 0.18f + sin(uv.x * 5.0f + p.time * 0.07f));
            float band = exp(-pow((uv.y - (0.20f + 0.035f * wave)) * 18.0f, 2.0f));
            float3 aur = mix(float3(0.08f,0.95f,0.62f), float3(0.48f,0.20f,0.90f), saturate(0.5f + 0.5f * sin(uv.x * 4.0f + p.time * 0.1f)));
            c += aur * band * p.aurora * smoothstep(0.4f,0.9f,p.night);
        }
        if (sky0 && p.night < 0.4f && p.rainbow > 0.001f && car.up.w > 0.15f && p.sunK > 0.15f) {
            float2 sunDir = normalize(float2(p.sunX - 0.5f, p.sunY - 0.5f) + float2(0.0001f));
            float arc = abs(length((uv - 0.5f) - sunDir * 0.40f) - 0.52f);
            float rb = exp(-arc * 85.0f) * smoothstep(0.2f,0.7f,uv.y);
            float hue = fract((atan2((uv.y-0.5f),(uv.x-0.5f)) + 3.14159f) / 6.28318f + 0.15f);
            float3 rainbowCol = 0.5f + 0.5f*cos(6.28318f*(hue+float3(0.0f,0.66f,0.33f)));
            c = mix(c, rainbowCol, rb * p.rainbow * 0.22f);
        }
        if (sky0 && p.cloudContrast > 0.001f) {
            float lumSky = luma(c);
            float cloudMask = smoothstep(0.42f,0.82f,lumSky);
            c = mix(c * float3(0.91f,0.96f,1.04f), c * (1.0f + (cloudMask - 0.35f) * 0.32f), p.cloudContrast);
        }
        if (!sky0 && p.night > 0.3f && p.sodiumFix > 0.001f) {
            float orange = saturate((c.r - c.b) * 1.8f) * (1.0f - saturate(c.b * 1.5f));
            c = mix(c, float3(c.r * 0.97f, c.g * 1.025f, c.b * 1.10f), orange * p.sodiumFix);
        }
        if (depthOK && !sky0 && p.dashGlow > 0.001f && linDepth(z0,p) < 1.35f && uv.y > 0.45f) {
            float mx = max(max(c.r,c.g),c.b), mn = min(min(c.r,c.g),c.b);
            float vivid = smoothstep(0.10f,0.35f,mx-mn) * smoothstep(0.22f,0.65f,mx);
            c += c * vivid * p.dashGlow * 0.22f;
        }
        // FLIR giả lập screen-space: nền nhiệt lạnh đen/trắng, điểm sáng và biên nóng chuyển cam/vàng.
        if (p.flirMode > 0.001f) {
            float thermalLum = saturate(luma(c));
            float hotEdge = 0.0f;
            if (depthOK) {
                float2 e = px * 1.5f;
                float lR = luma(src.sample(smp, clamp(uv+float2(e.x,0.0f),float2(0.001f),float2(0.999f)),level(0.0f)).rgb);
                float lL = luma(src.sample(smp, clamp(uv-float2(e.x,0.0f),float2(0.001f),float2(0.999f)),level(0.0f)).rgb);
                float lU = luma(src.sample(smp, clamp(uv-float2(0.0f,e.y),float2(0.001f),float2(0.999f)),level(0.0f)).rgb);
                float lD = luma(src.sample(smp, clamp(uv+float2(0.0f,e.y),float2(0.001f),float2(0.999f)),level(0.0f)).rgb);
                hotEdge = saturate((abs(lR-lL)+abs(lU-lD))*1.8f);
            }
            float hot = saturate(smoothstep(0.48f,0.92f,thermalLum)*0.82f + smoothstep(0.24f,0.68f,hotEdge)*0.42f);
            float mono = pow(saturate((thermalLum-0.08f)*1.55f),1.35f);
            float3 thermal = mix(float3(mono*0.82f), float3(1.0f,0.78f,0.16f), smoothstep(0.32f,0.78f,hot));
            thermal = mix(thermal, float3(1.0f,0.20f,0.025f), smoothstep(0.78f,1.0f,hot)*0.82f);
            c = mix(c, thermal, p.flirMode);
        }
        if (p.impactFx > 0.001f) {
            float impulse = smoothstep(0.08f,0.65f,length(car.motion.xy) + abs(car.motion.z)*0.01f);
            float edge = smoothstep(0.22f,0.48f,length((uv-0.5f)*float2(1.0f,1.4f)));
            c = mix(c, c * float3(1.0f,0.72f,0.72f), impulse*edge*p.impactFx*0.22f);
        }
        if (depthOK && p.waterDepthTint > 0.001f && !sky0 && luma(c) < 0.42f && c.b > c.r*1.05f) {
            float water = smoothstep(0.08f,0.42f,c.b-c.r) * p.waterDepthTint;
            c = mix(c, c * float3(0.88f,1.04f,1.16f) + float3(0.0f,0.025f,0.035f), water*0.45f);
        }
        if (depthOK && !sky0 && p.carHeadlightPool > 0.001f && p.night > 0.25f && !mapFade(uv,p)) {
            float pool = 0.0f;
            int countCar = min(int(car.info.x),16);
            for (int ci=0; ci<countCar; ++ci) {
                float4 wp = float4(Pw,1.0f);
                float3 q3 = float3(dot(car.box[ci].r0,wp),dot(car.box[ci].r1,wp),dot(car.box[ci].r2,wp));
                float front = smoothstep(car.box[ci].bmax.y,car.box[ci].bmax.y+2.5f,q3.y) * smoothstep(4.0f,0.2f,length(q3.xz));
                float rear = smoothstep(-car.box[ci].bmin.y, -car.box[ci].bmin.y+2.0f,-q3.y) * smoothstep(3.5f,0.2f,length(q3.xz));
                pool = max(pool,front*0.16f + rear*0.12f);
            }
            c += float3(1.0f,0.78f,0.54f)*pool*p.carHeadlightPool;
        }
        if (!sky0 && p.ssrtgi > 0.001f && depthOK) {
            float2 j = (bayer4(gid) - 0.5f) * 2.0f;
            float2 d0 = float2(0.003f,0.0f), d1 = float2(-0.003f,0.0f), d2 = float2(0.0f,0.003f), d3 = float2(0.0f,-0.003f);
            float3 bounce = src.sample(smp, clamp(uv+d0+j*0.0008f,float2(0.001f),float2(0.999f)),level(1.0f)).rgb;
            bounce += src.sample(smp, clamp(uv+d1-j*0.0008f,float2(0.001f),float2(0.999f)),level(1.0f)).rgb;
            bounce += src.sample(smp, clamp(uv+d2+j.yx*0.0008f,float2(0.001f),float2(0.999f)),level(1.0f)).rgb;
            bounce += src.sample(smp, clamp(uv+d3-j.yx*0.0008f,float2(0.001f),float2(0.999f)),level(1.0f)).rgb;
            bounce *= 0.25f;
            float dark = (1.0f - smoothstep(0.18f,0.65f,luma(c))) * aoOpen;
            c += bounce * dark * p.ssrtgi * 0.035f;
        }
        // DLSS Real Cinema Tone: shoulder highlight + toe mềm, giữ màu và chi tiết mây trời.
        if (p.dlssCinemaTone > 0.001f) {
            float toneAmt = p.dlssCinemaTone;
            float lumIn = max(luma(c), 1e-4f);
            float shoulder = lumIn / (1.0f + lumIn * 0.32f);
            float toe = lumIn + (0.085f - lumIn) * (1.0f - smoothstep(0.0f, 0.24f, lumIn)) * 0.10f;
            float mappedLum = mix(lumIn, max(shoulder * 1.32f, toe), toneAmt);
            float gain = min(mappedLum / lumIn, 1.32f);          // chỉ nhân màu tối đa bằng phần sáng
            c = c * gain + (mappedLum - luma(c) * gain);             // phần nâng còn lại là xám, không đổi màu
            c = mix(c, (c - 0.18f) * 1.035f + 0.18f, toneAmt * 0.18f);
        }
        // Bộ hiệu ứng kiểu ReShade (viết riêng cho bản này). Thanh nào = 0 thì bỏ qua, không tốn máy.
        if (p.rsLift != 0.0f) c += p.rsLift * 0.12f * (1.0f - saturate(c));
        if (p.rsGain != 0.0f) c *= 1.0f + p.rsGain * 0.35f;
        if (p.rsCurves > 0.0f) {
            float y = saturate(luma(c));
            float sy = y * y * (3.0f - 2.0f * y);
            c += (sy - y) * p.rsCurves;
        }
        if (p.rsDpx > 0.0f) {   // phim in: đường cong riêng cho từng kênh
            float3 k = saturate(c);
            float3 f = 1.0f / (1.0f + exp((float3(0.46f, 0.49f, 0.52f) - k) * 6.5f));
            float3 f0 = 1.0f / (1.0f + exp(float3(0.46f, 0.49f, 0.52f) * 6.5f));
            float3 f1 = 1.0f / (1.0f + exp((float3(0.46f, 0.49f, 0.52f) - 1.0f) * 6.5f));
            f = (f - f0) / (f1 - f0);
            f = mix(float3(luma(f)), f, 1.12f);
            c = mix(c, f, p.rsDpx);
        }
        if (p.rsSepia > 0.0f) c = mix(c, luma(c) * float3(1.20f, 1.00f, 0.74f), p.rsSepia);
        if (p.rsMono > 0.0f) c = mix(c, float3(luma(c)), p.rsMono);
        if (p.rsPoster > 0.0f) {
            float steps = mix(32.0f, 5.0f, p.rsPoster);
            c = floor(saturate(c) * steps + 0.5f) / steps;
        }
        if (p.rsCrt > 0.0f) {   // màn hình bóng đèn hình: sọc ngang + ô màu RGB
            float row = 0.5f + 0.5f * cos(float(gid.y) * 2.0943951f);
            uint m = gid.x % 3u;
            float3 mask = float3(m == 0u ? 1.0f : 0.82f, m == 1u ? 1.0f : 0.82f, m == 2u ? 1.0f : 0.82f);
            c *= mix(float3(1.0f), mask * (0.78f + 0.22f * row) * 1.22f, p.rsCrt);
        }
        c *= 1.0f - p.vignette * smoothstep(0.2f, 2.0f, length(q));
        if (p.dehaze > 0.0f) {
            float veil = p.dehaze * 0.12f;
            c = saturate((c - veil) / (1.0f - veil));
        }
        // mặt đường dưới gầm bị đen đặc (bóng của game + chỉnh màu): nâng lại cho còn thấy đường
        if (false && p.underLift > 0.0f && shv && depthOK && !sky0 && car.cam.x > 0.01f && -P0.z < 40.0f && !onCarBody(P0, car)) {
            float dk = 1.0f - smoothstep(0.03f, 0.30f, luma(c));
            if (dk > 0.0f) c += float3(0.085f, 0.088f, 0.095f) * (p.underLift * underCar(P0, car) * dk * mix(1.0f, 0.35f, saturate(p.night)));
        }
        c += c * (p.night * p.nightBright * 0.8f) * (1.0f - saturate(luma(c)));       // đêm: nâng vùng tối
        c *= float3(1.0f + 0.2f * p.red, 1.0f + 0.2f * p.green, 1.0f + 0.2f * p.blue);
        float n = fract(sin(dot(float2(gid) + fract(p.time) * 91.7f, float2(12.9898f, 78.233f))) * 43758.5453f);
        c += (n - 0.5f) * p.grain * mix(1.0f, 0.52f, p.night) * 2.0f;
        c += (fract(n * 13.37f) - 0.5f) / 255.0f;          // chống sọc dải màu
        // Live QuantV-equivalent 17-stage chain: 2 LUT + 7 color/lighting + 3 post + 5 DoF.
        // All stages execute in the real enb render kernel; disabled stages are no-ops.
        bool qvLive = (qvEnabled != 0u);
        float qvAmount = qvLive ? 1.0f : 0.0f;
        // LUT pass 1: weather/time LUT pair; pass 2: interior-aware LUT contribution.
        c = qv_lut_pass_weather(c, lutTex, lutNightTex, p, qvLive);
        c = qv_lut_pass_interior(c, lutTex, lutNightTex, p, qvLive);
        // Color & lighting passes 1..7.
        c = qv_color_pass_balance(c, p, qvLive);
        c = qv_color_pass_curves(c, qvLive);
        c = qv_color_pass_tonemap(c, qvLive);
        c = qv_color_pass_bloom(c, src, uv, px, p.bloom, qvLive);
        c = qv_color_pass_lighting(c, p, qvLive);
        c = qv_color_pass_dirt(c, qv18673, qv18690, uv, p.lensDirt, qvLive);
        c = qv_color_pass_distortion(c, qvDX, qv18673, qv18690, src, uv, px,
                                     qvAmount * (0.15f + 0.35f * saturate(car.rain.z)),
                                     (qvLive && car.rain.z > 0.015f));
        // Post passes: color AA, FXAA, contrast-adaptive sharpening.
        c = qv_post_pass_colAA(c, src, uv, px, qvLive);
        c = qv_post_pass_fxaa(c, src, uv, px, max(p.fxaa, p.smaaEdge), qvLive);
        c = qv_post_pass_cas(c, src, uv, px, max(p.cas, p.sharpenPlus), qvLive);
        // Depth-of-field passes: CoC, bokeh gather, smoothing, composition, highlight recovery.
        float qvCoC = qv_dof_pass_coc(dep, uv, p, qvLive && depthOK);
        float3 qvBokeh = qv_dof_pass_bokeh(c, src, uv, px, qvCoC, qvLive && depthOK);
        float3 qvSmooth = qv_dof_pass_smooth(c, qvBokeh, qvCoC, qvLive && depthOK);
        c = qv_dof_pass_compose(c, qvSmooth, qvCoC, qvLive && depthOK);
        c = qv_dof_pass_highlights(c, qvBokeh, qvCoC, qvLive && depthOK);
        if (uv.y < p.letterbox || uv.y > 1.0f - p.letterbox) c = float3(0.0f);
        // QuantV lens-rain overlay: chỉ kích hoạt khi đã nạp đúng texture và game đang có mưa.
        // mapFade giữ nguyên HUD/minimap; dx cung cấp độ lệch UV cho khúc xạ rất nhẹ.
        if (qvEnabled != 0u && car.rain.z > 0.015f) {
            float2 qvUV = uv * float2(1.0f, 1.0f);
            float4 qvDrop = qvLensRain.sample(smp, qvUV);
            float2 qvOffset = (qvDX.sample(smp, qvUV).rg - 0.5f) * (0.0015f * saturate(car.rain.z));
            float qvMask = saturate(qvDrop.a * car.rain.z) * (1.0f - mapFade(uv, p));
            if (qvMask > 0.001f) {
                float3 qvRefracted = src.sample(smp, clamp(uv + qvOffset, float2(0.001f), float2(0.999f)), level(0.0f)).rgb;
                c = mix(c, qvRefracted, qvMask * 0.38f);
            }
        }
        if (p.split > 0.0f) {   // so sánh: bên trái vạch là hình gốc
            if (uv.x < p.split) c = base.rgb;
            if (abs(uv.x - p.split) < px.x * 2.0f) c = float3(1.0f);
        }
        // ô mini map: chỉ đổi màu theo từng điểm ảnh. Làm nét / tương phản cục bộ ở đây tạo viền trắng quanh bản đồ.
        float2 mapAt = float2(uv.x * aspect, uv.y) * 1290.0f;
        if (p.mapL > -0.5f && mapAt.x > 249.0f && mapAt.x < 577.0f && mapAt.y > 1057.0f) {
            c = saturate(base.rgb * p.exposure);
            if (p.lookId > 0.5f) c = mix(c, grade(saturate(c), int(p.lookId + 0.5f)), p.lookAmt);
        }
        dst.write(float4(saturate(c), base.a), gid);
    }

    // lưới 96x54: độ sáng trung bình (tự chỉnh sáng) và phần trời rất sáng (tìm mặt trời)
    kernel void enb_probe(texture2d<float, access::sample> src [[texture(0)]],
                          depth2d<float, access::read>    dep  [[texture(2)]],
                          constant Params &p                   [[buffer(0)]],
                          device float *out                    [[buffer(1)]],
                          constant Car &car                    [[buffer(2)]],
                          uint2 gid                            [[thread_position_in_grid]])
    {
        if (gid.x >= 96u || gid.y >= 54u) return;
        float2 uv = (float2(gid) + 0.5f) / float2(96.0f, 54.0f);
        // tự căn: ghi toạ độ dọc xe của các điểm thuộc thân xe đang theo dõi
        float alongCar = 1e9f;
        int fi = int(car.info.w) - 1;
        if (fi >= 0 && fi < 16 && car.cam.x > 0.01f && p.hasDepth != 0u && depthSampleValid(uv, p) && !isSky(rawDepth(dep, uv, p), p)) {
            float aspect = float(src.get_width()) / float(src.get_height());
            float3 P = posCar(dep, uv, aspect, p, car);
            float4 P1 = float4(P, 1.0f);
            float3 q = float3(dot(car.box[fi].r0, P1), dot(car.box[fi].r1, P1), dot(car.box[fi].r2, P1));
            float3 lo = car.box[fi].bmin.xyz, hi = car.box[fi].bmax.xyz;
            if (-P.z < 25.0f && q.x > lo.x * 0.8f && q.x < hi.x * 0.8f && q.z > lo.z + 0.45f && q.z < hi.z + 0.2f &&
                q.y > lo.y - 2.5f && q.y < hi.y + 2.5f) alongCar = q.y;
        }
        out[4u * 96u * 54u + gid.y * 96u + gid.x] = alongCar;
        float l = luma(src.sample(smp, uv, level(3.0f)).rgb);
        float sun = 0.0f;
        if (p.hasDepth != 0u && depthSampleValid(uv, p) && isSky(rawDepth(dep, uv, p), p)) sun = max(l - 0.90f, 0.0f);
        out[gid.y * 96u + gid.x] = l;
        out[96u * 54u + gid.y * 96u + gid.x] = sun;
        float roof = 0.0f;   // phía trên màn hình có vật ở gần (trần, mái, vách hầm)
        if (p.hasDepth != 0u && depthSampleValid(uv, p) && uv.y < 0.35f) {
            float zr = rawDepth(dep, uv, p);
            if (!isSky(zr, p) && linDepth(zr, p) < 15.0f) roof = 1.0f;
        }
        out[2u * 96u * 54u + gid.y * 96u + gid.x] = roof;
        float2 m = (uv - float2(0.5f, 0.55f)) * float2(float(src.get_width()) / float(src.get_height()), 1.0f);
        out[3u * 96u * 54u + gid.y * 96u + gid.x] = exp(-dot(m, m) / 0.09f);   // trọng số đo sáng trung tâm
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
static id<MTLComputePipelineState> gPSO, gProbe, gAOPSO, gDotPSO, gDownPSO, gApplyPSO;
static id<MTLTexture>              gOut;     // kết quả ENB ở độ phân giải xử lý
static id<MTLTexture>              gRaw;
static id<MTLTexture>              gAO, gRays, gGlow;
static id<MTLTexture>              gHistoryTex[2], gHistoryOff[2];   // lịch sử khung trước (đọc 1, ghi 1); Off: 1x1 khi tắt
static uint32_t                    gHistoryFrame;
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
static volatile float              gClockNight = 0.0f;
static volatile BOOL               gClockOK = NO;
static volatile BOOL               gMapHidden = NO, gSwitching = NO;
static volatile BOOL               gReloadingAssets = NO;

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

// tên các dylib có chữ "enb" đang được nạp: nhiều hơn một là bị tiêm trùng (gây khung lệch màu, chạy chậm)
static NSArray<NSString *> *enbImages(void) {
    NSMutableArray<NSString *> *a = [NSMutableArray array];
    for (uint32_t i = 0; i < _dyld_image_count(); i++) {
        const char *n = _dyld_get_image_name(i);
        if (!n) continue;
        NSString *f = @(n).lastPathComponent;
        if ([f.lowercaseString containsString:@"enb"]) [a addObject:f];
    }
    return a;
}

// ---------- Cầu nối ScriptHookV: lấy xe + camera cho mưa bám xe ----------
#define ENB_MAX_CARS 16
typedef struct { float r0[4], r1[4], r2[4], bmin[4], bmax[4]; } ENBBox;
typedef struct { float cam[4], info[4], rain[4], up[4], motion[4], wx[4], wy[4], sea[4]; ENBBox box[ENB_MAX_CARS]; float ped[8][4];
    float fit[4];   // chỉ CPU dùng để tự căn: quãng xe đi 1 khung, độ bù đã dùng, camera cùng hướng xe, -
} ENBCar;
static volatile float gSync = 1.0f;   // độ bù (tính bằng khung), tự dò theo depth khi xe chạy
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
static int (*shvAllPeds)(int *, int);   // để mưa bám xe không dính vào người đứng cạnh xe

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

static volatile BOOL gHideAll;   // chế độ ẩn toàn bộ nút: bật / tắt trong menu
static volatile BOOL gQuantVActive;
static NSUInteger gQuantVDetectedParameterCount; // số khai báo uniform/static const được quét từ shader nguồn
static volatile float gQuantVWeatherMix;
static uint32_t qvJoaat(NSString *name);
static void selectQuantVLUT(uint32_t prevHash, uint32_t nextHash, float transition, float gameHour, BOOL interior);

static void carScript(void) {
    float wet = 0, flow = 0, flowT = 0, stillT = 0;   // flow: còn mưa bao nhiêu; hai đồng hồ cho giọt chảy / giọt đọng
    CFTimeInterval last = CACurrentMediaTime();
    ENBLog(@"mưa xe: script đã chạy");
    for (;;) {
        CFTimeInterval now = CACurrentMediaTime();
        float dt = (float)(now - last); last = now; gShvAt = now;

        // ẩn chữ / biểu tượng HUD khi đang ở chế độ ẩn, giữ nguyên mini map (phải gọi lại mỗi khung)
        if (gHideAll && shvInit && shvPush && shvCall)
            for (uint64_t id = 1; id <= 22; id++)
                if (id != 19) NV(0x6806C51AD12B83B8ULL, id);   // HIDE_HUD_COMPONENT_THIS_FRAME; chừa 19 = vòng chọn vũ khí

        // Bản đồ / HUD đang ẩn, hoặc đang chuyển nhân vật (camera bay trên trời): không chừa ô mini map.
        if (shvInit && shvPush && shvCall) {
            uint64_t *h = N0(0x157F93B036700462ULL);              // IS_RADAR_HIDDEN
            BOOL hidden = h && (*h & 0xFF);
            h = N0(0xA86478C6958735C5ULL);                        // IS_HUD_HIDDEN
            hidden = hidden || (h && (*h & 0xFF));
            h = N0(0xD9D2CFFF49FAB35FULL);                        // IS_PLAYER_SWITCH_IN_PROGRESS
            gSwitching = h && (*h & 0xFF);
            gMapHidden = hidden || gSwitching;
        }

        // Đồng bộ LUT với đồng hồ và thời tiết GTA V qua ScriptHookV.
        if (shvInit && shvPush && shvCall) {
            uint64_t *hourOut = N0(0x25223CA6B4D20B7FULL);
            uint64_t hourRaw = hourOut ? *hourOut : UINT64_MAX;
            uint64_t *minOut  = N0(0x13D2B8ADD79640F2ULL);
            if (hourRaw != UINT64_MAX && minOut) {
                int hour = (int)(hourRaw & 0xFFu);
                int min  = (int)(*minOut & 0xFFu);
                if (hour >= 0 && hour < 24 && min >= 0 && min < 60) {
                    float tHour = (float)hour + (float)min / 60.0f;
                    float targetNight;
                    if (tHour >= 19.5f || tHour < 5.0f) targetNight = 1.0f;
                    else if (tHour >= 18.0f) targetNight = (tHour - 18.0f) / 1.5f;
                    else if (tHour < 6.5f) targetNight = 1.0f - (tHour - 5.0f) / 1.5f;
                    else targetNight = 0.0f;
                    gClockNight = clampf(targetNight, 0.0f, 1.0f);
                    gClockOK = YES;
                }
            }
        }

        if (gQuantVActive && shvInit && shvPush && shvCall) {
            uint64_t *prevOut = N0(0x564B884A05EC45A3ULL); // GET_PREV_WEATHER_TYPE_HASH_NAME
            uint64_t *nextOut = N0(0x711327CD09C8F8A1ULL); // GET_NEXT_WEATHER_TYPE_HASH_NAME
            uint32_t transitionPrev = 0, transitionNext = 0;
            float transition = 0.0f;
            NV(0xF3BBE884A14BB413ULL, (uint64_t)&transitionPrev, (uint64_t)&transitionNext, (uint64_t)&transition);
            uint64_t *hourOut = N0(0x25223CA6B4D20B7FULL);
            uint64_t *minOut  = N0(0x13D2B8ADD79640F2ULL);
            uint32_t prevHash = transitionPrev ? transitionPrev : (prevOut ? (uint32_t)*prevOut : qvJoaat(@"clear"));
            uint32_t nextHash = transitionNext ? transitionNext : (nextOut ? (uint32_t)*nextOut : prevHash);
            transition = clampf(transition, 0.0f, 1.0f);
            float hour = hourOut && minOut ? (float)(*hourOut & 0xFFu) + (float)(*minOut & 0xFFu) / 60.0f : 12.0f;
            uint64_t *ped = N0(0xD80958FC74E988A6ULL); // PLAYER_PED_ID
            uint64_t *interiorOut = ped ? NV(0x2107BA504071A6BBULL, *ped) : NULL; // GET_INTERIOR_FROM_ENTITY
            BOOL inInterior = interiorOut && (uint32_t)*interiorOut != 0;
            selectQuantVLUT(prevHash, nextHash, transition, hour, inInterior);
        }
        ENBCar out = {0};
        if (gCfg.carRain > 0 || gCfg.underglow > 0 || gCfg.wetRoad > 0 || gCfg.lightning > 0 || gCfg.speedFx > 0
            || gCfg.dryRoadRefl > 0 || gCfg.weatherTint > 0 || gCfg.dlssTemporal > 0
            || gCfg.dlssColorBleed > 0 || gCfg.dlssPBR > 0 || gCfg.dlssDepthLight > 0 || gCfg.dlssCinemaTone > 0
            || gCfg.dlssTemporalSharp > 0 || gCfg.dlssDirSharp > 0 || gCfg.dlssRayRecon > 0
            || gCfg.envRefl > 0 || gCfg.heightFog > 0 || gCfg.skyZenith > 0 || gCfg.horizonGlow > 0 || gCfg.skyAmb > 0
            || gCfg.nightTrails > 0 || gCfg.roadSparkle > 0
            || gCfg.underLift > 0 || gCfg.ao > 0 || gCfg.contact > 0) {
            float rawRain = asF(*N0(0x96695E368AD855F3ULL));
            float rain = gCfg.carAlways > 0.2f ? 1.0f : (rawRain > 0.02f ? clampf(0.45f + rawRain * 1.8f, 0.0f, 1.0f) : 0.0f);
            wet += clampf(fminf(rain * 2.0f, 1.0f) - wet, -dt / 150.0f, dt / 2.0f);   // ướt nhanh, tạnh mưa thì khô dần trong khoảng 2 phút rưỡi
            flow += clampf(rain - flow, -dt / 10.0f, dt / 2.5f);       // tạnh mưa: nước còn chảy thêm khoảng 30 giây
            flowT = fmodf(flowT + dt * (0.25f + 0.75f * flow), 3600.0f);   // càng ít mưa chảy càng chậm
            stillT = fmodf(stillT + dt * flow, 3600.0f);               // hết mưa thì giọt đọng đứng yên
            static float runT;
            runT = fmodf(runT + dt * 2.2f * fmaxf(flow, wet > 0.001f ? 0.35f : 0.0f), 3600.0f);   // tạnh mưa vẫn chảy chậm            // đồng hồ riêng, nhanh hơn, cho nước lúc xe chạy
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
            // toạ độ camera -> mặt đất thế giới, để vũng nước đứng yên khi xe chạy / xoay cam
            out.wx[0] = R[0]; out.wx[1] = U[0]; out.wx[2] = -F[0]; out.wx[3] = cx;
            out.wy[0] = R[1]; out.wy[1] = U[1]; out.wy[2] = -F[1]; out.wy[3] = cy;

            // lấy mọi xe game đang có, giữ 16 xe gần camera nhất trong tầm nhìn
            static int all[512];
            int total = ((wet > 0.001f && (gCfg.wetRoad > 0 || gCfg.carRain > 0)) || gCfg.underglow > 0 || gCfg.envRefl > 0 || gCfg.dryRoadRefl > 0
                         || gCfg.underLift > 0 || (gCfg.optimize < 0.5f && (gCfg.ao > 0 || gCfg.contact > 0))) ? shvAllCars(all, 512) : 0;
            int near[ENB_MAX_CARS]; float dist[ENB_MAX_CARS]; int count = 0;
            for (int k = 0; k < total && k < 512; k++) {
                v = NV(0x3FEF770D40960D5AULL, (uint32_t)all[k], 1);
                float dx = asF(v[0]) - cx, dy = asF(v[1]) - cy, dz = asF(v[2]) - cz;
                float d = sqrtf(dx * dx + dy * dy + dz * dz);
                if (d > 75.0f || dx * F[0] + dy * F[1] + dz * F[2] < -6.0f) continue;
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
                // Theo dõi quãng xe đi trong một khung để ghép đúng với camera (xem carSync bên dưới).
                static struct { uint64_t veh; V3 pos; CFTimeInterval at; float speed, wind; } prev[256];
                unsigned pi = (unsigned)((veh >> 8) % 256);
                V3 now_pos = pos, mv = {0};
                BOOL seen = prev[pi].veh == veh && now - prev[pi].at < 0.6;   // FPS thấp vẫn bù được
                if (seen) {
                    float mx_ = pos.x - prev[pi].pos.x, my_ = pos.y - prev[pi].pos.y, mz_ = pos.z - prev[pi].pos.z;
                    if (mx_ * mx_ + my_ * my_ + mz_ * mz_ < 400.0f) {
                        mv.x = mx_; mv.y = my_; mv.z = mz_;
                    }
                }
                if (!seen) { prev[pi].speed = 0; prev[pi].wind = 0; }
                else if (dt > 0.001f) prev[pi].speed += (sqrtf(mv.x * mv.x + mv.y * mv.y + mv.z * mv.z) / dt - prev[pi].speed) * fminf(dt * 4.0f, 1.0f);
                float target = prev[pi].speed > 3.0f ? 1.0f : prev[pi].speed < 1.0f ? 0.0f : (prev[pi].wind > 0.5f ? 1.0f : 0.0f);
                prev[pi].wind += clampf(target - prev[pi].wind, -dt * 0.8f, dt * 1.6f);   // chuyển dần, không giật
                b->bmax[3] = prev[pi].wind;
                prev[pi].veh = veh; prev[pi].pos = now_pos; prev[pi].at = now;
                V3 ax[3] = { r, f, u };
                float sync = gSync;
                float step = dot3(f, mv.x, mv.y, mv.z);
                if (out.info[3] < 0.5f && fabsf(step) > 0.15f && n < 3) {   // xe gần nhất đang chạy: dùng để dò
                    out.info[3] = n + 1;
                    out.fit[0] = step; out.fit[1] = sync; out.fit[2] = dot3(f, F[0], F[1], F[2]);
                }
                float *rows[3] = { b->r0, b->r1, b->r2 };
                for (int i = 0; i < 3; i++) {
                    rows[i][0] = dot3(ax[i], R[0], R[1], R[2]);
                    rows[i][1] = dot3(ax[i], U[0], U[1], U[2]);
                    rows[i][2] = -dot3(ax[i], F[0], F[1], F[2]);
                    // camera đọc được là của khung đã vẽ, vị trí xe là khung mới: lùi xe lại đúng quãng đi trong một khung
                    rows[i][3] = dot3(ax[i], cx - (pos.x - sync * mv.x), cy - (pos.y - sync * mv.y),
                                      cz - (pos.z - sync * mv.z));
                }
                // Kích thước cố định theo model, không nới hộp khi tăng tốc.
                b->bmin[0] = mn.x; b->bmin[1] = mn.y; b->bmin[2] = mn.z;
                b->bmax[0] = mx.x; b->bmax[1] = mx.y; b->bmax[2] = mx.z;
            }
            // người đi bộ gần camera (tối đa 8): vùng quanh họ không vẽ mưa bám xe
            if (count && shvAllPeds) {
                static int peds[512];
                int np = shvAllPeds(peds, 512), m = 0; float pd[8];
                for (int k = 0; k < np && k < 512; k++) {
                    v = NV(0x3FEF770D40960D5AULL, (uint32_t)peds[k], 1);
                    float x = asF(v[0]) - cx, y = asF(v[1]) - cy, z = asF(v[2]) - cz;
                    float d = x * x + y * y + z * z;
                    if (d > 900.0f || (m == 8 && d >= pd[7])) continue;
                    if (*NV(0x997ABD671D25CA0BULL, (uint32_t)peds[k], 0) & 0xFF) continue;   // đang ngồi trong xe
                    int j = m < 8 ? m++ : 7;
                    while (j > 0 && pd[j - 1] > d) { pd[j] = pd[j - 1]; memcpy(out.ped[j], out.ped[j - 1], sizeof(out.ped[0])); j--; }
                    pd[j] = d;
                    out.ped[j][0] = x * R[0] + y * R[1] + z * R[2];
                    out.ped[j][1] = x * U[0] + y * U[1] + z * U[2];
                    out.ped[j][2] = -(x * F[0] + y * F[1] + z * F[2]);
                    out.ped[j][3] = 1.0f;
                }
                out.info[2] = m;
            }
            out.cam[0] = tanf(asF(*N0(0x80EC114669DAEFF4ULL)) * D * 0.5f);
            out.cam[1] = asF(*N0(0xD0082607100D7193ULL));
            out.cam[2] = asF(*N0(0xDFC8CBC606FDB0FCULL));
            // hướng "lên" của thế giới theo camera (cho đường ướt) và chuyển động camera (cho mờ chuyển động)
            out.up[0] = R[2]; out.up[1] = U[2]; out.up[2] = -F[2]; out.up[3] = wet;
            out.sea[0] = cz; out.sea[1] = 1.0f;   // độ cao camera: để biết điểm ảnh nào là mặt biển
            static float lastYaw, lastPitch, lx, ly, lz;
            float dyaw = remainderf(yz - lastYaw, 2.0f * (float)M_PI), dpitch = px - lastPitch;
            float fwd = (cx - lx) * F[0] + (cy - ly) * F[1] + (cz - lz) * F[2];
            lastYaw = yz; lastPitch = px; lx = cx; ly = cy; lz = cz;
            if (fabsf(dyaw) < 0.5f && fabsf(dpitch) < 0.5f && fabsf(fwd) < 20.0f && dt > 0.001f && out.cam[0] > 0.01f) {   // đổi góc máy đột ngột thì bỏ qua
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
                ENBLog(@"mưa xe: tự căn %.2f khung", gSync);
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
    shvAllPeds = (int (*)(int *, int))dlsym(RTLD_DEFAULT, "worldGetAllPeds");
    if (!shvAllPeds) ENBLog(@"mưa xe: không có worldGetAllPeds, không loại được người khỏi vùng mưa");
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
    if (CACurrentMediaTime() - gCarAt > 0.3) { c.cam[3] = 0; c.info[0] = 0; c.rain[2] = 0; memset(c.up, 0, sizeof(c.up)); c.cam[0] = 0; memset(c.motion, 0, sizeof(c.motion)); }
    os_unfair_lock_unlock(&gCarLock);
    return c;
}

static BOOL gMapUserX;    // người dùng tự đặt mapleft/mapright thì giữ nguyên số đó
// mini map của game co theo chiều cao màn hình: quy đổi số đo (máy tỉ lệ 2796x1290) sang tỉ lệ đang chạy
static float mapScale(float aspect) { return gMapUserX ? 1.0f : (2796.0f / 1290.0f) / aspect; }

static ENBParams gDefault;      // để mỗi lần đọc lại file thì quay về mặc định trước

// 1 tự nhiên, 2 điện ảnh, 3 rực rỡ, 4 ngày mưa lạnh, 5 giống PC
static void applyPreset(int n) {
    if (n >= 1 && n <= 57) gQuantVActive = NO;
    if (n == 58) { // QuantV LUT Native: LUT thời tiết gốc + post-process ENB vừa phải
        gQuantVActive = YES;
        gQuantVWeatherMix = 0.0f;
        gCfg.lutAmt = 1.0f;
        gCfg.exposure = 1.0f;
        gCfg.contrast = 1.0f;
        gCfg.saturation = 1.0f;
        gCfg.vibrance = 0.0f;
        gCfg.temperature = 0.0f;
        gCfg.tealOrange = 0.0f;
        gCfg.filmic = 0.0f;
        gCfg.agx = 0.0f;
        gCfg.hdr = 0.0f;
        gCfg.localTone = 0.0f;
        gCfg.levels = 0.0f;
        gCfg.lookId = 0.0f;
        gCfg.lookAmt = 0.0f;
        gCfg.sharpen = 1.0f;
        gCfg.cas = 0.35f;
        gCfg.fxaa = 0.12f;
        gCfg.grain = 0.0f;
        gCfg.bloom = 0.035f;
        gCfg.vignette = 0.08f;
        gCfg.perfMode = 0.0f;
        gCfg.renderScale = 1.0f;
        return;
    }
    if (n == 57) {   // Siêu Nét 4K (Full Detail): giữ màu/ánh sáng chân thực của preset 56
        applyPreset(56);
        gCfg.perfMode = 0.0f;
        gCfg.renderScale = 1.0f;
        gCfg.charDetail = 1.20f;
        gCfg.dlssSkin = 0.35f;
        gCfg.cas = 0.92f;
        gCfg.dlssDirSharp = 0.90f;
        gCfg.dlssGeoSharp = 0.80f;
        gCfg.sharpenPlus = 0.90f;
        gCfg.dlssSubTex = 0.85f;
        gCfg.depthSharp = 0.95f;
        gCfg.detail = 0.65f;
        gCfg.texClarity = 0.40f;
        gCfg.lumaDetail = 0.60f;
        gCfg.sharpen = 1.30f;
        gCfg.fxaa = 0.06f;
        gCfg.smaaEdge = 0.88f;
        gCfg.dlssEdge = 0.85f;
        gCfg.dlssFirefly = 0.80f;
        gCfg.antiRing = 0.85f;
        return;
    }
    if (n == 56) {   // PC Ultra Realism (Full): kế thừa DLSS 5 Real, bổ sung phản chiếu và khí quyển
        applyPreset(30);
        gCfg.envRefl = 0.82f;
        gCfg.sunShadow = 0.90f;
        gCfg.aerialDepth = 0.50f;
        gCfg.ao = 0.55f;
        gCfg.gi = 0.24f;
        gCfg.contact = 0.65f;
        gCfg.foliageSSS = 0.85f;
        gCfg.skyAmb = 0.38f;
        gCfg.cas = 0.78f;
        gCfg.sharpenPlus = 0.65f;
        gCfg.charDetail = 0.88f;
        gCfg.agx = 0.45f;
        gCfg.localTone = 0.28f;
        return;
    }
    if (n >= 34 && n <= 38) {   // Màu mới: nền nhẹ của preset 33, TẮT các lớp chỉnh màu chồng nhau, chỉ dùng một bộ màu
        applyPreset(33);
        gCfg.agx = 0; gCfg.filmic = 0; gCfg.hdr = 0; gCfg.localTone = 0; gCfg.levels = 0;
        gCfg.contrast = 1.0f; gCfg.saturation = 1.0f; gCfg.vibrance = 0; gCfg.temperature = 0; gCfg.tealOrange = 0;
        gCfg.skyColorSat = 0; gCfg.leafSat = 0; gCfg.redSat = 0; gCfg.weatherTint = 0; gCfg.dlssCinemaTone = 0;
        gCfg.lookId = 10 + (n - 34); gCfg.lookAmt = 1.0f;
        // nhẹ máy: xử lý ở 66% độ phân giải rồi ghép lên hình gốc, bỏ các lớp chồng nhau
        gCfg.perfMode = 1.0f; gCfg.renderScale = 0.60f;
        if (n == 38) { gCfg.exposure = 0.95f; gCfg.bloom = 0.025f; gCfg.highlights = -0.30f; gCfg.ao = 0.35f; gCfg.vignette = 0.12f; }
        return;
    }
    if (n >= 50 && n <= 54) {   // bộ màu phim đậm
        applyPreset(38);
        gCfg.lookId = 16 + (n - 50);
        return;
    }
    if (n == 47 || n == 48) {   // DLSS 5 + màu phim đậm: 47 đầy đủ (nặng), 48 bản mượt
        applyPreset(n == 47 ? 27 : 33);
        // chỉ một lớp chỉnh màu là phim đậm, tắt các lớp màu khác để không chồng nhau
        gCfg.agx = 0; gCfg.filmic = 0; gCfg.hdr = 0; gCfg.levels = 0; gCfg.density = 0;
        gCfg.contrast = 1.0f; gCfg.saturation = 1.0f; gCfg.vibrance = 0; gCfg.temperature = 0; gCfg.tealOrange = 0;
        gCfg.skyColorSat = 0; gCfg.leafSat = 0; gCfg.redSat = 0; gCfg.weatherTint = 0; gCfg.dlssCinemaTone = 0;
        gCfg.nightStars = 0; gCfg.rainbow = 0; gCfg.dashGlow = 0;
        gCfg.lookId = 14; gCfg.lookAmt = 1.0f;
        gCfg.exposure = 0.98f; gCfg.highlights = -0.26f;
        // làm nét nhân vật: mặt, tóc, quần áo ở gần
        gCfg.charDetail = n == 47 ? 1.0f : 0.80f; gCfg.lumaDetail = n == 47 ? 0.60f : 0.35f;
        gCfg.texClarity = n == 47 ? 0.35f : 0.20f; gCfg.antiRing = 0.90f;
        if (n == 47) { gCfg.perfMode = 0.0f; gCfg.renderScale = 0.75f; }
        else { gCfg.perfMode = 1.0f; gCfg.renderScale = 0.66f; gCfg.sharpen = 1.10f; gCfg.cas = 0.60f; }   // mượt: nét được làm ở bước ghép
        return;
    }
    if (n == 55) {   // Giống video (Nét 4K Nhân vật/Cảnh/Đường + Đỡ lag)
        applyPreset(6);

        // 1. Giữ trọn màu sắc từ file LUT
        gCfg.lookId = 0;
        gCfg.lutAmt = 1.0f;
        gCfg.exposure = 1.0f;
        gCfg.highlights = -0.18f;
        gCfg.vignette = 0.08f;
        gCfg.bloom = 0.03f;

        // 2. Tối ưu GPU: Chạy 78% độ phân giải nhưng MỞ KHÓA toàn bộ bộ lọc nét 4K
        gCfg.perfMode = 0.0f;
        gCfg.renderScale = 0.78f;

        // 3. Tắt sạch các hiệu ứng ánh sáng/dò tia gây lag & nóng máy
        gCfg.ao = 0.0f; gCfg.gi = 0.0f; gCfg.ssrtgi = 0.0f; gCfg.dlssGI = 0.0f;
        gCfg.contact = 0.0f; gCfg.rays = 0.0f; gCfg.envRefl = 0.0f; gCfg.dryRoadRefl = 0.0f;
        gCfg.dlssTemporal = 0.0f; gCfg.dlssOpticalFlow = 0.0f; gCfg.dlssRayRecon = 0.0f;
        gCfg.dlssPBR = 0.0f; gCfg.dlssColorBleed = 0.0f; gCfg.dlssMaterial = 0.0f;
        gCfg.dlssMicroShadow = 0.0f; gCfg.foliageSSS = 0.0f; gCfg.deband = 0.0f;

        // 4. Bộ combo nét 4K (Nhân vật + Cảnh + Đường)
        gCfg.charDetail = 0.95f;
        gCfg.dlssSkin = 0.35f;
        gCfg.sharpenPlus = 0.75f;
        gCfg.dlssSubTex = 0.60f;
        gCfg.depthSharp = 0.75f;
        gCfg.lumaDetail = 0.50f;
        gCfg.sharpen = 1.25f;
        gCfg.cas = 0.80f;

        // 5. Khử răng cưa & Chống viền trắng (Halo)
        gCfg.fxaa = 0.10f;
        gCfg.smaaEdge = 0.85f;
        gCfg.dlssEdge = 0.80f;
        gCfg.dlssFirefly = 0.75f;
        gCfg.antiRing = 0.92f;
        return;
    }
    if (n == 33) { // DLSS 5 Natural Detail: tự nhiên, ưu tiên FPS ổn định
        // Giữ nền màu Photoreal trung tính, không cộng thêm LUT hoặc tăng bão hòa.
        applyPreset(26);
        // Giữ nguyên 100% độ phân giải gốc; không downsample/upscale.
        // Các hiệu ứng nặng đã được tiết chế riêng trong preset bên dưới.
        gCfg.perfMode = 0.0f; gCfg.renderScale = 1.0f;
        // Tái tạo vừa phải: bỏ optical-flow dò nhiều mẫu và ray reconstruction nặng.
        gCfg.dlssTemporal = 0.30f; gCfg.dlssOpticalFlow = 0.0f;
        gCfg.dlssFirefly = 0.35f; gCfg.dlssEdge = 0.30f;
        gCfg.dlssSuperRes = 0.28f; gCfg.dlssTemporalSharp = 0.0f;
        gCfg.dlssDirSharp = 0.0f; gCfg.dlssRayRecon = 0.0f;
        gCfg.dlssGeoSharp = 0.0f; gCfg.dlssSubTex = 0.0f;
        gCfg.dlssGI = 0.18f; gCfg.dlssPBR = 0.0f;
        gCfg.dlssDepthLight = 0.10f; gCfg.dlssCinemaTone = 0.08f;
        // Một lớp nét nhẹ; không dùng nhiều bộ sharpen cùng lúc.
        gCfg.lumaDetail = 0.0f; gCfg.edgeCrisp = 0.0f;
        gCfg.texClarity = 0.0f; gCfg.charDetail = 0.0f;
        gCfg.antiRing = 0.75f; gCfg.cas = 0.28f;
        gCfg.sharpen = 0.88f; gCfg.fxaa = 0.10f;
        // Màu Photoreal có chiều sâu: giảm cảm giác bạc/xám, giữ highlight tự nhiên.
        gCfg.exposure = 0.99f; gCfg.contrast = 1.055f;
        gCfg.saturation = 1.075f; gCfg.vibrance = 0.18f;
        gCfg.temperature = 0.01f; gCfg.tealOrange = 0.0f;
        gCfg.agx = 0.28f; gCfg.localTone = 0.12f;
        gCfg.filmic = 0.08f; gCfg.levels = 0.18f;
        gCfg.skyColorSat = 0.12f; gCfg.leafSat = 0.14f; gCfg.redSat = 0.06f;
        gCfg.ao = 0.34f; gCfg.gi = 0.10f; gCfg.contact = 0.35f;
        gCfg.envRefl = 0.38f; gCfg.skyAmb = 0.32f;
        return;
    }
    if (n == 30) { // DLSS 5 Real (PC): preset photoreal screen-space nâng cao
        applyPreset(27);
        gCfg.dlssColorBleed = 0.18f; gCfg.dlssPBR = 0.52f;
        gCfg.dlssDepthLight = 0.38f; gCfg.dlssCinemaTone = 0.55f;
        gCfg.envRefl = 0.42f; gCfg.gloss = 0.22f; gCfg.saturation = 1.04f;
        gCfg.dlssTemporalSharp = 0.85f; gCfg.dlssDirSharp = 0.80f; gCfg.dlssRayRecon = 0.90f;
        gCfg.dlssTemporal = 0.75f; gCfg.dlssOpticalFlow = 0.85f;
        gCfg.dlssSuperRes = 1.0f; gCfg.dlssEdge = 0.90f; gCfg.dlssGI = 0.52f;
        gCfg.charDetail = 0.95f; gCfg.lumaDetail = 0.75f; gCfg.edgeCrisp = 0.50f;
        gCfg.smaaEdge = 0.85f; gCfg.depthSharp = 0.80f; gCfg.sharpenPlus = 0.70f;
        gCfg.antiRing = 0.92f; gCfg.texClarity = 0.45f; gCfg.cas = 1.15f;
        gCfg.sharpen = 1.40f; gCfg.agx = 0.55f; gCfg.ao = 0.65f;
        gCfg.contact = 0.75f; gCfg.fxaa = 0.05f;
        return;
    }
    if (n == 29) { // Ultra Sharp 4K: nen mau QuantV, chi tiet tiet che
        applyPreset(27);
        gCfg.dlssSuperRes = 1.0f; gCfg.dlssEdge = 0.90f; gCfg.cas = 1.15f;
        gCfg.sharpen = 1.45f; gCfg.fxaa = 0.05f; gCfg.grain = 0.0f;
        gCfg.lumaDetail = 0.65f; gCfg.edgeCrisp = 0.40f;
        gCfg.smaaEdge = 0.85f; gCfg.depthSharp = 0.80f; gCfg.sharpenPlus = 0.70f;
        gCfg.antiRing = 0.90f; gCfg.texClarity = 0.35f; gCfg.charDetail = 0.85f;
        return;
    }
    if (n == 27) {   // DLSS 5 Neural (mặc định): màu đậm, nổi khối, nét vi mô, mặt đường lì
        applyPreset(6);
        // hệ thống DLSS 5
        gCfg.dlssTemporal = 0.68f; gCfg.dlssOpticalFlow = 0.75f; gCfg.dlssFirefly = 0.88f; gCfg.dlssEdge = 0.85f; gCfg.dlssSuperRes = 0.95f;
        gCfg.charDetail = 0.65f; gCfg.dlssMaterial = 0.85f; gCfg.dlssMicroShadow = 0.85f; gCfg.dlssSkin = 0.35f; gCfg.dlssGI = 0.82f;
        gCfg.smaaEdge = 0.85f; gCfg.depthSharp = 0.80f; gCfg.sharpenPlus = 0.70f;
        // nét vi mô
        gCfg.sharpen = 1.35f; gCfg.cas = 0.68f; gCfg.foveatedSharp = 0.65f; gCfg.clarity = 0.22f; gCfg.detail = 0.55f; gCfg.fxaa = 0.22f; gCfg.deband = 0.40f;
        // màu và ánh sáng
        gCfg.exposure = 1.00f; gCfg.adapt = 0.26f; gCfg.spotMeter = 0.70f; gCfg.contrast = 1.07f; gCfg.shadows = 0.03f; gCfg.highlights = -0.24f;
        gCfg.hdr = 0.22f; gCfg.localTone = 0.32f; gCfg.filmic = 0.16f; gCfg.agx = 0.48f; gCfg.saturation = 1.08f; gCfg.vibrance = 0.24f;
        gCfg.temperature = 0.035f; gCfg.tealOrange = 0.08f; gCfg.density = 0.32f; gCfg.skyColorSat = 0.18f; gCfg.leafSat = 0.16f; gCfg.redSat = 0.14f;
        // bề mặt: đường ít bóng gương
        gCfg.ao = 0.56f; gCfg.gi = 0.25f; gCfg.contact = 0.65f; gCfg.rim = 0.25f; gCfg.skyAmb = 0.42f; gCfg.foliageSSS = 0.80f;
        gCfg.envRefl = 0.52f; gCfg.gloss = 0.24f; gCfg.dryRoadRefl = 0.05f; gCfg.wetRoad = 0.15f; gCfg.roadSparkle = 0.20f;
        gCfg.carHeadlightPool = 0.85f; gCfg.ssrtgi = 0.45f; gCfg.skyExposure = 0.96f; gCfg.groundContrast = 1.04f;
        gCfg.nightStars = 0.70f; gCfg.rainbow = 0.65f; gCfg.dashGlow = 0.60f; gCfg.cloudContrast = 0.45f;
        gCfg.sodiumFix = 0.50f; gCfg.waterDepthTint = 0.55f;
        gCfg.carRain = 1.0f; gCfg.dropSize = 0.60f; gCfg.dropAmount = 0.80f; gCfg.dropSpeed = 0.90f;
        return;
    }
    if (n == 26) {   // Đời thực (Photoreal): trung tính như máy ảnh
        applyPreset(6);
        gCfg.agx = 0.48f; gCfg.localTone = 0.28f; gCfg.spotMeter = 0.65f; gCfg.weatherTint = 0.45f; gCfg.dryRoadRefl = 0.38f;
        gCfg.envRefl = 0.48f; gCfg.foliageSSS = 0.70f; gCfg.skyAmb = 0.38f; gCfg.contact = 0.55f; gCfg.ao = 0.48f;
        gCfg.temperature = 0.0f; gCfg.tealOrange = 0.0f;
        return;
    }
    if (n == 43) {   // Chân thực đậm Max v2: độ phân giải gốc, màu tự nhiên và chi tiết vừa phải
        applyPreset(30);
        gCfg.perfMode = 0.0f; gCfg.renderScale = 1.0f;
        gCfg.lookId = 15.0f; gCfg.lookAmt = 0.72f;
        // Giảm xử lý nét quá tay để tránh viền gắt và bề mặt sạn.
        gCfg.smaaEdge = 0.72f; gCfg.depthSharp = 0.48f; gCfg.sharpenPlus = 0.34f;
        gCfg.sharpen = 1.02f; gCfg.cas = 0.82f; gCfg.dlssTemporalSharp = 0.62f; gCfg.dlssDirSharp = 0.58f;
        // Màu trung tính: không đẩy xanh lá, xanh trời hoặc saturation quá mức.
        gCfg.agx = 0.36f; gCfg.filmic = 0.08f; gCfg.localTone = 0.26f;
        gCfg.contrast = 1.045f; gCfg.saturation = 1.025f; gCfg.vibrance = 0.10f;
        gCfg.temperature = 0.0f; gCfg.tealOrange = 0.0f;
        gCfg.skyColorSat = 0.10f; gCfg.leafSat = 0.10f; gCfg.redSat = 0.06f;
        gCfg.ao = 0.48f; gCfg.gi = 0.22f; gCfg.contact = 0.58f;
        gCfg.envRefl = 0.48f; gCfg.gloss = 0.25f; gCfg.wetRoad = 0.28f;
        gCfg.skyBoost = 0.24f; gCfg.cloudContrast = 0.28f; gCfg.foliageSSS = 0.68f;
        gCfg.exposure = 1.0f; gCfg.highlights = -0.16f; gCfg.shadows = 0.025f;
        gCfg.bloom = 0.04f; gCfg.vignette = 0.05f;
        return;
    }
    if (n == 42) {   // tối đa: nền NVE, bật thêm các lớp ánh sáng
        applyPreset(41); gCfg.contact = 0.6f; gCfg.rim = 0.35f; gCfg.skyAmb = 0.4f; gCfg.bokehLight = 0.5f; gCfg.autofocus = 0.25f;
        gCfg.localTone = 0.3f; gCfg.detail = 0.4f; gCfg.ao = 0.5f; gCfg.gi = 0.15f;
        gCfg.foliageSSS = 1.1f; gCfg.envRefl = 0.7f; gCfg.heightFog = 0.3f;
        gCfg.nightTrails = 0.6f; gCfg.roadSparkle = 0.5f; gCfg.bokehHex = 0.7f;
        return;
    }
    if (n == 40) {   // kiểu QuantV: trung thực, nắng mềm, tương phản vừa
        applyPreset(6); gCfg.agx = 0.45f; gCfg.localTone = 0.25f; gCfg.air = 0.3f; gCfg.ao = 0.45f; gCfg.bloom = 0.07f; gCfg.sunGlow = 0.3f; gCfg.contrast = 1.04f; gCfg.saturation = 0.98f;
        gCfg.nightContrast = 1.04f; gCfg.nightSat = 0.94f; gCfg.intExposure = 1.15f; gCfg.intAO = 0.8f; gCfg.skyZenith = 0.3f; gCfg.horizonGlow = 0.2f;
        gCfg.heightFog = 0.2f; gCfg.foliageSSS = 0.5f; gCfg.envRefl = 0.35f; gCfg.skyAmb = 0.3f;
        return;
    }
    if (n == 41) {   // kiểu NVE: trời xanh, nắng ấm, đường bóng, đèn đêm rực
        applyPreset(6); gCfg.vibrance = 0.22f; gCfg.skyBoost = 0.55f; gCfg.skyColorSat = 0.2f; gCfg.rays = 0.7f; gCfg.sunGlow = 0.45f; gCfg.wetRoad = 0.3f;
        gCfg.bloom = 0.11f; gCfg.halation = 0.2f; gCfg.nightBloom = 0.5f; gCfg.contrast = 1.07f; gCfg.splitHigh = 0.25f; gCfg.highHue = 0.08f;
        gCfg.nightContrast = 1.08f; gCfg.nightSat = 1.12f; gCfg.intExposure = 1.2f; gCfg.intAO = 0.75f; gCfg.skyZenith = 0.5f; gCfg.horizonGlow = 0.45f;
        gCfg.heightFog = 0.25f; gCfg.foliageSSS = 0.9f; gCfg.envRefl = 0.55f; gCfg.skyAmb = 0.35f;
        return;
    }
    if (n == 2) { gCfg.filmic = 0.55f; gCfg.tealOrange = 0.6f; gCfg.contrast = 1.08f; gCfg.vignette = 0.38f; gCfg.streak = 0.4f; gCfg.saturation = 0.95f; }
    else if (n == 3) { gCfg.vibrance = 0.35f; gCfg.saturation = 1.1f; gCfg.clarity = 0.35f; gCfg.contrast = 1.05f; }
    else if (n == 4) { gCfg.temperature = -0.3f; gCfg.saturation = 0.9f; gCfg.fog = 0.3f; gCfg.bloom = 0.1f; gCfg.shadows = 0.1f; }
    else if (n == 5) { gCfg.sharpen = 0.5f; gCfg.cas = 0.6f; gCfg.hdr = 0.4f; gCfg.halation = 0.25f; gCfg.skyBoost = 0.5f; gCfg.sunGlow = 0.5f; gCfg.agx = 0.25f; gCfg.ao = 0.55f; gCfg.bloom = 0.09f; }
    else if (n == 6) { // Photoreal iOS: ưu tiên màu và ánh sáng tự nhiên, tránh hiệu ứng phô
        gCfg.sharpen = 0.72f; gCfg.cas = 0.52f; gCfg.clarity = 0.12f; gCfg.fxaa = 0.22f;
        gCfg.exposure = 1.00f; gCfg.adapt = 0.22f; gCfg.contrast = 1.045f; gCfg.gammaC = 1.0f;
        gCfg.shadows = 0.04f; gCfg.highlights = -0.20f; gCfg.hdr = 0.12f; gCfg.agx = 0.28f;
        gCfg.filmic = 0.08f; gCfg.saturation = 1.045f; gCfg.vibrance = 0.14f; gCfg.temperature = 0.01f;
        gCfg.tealOrange = 0.0f; gCfg.levels = 0.18f; gCfg.skyColorSat = 0.10f; gCfg.leafSat = 0.12f; gCfg.redSat = 0.05f;
        gCfg.ao = 0.34f; gCfg.aoRadius = 0.72f; gCfg.gi = 0.08f;
        gCfg.bloom = 0.042f; gCfg.rays = 0.24f; gCfg.flare = 0.025f; gCfg.streak = 0.0f;
        gCfg.sunGlow = 0.16f; gCfg.halation = 0.025f; gCfg.skyBoost = 0.18f;
        gCfg.bleach = 0.0f; gCfg.technicolor = 0.0f; gCfg.vignette = 0.045f; gCfg.grain = 0.0f;
        gCfg.deband = 0.35f; gCfg.nightBright = 0.10f; gCfg.nightBloom = 0.12f;
        gCfg.golden = 0.0f; gCfg.gloss = 0.0f; gCfg.orton = 0.0f;
        gCfg.detail = 0.0f; gCfg.density = 0.0f; gCfg.air = 0.0f; gCfg.star = 0.0f;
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
        gCfg.bloom = 0.055f; gCfg.nightBloom = 0.16f;
        gCfg.carRain = 1.0f; gCfg.dropSize = 0.60f;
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
        gCfg.dropAmount = 0.70f; gCfg.dropSize = 0.60f; gCfg.dropSpeed = 0.80f;
        gCfg.carRain = 1.0f; gCfg.dropSize = 0.60f;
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
    else if (n == 25) {   // Siêu nét: nền màu QuantV + các hiệu ứng mới
        applyPreset(17);
        gCfg.sharpen = 1.5f; gCfg.cas = 0.4f; gCfg.clarity = 0.2f; gCfg.fxaa = 0.3f; gCfg.deband = 0.35f;
        gCfg.detail = 0.6f; gCfg.density = 0.45f; gCfg.air = 0.35f; gCfg.star = 0.6f;
        gCfg.saturation = 1.10f; gCfg.vibrance = 0.22f; gCfg.grain = 0.0f; gCfg.vignette = 0.14f;
    }
    else if (n == 7) { applyPreset(6); gCfg.sharpen = 1.15f; gCfg.cas = 0.78f; gCfg.clarity = 0.28f; gCfg.fxaa = 0.12f; gCfg.deband = 0.38f; }   // PC crisp: nét rõ, hạn chế viền giả
}

static void applyItem(NSString *key, float v);   // định nghĩa sau bảng kItems

static void keepLight(void) {
    // Không ép chế độ nhẹ máy; giữ nguyên perfMode/renderScale do preset hoặc file cấu hình đặt.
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
        if ([k isEqualToString:@"quantv"]) gQuantVActive = v > 0.5f;
        if ([k isEqualToString:@"optimize"]) gCfg.optimize = v > 0.5f ? 1.0f : 0.0f;
        if ([k isEqualToString:@"carrain"]) gCfg.carRain = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"dropamount"]) gCfg.dropAmount = clampf(v, 0.1f, 1.0f);
        else if ([k isEqualToString:@"dropsize"]) gCfg.dropSize = clampf(v, 0.60f, 1.25f);
        else if ([k isEqualToString:@"dropspeed"]) gCfg.dropSpeed = clampf(v, 0.2f, 2.0f);
        else if ([k isEqualToString:@"cardebug"]) gCfg.carDebug = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"carsync"]) gCfg.carSync = clampf(v, 0.0f, 2.0f);
        else if ([k isEqualToString:@"carlag"]) gCfg.carLag = clampf(v, 0.0f, 4.0f);
        if ([k isEqualToString:@"lumadetail"]) gCfg.lumaDetail = clampf(v, 0, 1.5f);
        else if ([k isEqualToString:@"edgecrisp"]) gCfg.edgeCrisp = clampf(v, 0, 1.5f);
        else if ([k isEqualToString:@"antiring"]) gCfg.antiRing = clampf(v, 0, 1);
        else if ([k isEqualToString:@"texclarity"]) gCfg.texClarity = clampf(v, 0, 1.5f);
        else if ([k isEqualToString:@"enable"]) gCfg.enable = v > 0.5f;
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
        else if ([k isEqualToString:@"localtone"]) gCfg.localTone = clampf(v, 0, 1);
        else if ([k isEqualToString:@"splitshadow"]) gCfg.splitShadow = clampf(v, 0, 1);
        else if ([k isEqualToString:@"shadowhue"]) gCfg.shadowHue = clampf(v, 0, 1);
        else if ([k isEqualToString:@"splithigh"]) gCfg.splitHigh = clampf(v, 0, 1);
        else if ([k isEqualToString:@"highhue"]) gCfg.highHue = clampf(v, 0, 1);
        else if ([k isEqualToString:@"skycolorsat"]) gCfg.skyColorSat = clampf(v, -1, 1);
        else if ([k isEqualToString:@"leafsat"]) gCfg.leafSat = clampf(v, -1, 1);
        else if ([k isEqualToString:@"redsat"]) gCfg.redSat = clampf(v, -1, 1);
        else if ([k isEqualToString:@"tilt"]) gCfg.tilt = clampf(v, 0, 1);
        else if ([k isEqualToString:@"nightblue"]) gCfg.nightBlue = clampf(v, 0, 1);
        else if ([k isEqualToString:@"colorpop"]) gCfg.colorPop = clampf(v, 0, 1);
        else if ([k isEqualToString:@"toon"]) gCfg.toon = clampf(v, 0, 1);
        else if ([k isEqualToString:@"lut"]) gCfg.lutAmt = clampf(v, 0, 1);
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
        else if ([k isEqualToString:@"cas"]) gCfg.cas = clampf(v, 0.0f, 2.0f);
        else if ([k isEqualToString:@"hdr"]) gCfg.hdr = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"halation"]) gCfg.halation = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"bleach"]) gCfg.bleach = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"technicolor"]) gCfg.technicolor = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"skyboost"]) gCfg.skyBoost = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"sunglow"]) gCfg.sunGlow = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"agx"]) gCfg.agx = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"look"]) gCfg.lookId = clampf(v, 0.0f, 20.0f);
        else if ([k isEqualToString:@"lookamt"]) gCfg.lookAmt = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"orton"]) gCfg.orton = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"glow"]) gCfg.underglow = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"glowhue"]) gCfg.glowHue = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"wetroad"]) gCfg.wetRoad = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"lightning"]) gCfg.lightning = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"spotmeter"]) gCfg.spotMeter = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dryroadrefl"]) gCfg.dryRoadRefl = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"weathertint"]) gCfg.weatherTint = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"swirlbokeh"]) gCfg.swirlBokeh = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"skylum"]) gCfg.skyLum = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"leaflum"]) gCfg.leafLum = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"warmlum"]) gCfg.warmLum = clampf(v, -1.0f, 1.0f);
        else if ([k isEqualToString:@"foveatedsharp"]) gCfg.foveatedSharp = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"traildecay"]) gCfg.trailDecay = clampf(v, 0.1f, 1.0f);
        else if ([k isEqualToString:@"dlssfirefly"]) gCfg.dlssFirefly = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlsscolorbleed"]) gCfg.dlssColorBleed = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlsspbr"]) gCfg.dlssPBR = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlssdepthlight"]) gCfg.dlssDepthLight = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlsscinematone"]) gCfg.dlssCinemaTone = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlssgeosharp"]) gCfg.dlssGeoSharp = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"dlsssubtex"]) gCfg.dlssSubTex = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"dlsstemporalsharp"]) gCfg.dlssTemporalSharp = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"dlssdirsharp"]) gCfg.dlssDirSharp = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"dlssrayrecon"]) gCfg.dlssRayRecon = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlssmaterial"]) gCfg.dlssMaterial = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlssgi"]) gCfg.dlssGI = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlsstemporal"]) gCfg.dlssTemporal = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"chardetail"]) gCfg.charDetail = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"dlssskin"]) gCfg.dlssSkin = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlssopticalflow"]) gCfg.dlssOpticalFlow = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlsssuperres"]) gCfg.dlssSuperRes = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlssedge"]) gCfg.dlssEdge = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dlssmicroshadow"]) gCfg.dlssMicroShadow = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"carheadlightpool"]) gCfg.carHeadlightPool = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"ssrtgi"]) gCfg.ssrtgi = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"skyexposure"]) gCfg.skyExposure = clampf(v, 0.5f, 1.5f);
        else if ([k isEqualToString:@"groundcontrast"]) gCfg.groundContrast = clampf(v, 0.7f, 1.4f);
        else if ([k isEqualToString:@"nightstars"]) gCfg.nightStars = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"aurora"]) gCfg.aurora = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"rainbow"]) gCfg.rainbow = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"carfocus"]) gCfg.carFocus = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"dashglow"]) gCfg.dashGlow = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"impactfx"]) gCfg.impactFx = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"waterdepthtint"]) gCfg.waterDepthTint = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"cloudcontrast"]) gCfg.cloudContrast = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"underlift"]) gCfg.underLift = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"sodiumfix"]) gCfg.sodiumFix = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"flirmode"]) gCfg.flirMode = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"detail"]) gCfg.detail = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"density"]) gCfg.density = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"air"]) gCfg.air = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"star"]) gCfg.star = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"gloss"]) gCfg.gloss = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"sunshadow"]) gCfg.sunShadow = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"aerialdepth"]) gCfg.aerialDepth = clampf(v, 0.0f, 1.5f);
        else if ([k isEqualToString:@"golden"]) gCfg.golden = clampf(v, 0.0f, 1.0f);
        else if ([k isEqualToString:@"mapleft"]) { gCfg.mapL = v; gMapUserX = YES; }
        else if ([k isEqualToString:@"mapright"]) { gCfg.mapR = v; gMapUserX = YES; }
        else if ([k isEqualToString:@"maptop"]) { if (fabsf(v - 0.81f) > 0.0005f) gCfg.mapT = v; }   // 0.81 là mặc định cũ tự lưu: bỏ qua
        applyItem(k, v);   // chốt lại theo đúng khoảng của thanh trượt
    }
    keepLight();
}
static void reloadConfig(void) {
    applyText([NSString stringWithContentsOfFile:[docDir() stringByAppendingPathComponent:@"enb.ini"]
                                        encoding:NSUTF8StringEncoding error:nil]);
}

#pragma mark - LUT

static id<MTLTexture> gLut;   // khối màu 3D; 2x2x2 gốc khi chưa nạp file
static BOOL gLutOK;
static id<MTLTexture> gLutNight;
static BOOL gLutNightOK;

static id<MTLTexture> lutTexture(const uint8_t *rgba, NSUInteger n) {
    MTLTextureDescriptor *td = [MTLTextureDescriptor new];
    td.textureType = MTLTextureType3D;
    td.pixelFormat = MTLPixelFormatRGBA8Unorm;
    td.width = td.height = td.depth = n;
    td.usage = MTLTextureUsageShaderRead;
    id<MTLTexture> t = [gDev newTextureWithDescriptor:td];
    [t replaceRegion:MTLRegionMake3D(0, 0, 0, n, n, n) mipmapLevel:0 slice:0 withBytes:rgba bytesPerRow:n * 4 bytesPerImage:n * n * 4];
    return t;
}

// file .cube (Resolve / Adobe): đỏ chạy nhanh nhất
static id<MTLTexture> lutFromCube(NSString *text) {
    NSUInteger n = 0, count = 0;
    NSMutableData *out = nil;
    for (NSString *raw in [text componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
        NSString *line = [raw stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        if ([line hasPrefix:@"LUT_3D_SIZE"]) {
            int v = [line substringFromIndex:11].intValue;
            if (v < 2 || v > 65 || out) return nil;
            n = (NSUInteger)v;
            out = [NSMutableData dataWithLength:n * n * n * 4];
            continue;
        }
        float r, g, b;
        if (!out || sscanf(line.UTF8String, "%f %f %f", &r, &g, &b) != 3 || count >= n * n * n) continue;
        uint8_t *px = (uint8_t *)out.mutableBytes + count++ * 4;
        px[0] = (uint8_t)lroundf(fminf(fmaxf(r, 0), 1) * 255);
        px[1] = (uint8_t)lroundf(fminf(fmaxf(g, 0), 1) * 255);
        px[2] = (uint8_t)lroundf(fminf(fmaxf(b, 0), 1) * 255);
        px[3] = 255;
    }
    return out && count == n * n * n ? lutTexture(out.bytes, n) : nil;
}

// ảnh LUT kiểu ReShade: dải ngang (1024x32, 4096x64) hoặc ô vuông (512x512)
static id<MTLTexture> lutFromImage(NSData *data) {
    __attribute__((objc_precise_lifetime)) id image = [NSClassFromString(@"UIImage") imageWithData:data];   // giữ ảnh sống tới hết hàm
    CGImageRef img = [image CGImage];
    if (!img) return nil;
    // lấy hàm CoreGraphics lúc chạy để lệnh build không cần thêm framework
    __typeof__(&CGImageGetWidth) getW = dlsym(RTLD_DEFAULT, "CGImageGetWidth");
    __typeof__(&CGImageGetHeight) getH = dlsym(RTLD_DEFAULT, "CGImageGetHeight");
    __typeof__(&CGColorSpaceCreateDeviceRGB) space = dlsym(RTLD_DEFAULT, "CGColorSpaceCreateDeviceRGB");
    __typeof__(&CGColorSpaceRelease) spaceFree = dlsym(RTLD_DEFAULT, "CGColorSpaceRelease");
    __typeof__(&CGBitmapContextCreate) create = dlsym(RTLD_DEFAULT, "CGBitmapContextCreate");
    __typeof__(&CGContextDrawImage) draw = dlsym(RTLD_DEFAULT, "CGContextDrawImage");
    __typeof__(&CGContextRelease) ctxFree = dlsym(RTLD_DEFAULT, "CGContextRelease");
    if (!getW || !getH || !space || !spaceFree || !create || !draw || !ctxFree) return nil;
    size_t w = getW(img), h = getH(img), n = 0, perRow = 0;
    if (h >= 2 && h <= 64 && w == h * h) { n = h; perRow = h; }
    else if (w == 256 && h == 256) {
        // ENB enbpalette.bmp: 16x16 ô, mỗi ô 16x16 pixel = LUT 16^3.
        n = 16;
        perRow = 16;
    }
    else if (w == h && w <= 4096) {
        n = (size_t)lround(cbrt((double)w * h));
        if (n < 2 || n > 64 || n * n * n != w * h || w % n) return nil;
        perRow = w / n;
    } else return nil;
    NSMutableData *pix = [NSMutableData dataWithLength:w * h * 4];
    CGColorSpaceRef cs = space();
    CGContextRef ctx = create(pix.mutableBytes, w, h, 8, w * 4, cs, (uint32_t)kCGImageAlphaPremultipliedLast);
    spaceFree(cs);
    if (!ctx) return nil;
    draw(ctx, CGRectMake(0, 0, w, h), img);
    ctxFree(ctx);
    NSMutableData *out = [NSMutableData dataWithLength:n * n * n * 4];
    const uint8_t *src = pix.bytes;
    uint8_t *dst = out.mutableBytes;
    for (size_t b = 0; b < n; b++)
        for (size_t g = 0; g < n; g++)
            memcpy(dst + (b * n + g) * n * 4, src + (((b / perRow) * n + g) * w + (b % perRow) * n) * 4, n * 4);
    return lutTexture(out.bytes, n);
}

// nạp một file LUT; thành công thì cất bản sao vào Documents để lần sau tự nạp
static BOOL loadLut(NSData *data, NSString *ext, BOOL keep, BOOL night) {
    if (!data || !gDev) return NO;
    BOOL cube = [ext isEqualToString:@"cube"];
    id<MTLTexture> t = nil;
    if (cube) {
        NSString *text = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding]
            ?: [[NSString alloc] initWithData:data encoding:NSISOLatin1StringEncoding];
        t = lutFromCube(text);
    } else t = lutFromImage(data);
    if (!t) return NO;
    @synchronized (gDev) { if (night) gLutNight = t; else gLut = t; }
    if (night) gLutNightOK = YES; else gLutOK = YES;
    if (keep) {
        NSString *base = [docDir() stringByAppendingPathComponent:night ? @"enb_lut_night" : @"enb_lut"];
        [NSFileManager.defaultManager removeItemAtPath:[base stringByAppendingPathExtension:cube ? @"png" : @"cube"] error:nil];
        [data writeToFile:[base stringByAppendingPathExtension:cube ? @"cube" : @"png"] atomically:YES];
    }
    return YES;
}

static void setupLut(void) {
    static const uint8_t id2[32] = { 0,0,0,255, 255,0,0,255, 0,255,0,255, 255,255,0,255, 0,0,255,255, 255,0,255,255, 0,255,255,255, 255,255,255,255 };
    gLut = lutTexture(id2, 2);
    gLutNight = gLut;
    for (int night = 0; night < 2; night++)
        for (NSString *ext in @[@"cube", @"png", @"bmp"]) {
            NSString *path = [[docDir() stringByAppendingPathComponent:night ? @"enb_lut_night" : @"enb_lut"] stringByAppendingPathExtension:ext];
            if (loadLut([NSData dataWithContentsOfFile:path], ext, NO, night)) break;
        }
}


// QuantV per-weather LUT collection. The source PNGs are 256x16 strips;
// lutFromImage converts them into native 16^3 Metal textures.
static NSMutableDictionary<NSString *, id<MTLTexture>> *gQuantVLUTs;
static NSMutableDictionary<NSString *, id<MTLTexture>> *gQuantVAuxTextures;
static NSString *gQuantVLastKey;
static uint32_t qvJoaat(NSString *name) {
    NSData *d = [[name lowercaseString] dataUsingEncoding:NSUTF8StringEncoding];
    const uint8_t *b = (const uint8_t *)d.bytes;
    uint32_t h = 0;
    for (NSUInteger i = 0; i < d.length; ++i) {
        h += b[i]; h += h << 10; h ^= h >> 6;
    }
    h += h << 3; h ^= h >> 11; h += h << 15;
    return h;
}
static NSString *qvWeatherName(uint32_t h) {
    static NSDictionary<NSNumber *, NSString *> *map;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSArray *names = @[@"extrasunny", @"clear", @"clouds", @"smog", @"foggy", @"overcast",
                           @"rain", @"thunder", @"clearing", @"neutral", @"snow", @"blizzard",
                           @"snowlight", @"xmas", @"halloween"];
        NSMutableDictionary *m = [NSMutableDictionary dictionary];
        for (NSString *n in names) m[@(qvJoaat(n))] = n;
        m[@(qvJoaat(@"hallo"))] = @"hallo";
        m[@(qvJoaat(@"halloween"))] = @"hallo";
        map = m;
    });
    return map[@(h)];
}
static void setupQuantVLUTs(void) {
    if (!gDev) return;
    NSString *root = [[docDir() stringByAppendingPathComponent:@"QuantV"] stringByAppendingPathComponent:@"LUT"];
    NSArray<NSString *> *files = [NSFileManager.defaultManager contentsOfDirectoryAtPath:root error:nil];
    if (!files.count) return;
    NSMutableDictionary *loaded = [NSMutableDictionary dictionaryWithCapacity:files.count];
    for (NSString *file in files) {
        @autoreleasepool {
            NSString *ext = file.pathExtension.lowercaseString;
            if (![ext isEqualToString:@"png"] && ![ext isEqualToString:@"cube"]) continue;
            NSString *key = [file.stringByDeletingPathExtension lowercaseString];
            NSData *data = [NSData dataWithContentsOfFile:[root stringByAppendingPathComponent:file]];
            id<MTLTexture> tex = nil;
            if ([ext isEqualToString:@"cube"]) {
                NSString *cubeText = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
                if (cubeText) tex = lutFromCube(cubeText);
            } else {
                tex = lutFromImage(data);
            }
            if (tex) loaded[key] = tex;
        }
    }
    if (loaded.count) {
        @synchronized (gDev) { gQuantVLUTs = loaded; }
        ENBLog(@"QuantV LUT: đã nạp %lu/%lu ảnh", (unsigned long)loaded.count, (unsigned long)files.count);
    } else {
        ENBLog(@"QuantV LUT: không nạp được ảnh; kiểm tra Documents/QuantV/LUT");
    }
}

static id<MTLTexture> qvTextureFromImage(NSData *data) {
    __block id<MTLTexture> result = nil;
    @autoreleasepool {
        if (!data.length || !gDev) return nil;
        Class imageClass = NSClassFromString(@"UIImage");
        SEL imageSel = @selector(imageWithData:);
        id image = nil;
        if (imageClass && [imageClass respondsToSelector:imageSel]) {
            image = [imageClass imageWithData:data];
        }
        CGImageRef cg = image ? (CGImageRef)[image CGImage] : NULL;
        if (!cg) return nil;
        __typeof__(&CGImageGetWidth) getW = dlsym(RTLD_DEFAULT, "CGImageGetWidth");
        __typeof__(&CGImageGetHeight) getH = dlsym(RTLD_DEFAULT, "CGImageGetHeight");
        __typeof__(&CGColorSpaceCreateDeviceRGB) makeSpace = dlsym(RTLD_DEFAULT, "CGColorSpaceCreateDeviceRGB");
        __typeof__(&CGColorSpaceRelease) freeSpace = dlsym(RTLD_DEFAULT, "CGColorSpaceRelease");
        __typeof__(&CGBitmapContextCreate) makeContext = dlsym(RTLD_DEFAULT, "CGBitmapContextCreate");
        __typeof__(&CGContextDrawImage) drawImage = dlsym(RTLD_DEFAULT, "CGContextDrawImage");
        __typeof__(&CGContextRelease) freeContext = dlsym(RTLD_DEFAULT, "CGContextRelease");
        if (!getW || !getH || !makeSpace || !freeSpace || !makeContext || !drawImage || !freeContext) return nil;
        size_t sourceW = getW(cg), sourceH = getH(cg);
        if (!sourceW || !sourceH || sourceW > 16384 || sourceH > 16384) return nil;

        size_t w = sourceW, h = sourceH;
        if (w > 1024 || h > 1024) {
            double scale = fmin(1024.0 / (double)w, 1024.0 / (double)h);
            w = MAX((size_t)1, (size_t)floor((double)w * scale));
            h = MAX((size_t)1, (size_t)floor((double)h * scale));
        }
        if (w > SIZE_MAX / 4 / h) return nil;
        NSMutableData *rgba = [NSMutableData dataWithLength:w * h * 4];
        CGColorSpaceRef cs = makeSpace();
        if (!cs) return nil;
        CGContextRef ctx = makeContext(rgba.mutableBytes, w, h, 8, w * 4, cs,
                                       (uint32_t)kCGImageAlphaPremultipliedLast | (uint32_t)kCGBitmapByteOrder32Big);
        freeSpace(cs);
        if (!ctx) return nil;
        __typeof__(&CGContextSetInterpolationQuality) setQual = dlsym(RTLD_DEFAULT, "CGContextSetInterpolationQuality");
    if (setQual) setQual(ctx, kCGInterpolationHigh);
        drawImage(ctx, CGRectMake(0, 0, w, h), cg);
        freeContext(ctx);

        MTLTextureDescriptor *td = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA8Unorm
                                                                                       width:w height:h mipmapped:NO];
        td.usage = MTLTextureUsageShaderRead;
        id<MTLTexture> tex = [gDev newTextureWithDescriptor:td];
        if (tex) {
            [tex replaceRegion:MTLRegionMake2D(0, 0, w, h) mipmapLevel:0
                     withBytes:rgba.bytes bytesPerRow:w * 4];
            result = tex;
        }
    }
    return result;
}

static void setupQuantVAuxTextures(void) {
    NSString *root = [docDir() stringByAppendingPathComponent:@"QuantV"];
    NSArray<NSString *> *names = @[@"18673.png", @"18690.png", @"LensRain.png", @"dx.png"];
    NSMutableDictionary *loaded = [NSMutableDictionary dictionary];
    for (NSString *name in names) {
        @autoreleasepool {
            NSData *data = [NSData dataWithContentsOfFile:[root stringByAppendingPathComponent:name]];
            id<MTLTexture> tex = qvTextureFromImage(data);
            if (tex) loaded[name.stringByDeletingPathExtension] = tex;
        }
    }
    if (loaded.count) {
        if (gDev) { @synchronized (gDev) { gQuantVAuxTextures = loaded; } }
        else gQuantVAuxTextures = loaded;
    }
    ENBLog(@"QuantV textures phụ trợ: %lu/4", (unsigned long)loaded.count);
}
static void selectQuantVLUT(uint32_t prevHash, uint32_t nextHash, float transition, float gameHour, BOOL interior) {
    if (!gQuantVActive || !gQuantVLUTs.count) return;
    NSString *weather = qvWeatherName(prevHash);
    if (!weather) weather = @"neutral";
    NSString *period = (gameHour >= 17.0f && gameHour < 20.0f) ? @"sunset"
                     : ((gameHour >= 20.0f || gameHour < 5.0f) ? @"night" : @"day");
    NSString *key = [NSString stringWithFormat:@"%@_%@", interior ? @"interior" : [@"w_" stringByAppendingString:weather], period];
    NSString *globalKey = [@"global_" stringByAppendingString:period];
    id<MTLTexture> chosen = gQuantVLUTs[key] ?: gQuantVLUTs[globalKey];
    if (!chosen) chosen = gQuantVLUTs[@"global_day"];
    if (!chosen) return;
    // Weather transition is represented by the two LUT slots. This preserves
    // the existing single-pass Metal pipeline and blends previous/next LUTs.
    NSString *otherWeather = qvWeatherName(nextHash) ?: weather;
    NSString *otherKey = [NSString stringWithFormat:@"%@_%@", interior ? @"interior" : [@"w_" stringByAppendingString:otherWeather], period];
    id<MTLTexture> other = gQuantVLUTs[otherKey] ?: chosen;
    @synchronized (gDev) {
        gLut = chosen;
        gLutNight = other;
        gLutOK = YES;
        gLutNightOK = YES;
    }
    gQuantVWeatherMix = transition;
    gQuantVLastKey = key;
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
__attribute__((unused)) static void hookBuffers(void) {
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

static float gInterior;   // 0 = ngoài trời, 1 = trong nhà / hầm

typedef struct { float step, used, view, rear, front; int ok; } ENBFit;
static ENBFit gFit[3];
static int cmpFloat(const void *a, const void *b) { float x = *(const float *)a, y = *(const float *)b; return (x > y) - (x < y); }
// Đuôi xe nhìn thấy phải trùng mép sau của model (nhìn từ sau) hoặc mép trước (nhìn từ trước): lệch bao nhiêu thì chỉnh bấy nhiêu.
static void fitConsume(uint32_t idx) {
    ENBFit f = gFit[idx];
    if (!f.ok || fabsf(f.step) < 0.15f || fabsf(f.view) < 0.8f) return;
    const float *d = (const float *)gProbeBuf[idx].contents + 4 * PROBE_W * PROBE_H;
    static float v[PROBE_W * PROBE_H];
    int n = 0;
    for (int i = 0; i < PROBE_W * PROBE_H; i++) if (d[i] < 1e8f) v[n++] = d[i];
    if (n < 25) return;
    qsort(v, n, sizeof(float), cmpFloat);
    float err = f.view > 0 ? v[(int)(n * 0.03f)] - f.rear : v[(int)(n * 0.97f)] - f.front;
    if (fabsf(err) > 4.0f) return;
    float want = fmaxf(-1.0f, fminf(3.0f, f.used - err / f.step));
    gSync += fmaxf(-1.0f, fminf(1.0f, want - gSync)) * 0.20f;
}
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
    double cl = 0, cw = 0;
    for (int i = 0; i < n; i++) { cl += d[i] * d[3 * n + i]; cw += d[3 * n + i]; }
    float spot = gCfg.spotMeter;
    double meter = cw > 0 ? lum + (cl / cw - lum) * spot : lum;
    float target = fmaxf(0.85f - 0.10f * spot, fminf(1.18f + 0.27f * spot, 0.42f / (float)(meter + 0.02)));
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
    double roof = 0;
    const int top = PROBE_W * (int)(PROBE_H * 0.35f);
    for (int i = 0; i < top; i++) roof += d[2 * n + i];
    float inside = fmaxf(0, fminf(1, ((float)(roof / top) - 0.45f) / 0.3f));
    gInterior += (inside - gInterior) * 0.05f;          // chuyển từ từ, không nháy khi qua cổng
}

static void encodeENB(id<MTLCommandBuffer> cb, id<CAMetalDrawable> drawable) {
    if (gCfg.enable < 0.5f || gReloadingAssets) return;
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


    id<MTLTexture> color = drawable.texture;
    if (!color || color.isFramebufferOnly || !(color.usage & MTLTextureUsageShaderWrite)) { gWorking = NO; return; }

    ENBParams p = gCfg;
    p.wetRoad = 0.0f;   // đã bỏ hiệu ứng đường ướt, kể cả khi preset hay enb.ini cũ còn bật
    // độ nét làm lại ở bước ghép, lấy theo cài đặt của bộ màu đang chọn
    float hiSharp = clampf(0.35f * p.sharpen + 0.30f * p.cas, 0.0f, 0.55f);
    if (p.optimize > 0.5f) {
        p.perfMode = 1.0f;
        p.renderScale = fminf(p.renderScale, 0.66f);
        p.sharpen *= 0.4f; p.cas = 0;                  // khỏi làm nét hai lần
    }
    if (p.perfMode > 0.5f) {   // bỏ các lớp làm nét / ánh sáng chồng nhau, giữ nguyên cài đặt đã lưu
        p.dlssGeoSharp = p.dlssSubTex = 0;
        p.dlssDirSharp = p.dlssTemporalSharp = p.lumaDetail = p.edgeCrisp = p.texClarity = p.charDetail = 0;
        p.dlssSkin = p.detail = p.dlssRayRecon = p.dlssColorBleed = p.dlssPBR = p.dlssOpticalFlow = 0;
        p.dlssMicroShadow = p.ssrtgi = p.contact = p.gi = p.star = p.streak = 0;
        // các lớp nặng nhất: dò tia phản chiếu trên mọi điểm ảnh, đổ bóng, tia nắng, ghép khung trước
        p.ao = p.dryRoadRefl = p.envRefl = p.roadSparkle = p.rays = p.foliageSSS = p.localTone = 0;
        p.dlssGI = p.dlssMaterial = p.dlssTemporal = p.dlssSuperRes = p.dlssFirefly = p.deband = 0;
        p.waterDepthTint = 0;   // đổi màu theo ngưỡng sáng: sóng biển làm nó bật/tắt liên tục
        p.sunShadow = p.aerialDepth = 0;
    }
    // ống kính cong dời điểm ảnh nên không ghép kiểu này được: chạy đủ độ phân giải
    float scale = (gDownPSO && gApplyPSO && p.lensDistort == 0.0f) ? clampf(p.renderScale, 0.5f, 1.0f) : 1.0f;
    BOOL low = gDownPSO && gApplyPSO && p.lensDistort == 0.0f && (scale < 0.99f || p.perfMode > 0.5f);
    NSUInteger W = low ? (NSUInteger)(color.width * scale) : color.width;
    NSUInteger H = low ? (NSUInteger)(color.height * scale) : color.height;

    if (!gScratch || gScratch.width != W || gScratch.height != H || gScratch.pixelFormat != color.pixelFormat)
        gScratch = makeTex(color.pixelFormat, W, H,
                           MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite | MTLTextureUsageRenderTarget, YES);
    if (!gScratch) return;
    if ((low || gDotPSO) && !sameShape(color, gRaw))
        gRaw = makeTex(color.pixelFormat, color.width, color.height, MTLTextureUsageShaderRead, NO);
    if (low && (!gOut || gOut.width != W || gOut.height != H || gOut.pixelFormat != color.pixelFormat))
        gOut = makeTex(color.pixelFormat, W, H, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
    if (low && (!gRaw || !gOut)) return;

    BOOL dedot = !low && gDotPSO && gRaw && p.perfMode < 0.5f;
    id<MTLBlitCommandEncoder> bl = [cb blitCommandEncoder];
    [bl copyFromTexture:color sourceSlice:0 sourceLevel:0 sourceOrigin:MTLOriginMake(0, 0, 0)
             sourceSize:MTLSizeMake(color.width, color.height, 1)
              toTexture:(low || dedot ? gRaw : gScratch) destinationSlice:0 destinationLevel:0 destinationOrigin:MTLOriginMake(0, 0, 0)];
    if (low || dedot) {
        [bl endEncoding];
        id<MTLComputeCommandEncoder> de = [cb computeCommandEncoder];
        [de setComputePipelineState:low ? gDownPSO : gDotPSO];
        [de setTexture:gRaw atIndex:0];
        [de setTexture:gScratch atIndex:1];
        [de dispatchThreadgroups:MTLSizeMake((W + 7) / 8, (H + 7) / 8, 1) threadsPerThreadgroup:MTLSizeMake(8, 8, 1)];
        [de endEncoding];
        bl = [cb blitCommandEncoder];
    }
    [bl generateMipmapsForTexture:gScratch];
    [bl endEncoding];

    if (depth && !(depth.usage & MTLTextureUsageShaderRead))
        depth = copyDepth(cb, depth, &gDepthCopy) ? gDepthCopy : nil;

    float asp = (float)color.width / (float)color.height;
    float mapW = (p.mapR - p.mapL) * mapScale(asp);     // chỉ co giãn bề rộng, giữ nguyên mép trái
    p.mapR = p.mapL + mapW;
    if (gMapHidden && CACurrentMediaTime() - gShvAt < 0.6) p.mapL = -1.0f;
    if (gSwitching && CACurrentMediaTime() - gShvAt < 0.6) p.fog = p.air = p.heightFog = p.dof = p.autofocus = 0;   // nhìn từ trên cao: bỏ lớp mù, mờ
    p.time = (float)fmod(CACurrentMediaTime(), 3600.0);
    p.hasDepth = depth != nil;
    p.reversedZ = info.rev;
    p.vpW = !depth ? 1 : info.vpW > 0 ? MIN(info.vpW, (float)depth.width) : depth.width;
    p.vpH = !depth ? 1 : info.vpH > 0 ? MIN(info.vpH, (float)depth.height) : depth.height;
    p.tanHalfFovY = tanf(gFov * (float)M_PI / 360.0f);
    p.sunX = gSunX; p.sunY = gSunY; p.sunK = gSunK;
    p.night = gNight;
    if (gClockOK) p.night = gClockNight;
    p.lutWeatherMix = gQuantVActive ? gQuantVWeatherMix : p.night;
    float inside = depth ? gInterior : 0;
    float outNight = gNight * (1 - inside);
    p.contrast *= 1 + (p.nightContrast - 1) * outNight;
    p.saturation *= 1 + (p.nightSat - 1) * outNight;
    p.exposure *= 1 + (p.intExposure - 1) * inside;
    p.ao = fminf(p.ao * (1 + (p.intAO - 1) * inside), 1);
    p.autoExp = 1.0f + (gExp - 1.0f) * fmaxf(p.adapt, 0.7f * p.spotMeter);
    p.weatherTint *= 1.0f - inside;       // trong hầm không có trời để lấy tông
    gWorking = YES; gHasDepth = depth != nil;
    gDepthFmt = depth ? (int)depth.pixelFormat : 0;

    // hai texture lịch sử luân phiên; tắt thì trả lại bộ nhớ
    id<MTLTexture> histIn = gHistoryOff[0], histOut = gHistoryOff[1];
    p.historyOK = 0;
    if (p.dlssTemporal > 0.001f || p.dlssTemporalSharp > 0.001f) {
        if (!gHistoryTex[0] || gHistoryTex[0].width != W || gHistoryTex[0].height != H) {
            for (int k = 0; k < 2; k++)
                gHistoryTex[k] = makeTex(MTLPixelFormatRGB10A2Unorm, W, H,
                                         MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
            gHistoryFrame = 0;
        }
        if (gHistoryTex[0] && gHistoryTex[1]) {
            histIn = gHistoryTex[(gFrame + 1) & 1];
            histOut = gHistoryTex[gFrame & 1];
            p.historyOK = gHistoryFrame != 0 && gHistoryFrame == gFrame - 1;
            gHistoryFrame = gFrame;
        } else p.dlssTemporal = p.dlssTemporalSharp = 0;
    } else { gHistoryTex[0] = nil; gHistoryTex[1] = nil; gHistoryFrame = 0; }

    uint32_t idx = gFrame % 3;
    ENBCar car = carSnapshot();
    int fi = (int)car.info[3] - 1;
    gFit[idx] = (ENBFit){0};
    if (fi >= 0 && fi < ENB_MAX_CARS && depth)
        gFit[idx] = (ENBFit){ car.fit[0], car.fit[1], car.fit[2], car.box[fi].bmin[1], car.box[fi].bmax[1], 1 };
    id<MTLComputeCommandEncoder> pe = [cb computeCommandEncoder];
    [pe setComputePipelineState:gProbe];
    [pe setTexture:gScratch atIndex:0];
    [pe setTexture:(depth ?: gNoDepth) atIndex:2];
    [pe setBytes:&p length:sizeof(p) atIndex:0];
    [pe setBuffer:gProbeBuf[idx] offset:0 atIndex:1];
    [pe setBytes:&car length:sizeof(car) atIndex:2];
    [pe dispatchThreadgroups:MTLSizeMake(12, 7, 1) threadsPerThreadgroup:MTLSizeMake(8, 8, 1)];
    [pe endEncoding];
    [cb addCompletedHandler:^(id<MTLCommandBuffer> c) { fitConsume(idx); probeConsume(idx); }];

    NSUInteger hw = (W + 1) / 2, hh = (H + 1) / 2;
    if (!gAO || gAO.width != hw || gAO.height != hh) {
        gAO = makeTex(MTLPixelFormatRGBA16Float, hw, hh, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
        gRays = makeTex(MTLPixelFormatR16Float, hw, hh, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
        gGlow = makeTex(MTLPixelFormatRGBA16Float, hw, hh, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
    }
    if (!gAO || !gRays || !gGlow) return;
    if (p.bloom > 0.0f || p.golden > 0.0f || p.lensDirt > 0.0f || (depth && (p.ao > 0.0f || p.gi > 0.0f || p.dlssGI > 0.001f || (p.rays > 0.0f && p.sunK > 0.01f)))) {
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
    [ce setTexture:(low ? gOut : color) atIndex:1];
    [ce setTexture:(depth ?: gNoDepth) atIndex:2];
    [ce setTexture:gAO atIndex:3];
    [ce setTexture:gRays atIndex:4];
    [ce setTexture:gGlow atIndex:5];
    id<MTLTexture> lut, lutDark;
    @synchronized (gDev) { lut = gLut; lutDark = gLutNight; }
    [ce setTexture:lut atIndex:6];
    [ce setTexture:lutDark atIndex:7];
    [ce setTexture:histIn atIndex:8];
    [ce setTexture:histOut atIndex:9];
    NSDictionary<NSString *, id<MTLTexture>> *qvAux = nil;
    @synchronized (gDev) { qvAux = [gQuantVAuxTextures copy]; }
    id<MTLTexture> qvFallback = gScratch ?: color;
    id<MTLTexture> qvLens = qvAux[@"LensRain"] ?: qvFallback;
    id<MTLTexture> qvDXTex = qvAux[@"dx"] ?: qvFallback;
    [ce setTexture:qvLens atIndex:10];
    [ce setTexture:qvDXTex atIndex:11];
    [ce setTexture:(qvAux[@"18673"] ?: qvFallback) atIndex:12];
    [ce setTexture:(qvAux[@"18690"] ?: qvFallback) atIndex:13];
    uint32_t qvEnabled = gQuantVActive ? 1u : 0u;
    [ce setBytes:&qvEnabled length:sizeof(qvEnabled) atIndex:3];
    p.lutDay = gLutOK; p.lutNight = gLutNightOK;
    if (!gLutOK && !gLutNightOK) p.lutAmt = 0;
    [ce setBytes:&p length:sizeof(p) atIndex:0];
    [ce setBytes:&car length:sizeof(car) atIndex:1];
    NSUInteger tw = gPSO.threadExecutionWidth;
    NSUInteger th = MAX(gPSO.maxTotalThreadsPerThreadgroup / tw, (NSUInteger)1);
    [ce dispatchThreadgroups:MTLSizeMake((W + tw - 1) / tw, (H + th - 1) / th, 1)
       threadsPerThreadgroup:MTLSizeMake(tw, th, 1)];
    [ce endEncoding];

    if (low) {
        id<MTLComputeCommandEncoder> up = [cb computeCommandEncoder];
        [up setComputePipelineState:gApplyPSO];
        [up setTexture:gRaw atIndex:0];
        [up setTexture:gOut atIndex:1];
        [up setTexture:gScratch atIndex:2];
        [up setTexture:color atIndex:3];
        simd_float3 info = { p.letterbox, p.mapL < -0.5f ? 1.0f : 0.0f, hiSharp };
        [up setBytes:&info length:sizeof(info) atIndex:0];
        [up dispatchThreadgroups:MTLSizeMake((color.width + 7) / 8, (color.height + 7) / 8, 1) threadsPerThreadgroup:MTLSizeMake(8, 8, 1)];
        [up endEncoding];
    }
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
    id<MTLFunction> df = [lib newFunctionWithName:@"enb_dedot"];
    if (df) gDotPSO = [gDev newComputePipelineStateWithFunction:df error:&err];
    id<MTLFunction> af = [lib newFunctionWithName:@"enb_ao"];
    if (af) gAOPSO = [gDev newComputePipelineStateWithFunction:af error:&err];
    id<MTLFunction> dn = [lib newFunctionWithName:@"enb_down"];
    if (dn) gDownPSO = [gDev newComputePipelineStateWithFunction:dn error:&err];
    id<MTLFunction> ap = [lib newFunctionWithName:@"enb_apply"];
    if (ap) gApplyPSO = [gDev newComputePipelineStateWithFunction:ap error:&err];
    if (!gPSO || !gProbe || !gAOPSO) { ENBLog(@"lỗi shader: %@", err); return; }
    for (int i = 0; i < 3; i++)
        gProbeBuf[i] = [gDev newBufferWithLength:PROBE_W * PROBE_H * 5 * sizeof(float) options:MTLResourceStorageModeShared];
    gNoDepth = makeTex(MTLPixelFormatDepth32Float, 1, 1, MTLTextureUsageShaderRead, NO);   // dùng khi chưa có depth (menu)
    for (int k = 0; k < 2; k++)
        gHistoryOff[k] = makeTex(MTLPixelFormatRGB10A2Unorm, 1, 1, MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite, NO);
    setupLut();
    gReloadingAssets = YES;
    setupQuantVLUTs();
    setupQuantVAuxTextures();
    gReloadingAssets = NO;
    gDefault = gCfg;
    if (iniDate()) reloadConfig();
    else if ([NSUserDefaults.standardUserDefaults stringForKey:@"enbIni"]) applyText([NSUserDefaults.standardUserDefaults stringForKey:@"enbIni"]);
    else { applyPreset(38); gCfg.perfMode = 0.0f; gCfg.renderScale = 1.0f; }   // chưa có enb.ini: màu Đời thực đậm, đủ 100% độ phân giải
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
#define UIK(n) n

typedef struct { const char *key, *title; size_t off; float lo, hi; int cat; } MenuItem;
#define ITEM(k, t, f, lo, hi, c) { k, t, offsetof(ENBParams, f), lo, hi, c }
static const MenuItem kItems[] = {
    ITEM("dlssgeosharp", "DLSS 5: khắc nét hình học", dlssGeoSharp, 0.0f, 1.5f, 0),
    ITEM("dlsssubtex", "DLSS 5: khôi phục vân siêu nhỏ", dlssSubTex, 0.0f, 1.5f, 0),
    ITEM("renderscale", "Độ phân giải xử lý (thấp = nhẹ)", renderScale, 0.5f, 1, 4),
    ITEM("optimize", "Tối ưu máy (1 = bật)", optimize, 0, 1, 4),
    ITEM("perfmode", "Chế độ mượt (1 = bật)", perfMode, 0, 1, 4),
    ITEM("chardetail", "Nét chi tiết nhân vật", charDetail, 0, 1.5f, 0),
    ITEM("lumadetail", "Chi tiết sáng 3 tầng", lumaDetail, 0, 1.5f, 0),
    ITEM("edgecrisp", "Nét biên theo chiều sâu", edgeCrisp, 0, 1.5f, 0),
    ITEM("antiring", "Khử viền sáng giả", antiRing, 0, 1, 0),
    ITEM("texclarity", "Rõ vân bề mặt", texClarity, 0, 1.5f, 0),
    ITEM("dlssfirefly", "DLSS 5: khử loé li ti", dlssFirefly, 0, 1, 0),
    ITEM("dlsstemporalsharp", "DLSS 5: nét đa khung hình", dlssTemporalSharp, 0.0f, 1.5f, 0),
    ITEM("dlssdirsharp", "DLSS 5: nét dọc cạnh biên", dlssDirSharp, 0.0f, 1.5f, 0),
    ITEM("dlssrayrecon", "DLSS 5: nét phản chiếu", dlssRayRecon, 0.0f, 1.0f, 0),
    ITEM("dlsscolorbleed", "DLSS Real: hắt màu môi trường", dlssColorBleed, 0, 1, 2),
    ITEM("dlsspbr", "DLSS Real: vật liệu PBR", dlssPBR, 0, 1, 2),
    ITEM("dlssdepthlight", "DLSS Real: chiều sâu khí quyển", dlssDepthLight, 0, 1, 2),
    ITEM("dlsscinematone", "DLSS Real: tông điện ảnh", dlssCinemaTone, 0, 1, 2),
    ITEM("dlssmaterial", "DLSS 5: vật liệu", dlssMaterial, 0, 1, 2),
    ITEM("dlssgi", "DLSS 5: ánh sáng nảy", dlssGI, 0, 1, 2),
    ITEM("dlsstemporal", "DLSS 5: ổn định thời gian", dlssTemporal, 0, 1, 0),
    ITEM("dlssskin", "DLSS 5: da và vải", dlssSkin, 0, 1, 0),
    ITEM("dlssopticalflow", "DLSS 5: bắt chuyển động", dlssOpticalFlow, 0, 1, 0),
    ITEM("dlsssuperres", "DLSS 5: siêu phân giải", dlssSuperRes, 0, 1, 0),
    ITEM("dlssedge", "DLSS 5: răng cưa cạnh chéo", dlssEdge, 0, 1, 0),
    ITEM("dlssmicroshadow", "DLSS 5: bóng khe", dlssMicroShadow, 0, 1, 0),
    ITEM("carheadlightpool", "Quầng đèn pha / hậu xe", carHeadlightPool, 0, 1.5f, 3),
    ITEM("ssrtgi", "SSRTGI: ánh sáng hắt màn hình", ssrtgi, 0, 1.5f, 2),
    ITEM("skyexposure", "Phơi sáng bầu trời", skyExposure, 0.5f, 1.5f, 2),
    ITEM("groundcontrast", "Tương phản mặt đất", groundContrast, 0.7f, 1.4f, 2),
    ITEM("nightstars", "Sao đêm / ngân hà", nightStars, 0, 1.5f, 3),
    ITEM("aurora", "Cực quang", aurora, 0, 1.5f, 3),
    ITEM("rainbow", "Cầu vồng sau mưa", rainbow, 0, 1, 3),
    ITEM("carfocus", "Studio: lấy nét toàn xe", carFocus, 0, 1, 3),
    ITEM("dashglow", "Phát sáng bảng đồng hồ", dashGlow, 0, 1.5f, 3),
    ITEM("flirmode", "Tầm nhiệt FLIR", flirMode, 0.0f, 1.0f, 4),
    ITEM("impactfx", "Cảm biến va chạm", impactFx, 0, 1, 3),
    ITEM("waterdepthtint", "Màu nước sâu", waterDepthTint, 0, 1, 2),
    ITEM("cloudcontrast", "Khối mây 3D", cloudContrast, 0, 1.5f, 1),
    ITEM("sodiumfix", "Cân bằng đèn sodium", sodiumFix, 0, 1, 1),
    ITEM("spotmeter", "Đo sáng trung tâm", spotMeter, 0, 1, 2),
    ITEM("dryroadrefl", "Đường khô phản chiếu", dryRoadRefl, 0, 1, 2),
    ITEM("weathertint", "Tông theo thời tiết", weatherTint, 0, 1, 1),
    ITEM("swirlbokeh", "Bokeh xoáy Petzval", swirlBokeh, 0, 1, 3),
    ITEM("skylum", "Sáng: bầu trời", skyLum, -1, 1, 1),
    ITEM("leaflum", "Sáng: lá cây", leafLum, -1, 1, 1),
    ITEM("warmlum", "Sáng: màu ấm", warmLum, -1, 1, 1),
    ITEM("foveatedsharp", "Nét vùng giữa", foveatedSharp, 0, 1, 0),
    ITEM("traildecay", "Độ dài vệt đèn", trailDecay, 0.1f, 1, 3),
    ITEM("localtone", "HDR cục bộ", localTone, 0, 1, 2),
    ITEM("splitshadow", "Tông vùng tối", splitShadow, 0, 1, 1),
    ITEM("shadowhue", "Màu vùng tối", shadowHue, 0, 1, 1),
    ITEM("splithigh", "Tông vùng sáng", splitHigh, 0, 1, 1),
    ITEM("highhue", "Màu vùng sáng", highHue, 0, 1, 1),
    ITEM("skycolorsat", "Màu trời", skyColorSat, -1, 1, 1),
    ITEM("leafsat", "Màu cây", leafSat, -1, 1, 1),
    ITEM("redsat", "Màu đỏ", redSat, -1, 1, 1),
    ITEM("tilt", "Thu nhỏ", tilt, 0, 1, 3),
    ITEM("nightblue", "Đêm ngả xanh", nightBlue, 0, 1, 3),
    ITEM("colorpop", "Đen trắng giữ đỏ", colorPop, 0, 1, 3),
    ITEM("toon", "Truyện tranh", toon, 0, 1, 3),
    ITEM("split", "So sánh chia đôi", split, 0, 1, 3),
    ITEM("speedfx", "Hiệu ứng tốc độ", speedFx, 0, 1, 3),
    ITEM("heat", "Hơi nóng mặt đường", heat, 0, 1, 3),
    ITEM("vhs", "Máy quay cũ VHS", vhs, 0, 1, 3),
    ITEM("contact", "Bóng tiếp xúc", contact, 0, 1, 3),
    ITEM("underlift", "Làm sáng gầm xe", underLift, 0, 1.5f, 3),
    ITEM("rim", "Viền sáng ngược", rim, 0, 1, 3),
    ITEM("skyamb", "Ánh trời vùng tối", skyAmb, 0, 1, 3),
    ITEM("bokehlight", "Bokeh đèn", bokehLight, 0, 1, 3),
    ITEM("nightcontrast", "Đêm: tương phản", nightContrast, 0.7f, 1.3f, 2),
    ITEM("nightsat", "Đêm: bão hoà", nightSat, 0, 2, 1),
    ITEM("intexposure", "Trong nhà: độ sáng", intExposure, 0.5f, 2, 2),
    ITEM("intao", "Trong nhà: bóng AO", intAO, 0, 2, 2),
    ITEM("skyzenith", "Trời: đỉnh trời", skyZenith, 0, 1, 1),
    ITEM("horizonglow", "Trời: ráng chân trời", horizonGlow, 0, 1, 1),
    ITEM("horizonheight", "Trời: cao chân trời", horizonHeight, 0.05f, 0.6f, 1),
    ITEM("heightfog", "Sương mặt đất", heightFog, 0, 1, 3),
    ITEM("heightfogtop", "Sương: độ cao", heightFogTop, -10, 30, 3),
    ITEM("foliagesss", "Nắng xuyên lá", foliageSSS, 0, 1.5f, 2),
    ITEM("envrefl", "Sơn xe phản chiếu", envRefl, 0, 1, 2),
    ITEM("sunshadow", "Bóng đổ mặt trời (SSDS)", sunShadow, 0.0f, 1.5f, 2),
    ITEM("aerialdepth", "Khí quyển chiều sâu", aerialDepth, 0.0f, 1.5f, 2),
    ITEM("nighttrails", "Vệt đèn đêm", nightTrails, 0, 1.5f, 3),
    ITEM("roadsparkle", "Lấp lánh mặt đường", roadSparkle, 0, 1, 3),
    ITEM("lensdistort", "Ống kính góc rộng", lensDistort, -0.2f, 0.2f, 3),
    ITEM("bokehhex", "Bokeh lục giác", bokehHex, 0, 1, 3),
    ITEM("lut", "Cường độ LUT", lutAmt, 0, 1, 1),
    ITEM("detail", "Chi tiết bề mặt", detail, 0, 1.5f, 0),
    ITEM("density", "Màu sâu", density, 0, 1, 1),
    ITEM("air", "Không khí xa", air, 0, 1, 3),
    ITEM("star", "Đèn toả sao", star, 0, 1.5f, 3),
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
    ITEM("cas", "Nét CAS", cas, 0, 2, 0),
    ITEM("smaaedge", "SMAA khử răng cưa biên", smaaEdge, 0.0f, 1.0f, 0),
    ITEM("depthsharp", "Nét theo chiều sâu (0-60m)", depthSharp, 0.0f, 1.5f, 0),
    ITEM("sharpenplus", "Sharpen+ 8 hướng (vân đường)", sharpenPlus, 0.0f, 1.5f, 0),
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
    ITEM("glow", "Đèn gầm xe", underglow, 0, 1.5f, 3),
    ITEM("glowhue", "Đèn gầm: màu (hết cỡ = 7 màu)", glowHue, 0, 1, 3),
    ITEM("lightning", "Sấm chớp", lightning, 0, 1, 3),
    ITEM("orton", "Mộng mơ", orton, 0, 1, 3),
    ITEM("curves", "ReShade: đường cong S", rsCurves, 0, 1, 1),
    ITEM("lift", "ReShade: nâng vùng tối", rsLift, -1, 1, 1),
    ITEM("gain", "ReShade: đẩy vùng sáng", rsGain, -1, 1, 1),
    ITEM("dpx", "ReShade: màu phim DPX", rsDpx, 0, 1, 1),
    ITEM("sepia", "ReShade: nâu cổ điển", rsSepia, 0, 1, 1),
    ITEM("mono", "ReShade: đen trắng", rsMono, 0, 1, 1),
    ITEM("posterize", "ReShade: ít màu (poster)", rsPoster, 0, 1, 3),
    ITEM("crt", "ReShade: màn hình CRT", rsCrt, 0, 1, 3),
};
#define ITEM_N ((int)(sizeof(kItems) / sizeof(kItems[0])))

static float *itemValue(int i) { return (float *)((char *)&gCfg + kItems[i].off); }
static void applyItem(NSString *key, float v) {
    for (int i = 0; i < ITEM_N; i++)
        if ([key caseInsensitiveCompare:@(kItems[i].key)] == NSOrderedSame) *itemValue(i) = clampf(v, kItems[i].lo, kItems[i].hi);
}
static NSString *iniPath(void) { return [docDir() stringByAppendingPathComponent:@"enb.ini"]; }
static NSDate *iniDate(void) {
    return [NSFileManager.defaultManager attributesOfItemAtPath:iniPath() error:nil].fileModificationDate;
}

// Ánh xạ tên biến ENB/ReShade/QuantV sang các trường mà ENBParams thực sự hỗ trợ.
static NSString *enbMappedKey(NSString *name) {
    NSString *n = [[name lowercaseString] stringByReplacingOccurrencesOfString:@"_" withString:@""];
    n = [n stringByReplacingOccurrencesOfString:@" " withString:@""];
    // Phân biệt ngữ cảnh trước khi xét tên hiệu ứng chung.
    if ([n containsString:@"interior"] || [n hasSuffix:@"int"]) {
        if ([n containsString:@"ao"] || [n containsString:@"occlusion"]) return @"intAO";
        if ([n containsString:@"exposure"] || [n containsString:@"brightness"] || [n containsString:@"light"]) return @"intExposure";
    }
    if ([n containsString:@"night"]) {
        if ([n containsString:@"bloom"]) return @"nightBloom";
        if ([n containsString:@"contrast"]) return @"nightContrast";
        if ([n containsString:@"satur"]) return @"nightSat";
        if ([n containsString:@"bright"] || [n containsString:@"exposure"] || [n containsString:@"gamma"]) return @"nightBright";
    }
    if ([n containsString:@"smaa"]) return @"smaaEdge";
    if ([n containsString:@"fxaa"] || [n containsString:@"antialias"]) return @"fxaa";
    if ([n containsString:@"cas"]) return @"cas";
    if ([n containsString:@"sharpen"] || [n containsString:@"sharpness"]) return @"sharpen";
    if ([n containsString:@"dof"] || [n containsString:@"depthoffield"] || [n containsString:@"depthoffocus"]) return @"dof";
    if ([n containsString:@"vignette"]) return @"vignette";
    if ([n containsString:@"grain"] || [n containsString:@"noise"]) return @"grain";
    if ([n containsString:@"rain"] || [n containsString:@"raindrop"]) return @"carRain";
    if ([n containsString:@"wetroad"]) return @"wetRoad";
    if ([n containsString:@"lensdirt"] || [n containsString:@"dirt"]) return @"lensDirt";
    if ([n containsString:@"lens"]) return @"lensDirt";
    if ([n containsString:@"flare"]) return @"flare";
    if ([n containsString:@"sunray"] || [n containsString:@"godray"] || [n containsString:@"rays"]) return @"rays";
    if ([n containsString:@"bloom"]) return @"bloom";
    if ([n containsString:@"ssao"] || [n containsString:@"ambientocclusion"] || [n isEqualToString:@"ao"] || [n hasPrefix:@"ao"]) return @"ao";
    if ([n containsString:@"globalillumination"] || [n containsString:@"indirectlighting"] || [n isEqualToString:@"gi"] || [n containsString:@"ssrtgi"]) return @"gi";
    if ([n containsString:@"reflection"] || [n containsString:@"envrefl"]) return @"envRefl";
    if ([n containsString:@"gloss"] || [n containsString:@"specular"]) return @"gloss";
    if ([n containsString:@"tealorange"] || [n containsString:@"teal&orange"]) return @"tealOrange";
    if ([n containsString:@"vegetation"] || [n containsString:@"foliage"] || [n containsString:@"leaf"] || [n containsString:@"plant"]) return @"leafSat";
    if ([n containsString:@"sky"]) {
        if ([n containsString:@"sat"] || [n containsString:@"color"]) return @"skyColorSat";
        return @"skyBoost";
    }
    if ([n containsString:@"temperature"] || [n containsString:@"whitebalance"] || [n containsString:@"colortemp"]) return @"temperature";
    if ([n containsString:@"vibrance"]) return @"vibrance";
    if ([n containsString:@"saturation"] || [n containsString:@"saturate"]) return @"saturation";
    if ([n containsString:@"highlight"]) return @"highlights";
    if ([n containsString:@"shadow"]) return @"shadows";
    if ([n containsString:@"contrast"]) return @"contrast";
    if ([n containsString:@"gamma"]) return @"gamma";
    if ([n containsString:@"adapt"]) return @"adapt";
    if ([n containsString:@"exposure"] || [n containsString:@"brightness"] || [n containsString:@"bright"]) return @"exposure";
    if ([n containsString:@"aces"] || [n containsString:@"filmic"]) return @"filmic";
    if ([n containsString:@"agx"]) return @"agx";
    if ([n containsString:@"hdr"]) return @"hdr";
    return nil;
}

static void takeFX(NSString *name, float v, NSMutableString *out, NSMutableSet *used, int *count) {
    if (!isfinite(v)) return;
    NSString *key = enbMappedKey(name);
    if (!key) return;
    // Các biến enable dạng 0/1 vẫn được chuyển thành cường độ tương ứng.
    float x = v;
    NSString *n = name.lowercaseString;
    if ([n containsString:@"gamma"] && fabsf(v) > 0.0001f) x = 1.0f / v;
    if ([key isEqualToString:@"bloom"] && (fabsf(v) > 0.3f)) x = v * 0.067f;
    if ([key isEqualToString:@"exposure"] && [n containsString:@"brightness"] && fabsf(v) > 4.0f) x = v / 100.0f;
    if ([used containsObject:key]) return;
    [used addObject:key];
    [out appendFormat:@"%@=%g\n", key, x];
    (*count)++;
}

static void parseENBKeyValueLines(NSString *text, NSMutableString *out, NSMutableSet *used, int *count) {
    NSString *section = @"";
    for (NSString *raw in [text componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
        NSString *line = [raw stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        if (!line.length || [line hasPrefix:@";"] || [line hasPrefix:@"#"]) continue;
        if ([line hasPrefix:@"["] && [line hasSuffix:@"]"]) { section = line; continue; }
        NSRange eq = [line rangeOfString:@"="];
        if (eq.location == NSNotFound) continue;
        NSString *k = [[line substringToIndex:eq.location] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        NSString *vstr = [[line substringFromIndex:eq.location + 1] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        vstr = [[vstr componentsSeparatedByString:@";"].firstObject stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        NSString *lower = vstr.lowercaseString;
        if ([lower isEqualToString:@"true"] || [lower isEqualToString:@"false"]) {
            float flag = [lower isEqualToString:@"true"] ? 1.0f : 0.0f;
            NSString *kn = k.lowercaseString;
            if ([kn hasPrefix:@"enable"] || [kn hasPrefix:@"use"]) {
                NSString *mapped = enbMappedKey([kn substringFromIndex:([kn hasPrefix:@"enable"] ? 6 : 3)]);
                if (mapped && ![used containsObject:mapped]) {
                    [used addObject:mapped]; [out appendFormat:@"%@=%g\n", mapped, flag]; (*count)++;
                }
            }
            continue;
        }
        NSScanner *scanner = [NSScanner scannerWithString:vstr];
        double value = 0;
        if (![scanner scanDouble:&value] || !scanner.isAtEnd || !isfinite(value)) continue;
        NSString *fullName = [NSString stringWithFormat:@"%@ %@", section, k];
        takeFX(fullName, (float)value, out, used, count);
    }
}

static NSString *convertPC(NSString *text, int *count) {
    NSMutableString *out = [NSMutableString string];
    NSMutableSet *used = [NSMutableSet set];
    *count = 0;
    parseENBKeyValueLines(text, out, used, count);
    return out;
}

static NSString *convertFX(NSString *text, int *count) {
    NSMutableString *out = [NSMutableString string];
    NSMutableSet *used = [NSMutableSet set];
    *count = 0;
    // Only inspect the declaration header of shader text; large function bodies
    // are retained in Source but never passed through declaration regex.
    NSString *regexText = text; // ZIP importer supplies only 16K headers for each .fx file.
    NSRegularExpression *com = [NSRegularExpression regularExpressionWithPattern:@"/\\*.*?\\*/|//[^\\n]*"
        options:NSRegularExpressionDotMatchesLineSeparators error:nil];
    regexText = [com stringByReplacingMatchesInString:regexText options:0
        range:NSMakeRange(0, regexText.length) withTemplate:@""];
    // HLSL/ReShade declarations, including QuantV's "uniform TYPE name <metadata> = value;" syntax.
    NSRegularExpression *decl = [NSRegularExpression regularExpressionWithPattern:
        @"\\b(?:uniform\\s+|static\\s+const\\s+)?(?:float[1-4]?|half[1-4]?|int[1-4]?|uint[1-4]?|bool)\\s+(\\w+)\\s*(?:\\[[^\\]]*\\])?\\s*(?:<([^>]*)>)?\\s*=\\s*([^;]+);"
        options:0 error:nil];
    NSRegularExpression *ui = [NSRegularExpression regularExpressionWithPattern:@"UIName\\s*=\\s*\"([^\"]*)\""
        options:NSRegularExpressionCaseInsensitive error:nil];
    NSRegularExpression *number = [NSRegularExpression regularExpressionWithPattern:
        @"[-+]?(?:[0-9]+(?:\\.[0-9]*)?|\\.[0-9]+)(?:[eE][-+]?[0-9]+)?"
        options:0 error:nil];
    for (NSTextCheckingResult *m in [decl matchesInString:regexText options:0 range:NSMakeRange(0, regexText.length)]) {
        NSString *name = [regexText substringWithRange:[m rangeAtIndex:1]];
        NSString *meta = [m rangeAtIndex:2].location == NSNotFound ? @"" : [regexText substringWithRange:[m rangeAtIndex:2]];
        NSTextCheckingResult *u = [ui firstMatchInString:meta options:0 range:NSMakeRange(0, meta.length)];
        if (u) name = [meta substringWithRange:[u rangeAtIndex:1]];
        NSString *initializer = [regexText substringWithRange:[m rangeAtIndex:3]];
        NSArray<NSTextCheckingResult *> *nums = [number matchesInString:initializer options:0 range:NSMakeRange(0, initializer.length)];
        if (!nums.count) continue;
        float first = [[initializer substringWithRange:nums[0].range] floatValue];
        takeFX(name, first, out, used, count);
        // QuantV's DAY | NIGHT float2 controls map to the existing day/night ENB controls.
        if (nums.count > 1) {
            NSString *lowerName = name.lowercaseString;
            float second = [[initializer substringWithRange:nums[1].range] floatValue];
            if ([lowerName containsString:@"bright"]) takeFX([name stringByAppendingString:@" Night"], second, out, used, count);
            else if ([lowerName containsString:@"contrast"]) takeFX([name stringByAppendingString:@" Night"], second, out, used, count);
            else if ([lowerName containsString:@"satur"]) takeFX([name stringByAppendingString:@" Night"], second, out, used, count);
            else if ([lowerName containsString:@"gamma"]) takeFX([name stringByAppendingString:@" Night"], second, out, used, count);
        }
    }
    // INI and _weatherlist.ini: retain section + key context for suffix/group mapping.
    parseENBKeyValueLines(text, out, used, count);
    return out;
}

// giá trị "tắt" của từng mục; NAN = mục khoảng cách / cỡ, không có công tắc

@interface ENBMenu : NSObject <UIDocumentPickerDelegate>
@property (nonatomic) BOOL studioActive;
@property (nonatomic, strong) UILabel *status;
@property (nonatomic, strong) UIButton *button;
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UISwitch *power;
@property (nonatomic, strong) UILabel *info, *hint;
@property (nonatomic, strong) NSMutableArray<UIScrollView *> *pages;
@property (nonatomic, strong) NSMutableArray<UIButton *> *tabs;
@property (nonatomic, strong) NSMutableArray<UISlider *> *sliders;
@property (nonatomic, strong) NSMutableArray<UILabel *> *values;
@property (nonatomic, strong) NSDate *seen;     // ngày sửa enb.ini đã đọc
@property (nonatomic, strong) NSMutableArray<UIButton *> *presetTiles, *lookTiles, *fxTiles;
@property (nonatomic) CGSize built;
@property (nonatomic) NSUInteger hueNext;
@property (nonatomic) int hue;
@property (nonatomic, strong) CAGradientLayer *back;
@property (nonatomic, strong) UILabel *ramLabel;
@property (nonatomic, strong) UISwitch *swENB;
@end

// lớp này (hoặc con cháu của nó) có phải là chỗ game vẽ hình không
static BOOL hasGameLayer(CALayer *l) {
    if ([l isKindOfClass:[CAMetalLayer class]]) return YES;
    for (CALayer *c in l.sublayers) if (hasGameLayer(c)) return YES;
    return NO;
}
static NSMapTable *gSavedAlpha;   // view đã làm ẩn -> độ mờ cũ
static void hideOverlays(UIView *v, UIView *keepA, UIView *keepB) {
    for (UIView *sub in v.subviews) {
        if (sub == keepA || sub == keepB) continue;   // chừa menu ENB để còn mở lại
        if (hasGameLayer(sub.layer)) { hideOverlays(sub, keepA, keepB); continue; }   // giữ hình game, chỉ ẩn thứ nằm trên
        if (sub.alpha <= 0.0115) continue;
        if (![gSavedAlpha objectForKey:sub]) [gSavedAlpha setObject:@(sub.alpha) forKey:sub];
        sub.alpha = 0.011;   // dưới 0.01 thì iOS không nhận chạm nữa
    }
}

// RAM tính bằng byte. "Máy trống" là ước lượng (trang trống + trang ít dùng).
static NSString *ramText(void) {
    const double GB = 1073741824.0;
    double total = (double)NSProcessInfo.processInfo.physicalMemory;
    static mach_port_t host;
    if (!host) host = mach_host_self();
    vm_statistics64_data_t vm;
    mach_msg_type_number_t n = HOST_VM_INFO64_COUNT;
    vm_size_t page = 0;
    host_page_size(host, &page);
    NSString *sys = @"Máy còn trống: không đọc được";
    if (host_statistics64(host, HOST_VM_INFO64, (host_info64_t)&vm, &n) == KERN_SUCCESS)
        sys = [NSString stringWithFormat:@"Máy còn trống: ~%.2f / %.1f GB",
               ((double)vm.free_count + (double)vm.inactive_count) * (double)page / GB, total / GB];
    task_vm_info_data_t ti;
    mach_msg_type_number_t tn = TASK_VM_INFO_COUNT;
    double used = 0;
    if (task_info(mach_task_self(), TASK_VM_INFO, (task_info_t)&ti, &tn) == KERN_SUCCESS) used = (double)ti.phys_footprint;
    size_t (*avail)(void) = (size_t (*)(void))dlsym(RTLD_DEFAULT, "os_proc_available_memory");
    NSString *more = avail ? [NSString stringWithFormat:@"%.2f GB", (double)avail() / GB] : @"?";
    return [NSString stringWithFormat:@"%@\nGame đang dùng: %.2f GB\nGame còn dùng thêm được: %@", sys, used / GB, more];
}


static uint16_t qvRead16(const uint8_t *p) { return (uint16_t)p[0] | ((uint16_t)p[1] << 8); }
static uint32_t qvRead32(const uint8_t *p) { return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24); }

static BOOL qvSafeZipPath(NSString *entry, NSString **relativeOut) {
    if (!entry.length) return NO;
    NSString *p = [entry stringByReplacingOccurrencesOfString:@"\\" withString:@"/"];
    if ([p hasPrefix:@"/"] || [p containsString:@":"]) return NO;
    NSMutableArray<NSString *> *parts = [NSMutableArray array];
    for (NSString *part in [p componentsSeparatedByString:@"/"]) {
        if (!part.length || [part isEqualToString:@"."]) continue;
        if ([part isEqualToString:@".."]) return NO;
        [parts addObject:part];
    }
    if (!parts.count) return NO;
    NSString *clean = [parts componentsJoinedByString:@"/"];
    if ([clean hasPrefix:@"__MACOSX/"] || [clean.lastPathComponent hasPrefix:@"._"]) return NO;
    if (relativeOut) *relativeOut = clean;
    return YES;
}

// ZIP reader nhỏ, chỉ hỗ trợ STORE/DEFLATE; giới hạn kích thước để tránh ZIP bomb.
static BOOL qvInflateZipEntry(const uint8_t *zip, NSUInteger zipLen, NSUInteger localOffset,
                              uint16_t method, uint32_t compressedSize, uint32_t uncompressedSize,
                              NSData **result) {
    if (localOffset > zipLen || zipLen - localOffset < 30 || qvRead32(zip + localOffset) != 0x04034b50u) return NO;
    uint16_t nameLen = qvRead16(zip + localOffset + 26);
    uint16_t extraLen = qvRead16(zip + localOffset + 28);
    uint64_t dataOffset64 = (uint64_t)localOffset + 30u + nameLen + extraLen;
    if (dataOffset64 > zipLen || compressedSize > zipLen - (NSUInteger)dataOffset64) return NO;
    const uint8_t *input = zip + (NSUInteger)dataOffset64;
    if (uncompressedSize > 32u * 1024u * 1024u) return NO;
    if (method == 0) {
        if (compressedSize != uncompressedSize) return NO;
        *result = [NSData dataWithBytes:input length:uncompressedSize];
        return YES;
    }
    if (method != 8) return NO;
    NSMutableData *out = [NSMutableData dataWithLength:uncompressedSize ? uncompressedSize : 1];
    z_stream zs = {0};
    zs.next_in = (Bytef *)input;
    zs.avail_in = (uInt)compressedSize;
    zs.next_out = (Bytef *)out.mutableBytes;
    zs.avail_out = (uInt)MAX((uint32_t)1, uncompressedSize);
    if (inflateInit2(&zs, -MAX_WBITS) != Z_OK) return NO;
    int status = inflate(&zs, Z_FINISH);
    inflateEnd(&zs);
    if (status != Z_STREAM_END || zs.total_out != uncompressedSize) return NO;
    out.length = uncompressedSize;
    *result = out;
    return YES;
}

static BOOL importQuantVZip(NSData *archive, NSUInteger *lutCount, NSUInteger *textureCount,
                            NSMutableString *iniAccumulator) {
    if (lutCount) *lutCount = 0;
    if (textureCount) *textureCount = 0;
    if (!archive.length || archive.length > 128u * 1024u * 1024u) return NO;
    const uint8_t *bytes = archive.bytes;
    NSUInteger length = archive.length;
    NSUInteger searchStart = length > 65557 ? length - 65557 : 0;
    NSInteger eocd = -1;
    if (length < 22) return NO;
    for (NSInteger i = (NSInteger)length - 22; i >= (NSInteger)searchStart; --i) {
        if (qvRead32(bytes + i) == 0x06054b50u) { eocd = i; break; }
    }
    if (eocd < 0 || (NSUInteger)eocd + 22 > length) return NO;
    uint16_t entries = qvRead16(bytes + eocd + 10);
    uint32_t centralSize = qvRead32(bytes + eocd + 12);
    uint32_t centralOffset = qvRead32(bytes + eocd + 16);
    if ((uint64_t)centralOffset + centralSize > length || entries > 4096) return NO;

    NSString *base = [docDir() stringByAppendingPathComponent:@"QuantV"];
    NSString *lutRoot = [base stringByAppendingPathComponent:@"LUT"];
    NSString *sourceRoot = [base stringByAppendingPathComponent:@"Source"];
    NSFileManager *fm = NSFileManager.defaultManager;
    // Import là thao tác thay thế: xóa toàn bộ bộ cũ trước khi ghi bộ mới.
    [fm removeItemAtPath:base error:nil];
    gQuantVLUTs = [NSMutableDictionary dictionary];
    gQuantVAuxTextures = [NSMutableDictionary dictionary];
    gQuantVLastKey = nil;
    gQuantVDetectedParameterCount = 0;
    [fm createDirectoryAtPath:lutRoot withIntermediateDirectories:YES attributes:nil error:nil];
    [fm createDirectoryAtPath:sourceRoot withIntermediateDirectories:YES attributes:nil error:nil];

    NSUInteger cursor = centralOffset, imported = 0, totalUncompressed = 0;
    for (uint16_t index = 0; index < entries; ++index) {
        @autoreleasepool {
        if (cursor > length || length - cursor < 46 || qvRead32(bytes + cursor) != 0x02014b50u) return NO;
        uint16_t method = qvRead16(bytes + cursor + 10);
        uint32_t crc = qvRead32(bytes + cursor + 16);
        uint32_t csize = qvRead32(bytes + cursor + 20);
        uint32_t usize = qvRead32(bytes + cursor + 24);
        uint16_t nameLen = qvRead16(bytes + cursor + 28);
        uint16_t extraLen = qvRead16(bytes + cursor + 30);
        uint16_t commentLen = qvRead16(bytes + cursor + 32);
        uint32_t localOffset = qvRead32(bytes + cursor + 42);
        uint64_t next = (uint64_t)cursor + 46u + nameLen + extraLen + commentLen;
        if (next > length) return NO;
        NSString *entryName = [[NSString alloc] initWithBytes:bytes + cursor + 46 length:nameLen encoding:NSUTF8StringEncoding];
        cursor = (NSUInteger)next;
        NSString *relative = nil;
        if (!qvSafeZipPath(entryName, &relative) || [relative hasSuffix:@"/"]) continue;
        if ((uint64_t)totalUncompressed + usize > 128u * 1024u * 1024u) return NO;
        NSString *lower = relative.lowercaseString;
        NSString *leaf = lower.lastPathComponent;
        NSData *payload = nil;
        if (!qvInflateZipEntry(bytes, length, localOffset, method, csize, usize, &payload)) continue;
        if ((uint32_t)crc32(0L, payload.bytes, (uInt)payload.length) != crc) continue;
        totalUncompressed += usize;

        BOOL aux = [@[@"18673.png", @"18690.png", @"lensrain.png", @"dx.png"] containsObject:leaf];
        BOOL isCube = [leaf hasSuffix:@".cube"];
        BOOL isPNG = [leaf hasSuffix:@".png"];
        BOOL isBMP = [leaf hasSuffix:@".bmp"];
        BOOL isLUTPath = [lower containsString:@"/lut/"] || [lower hasPrefix:@"lut/"] ||
                         [leaf hasPrefix:@"w_"] || [leaf hasPrefix:@"global_"] || [leaf hasPrefix:@"interior_"];
        if (aux) {
            NSString *fixedAux = [leaf isEqualToString:@"lensrain.png"] ? @"LensRain.png" : leaf;
            NSString *dest = [base stringByAppendingPathComponent:fixedAux];
            if ([payload writeToFile:dest options:NSDataWritingAtomic error:nil]) {
                if (textureCount) (*textureCount)++;
                imported++;
            }
        } else if ([leaf isEqualToString:@"enbpalette.bmp"] && isBMP) {
            // ENB 256x256 palette là LUT 16^3. UIImage/CoreGraphics decode BMP,
            // lutFromImage chuyển trực tiếp sang texture Metal; lưu bản PNG chuẩn.
            if (loadLut(payload, @"bmp", NO, NO)) {
                UIImage *paletteImage = [UIImage imageWithData:payload];
                NSData *png = paletteImage ? UIImagePNGRepresentation(paletteImage) : nil;
                if (png.length) {
                    NSString *dest = [docDir() stringByAppendingPathComponent:@"enb_lut.png"];
                    [png writeToFile:dest options:NSDataWritingAtomic error:nil];
                } else {
                    // Giữ dữ liệu gốc nếu encoder PNG không khả dụng; setupLut vẫn có thể đọc BMP.
                    NSString *dest = [docDir() stringByAppendingPathComponent:@"enb_lut.bmp"];
                    [payload writeToFile:dest options:NSDataWritingAtomic error:nil];
                }
                if (lutCount) (*lutCount)++;
                imported++;
            }
        } else if (isCube || (isPNG && isLUTPath)) {
            NSString *dest = [lutRoot stringByAppendingPathComponent:leaf];
            if ([payload writeToFile:dest options:NSDataWritingAtomic error:nil]) {
                if (lutCount) (*lutCount)++;
                imported++;
            }
        } else if ([leaf hasSuffix:@".fx"] || [leaf hasSuffix:@".fxh"]) {
            NSString *dest = [sourceRoot stringByAppendingPathComponent:relative];
            [fm createDirectoryAtPath:dest.stringByDeletingLastPathComponent withIntermediateDirectories:YES attributes:nil error:nil];
            [payload writeToFile:dest options:NSDataWritingAtomic error:nil];
            NSString *shaderText = [[NSString alloc] initWithData:payload encoding:NSUTF8StringEncoding]
                ?: [[NSString alloc] initWithData:payload encoding:NSISOLatin1StringEncoding];
            if (shaderText.length && iniAccumulator) {
                NSString *shaderHeader = shaderText.length > 16384
                    ? [shaderText substringToIndex:16384] : shaderText;
                [iniAccumulator appendFormat:@"\n\n; Imported shader header: %@\n%@\n", relative, shaderHeader];
                NSRegularExpression *commentRE = [NSRegularExpression regularExpressionWithPattern:@"/\\*.*?\\*/|//[^\\n]*"
                    options:NSRegularExpressionDotMatchesLineSeparators error:nil];
                NSString *shaderCode = [commentRE stringByReplacingMatchesInString:shaderHeader options:0
                    range:NSMakeRange(0, shaderHeader.length) withTemplate:@""];
                NSRegularExpression *parameterRE = [NSRegularExpression regularExpressionWithPattern:
                    @"\\b(?:uniform\\s+|static\\s+const\\s+)(?:float[1-4]?|half[1-4]?|int[1-4]?|uint[1-4]?|bool)\\s+[A-Za-z_]\\w*"
                    options:0 error:nil];
                gQuantVDetectedParameterCount += [parameterRE numberOfMatchesInString:shaderCode options:0 range:NSMakeRange(0, shaderCode.length)];
            }
        } else if ([leaf hasSuffix:@".bin"]) {
            NSString *dest = [sourceRoot stringByAppendingPathComponent:relative];
            [fm createDirectoryAtPath:dest.stringByDeletingLastPathComponent withIntermediateDirectories:YES attributes:nil error:nil];
            [payload writeToFile:dest options:NSDataWritingAtomic error:nil];
            // Keep binary data intact; never scan its bytes into temporary NSString objects.
        } else if ([leaf hasSuffix:@".ini"] && iniAccumulator) {
            NSString *dest = [sourceRoot stringByAppendingPathComponent:relative];
            [fm createDirectoryAtPath:dest.stringByDeletingLastPathComponent withIntermediateDirectories:YES attributes:nil error:nil];
            [payload writeToFile:dest options:NSDataWritingAtomic error:nil];
            NSString *text = [[NSString alloc] initWithData:payload encoding:NSUTF8StringEncoding]
                ?: [[NSString alloc] initWithData:payload encoding:NSISOLatin1StringEncoding];
            if (text.length) [iniAccumulator appendFormat:@"\n\n; Imported: %@\n%@\n", relative, text];
        }
        }
    }
    return imported > 0 || (iniAccumulator.length > 0);
}

@implementation ENBMenu

- (void)fxSwitch:(UISwitch *)s {
    if (s.tag == 1) {
        self.power.on = s.on;
        [self powerChanged];
    } else {
        [NSUserDefaults.standardUserDefaults setBool:!s.on forKey:s.tag == 2 ? @"fxSSROff" : @"fxRainOff"];
    }
    self.status.text = [NSString stringWithFormat:@"%@ đã %@.", s.tag == 1 ? @"ENB" : s.tag == 2 ? @"SSR" : @"RainFX", s.on ? @"bật" : @"tắt"];
}
- (CGFloat)controlPanelIn:(UIScrollView *)pg {
    CGFloat w = pg.bounds.size.width;
    CGFloat y = [self header:@"Bảng điều khiển" y:0 in:pg];
    self.ramLabel = [self label:ramText() frame:CGRectMake(8, y, w - 16, 54)];
    self.ramLabel.numberOfLines = 3;
    self.ramLabel.textColor = [self rgb:0x5CEBBF a:1];
    [pg addSubview:self.ramLabel];
    y += 60;
    NSArray<NSString *> *names = @[@"ENB", @"SSR (phản chiếu)", @"RainFX (giọt mưa)"];
    const char *marks[] = { NULL, "SSR_MenuSwitch", "RainFX_MenuSwitch" };
    for (int i = 0; i < 3; i++) {
        NSString *name = names[(NSUInteger)i];
        // không thấy dấu hiệu: dylib chưa nạp hoặc còn là bản cũ
        if (marks[i] && !dlsym(RTLD_DEFAULT, marks[i])) name = [name stringByAppendingString:@" - chưa thấy"];
        [pg addSubview:[self label:name frame:CGRectMake(8, y, w - 72, 31)]];
        UISwitch *s = [[UIK(UISwitch) alloc] initWithFrame:CGRectMake(w - 55, y, 51, 31)];
        s.tag = i + 1;
        s.onTintColor = [self mint:0.85];
        s.on = i == 0 ? gCfg.enable > 0.5f
                      : ![NSUserDefaults.standardUserDefaults boolForKey:i == 1 ? @"fxSSROff" : @"fxRainOff"];
        [s addTarget:self action:@selector(fxSwitch:) forControlEvents:UIControlEventValueChanged];
        [pg addSubview:s];
        if (i == 0) self.swENB = s;
        y += 38;
    }
    return y + 4;
}

- (void)applyHide {
    if (!gSavedAlpha) gSavedAlpha = [NSMapTable weakToStrongObjectsMapTable];
    for (UIScene *s in ((UIApplication *)[UIK(UIApplication) sharedApplication]).connectedScenes) {
        if (![s isKindOfClass:[UIWindowScene class]]) continue;
        for (UIWindow *w in ((UIWindowScene *)s).windows) hideOverlays(w, self.button, self.panel);
    }
    self.button.alpha = 0.011;   // vô hình nhưng chạm đúng chỗ cũ vẫn mở menu
}
static NSString *hideTitle(void) { return gHideAll ? @"Hiện lại toàn bộ nút" : @"Ẩn toàn bộ nút"; }
- (void)toggleHideAll:(UIButton *)b {
    gHideAll = !gHideAll;
    if (gHideAll) {
        if (!self.panel.hidden) [self toggle];
        [self applyHide];
    } else {
        for (UIView *v in [[gSavedAlpha keyEnumerator] allObjects]) v.alpha = [[gSavedAlpha objectForKey:v] doubleValue];
        [gSavedAlpha removeAllObjects];
        self.button.alpha = 0.05;
    }
    [b setTitle:hideTitle() forState:UIControlStateNormal];
}

- (UIColor *)mint:(CGFloat)a { return [UIK(UIColor) colorWithRed:0.055 green:0.647 blue:0.914 alpha:a]; }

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
    g.colors = @[(__bridge id)[self rgb:0x111827 a:0.96].CGColor, (__bridge id)[self rgb:0x090D16 a:0.96].CGColor];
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
    // nút tròn biểu tượng 3 thanh trượt, mờ 5% để gần như không che hình
    UIButton *b = [UIK(UIButton) buttonWithType:UIButtonTypeCustom];
    b.frame = f;
    [b addTarget:self action:@selector(toggle) forControlEvents:UIControlEventTouchUpInside];
    b.backgroundColor = [UIK(UIColor) colorWithWhite:0.05 alpha:1.0];
    b.layer.cornerRadius = f.size.width * 0.5;
    b.layer.borderWidth = 1.0;
    b.layer.borderColor = [UIK(UIColor) colorWithWhite:1 alpha:0.25].CGColor;
    CGFloat w = f.size.width, h = f.size.height;
    static const float knob[3] = { 0.30f, 0.70f, 0.42f };   // vị trí núm trên từng thanh
    for (int i = 0; i < 3; i++) {
        CGFloat y = h * (0.33f + 0.17f * i);
        UIView *line = [[UIView alloc] initWithFrame:CGRectMake(w * 0.22f, y - 1.25, w * 0.56f, 2.5)];
        UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(w * 0.22f + w * 0.56f * knob[i] - 4.0, y - 4.0, 8.0, 8.0)];
        for (UIView *v in @[line, dot]) {
            v.backgroundColor = [UIK(UIColor) whiteColor];
            v.userInteractionEnabled = NO;
            v.layer.cornerRadius = v.bounds.size.height * 0.5;
            [b addSubview:v];
        }
    }
    b.alpha = 0.05;
    b.accessibilityLabel = @"Mở menu chỉnh sửa ENB";
    return b;
}

- (UIButton *)icon:(NSString *)t frame:(CGRect)f action:(SEL)sel in:(UIView *)parent {
    UIButton *b = [self buttonTitle:t frame:f action:sel];
    b.titleLabel.font = [UIK(UIFont) boldSystemFontOfSize:15];
    [parent addSubview:b];
    return b;
}
- (UIButton *)card:(NSString *)name frame:(CGRect)f from:(uint32_t)a to:(uint32_t)z action:(SEL)sel in:(UIView *)parent {
    UIButton *b = [self buttonTitle:name frame:f action:sel];
    b.titleLabel.adjustsFontSizeToFitWidth = YES;
    b.titleLabel.layer.shadowOpacity = 0.8;
    b.titleLabel.layer.shadowRadius = 2;
    b.titleLabel.layer.shadowOffset = CGSizeMake(0, 1);
    b.titleEdgeInsets = UIEdgeInsetsMake(0, 6, 0, 6);
    [self gradient:b from:a to:z radius:10];
    [b bringSubviewToFront:b.titleLabel];
    [parent addSubview:b];
    return b;
}
// bảng màu cầu vồng cho tiêu đề, thanh trượt, tab
static const uint32_t kHue[8][2] = {
    {0xff4d8d, 0x7c3aed}, {0xff8a3d, 0xe11d48}, {0xfacc15, 0xf97316}, {0x34d399, 0x0891b2},
    {0x38bdf8, 0x4f46e5}, {0xa78bfa, 0xdb2777}, {0x2dd4bf, 0x2563eb}, {0xa3e635, 0x059669},
};
- (CGFloat)header:(NSString *)t y:(CGFloat)y in:(UIScrollView *)pg {
    int h = (int)(self.hueNext++ % 8);
    UIView *pill = [[UIK(UIView) alloc] initWithFrame:CGRectMake(0, y + 3, pg.bounds.size.width, 24)];
    pill.userInteractionEnabled = NO;
    [self gradient:pill from:kHue[h][0] to:kHue[h][1] radius:8];
    UILabel *l = [self label:t.uppercaseString frame:CGRectMake(10, 0, pill.bounds.size.width - 20, 24)];
    l.font = [UIK(UIFont) boldSystemFontOfSize:12];
    [pill addSubview:l];
    [pg addSubview:pill];
    self.hue = h;
    return y + 32;
}
// một dòng 52pt: tên, số, nút − +, thanh trượt mảnh
- (void)searchChanged:(UITextField *)field {
    NSString *query = [[field.text ?: @"" stringByFoldingWithOptions:NSDiacriticInsensitiveSearch locale:[NSLocale localeWithLocaleIdentifier:@"vi_VN"]] lowercaseString];
    NSInteger tab = field.tag;
    for (int i = 0; i < (int)self.sliders.count; ++i) {
        UISlider *sl = self.sliders[i];
        int itemIdx = (int)sl.tag;
        if (itemIdx < 0 || itemIdx >= ITEM_N) continue;
        if (![self.pages[tab] isEqual:sl.superview]) continue;
        NSString *key = [@(kItems[itemIdx].key) stringByFoldingWithOptions:NSDiacriticInsensitiveSearch locale:[NSLocale localeWithLocaleIdentifier:@"vi_VN"]].lowercaseString;
        NSString *title = [@(kItems[itemIdx].title) stringByFoldingWithOptions:NSDiacriticInsensitiveSearch locale:[NSLocale localeWithLocaleIdentifier:@"vi_VN"]].lowercaseString;
        BOOL show = query.length == 0 || [key containsString:query] || [title containsString:query];
        sl.hidden = !show;
        for (UIView *v in sl.superview.subviews) {
            if ([v isKindOfClass:UIButton.class] && ((UIButton *)v).tag == itemIdx) v.hidden = !show;
            if ([v isKindOfClass:UIButton.class] && (((UIButton *)v).tag == itemIdx + 1 || ((UIButton *)v).tag == -(itemIdx + 1))) {
                // tag nút +/- được đối chiếu theo đúng hàng của slider.
                if (fabs((v.frame.origin.y + v.frame.size.height * 0.5) - (sl.frame.origin.y + sl.frame.size.height * 0.5)) < 8.0) v.hidden = !show;
            }
            if ([v isKindOfClass:UILabel.class] && fabs((v.frame.origin.y + v.frame.size.height * 0.5) - (sl.frame.origin.y - 11.0)) < 5.0) {
                v.hidden = !show;
            }
        }
    }
}
- (CGFloat)row:(int)i y:(CGFloat)y in:(UIScrollView *)pg {
    CGFloat w = pg.bounds.size.width;
    UIView *sliderCard = [[UIView alloc] initWithFrame:CGRectMake(2, y, w - 4, 48)];
    sliderCard.backgroundColor = [UIK(UIColor) colorWithWhite:1 alpha:0.045];
    sliderCard.layer.cornerRadius = 10.0;
    sliderCard.userInteractionEnabled = NO;
    [pg addSubview:sliderCard];
    UIButton *name = [self buttonTitle:@(kItems[i].title) frame:CGRectMake(8, y + 1, w - 98, 20) action:@selector(resetItem:)];
    name.backgroundColor = nil;
    name.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
    name.tag = i;
    [pg addSubview:name];
    UILabel *v = [self label:@"" frame:CGRectMake(w - 84, y + 2, 80, 20)];
    v.textAlignment = NSTextAlignmentRight;
    v.font = [UIK(UIFont) fontWithName:@"Menlo-Bold" size:12];
    v.textColor = [self rgb:0x0EA5E9 a:1];
    [pg addSubview:v];
    UIButton *minus = [self icon:@"−" frame:CGRectMake(w - 57, y + 1, 24, 24) action:@selector(step:) in:pg];
    UIButton *plus = [self icon:@"+" frame:CGRectMake(w - 29, y + 1, 24, 24) action:@selector(step:) in:pg];
    minus.tag = -(i + 1); plus.tag = i + 1;
    UISlider *sl = [[UIK(UISlider) alloc] initWithFrame:CGRectMake(8, y + 24, w - 16, 20)];
    sl.minimumValue = kItems[i].lo;
    sl.maximumValue = kItems[i].hi;
    sl.tag = i;
    sl.minimumTrackTintColor = [self rgb:0x0EA5E9 a:1];
    sl.maximumTrackTintColor = [UIK(UIColor) colorWithWhite:1 alpha:0.14];
    [sl setThumbImage:[self thumb] forState:UIControlStateNormal];
    [sl addTarget:self action:@selector(slide:) forControlEvents:UIControlEventValueChanged];
    [sl addTarget:self action:@selector(slideEnd) forControlEvents:UIControlEventTouchUpInside | UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [pg addSubview:sl];
    [self.sliders addObject:sl];
    [self.values addObject:v];
    return y + 52;
}
- (UIImage *)thumb {
    UIGraphicsImageRenderer *r = [[UIK(UIGraphicsImageRenderer) alloc] initWithSize:CGSizeMake(16, 16)];
    return [r imageWithActions:^(UIGraphicsImageRendererContext *x) {
        [[UIK(UIColor) whiteColor] setFill];
        [[UIK(UIBezierPath) bezierPathWithOvalInRect:CGRectMake(0, 0, 16, 16)] fill];
    }];
}

- (void)buildInWindow:(UIWindow *)win {
    CGFloat ww = win.bounds.size.width, wh = win.bounds.size.height;
    self.built = win.bounds.size;
    UIEdgeInsets safe = win.safeAreaInsets;
    CGFloat W = MIN(370.0, MAX(350.0, ww * 0.42));
    CGFloat H = MIN(wh * 0.88, wh - 16);

    self.button = [self orbButton:CGRectMake(ww - 60, 9, 46, 46)];
    float bx = [NSUserDefaults.standardUserDefaults floatForKey:@"enbButtonX"];
    float by = [NSUserDefaults.standardUserDefaults floatForKey:@"enbButtonY"];
    if (bx > 0 && by > 0 && bx < ww && by < wh) self.button.center = CGPointMake(bx, by);
    [self.button addGestureRecognizer:[[UIK(UIPanGestureRecognizer) alloc] initWithTarget:self action:@selector(drag:)]];

    // nửa phải màn hình, nửa trái để trống nhìn nhân vật / xe
    self.panel = [[UIK(UIView) alloc] initWithFrame:CGRectMake(ww - W - MAX(8, safe.right * 0.5), (wh - H) / 2, W, H)];
    self.panel.backgroundColor = [self rgb:0x090D16 a:0.84];
    self.panel.layer.cornerRadius = 20;
    self.panel.layer.borderWidth = 1;
    self.panel.layer.borderColor = [UIK(UIColor) colorWithWhite:1 alpha:0.14].CGColor;
    self.panel.clipsToBounds = YES;
    self.panel.hidden = YES;
    UIVisualEffectView *glass = [[UIK(UIVisualEffectView) alloc] initWithEffect:
        [UIK(UIBlurEffect) effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark]];
    glass.frame = self.panel.bounds;
    [self.panel addSubview:glass];
    self.back = nil;
    UIView *glassTint = [[UIView alloc] initWithFrame:self.panel.bounds];
    glassTint.userInteractionEnabled = NO;
    glassTint.backgroundColor = [self rgb:0x090D16 a:0.84];
    [self.panel addSubview:glassTint];
    [self.panel sendSubviewToBack:glassTint];

    // Header kính tối giản 44pt.
    UILabel *logo = [self label:@"ENB • DLSS 5" frame:CGRectMake(14, 9, 112, 26)];
    logo.font = [UIK(UIFont) boldSystemFontOfSize:15];
    [self.panel addSubview:logo];
    self.info = [self label:@"" frame:CGRectMake(118, 14, MAX(W - 118 - 184, 40), 22)];
    self.info.font = [UIK(UIFont) fontWithName:@"Menlo-Bold" size:10];
    self.info.textAlignment = NSTextAlignmentCenter;
    self.info.adjustsFontSizeToFitWidth = YES;
    self.info.textColor = [self mint:1];
    self.info.backgroundColor = [self mint:0.12];
    self.info.layer.cornerRadius = 11;
    self.info.clipsToBounds = YES;
    [self.panel addSubview:self.info];
    self.power = [[UIK(UISwitch) alloc] initWithFrame:CGRectMake(W - 178, 9, 51, 31)];
    self.power.onTintColor = [self mint:0.85];
    [self.power addTarget:self action:@selector(powerChanged) forControlEvents:UIControlEventValueChanged];
    [self.panel addSubview:self.power];
    UIButton *eye = [self icon:@"👁" frame:CGRectMake(W - 120, 9, 32, 32) action:@selector(compareEnd) in:self.panel];
    [eye addTarget:self action:@selector(compareStart) forControlEvents:UIControlEventTouchDown];
    [eye addTarget:self action:@selector(compareEnd) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [self icon:@"📷" frame:CGRectMake(W - 84, 9, 32, 32) action:@selector(photo) in:self.panel];
    [self icon:@"✕" frame:CGRectMake(W - 48, 9, 32, 32) action:@selector(toggle) in:self.panel];

    // thanh tab dạng viên thuốc, cuộn ngang
    UIScrollView *bar = [[UIK(UIScrollView) alloc] initWithFrame:CGRectMake(10, 44, W - 20, 40)];
    bar.showsHorizontalScrollIndicator = NO;
    [self.panel addSubview:bar];
    NSArray<NSString *> *tabNames = @[@"Preset", @"Màu sắc", @"Ánh sáng", @"DLSS & Nét", @"Hệ thống"];
    CGFloat tw = MAX((W - 20 - 24) / 5, 84);
    self.pages = [NSMutableArray array];
    self.tabs = [NSMutableArray array];
    for (int t = 0; t < 5; t++) {
        UIButton *b = [self buttonTitle:tabNames[t] frame:CGRectMake(t * (tw + 6), 4, tw, 32) action:@selector(tab:)];
        b.layer.cornerRadius = 16;
        b.tag = t;
        [bar addSubview:b];
        [self.tabs addObject:b];
        UIScrollView *pg = [[UIK(UIScrollView) alloc] initWithFrame:CGRectMake(14, 94, W - 28, H - 94 - 22)];
        [self.panel addSubview:pg];
        [self.pages addObject:pg];
    }
    bar.contentSize = CGSizeMake(5 * (tw + 6) - 6, 40);
    self.status = [self label:@"Chạm tên thanh trượt để về mặc định" frame:CGRectMake(18, H - 21, W - 36, 16)];
    self.status.font = [UIK(UIFont) systemFontOfSize:11];
    self.status.textColor = [UIK(UIColor) colorWithWhite:1 alpha:0.6];
    [self.panel addSubview:self.status];
    NSArray<NSString *> *mods = enbImages();
    ENBLog(@"Aurora ENB: dylib đang nạp: %@", [mods componentsJoinedByString:@", "]);
    if (mods.count > 1) self.status.text = [NSString stringWithFormat:@"⚠ Đang nạp %d bản ENB: %@", (int)mods.count, [mods componentsJoinedByString:@", "]];
    self.hint = nil;

    // ----- các tab thông số -----
    static const struct { int tab; const char *head, *keys; } groups[] = {
        {1, "Tông chính", "saturation vibrance temperature tealorange weathertint red green blue"},
        {1, "Màu từng vùng", "skycolorsat leafsat redsat skylum leaflum warmlum nightsat colorpop density"},
        {1, "Tách tông", "splitshadow shadowhue splithigh highhue"},
        {1, "Phim và LUT", "lut lookamt filmic agx bleach technicolor levels"},
        {2, "Phơi sáng", "exposure adapt spotmeter contrast gamma shadows highlights hdr localtone"},
        {2, "Ngày / đêm / trong nhà", "nightbright nightbloom nightcontrast nightblue nighttrails traildecay intexposure intao"},
        {2, "Bóng và ánh sáng hắt", "ao aoradius gi contact skyamb rim sunshadow"},
        {2, "Nắng và đèn", "rays sunglow golden foliagesss bloom halation orton flare streak star"},
        {2, "Bề mặt", "envrefl gloss roadsparkle dryroadrefl"},
        {2, "Bầu trời và sương", "skyboost skyzenith horizonglow horizonheight fog fogstart heightfog heightfogtop air aerialdepth dehaze"},
        {3, "DLSS 5 Neural", "dlsstemporal dlssopticalflow dlsssuperres dlssedge dlssfirefly dlssmaterial dlssmicroshadow dlssskin dlssgi"},
        {2, "Hiệu ứng xe và ánh sáng", "carheadlightpool ssrtgi dashglow sodiumfix carfocus impactfx"},
        {2, "Bầu trời và môi trường", "skyexposure groundcontrast nightstars aurora rainbow cloudcontrast waterdepthtint"},
        {4, "Hiệu năng", "optimize renderscale perfmode"},
        {4, "Tầm nhiệt", "flirmode"},
        {3, "Độ nét", "sharpen cas smaaedge depthsharp sharpenplus clarity detail foveatedsharp chardetail lumadetail edgecrisp antiring texclarity"},
        {3, "Làm mịn", "fxaa deband"},
        {4, "Ống kính", "dof dofstart autofocus bokehlight bokehhex swirlbokeh tilt lensdistort lensdirt vignette aberration grain letterbox"},
        {4, "Chuyển động và phong cách", "speedfx heat vhs toon lightning glow glowhue split"},
    };
    self.sliders = [NSMutableArray array];
    self.values = [NSMutableArray array];
    BOOL used[256] = { NO };
    CGFloat ys[5] = { 0, 44, 44, 44, 44 };
    // Tìm kiếm nhanh độc lập ở đầu từng tab chỉnh thông số.
    for (int tab = 1; tab <= 4; ++tab) {
        UITextField *search = [[UIK(UITextField) alloc] initWithFrame:CGRectMake(8, 5, self.pages[tab].bounds.size.width - 16, 32)];
        search.tag = tab;
        search.placeholder = @"Tìm thông số: dlss, đêm, xe, nét…";
        search.font = [UIK(UIFont) systemFontOfSize:13];
        search.textColor = [UIK(UIColor) whiteColor];
        search.backgroundColor = [UIK(UIColor) colorWithWhite:1 alpha:0.09];
        search.layer.cornerRadius = 8;
        search.leftView = [[UIView alloc] initWithFrame:CGRectMake(0,0,9,1)];
        search.leftViewMode = UITextFieldViewModeAlways;
        search.returnKeyType = UIReturnKeyDone;
        [search addTarget:self action:@selector(searchChanged:) forControlEvents:UIControlEventEditingChanged];
        [self.pages[tab] addSubview:search];
    }

    // ----- tab Hệ thống: phần nút -----
    UIScrollView *sys = self.pages[4];
    CGFloat sw = sys.bounds.size.width;
    ys[4] = [self header:@"File và ô lưu" y:44 in:sys];
    [self icon:@"Nhập file PC / LUT" frame:CGRectMake(0, ys[4], sw / 2 - 3, 38) action:@selector(pickFile) in:sys];
    [self icon:@"Mặc định" frame:CGRectMake(sw / 2 + 3, ys[4], sw / 2 - 3, 38) action:@selector(reset) in:sys];
    ys[4] += 44;
    [self icon:hideTitle() frame:CGRectMake(0, ys[4], sw, 38) action:@selector(toggleHideAll:) in:sys];
    ys[4] += 44;
    [self icon:@"Chia sẻ enb.ini" frame:CGRectMake(0, ys[4], sw / 2 - 3, 36) action:@selector(shareINI) in:sys];
    [self icon:@"Copy cấu hình" frame:CGRectMake(sw / 2 + 3, ys[4], sw / 2 - 3, 36) action:@selector(copyConfig) in:sys];
    ys[4] += 42;
    for (int i = 0; i < 3; i++) {
        CGFloat x = i * (sw + 6) / 3, cw3 = (sw - 12) / 3;
        [self icon:[NSString stringWithFormat:@"Lưu ô %d", i + 1] frame:CGRectMake(x, ys[4], cw3, 34) action:@selector(slotSave:) in:sys].tag = i + 1;
        [self icon:[NSString stringWithFormat:@"Dùng ô %d", i + 1] frame:CGRectMake(x, ys[4] + 40, cw3, 34) action:@selector(slotLoad:) in:sys].tag = i + 1;
    }
    ys[4] += 80;

    int ng = (int)(sizeof(groups) / sizeof(groups[0]));
    for (int g = 0; g < ng; g++) {
        int t = groups[g].tab;
        ys[t] = [self header:@(groups[g].head) y:ys[t] in:self.pages[t]];
        for (NSString *key in [@(groups[g].keys) componentsSeparatedByString:@" "])
            for (int i = 0; i < ITEM_N && i < 256; i++)
                if (!used[i] && [key isEqualToString:@(kItems[i].key)]) { used[i] = YES; ys[t] = [self row:i y:ys[t] in:self.pages[t]]; }
    }
    BOOL other = NO;   // thanh chưa xếp nhóm vẫn phải có chỗ
    for (int i = 0; i < ITEM_N && i < 256; i++) {
        if (used[i]) continue;
        if (!other) { other = YES; ys[4] = [self header:@"Khác" y:ys[4] in:sys]; }
        ys[4] = [self row:i y:ys[4] in:sys];
    }

    // ----- tab Preset -----
    UIScrollView *home = self.pages[0];
    CGFloat cw = home.bounds.size.width, half = (cw - 6) / 2;
    static const struct { const char *name; int tag; uint32_t a, b; } pre[] = {
        {"QuantV 100% PC", 58, 0x0f766e, 0x064e3b},
        {"Siêu Nét 4K (Full Detail)", 57, 0x0ea5e9, 0x10b981},
        {"PC Ultra Realism (Full)", 56, 0x0ea5e9, 0x7c3aed},
        {"Giống video (kèm LUT)", 55, 0x6b7a5a, 0x0d1412},
        {"DLSS 5 Phim đậm", 47, 0x76b900, 0x111111}, {"DLSS 5 Đậm (mượt)", 48, 0x4d7c0f, 0x1c1917},
        {"Đời thực đậm", 38, 0x14532d, 0x1c1917},
        {"Đậm chân thực", 50, 0x6b7280, 0x1f2937},
        {"Đậm trầm", 51, 0x3f4a3c, 0x111111},
        {"Đậm lạnh", 52, 0x1e3a5f, 0x0b1020},
        {"Đậm ấm", 53, 0x7c4a1e, 0x1c100a},
        {"Phim rạp đậm", 54, 0x0e7490, 0x7c2d12},
        {"Chân thực đậm Max", 43, 0x0b1220, 0x2563eb},
        {"Màu mới: Trong trẻo", 34, 0x38bdf8, 0x15803d}, {"Màu mới: Ấm áp", 35, 0xf59e0b, 0x9a3412},
        {"Màu mới: Chiếu rạp", 36, 0x0e7490, 0xb45309}, {"Màu mới: Đêm sâu", 37, 0x1e3a8a, 0x020617},
        {"DLSS 5 Natural Detail", 33, 0x76b900, 0x312e81},
        {"DLSS 5 Real (PC)", 30, 0x7c3aed, 0x0f766e},
        {"Ultra Sharp 4K", 29, 0x0ea5e9, 0x312e81},
        {"DLSS 5 Neural", 27, 0x76b900, 0x0b3d2e},
        {"Đời thực (Photoreal)", 26, 0x38bdf8, 0x3f6212},
        {"Siêu nét", 25, 0x0ea5e9, 0x1e1b4b}, {"Đồ hoạ tối đa", 42, 0xf43f5e, 0x7c3aed},
        {"Kiểu QuantV", 40, 0x0f766e, 0x831843}, {"Kiểu NVE", 41, 0xf59e0b, 0x2563eb},
        {"Tự nhiên", 1, 0x3f7d5a, 0x1f3d34}, {"Điện ảnh", 2, 0x1f6f8b, 0xb5653a},
        {"Sống động", 3, 0xd9468f, 0x6a3fd0}, {"Mưa lạnh", 4, 0x4a6a8a, 0x1c2a3e},
        {"PC Real", 5, 0x8a7a5a, 0x3a3428}, {"Photoreal iOS", 6, 0x2f8f83, 0x1a3f5c},
        {"PC Crisp", 7, 0x2563eb, 0x0f2460}, {"Giờ vàng", 8, 0xf59e0b, 0xb0392b},
        {"Showroom", 9, 0x52525b, 0x0b0b12}, {"Mộng mơ", 10, 0xc084fc, 0xf0a6b8},
        {"Cyberpunk", 11, 0xe11d74, 0x0891b2}, {"Đêm tự nhiên", 12, 0x1e3a5f, 0x080d18},
        {"Mưa chân thực", 13, 0x647f98, 0x243746}, {"Trời âm u", 14, 0x94a3b8, 0x475569},
        {"Documentary", 15, 0x64745f, 0x343b32}, {"Vivid tự nhiên", 16, 0x65a30d, 0x1e5260},
        {"QuantV gốc", 17, 0x0f766e, 0x831843}, {"QV Hyper", 18, 0x7c3aed, 0x1e1033},
        {"QV Ultra", 19, 0x4f46e5, 0x14123a}, {"QV Very High", 20, 0x0f766e, 0x0b2b2a},
        {"QV High", 21, 0x15803d, 0x0c2a17}, {"QV Medium", 22, 0xb45309, 0x2c1606},
        {"QV Low", 23, 0x64748b, 0x1e293b}, {"Siêu mượt", 24, 0x059669, 0x064e3b},
    };
    CGFloat y = [self controlPanelIn:home];
    y = [self header:@"Bộ cài sẵn" y:y in:home];
    int np = (int)(sizeof(pre) / sizeof(pre[0]));
    self.presetTiles = [NSMutableArray array];
    for (int i = 0; i < np; i++) {
        UIButton *b = [self card:@(pre[i].name) frame:CGRectMake((i % 2) * (half + 6), y + (i / 2) * 44, half, 38)
                            from:pre[i].a to:pre[i].b action:@selector(preset:) in:home];
        b.tag = pre[i].tag;
        [self.presetTiles addObject:b];
    }
    y += ((np + 1) / 2) * 44;
    // bật / tắt nhanh: đang bật thì viền neon
    y = [self header:@"Bật / tắt nhanh" y:y in:home];
    static const char *const fx[] = { "Tia nắng", "SSAO + GI", "Lóa ngang", "Xoá phông", "Tự chỉnh sáng", "Hạt phim", "Quầng sáng", "Viền màu",
        "Đèn gầm xe", "HDR", "Bloom", "Sương mù", "Giờ vàng", "Mộng mơ", "Bóng sơn xe", "Đường ướt", "Sấm chớp", "DLSS 5 Neural" };
    int nf = (int)(sizeof(fx) / sizeof(fx[0])), fc = cw >= 330 ? 3 : 2;
    CGFloat fw = (cw - (fc - 1) * 6) / fc;
    self.fxTiles = [NSMutableArray array];
    int shown = 0;
    for (int i = 0; i < nf; i++) {
        if (i == 15) continue;   // đã bỏ nút "Đường ướt"
        int at = shown++;
        UIButton *b = [self icon:@(fx[i]) frame:CGRectMake((at % fc) * (fw + 6), y + (at / fc) * 46, fw, 40) action:@selector(quickEffect:) in:home];
        b.titleLabel.font = [UIK(UIFont) boldSystemFontOfSize:11];
        b.titleLabel.adjustsFontSizeToFitWidth = YES;
        b.layer.cornerRadius = 14;
        b.tag = i + 1;
        [self.fxTiles addObject:b];
    }
    y += ((shown + fc - 1) / fc) * 46;
    [self icon:@"Xoá phông BẬT / TẮT" frame:CGRectMake(0, y, half, 36) action:@selector(toggleDOF:) in:home];
    [self icon:@"Xoá phông điện ảnh" frame:CGRectMake(half + 6, y, half, 36) action:@selector(applyDOFNow:) in:home];
    y += 42;
    y = [self header:@"Màu phim" y:y in:home];
    static const struct { const char *name; int tag; uint32_t a, b; } lk[] = {
        {"Gốc", 0, 0x475569, 0x334155},
        {"Teal Orange", 1, 0x0e7490, 0xea7a2f},
        {"Kodak", 2, 0xd97706, 0x7c4a1e},
        {"Fuji", 3, 0x10b981, 0x1e5f74},
        {"Neon", 4, 0xdb2777, 0x0ea5e9},
        {"Hoài cổ", 5, 0xb08968, 0x6b5b4d},
        {"Đen trắng", 6, 0xd4d4d8, 0x18181b},
        {"Đêm xanh", 7, 0x1d4ed8, 0x0b1026},
        {"Nắng Cali", 8, 0xfbbf24, 0xf97373},
        {"Đêm mưa", 9, 0x0f766e, 0x831843},
        {"Trong trẻo", 10, 0x38bdf8, 0x15803d},
        {"Ấm áp", 11, 0xf59e0b, 0x9a3412},
        {"Phim chiếu rạp", 12, 0x0e7490, 0xb45309},
        {"Đêm sâu", 13, 0x1e3a8a, 0x020617},
        {"Đời thực đậm", 14, 0x14532d, 0x1c1917},
        {"Chân thực đậm chuẩn", 15, 0x0b1220, 0x2563eb},
        {"Đậm chân thực", 16, 0x6b7280, 0x1f2937},
        {"Đậm trầm", 17, 0x3f4a3c, 0x111111},
        {"Đậm lạnh", 18, 0x1e3a5f, 0x0b1020},
        {"Đậm ấm", 19, 0x7c4a1e, 0x1c100a},
        {"Phim rạp đậm", 20, 0x0e7490, 0x7c2d12},
    };
    int nl = (int)(sizeof(lk) / sizeof(lk[0]));
    self.lookTiles = [NSMutableArray array];
    for (int i = 0; i < nl; i++) {
        UIButton *b = [self card:@(lk[i].name) frame:CGRectMake((i % 2) * (half + 6), y + (i / 2) * 44, half, 38)
                            from:lk[i].a to:lk[i].b action:@selector(look:) in:home];
        b.tag = lk[i].tag;
        [self.lookTiles addObject:b];
    }
    ys[0] = y + ((nl + 1) / 2) * 44;
    for (int t = 0; t < 5; t++) self.pages[t].contentSize = CGSizeMake(self.pages[t].bounds.size.width, ys[t] + 8);
    [self tab:self.tabs[0]];
    [self refresh];
}

- (void)tab:(UIButton *)b {
    int n = (int)b.tag;
    self.back.colors = @[(__bridge id)[self rgb:kHue[n][1] a:1].CGColor, (__bridge id)[self rgb:0x0b1020 a:1].CGColor];
    self.panel.layer.borderColor = [UIK(UIColor) colorWithWhite:1 alpha:0.14].CGColor;
    for (int t = 0; t < 5; t++) {
        BOOL on = t == b.tag;
        self.pages[t].hidden = !on;
        self.tabs[t].backgroundColor = on ? [self rgb:0x0EA5E9 a:1.0] : [UIK(UIColor) colorWithWhite:1 alpha:0.06];
        self.tabs[t].titleLabel.font = [UIK(UIFont) boldSystemFontOfSize: self.tabs[t].titleLabel.font.pointSize];
        [self.tabs[t] setTitleColor:on ? [UIK(UIColor) whiteColor] : [UIK(UIColor) colorWithWhite:0.78 alpha:1.0] forState:UIControlStateNormal];
    }
}
// menu to nên lúc kéo thanh trượt / xem gốc thì làm trong suốt để thấy hình
- (void)compareStart { gCfg.enable = 0; self.panel.alpha = 0.05; }
- (void)compareEnd { gCfg.enable = self.power.on ? 1 : 0; self.panel.alpha = 1; }
- (void)slideEnd { [self save]; }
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
    NSString *depth = !self.power.on ? @"TẮT" : !gWorking ? @"LỖI" : gHasDepth ? @"DEPTH" : @"NO DEPTH";
    NSString *time = gInterior > 0.5f ? @"TRONG NHÀ" : gNight > 0.5f ? @"ĐÊM" : @"NGÀY";
    NSString *lutStatus = (gClockOK && gLutOK && gLutNightOK && gCfg.lutAmt > 0.001f)
        ? @"LUT 24H"
        : ((gClockOK && gClockNight >= 0.5f && gLutNightOK && gCfg.lutAmt > 0.001f) || (!gLutOK && gLutNightOK)
            ? @"LUT ĐÊM" : @"LUT NGÀY");
    BOOL hot = NSProcessInfo.processInfo.thermalState >= NSProcessInfoThermalStateSerious;
    self.info.text = [NSString stringWithFormat:@"%.0f FPS • %@ • %@ • %@%@", fps, depth, time, lutStatus, hot ? @" • NÓNG" : @""];
}

- (NSString *)format:(int)i {
    return [NSString stringWithFormat:kItems[i].hi < 0.1f ? @"%.4f" : kItems[i].hi > 50 ? @"%.0f" : @"%.2f", *itemValue(i)];
}
- (void)show:(int)k {   // k là thứ tự thanh trong menu, tag là số thứ tự trong kItems
    int i = (int)self.sliders[k].tag;
    self.sliders[k].value = *itemValue(i);
    self.values[k].text = [self format:i];
}
- (void)showItem:(int)i {
    for (int k = 0; k < (int)self.sliders.count; k++) if (self.sliders[k].tag == i) [self show:k];
}
static float defaultOf(int i) { return *(float *)((char *)&gDefault + kItems[i].off); }
- (void)tapticFrom:(float)a to:(float)b item:(int)i {   // rung nhẹ khi chạm / đi qua mức mặc định
    float d = defaultOf(i);
    if (a != d && (a - d) * (b - d) <= 0)
        [(UIImpactFeedbackGenerator *)[[UIK(UIImpactFeedbackGenerator) alloc] initWithStyle:(NSInteger)UIImpactFeedbackStyleLight] impactOccurred];
}
- (void)resetItem:(UIButton *)b {
    int i = (int)b.tag;
    [self tapticFrom:*itemValue(i) to:defaultOf(i) item:i];
    *itemValue(i) = defaultOf(i);
    [self showItem:i];
    [self save];
}
// ô hiệu ứng nào đang bật (theo đúng thông số hiện tại, kể cả khi đổi preset)
- (BOOL)fxOn:(int)tag {
    switch (tag) {
        case 1: return gCfg.rays > 0.01f;
        case 2: return gCfg.ao > 0.01f || gCfg.gi > 0.01f;
        case 3: return gCfg.flare > 0.01f || gCfg.streak > 0.01f;
        case 4: return gCfg.dof > 0.01f || gCfg.autofocus > 0.01f;
        case 5: return gCfg.adapt > 0.01f || gCfg.spotMeter > 0.01f;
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
        case 18: return gCfg.dlssFirefly > 0.01f || gCfg.dlssMaterial > 0.01f || gCfg.dlssGI > 0.01f || gCfg.dlssTemporal > 0.01f || gCfg.dlssSkin > 0.01f
            || gCfg.dlssOpticalFlow > 0.01f || gCfg.dlssSuperRes > 0.01f || gCfg.dlssEdge > 0.01f || gCfg.dlssMicroShadow > 0.01f
            || gCfg.carHeadlightPool > 0.01f || gCfg.ssrtgi > 0.01f || gCfg.nightStars > 0.01f || gCfg.rainbow > 0.01f;
        default: return NO;
    }
}
- (void)refresh {
    for (UIButton *b in self.fxTiles) {
        BOOL on = [self fxOn:(int)b.tag];
        b.layer.borderWidth = on ? 1.5 : 0;
        b.layer.borderColor = [self rgb:0x5CEBBF a:1].CGColor;
        b.alpha = on ? 1.0 : 0.5;
    }
    self.power.on = gCfg.enable > 0.5f;
    self.swENB.on = self.power.on;
    self.ramLabel.text = ramText();
    for (int i = 0; i < (int)self.sliders.count; i++) [self show:i];
    for (UIButton *b in self.lookTiles) {
        BOOL on = b.tag == (int)(gCfg.lookId + 0.5f);
        b.layer.borderWidth = on ? 3 : 0;
        b.layer.borderColor = [UIK(UIColor) whiteColor].CGColor;
    }
}
- (void)slide:(UISlider *)s {
    int i = (int)s.tag;
    float d = defaultOf(i), snap = (kItems[i].hi - kItems[i].lo) * 0.015f;
    float next = fabsf(s.value - d) < snap ? d : s.value;          // hút nhẹ vào mức mặc định
    [self tapticFrom:*itemValue(i) to:next item:i];
    *itemValue(i) = next;
    [self showItem:i];
}
- (void)step:(UIButton *)b {
    int i = (int)labs((long)b.tag) - 1;
    float d = (kItems[i].hi - kItems[i].lo) / 40.0f;
    float next = clampf(*itemValue(i) + (b.tag > 0 ? d : -d), kItems[i].lo, kItems[i].hi);
    [self tapticFrom:*itemValue(i) to:next item:i];
    *itemValue(i) = next;
    [self showItem:i];
    [self save];
}
- (void)save {
    NSMutableString *t = [NSMutableString stringWithFormat:@"enable=%d\nfov=%.1f\nquantv=%d\n", gCfg.enable > 0.5f, gFov, gQuantVActive ? 1 : 0];
    for (int i = 0; i < ITEM_N; i++) [t appendFormat:@"%s=%.4f\n", kItems[i].key, *itemValue(i)];
    [t appendString:@"mapleft=0.0000\nmapright=0.0000\n"];
    [t appendFormat:@"maptop=%.4f\nlook=%d\n", gCfg.mapT, (int)(gCfg.lookId + 0.5f)];
    NSError *err = nil;
    [NSUserDefaults.standardUserDefaults setObject:t forKey:@"enbIni"];   // bản dự phòng nếu file bị mất
    if (![t writeToFile:iniPath() atomically:YES encoding:NSUTF8StringEncoding error:&err]) ENBLog(@"không lưu được enb.ini: %@", err);
    self.seen = iniDate();
}
- (void)powerChanged { gCfg.enable = self.power.on ? 1 : 0; self.swENB.on = self.power.on; [self save]; }
- (void)preset:(UIButton *)b {
    float on = gCfg.enable;
    gCfg = gDefault;
    gQuantVActive = ((int)b.tag == 58);
    applyPreset((int)b.tag);
    keepLight();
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
        case 5: turningOff = gCfg.adapt > 0.01f || gCfg.spotMeter > 0.01f; gCfg.adapt = turningOff ? 0.0f : 0.42f; if (turningOff) gCfg.spotMeter = 0.0f; gCfg.autoExp = 1.0f; break;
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
        case 18:
            turningOff = [self fxOn:18];
            if (turningOff) {
                gCfg.dlssTemporal = gCfg.dlssOpticalFlow = gCfg.dlssFirefly = gCfg.dlssEdge = 0.0f;
                gCfg.dlssSuperRes = gCfg.dlssMaterial = gCfg.dlssMicroShadow = gCfg.dlssSkin = gCfg.dlssGI = 0.0f;
                gCfg.dlssColorBleed = gCfg.dlssPBR = gCfg.dlssDepthLight = gCfg.dlssCinemaTone = 0.0f;
                gCfg.dlssTemporalSharp = gCfg.dlssDirSharp = gCfg.dlssRayRecon = 0.0f;
                gCfg.carHeadlightPool = gCfg.ssrtgi = gCfg.nightStars = gCfg.rainbow = gCfg.dashGlow = 0.0f;
                gCfg.cloudContrast = gCfg.sodiumFix = gCfg.waterDepthTint = 0.0f;
            } else {
                applyPreset(30);
            }
            break;
        default: return;
    }
    NSArray *names = @[@"", @"Volumetric Light Rays", @"SSAO + GI", @"Anamorphic Flare", @"Cinematic Bokeh", @"Auto Exposure", @"Film Grain", @"Highlight Halation", @"Chromatic Aberration", @"Đèn gầm xe", @"HDR", @"Bloom", @"Sương mù", @"Giờ vàng", @"Mộng mơ", @"Bóng sơn xe", @"Đường ướt", @"Sấm chớp", @"DLSS 5 Neural"];
    NSString *name = names[(NSUInteger)b.tag];
    if ((b.tag == 1 || b.tag == 2 || b.tag == 4) && !gHasDepth)
        self.status.text = [NSString stringWithFormat:@"%@ đã %@; cần depth hợp lệ để hiển thị đầy đủ.", name, turningOff ? @"tắt" : @"bật"];
    else
        self.status.text = [NSString stringWithFormat:@"%@ đã %@.", name, turningOff ? @"tắt" : @"bật"];
    [self refresh];
    [self save];
}

- (void)slotSave:(UIButton *)b {
    [self save];
    NSString *now = [NSUserDefaults.standardUserDefaults stringForKey:@"enbIni"];
    [NSUserDefaults.standardUserDefaults setObject:now forKey:[NSString stringWithFormat:@"enbSlot%d", (int)b.tag]];
    self.status.text = [NSString stringWithFormat:@"Đã lưu vào ô %d", (int)b.tag];
}
- (void)slotLoad:(UIButton *)b {
    NSString *t = [NSUserDefaults.standardUserDefaults stringForKey:[NSString stringWithFormat:@"enbSlot%d", (int)b.tag]];
    if (!t) { self.status.text = @"Ô này đang trống"; return; }
    applyText(t);
    [self refresh];
    [self save];
    self.status.text = [NSString stringWithFormat:@"Đang dùng ô %d", (int)b.tag];
}
- (void)photo {
    if (self.studioActive) return;
    self.studioActive = YES;
    ENBParams before = gCfg;
    gCfg.perfMode = 0.0f; gCfg.renderScale = 1.0f;
    gCfg.dlssGeoSharp = 0.0f; gCfg.dlssSubTex = 0.0f;
    gCfg.fxaa = 0.10f; gCfg.dlssSuperRes = 0.28f; gCfg.cas = 0.28f; gCfg.sharpen = 0.88f;
    gCfg.carFocus = 0.0f; gCfg.dof = 0.0f; gCfg.autofocus = 0.0f;
    gCfg.bokehLight = 0.0f; gCfg.bokehHex = 0.0f; gCfg.letterbox = 0.0f;
    gCfg.split = 0.0f;
    gCfg.envRefl = fmaxf(gCfg.envRefl, 0.45f);
    gCfg.contact = fmaxf(gCfg.contact, 0.35f);
    self.panel.hidden = YES;
    self.button.hidden = YES;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 8 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        gCfg = before;
        self.studioActive = NO;
        self.panel.hidden = YES;
        self.button.hidden = NO;
        [self refresh];
    });
}
- (void)shareINI {
    [self save];
    NSString *path = iniPath();
    NSURL *url = [NSURL fileURLWithPath:path];
    UIViewController *top = self.button.window.rootViewController;
    while (top.presentedViewController) top = top.presentedViewController;
    if (!top) return;
    UIViewController *av = [[UIK(UIActivityViewController) alloc] initWithActivityItems:@[url] applicationActivities:nil];
    if (av.popoverPresentationController) av.popoverPresentationController.sourceView = self.button;
    [top presentViewController:av animated:YES completion:nil];
}
- (void)copyConfig {
    [self save];
    NSString *cfg = [NSString stringWithContentsOfFile:iniPath() encoding:NSUTF8StringEncoding error:nil] ?: @"";
    [[UIK(UIPasteboard) generalPasteboard] setString:cfg];
    self.status.text = @"Đã sao chép cấu hình enb.ini";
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
    NSString *lutExt = url.pathExtension.lowercaseString;
    if ([lutExt isEqualToString:@"zip"]) {
        self.status.text = @"Đang giải nén gói mod...";
        BOOL didStartAccessing = [url startAccessingSecurityScopedResource];
        NSData *zipData = (url && size.unsignedLongLongValue <= 128ull * 1024ull * 1024ull)
            ? [NSData dataWithContentsOfURL:url] : nil;
        if (didStartAccessing) [url stopAccessingSecurityScopedResource];
        __weak typeof(self) weakSelf = self;
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
            @autoreleasepool {
                NSUInteger lutN = 0, texN = 0, settingCount = 0;
                NSMutableString *iniText = [NSMutableString string];
                BOOL imported = zipData && importQuantVZip(zipData, &lutN, &texN, iniText);
                if (imported) {
                    gQuantVActive = YES;
                    applyPreset(58);
                    if (iniText.length) {
                        NSString *iniLower = iniText.lowercaseString;
                        int convertedCount = 0;
                        NSString *convertedINI = nil;
                        BOOL isFXConfig = [iniLower containsString:@".fx]"] ||
                                          [iniLower containsString:@"float "] ||
                                          [iniLower containsString:@"uniform "] ||
                                          [iniLower containsString:@"uiname="];
                        BOOL isPCConfig = [iniLower containsString:@"[colorcorrection]"] ||
                                          [iniLower containsString:@"[effect]"] ||
                                          [iniLower containsString:@"[bloom]"];
                        convertedINI = (isFXConfig && !isPCConfig)
                            ? convertFX(iniText, &convertedCount)
                            : convertPC(iniText, &convertedCount);
                        if (convertedINI.length) {
                            NSString *current = [NSString stringWithContentsOfFile:iniPath()
                                encoding:NSUTF8StringEncoding error:nil] ?: @"";
                            NSString *merged = [NSString stringWithFormat:@"%@\n%@", current, convertedINI];
                            applyText(merged);
                            settingCount = (NSUInteger)MAX(0, convertedCount);
                        }
                    }
                    gReloadingAssets = YES;
                    setupQuantVLUTs();
                    setupQuantVAuxTextures();
                    gReloadingAssets = NO;
                }
                dispatch_async(dispatch_get_main_queue(), ^{
                    ENBMenu *strongSelf = weakSelf;
                    if (!strongSelf) return;
                    if (!imported) {
                        strongSelf.status.text = @"ZIP không hợp lệ hoặc không có tài nguyên QuantV hỗ trợ";
                        return;
                    }
                    [strongSelf refresh];
                    [strongSelf save];
                    NSUInteger reportedSettings = MAX(settingCount, gQuantVDetectedParameterCount);
                    strongSelf.status.text = [NSString stringWithFormat:
                        @"Đã nhập ZIP: %lu LUT + %lu texture + %lu thông số",
                        (unsigned long)lutN, (unsigned long)texN, (unsigned long)reportedSettings];
                });
            }
        });
        return;
    }
    if ([@[@"cube", @"png"] containsObject:lutExt ?: @""]) {
        NSData *file = size.unsignedLongLongValue < 16 * 1024 * 1024 ? [NSData dataWithContentsOfURL:url] : nil;
        NSString *name = url.lastPathComponent.lowercaseString;
        BOOL night = [name containsString:@"dem"] || [name containsString:@"night"];   // tên có "dem" / "night" là LUT đêm
        if (!loadLut(file, lutExt, YES, night)) { self.status.text = @"LUT không đúng định dạng"; return; }
        gQuantVActive = NO;
        gCfg.lutAmt = 1;
        [self refresh];
        [self save];
        self.status.text = night ? @"Đã nạp LUT đêm" : @"Đã nạp LUT ngày";
        return;
    }
    NSData *data = url && size.unsignedLongLongValue < 2 * 1024 * 1024 ? [NSData dataWithContentsOfURL:url] : nil;
    NSString *text = data ? [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] : nil;
    if (!text && data) text = [[NSString alloc] initWithData:data encoding:NSISOLatin1StringEncoding];
    if (!text) { self.status.text = @"Không đọc được file"; return; }

    int n = 0;
    NSString *low = text.lowercaseString;
    NSString *ext = url.pathExtension.lowercaseString;
    if ([ext isEqualToString:@"fx"] || [ext isEqualToString:@"fxh"] || [low containsString:@".fx]"]) {
        if (([ext isEqualToString:@"fx"] || [ext isEqualToString:@"fxh"]) && text.length > 16384)
            text = [text substringToIndex:16384];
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
    self.panel.alpha = 1;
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
    if (self.studioActive) return;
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
        self.ramLabel.text = ramText();
    }
    UIWindow *win = nil;
    for (UIScene *s in ((UIApplication *)[UIK(UIApplication) sharedApplication]).connectedScenes) {
        if (![s isKindOfClass:[UIWindowScene class]]) continue;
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
    if (gHideAll) [self applyHide];   // nút mới hiện ra cũng được ẩn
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
    // không gắn hookBuffers nữa: chỉ dùng để dò lỗi, mà làm chậm mỗi lần game tạo bộ đệm
    // cài sau RainFX (1.5 giây) và trước SSR (3 giây): chỉnh màu sau phản chiếu, trước giọt mưa
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 9 * NSEC_PER_SEC / 4), dispatch_get_main_queue(), ^{ install(); startMenu(); });
}
