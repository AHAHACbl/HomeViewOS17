source_filename = "alpha_smooth_threshold_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.AlphaSmoothThresholdUniforms.23 = type { <4 x float>, <4 x float> }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.2 = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x float> @alpha_smooth_threshold_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(32) "air-buffer-no-alias" %3, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %4) local_unnamed_addr #0 {
  %6 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3
  %7 = extractvalue { <4 x float>, i8 } %6, 0
  %8 = extractelement <4 x float> %7, i64 3
  %9 = getelementptr inbounds %struct.AlphaSmoothThresholdUniforms.23, ptr addrspace(2) %3, i64 0, i32 0
  %10 = load <4 x float>, ptr addrspace(2) %9, align 16, !alias.scope !26, !noalias !29
  %11 = extractelement <4 x float> %10, i64 0
  %12 = fmul fast float %8, %11
  %13 = extractelement <4 x float> %10, i64 1
  %14 = fadd fast float %12, %13
  %15 = tail call fast float @air.fast_saturate.f32(float %14) #4
  %16 = fcmp fast olt float %15, 5.000000e-01
  %17 = extractelement <4 x float> %10, i64 3
  %18 = extractelement <4 x float> %10, i64 2
  %19 = select i1 %16, float 0.000000e+00, float 1.000000e+00
  %20 = select fast i1 %16, float %18, float %17
  %21 = fmul fast float %15, 2.000000e+00
  %22 = fsub fast float %21, %19
  %23 = fsub fast float 1.000000e+00, %22
  %24 = fmul fast float %23, %20
  %25 = fadd fast float %24, 2.000000e+00
  %26 = fdiv fast float %22, %25
  %27 = fmul fast float %19, 5.000000e-01
  %28 = fadd fast float %26, %27
  %29 = tail call fast float @air.fast_saturate.f32(float %28) #4
  %30 = insertelement <4 x float> poison, float %29, i64 0
  %31 = shufflevector <4 x float> %30, <4 x float> poison, <4 x i32> zeroinitializer
  %32 = getelementptr inbounds %struct.AlphaSmoothThresholdUniforms.23, ptr addrspace(2) %3, i64 0, i32 1
  %33 = load <4 x float>, ptr addrspace(2) %32, align 16, !tbaa !32, !alias.scope !26, !noalias !29
  %34 = fmul fast <4 x float> %31, %33
  %35 = load float, ptr addrspace(2) %4, align 4, !tbaa !35, !alias.scope !37, !noalias !38
  %36 = insertelement <3 x float> poison, float %35, i64 0
  %37 = shufflevector <3 x float> %36, <3 x float> poison, <3 x i32> zeroinitializer
  %38 = shufflevector <4 x float> %34, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %39 = fmul fast <3 x float> %38, %37
  %40 = shufflevector <3 x float> %39, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %41 = shufflevector <4 x float> %40, <4 x float> %34, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %41
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { convergent nounwind willreturn memory(argmem: read) }
attributes #4 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!25}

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
!15 = !{ptr @alpha_smooth_threshold_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !24}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"texture0"}
!22 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 32, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"AlphaSmoothThresholdUniforms", !"air.arg_name", !"u"}
!23 = !{i32 0, i32 16, i32 0, !"float4", !"params", i32 16, i32 16, i32 0, !"float4", !"color"}
!24 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"edr_scale"}
!25 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.2}
!26 = !{!27}
!27 = distinct !{!27, !28, !"air-alias-scope-arg(3)"}
!28 = distinct !{!28, !"air-alias-scopes(alpha_smooth_threshold_lpf)"}
!29 = !{!30, !31}
!30 = distinct !{!30, !28, !"air-alias-scope-textures"}
!31 = distinct !{!31, !28, !"air-alias-scope-arg(4)"}
!32 = !{!33, !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !33, i64 0}
!37 = !{!31}
!38 = !{!30, !27}
