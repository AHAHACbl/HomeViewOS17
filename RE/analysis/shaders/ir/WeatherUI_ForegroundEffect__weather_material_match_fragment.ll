source_filename = "weather_material_match_fragment"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x half> @weather_material_match_fragment(<4 x float> %0, <2 x float> %1, <2 x float> %2, <2 x float> %3, <2 x half> %4, <2 x half> %5, <2 x half> %6, <2 x float> %7, <2 x float> %8, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %9, ptr addrspace(2) noundef readnone align 8 captures(none) dereferenceable(112) "air-buffer-no-alias" %10, ptr addrspace(1) readonly captures(none) %11) local_unnamed_addr #0 {
  %13 = extractelement <2 x float> %2, i64 1
  %14 = fsub fast float 1.000000e+00, %13
  %15 = insertelement <2 x float> %2, float %14, i64 1
  %16 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %11, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %17 = extractvalue { <4 x half>, i8 } %16, 0
  %18 = extractelement <4 x half> %17, i64 0
  %19 = fmul fast half %18, 0xH32CE
  %20 = extractelement <4 x half> %17, i64 1
  %21 = fmul fast half %20, 0xH39B9
  %22 = fadd fast half %19, %21
  %23 = extractelement <4 x half> %17, i64 2
  %24 = fmul fast half %23, 0xH2C9F
  %25 = fadd fast half %22, %24
  %26 = fsub fast half 0xH3C00, %25
  %27 = fmul fast half %26, %26
  %28 = fmul fast half %25, %25
  %29 = fmul fast half %27, 0xH3400
  %30 = fmul fast half %27, 0xH34CC
  %31 = fmul fast half %28, 0xH4000
  %32 = fmul fast half %28, 0xH3548
  %33 = fadd fast half %29, %31
  %34 = fmul fast half %33, %26
  %35 = fadd fast half %30, %32
  %36 = fmul fast half %35, %25
  %37 = fadd fast half %36, %34
  %38 = insertelement <4 x half> undef, half %37, i64 0
  %39 = shufflevector <4 x half> %38, <4 x half> poison, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %40 = shufflevector <4 x half> %39, <4 x half> %17, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %41 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %17, <4 x half> %40, <4 x half> splat (half 0xH3666)) #2
  %42 = shufflevector <4 x half> %41, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %43 = tail call fast half @air.dot.v3f16(<3 x half> %42, <3 x half> <half 0xH34C9, half 0xH38B2, half 0xH2F4C>) #2
  %44 = insertelement <4 x half> <half poison, half poison, half poison, half 0xH3C00>, half %43, i64 0
  %45 = insertelement <4 x half> %44, half %43, i64 1
  %46 = insertelement <4 x half> %45, half %43, i64 2
  %47 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %46, <4 x half> %41, <4 x half> splat (half 0xH4000)) #2
  %48 = tail call fast float @air.dot.v2f32(<2 x float> %1, <2 x float> <float 0x402BD8FC60000000, float 0x40373BA5E0000000>) #2
  %49 = tail call fast float @air.fast_sin.f32(float %48) #2
  %50 = fmul fast float %49, 0x40AB051740000000
  %51 = tail call fast float @air.fast_fract.f32(float %50) #2
  %52 = fptrunc float %51 to half
  %53 = tail call fast half @air.mix.f16(half 0xH9804, half 0xH1804, half %52) #2
  %54 = insertelement <4 x half> poison, half %53, i64 0
  %55 = shufflevector <4 x half> %54, <4 x half> poison, <4 x i32> zeroinitializer
  %56 = fadd fast <4 x half> %55, %47
  ret <4 x half> %56
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #1

; Function Attrs: nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.mix.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

