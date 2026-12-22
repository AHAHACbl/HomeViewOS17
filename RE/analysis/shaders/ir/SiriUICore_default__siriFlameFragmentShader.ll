source_filename = "siriFlameFragmentShader"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
define <4 x float> @siriFlameFragmentShader(<4 x float> %0, <4 x float> %1, <3 x float> %2, <3 x float> %3, <3 x float> %4, float %5, float %6, float %7, float %8) local_unnamed_addr #0 {
  %10 = shufflevector <3 x float> %4, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %11 = extractelement <4 x float> %0, i64 1
  %12 = fsub fast float %11, %7
  %13 = tail call fast float @air.fast_fabs.f32(float %12) #2
  %14 = insertelement <3 x float> poison, float %13, i64 0
  %15 = shufflevector <3 x float> %14, <3 x float> poison, <3 x i32> zeroinitializer
  %16 = fsub fast <3 x float> %15, %2
  %17 = fmul fast <3 x float> %16, splat (float -5.000000e-01)
  %18 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %17, <3 x float> zeroinitializer, <3 x float> splat (float 1.000000e+00)) #2
  %19 = fmul fast <3 x float> %18, %18
  %20 = fmul fast <3 x float> %18, splat (float 2.000000e+00)
  %21 = fsub fast <3 x float> splat (float 3.000000e+00), %20
  %22 = fmul fast <3 x float> %19, %21
  %23 = shufflevector <4 x float> <float 1.000000e+00, float 0x3FC6872B00000000, float 0x3FD54FDF40000000, float poison>, <4 x float> %10, <4 x i32> <i32 0, i32 1, i32 2, i32 4>
  %24 = shufflevector <3 x float> %22, <3 x float> undef, <4 x i32> zeroinitializer
  %25 = fmul fast <4 x float> %24, %23
  %26 = shufflevector <4 x float> <float 0x3FD0106240000000, float 1.000000e+00, float 0x3FE472B020000000, float poison>, <4 x float> %10, <4 x i32> <i32 0, i32 1, i32 2, i32 5>
  %27 = shufflevector <3 x float> %22, <3 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %28 = fmul fast <4 x float> %27, %26
  %29 = shufflevector <4 x float> <float 0.000000e+00, float 0x3FDE978D40000000, float 1.000000e+00, float poison>, <4 x float> %10, <4 x i32> <i32 0, i32 1, i32 2, i32 6>
  %30 = shufflevector <3 x float> %22, <3 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %31 = fmul fast <4 x float> %30, %29
  %32 = fsub fast <4 x float> splat (float 1.000000e+00), %25
  %33 = fsub fast <4 x float> splat (float 1.000000e+00), %28
  %34 = fmul fast <4 x float> %32, %33
  %35 = fsub fast <4 x float> splat (float 1.000000e+00), %31
  %36 = fmul fast <4 x float> %34, %35
  %37 = fsub fast <4 x float> splat (float 1.000000e+00), %36
  ret <4 x float> %37
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_clamp.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #1

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}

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
!15 = !{ptr @siriFlameFragmentShader, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"clipSpacePosition"}
!20 = !{i32 1, !"air.fragment_input", !"generated(28height_center_alpha_unitSizeDv4_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"height_center_alpha_unitSize", !"air.arg_unused"}
!21 = !{i32 2, !"air.fragment_input", !"generated(12channelCoordDv3_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"channelCoord"}
!22 = !{i32 3, !"air.fragment_input", !"generated(10colorNoiseDv3_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"colorNoise", !"air.arg_unused"}
!23 = !{i32 4, !"air.fragment_input", !"generated(7alpha3fDv3_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"alpha3f"}
!24 = !{i32 5, !"air.fragment_input", !"generated(7alpha1ff)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float", !"air.arg_name", !"alpha1f", !"air.arg_unused"}
!25 = !{i32 6, !"air.fragment_input", !"generated(7boundsXf)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float", !"air.arg_name", !"boundsX", !"air.arg_unused"}
!26 = !{i32 7, !"air.fragment_input", !"generated(7centerYf)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float", !"air.arg_name", !"centerY"}
!27 = !{i32 8, !"air.fragment_input", !"generated(9viewportZf)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float", !"air.arg_name", !"viewportZ", !"air.arg_unused"}
