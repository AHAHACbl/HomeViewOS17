source_filename = "fragmentShader"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.FragmentShaderArguments = type { i16, i16 }

; Function Attrs: convergent mustprogress nofree nosync nounwind willreturn memory(argmem: read)
define <4 x float> @fragmentShader(<2 x float> %0, <4 x float> %1, ptr addrspace(1) noundef readonly captures(none) "air-buffer-no-alias" %2) local_unnamed_addr #0 {
  %4 = getelementptr inbounds %struct.FragmentShaderArguments, ptr addrspace(1) %2, i64 0, i32 0
  %5 = load i16, ptr addrspace(1) %4, align 2, !tbaa.struct !23, !alias.scope !28
  %6 = getelementptr inbounds %struct.FragmentShaderArguments, ptr addrspace(1) %2, i64 0, i32 1
  %7 = load i16, ptr addrspace(1) %6, align 2, !tbaa.struct !31, !alias.scope !28
  %8 = tail call fast fastcc <4 x float> @_ZN8Spectrum18colorRGBAtPositionEDv2_f23FragmentShaderArguments(<2 x float> noundef %0, i16 %5, i16 %7) #3
  ret <4 x float> %8
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
define internal fastcc <4 x float> @_ZN8Spectrum18colorRGBAtPositionEDv2_f23FragmentShaderArguments(<2 x float> noundef %0, i16 %1, i16 %2) unnamed_addr #1 {
  %4 = tail call fast float @air.convert.f.f32.u.i16(i16 %1) #4
  %5 = tail call fast float @air.convert.f.f32.u.i16(i16 %2) #4
  %6 = extractelement <2 x float> %0, i64 0
  %7 = fadd fast float %6, 1.000000e+00
  %8 = fmul fast float %7, 5.000000e-01
  %9 = tail call fast float @air.mix.f32(float %4, float %5, float %8) #4
  %10 = tail call fast float @air.fast_clamp.f32(float %9, float 0.000000e+00, float 1.000000e+03) #4
  %11 = fdiv fast float 1.000000e+06, %10
  %12 = fcmp fast olt float %11, 1.000000e+03
  %13 = fcmp fast ogt float %11, 4.000000e+04
  %14 = select i1 %12, i1 true, i1 %13
  br i1 %14, label %47, label %15

15:                                               ; preds = %3
  %16 = fcmp fast ugt float %11, 6.500000e+03
  %17 = select i1 %16, <3 x float> <float 0x409B442B80000000, float 0x40930277A0000000, float 0xC0C020E660000000>, <3 x float> <float 0.000000e+00, float 0xC0A6AC6420000000, float 0xC0C020E660000000>
  %18 = select i1 %16, <3 x float> <float 0xC0A4D4B1E0000000, float 0xC0A0FA33E0000000, float 0x40A41E90C0000000>, <3 x float> <float 0.000000e+00, float 0x409A165240000000, float 0x40A41E90C0000000>
  %19 = select i1 %16, <3 x float> <float 0x3FE1EB2460000000, float 0x3FE685A0C0000000, float 0x3FFE63D780000000>, <3 x float> <float 1.000000e+00, float 0x3FF548C680000000, float 0x3FFE63D780000000>
  %20 = extractelement <3 x float> %17, i64 0
  %21 = extractelement <3 x float> %18, i64 0
  %22 = fadd fast float %21, %11
  %23 = fdiv fast float %20, %22
  %24 = extractelement <3 x float> %19, i64 0
  %25 = fadd fast float %23, %24
  %26 = tail call fast float @air.fast_fmin.f32(float %25, float 1.000000e+00) #4
  %27 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %26) #4
  %28 = insertelement <4 x float> <float poison, float poison, float poison, float 1.000000e+00>, float %27, i64 0
  %29 = extractelement <3 x float> %17, i64 1
  %30 = extractelement <3 x float> %18, i64 1
  %31 = fadd fast float %30, %11
  %32 = fdiv fast float %29, %31
  %33 = extractelement <3 x float> %19, i64 1
  %34 = fadd fast float %32, %33
  %35 = tail call fast float @air.fast_fmin.f32(float %34, float 1.000000e+00) #4
  %36 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %35) #4
  %37 = insertelement <4 x float> %28, float %36, i64 1
  %38 = extractelement <3 x float> %17, i64 2
  %39 = extractelement <3 x float> %18, i64 2
  %40 = fadd fast float %39, %11
  %41 = fdiv fast float %38, %40
  %42 = extractelement <3 x float> %19, i64 2
  %43 = fadd fast float %41, %42
  %44 = tail call fast float @air.fast_fmin.f32(float %43, float 1.000000e+00) #4
  %45 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %44) #4
  %46 = insertelement <4 x float> %37, float %45, i64 2
  br label %47

47:                                               ; preds = %15, %3
  %48 = phi <4 x float> [ %46, %15 ], [ <float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00>, %3 ]
  %49 = tail call fast <4 x float> @air.fast_clamp.v4f32(<4 x float> %48, <4 x float> zeroinitializer, <4 x float> splat (float 1.000000e+00)) #4
  ret <4 x float> %49
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.fast_clamp.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i16(i16) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nofree nosync nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { nobuiltin "no-builtins" }
attributes #4 = { nounwind willreturn memory(none) }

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
!15 = !{ptr @fragmentShader, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21}
!19 = !{i32 0, !"air.fragment_input", !"generated(9normalPosDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"normalPos"}
!20 = !{i32 1, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"pos", !"air.arg_unused"}
!21 = !{i32 2, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !22, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"FragmentShaderArguments", !"air.arg_name", !"fragmentShaderArgs"}
!22 = !{i32 0, i32 2, i32 0, !"ushort", !"startColor", i32 2, i32 2, i32 0, !"ushort", !"endColor"}
!23 = !{i64 0, i64 2, !24, i64 2, i64 2, !24}
!24 = !{!25, !25, i64 0}
!25 = !{!"short", !26, i64 0}
!26 = !{!"omnipotent char", !27, i64 0}
!27 = !{!"Simple C++ TBAA"}
!28 = !{!29}
!29 = distinct !{!29, !30, !"air-alias-scope-arg(2)"}
!30 = distinct !{!30, !"air-alias-scopes(fragmentShader)"}
!31 = !{i64 0, i64 2, !24}