attributes #0 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { convergent nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!32}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 27, i32 3]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{i32 7, !"air.max_device_buffers", i32 31}
!4 = !{i32 7, !"air.max_constant_buffers", i32 31}
!5 = !{i32 7, !"air.max_threadgroup_buffers", i32 31}
!6 = !{i32 7, !"air.max_textures", i32 128}
!7 = !{i32 7, !"air.max_read_write_textures", i32 8}
!8 = !{i32 7, !"air.max_samplers", i32 16}
!9 = !{!"Apple metal version 32023.925 (metalfe-32023.925.12)"}
!10 = !{i32 2, i32 9, i32 0}
!11 = !{!"Metal", i32 4, i32 1, i32 0}
!12 = !{!"air.compile.denorms_disable"}
!13 = !{!"air.compile.fast_math_enable"}
!14 = !{!"air.compile.framebuffer_fetch_enable"}
!15 = !{ptr @weather_material_match_fragment, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !31}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(2uvDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"uv"}
!21 = !{i32 2, !"air.fragment_input", !"generated(12backgroundUVDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"backgroundUV"}
!22 = !{i32 3, !"air.fragment_input", !"generated(8aspectUVDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"aspectUV", !"air.arg_unused"}
!23 = !{i32 4, !"air.fragment_input", !"generated(14initalAspactUVDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"initalAspactUV", !"air.arg_unused"}
!24 = !{i32 5, !"air.fragment_input", !"generated(9croppedUVDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"croppedUV", !"air.arg_unused"}
!25 = !{i32 6, !"air.fragment_input", !"generated(6borderDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"border", !"air.arg_unused"}
!26 = !{i32 7, !"air.fragment_input", !"generated(15dropletUVScaledDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaled", !"air.arg_unused"}
!27 = !{i32 8, !"air.fragment_input", !"generated(17dropletUVScaledUpDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaledUp", !"air.arg_unused"}
!28 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"myTime", !"air.arg_unused"}
!29 = !{i32 10, !"air.buffer", !"air.buffer_size", i32 112, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !30, !"air.arg_type_size", i32 112, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"ForegroundEffectShaderParameters", !"air.arg_name", !"fc", !"air.arg_unused"}
!30 = !{i32 0, i32 4, i32 0, !"int", !"randomSeed", i32 8, i32 8, i32 0, !"float2", !"drawableSizeRatioWithBackground", i32 16, i32 8, i32 0, !"float2", !"drawableSize", i32 24, i32 8, i32 0, !"float2", !"normalizedPositionInBackground", i32 32, i32 4, i32 0, !"float", !"drawableAspectRatio", i32 40, i32 8, i32 0, !"float2", !"initalDrawableSize", i32 48, i32 4, i32 0, !"float", !"initalAspectRatio", i32 52, i32 4, i32 0, !"float", !"invertedInitalAspectRatio", i32 56, i32 4, i32 0, !"float", !"horizontalScaleFactor", i32 60, i32 4, i32 0, !"float", !"dropletsScale", i32 64, i32 4, i32 0, !"float", !"dropletsRefractionStrength", i32 68, i32 4, i32 0, !"float", !"dropletsHighlightStrength", i32 72, i32 4, i32 0, !"float", !"dropletsLayer1Opacity", i32 76, i32 4, i32 0, !"float", !"dropletsStillDensity", i32 80, i32 4, i32 0, !"float", !"dropletsMovingDensity", i32 84, i32 4, i32 0, !"float", !"dropletsNotMovingTimeMultiplyer", i32 88, i32 4, i32 0, !"float", !"frostScale", i32 92, i32 4, i32 0, !"float", !"frostLayer1OverlayOpacity", i32 96, i32 4, i32 0, !"float", !"frostLayer2AdditivetOpacity", i32 100, i32 4, i32 0, !"float", !"frostAdditiveMaskTop", i32 104, i32 4, i32 0, !"float", !"frostAdditiveMaskBottom", i32 108, i32 4, i32 0, !"float", !"frostAdditiveMaskAmount"}
!31 = !{i32 11, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"backgroundBlurTexture"}
!32 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
