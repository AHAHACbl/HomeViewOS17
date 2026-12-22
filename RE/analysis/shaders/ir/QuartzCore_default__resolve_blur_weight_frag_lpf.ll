source_filename = "resolve_blur_weight_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ResolveBlurWeightUniforms.9 = type { float }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x float> @resolve_blur_weight_frag_lpf(<4 x float> %0, <4 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(2) readonly captures(none) %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %6) local_unnamed_addr #0 {
  %8 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) %4, <2 x float> %2, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !27, !noalias !31
  %9 = extractvalue { <4 x float>, i8 } %8, 0
  %10 = getelementptr inbounds %struct.ResolveBlurWeightUniforms.9, ptr addrspace(2) %5, i64 0, i32 0
  %11 = load float, ptr addrspace(2) %10, align 4, !tbaa !34, !alias.scope !39, !noalias !40
  %12 = fcmp fast ugt float %11, 0.000000e+00
  br i1 %12, label %17, label %13

13:                                               ; preds = %7
  %14 = fcmp fast une <4 x float> %9, zeroinitializer
  %15 = tail call i1 @air.any.v4i1(<4 x i1> %14) #4
  %16 = select fast i1 %15, <4 x float> splat (float 1.000000e+00), <4 x float> zeroinitializer
  br label %35

17:                                               ; preds = %7
  %18 = extractelement <2 x float> %2, i64 1
  %19 = fadd fast float %11, %18
  %20 = insertelement <2 x float> %2, float %19, i64 1
  %21 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) %4, <2 x float> %20, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !27, !noalias !31
  %22 = extractvalue { <4 x float>, i8 } %21, 0
  %23 = extractelement <4 x float> %22, i64 3
  %24 = tail call fast float @air.fast_fmax.f32(float %23, float 0x3EB0C6F7A0000000) #4
  %25 = insertelement <4 x float> poison, float %24, i64 0
  %26 = shufflevector <4 x float> %25, <4 x float> poison, <4 x i32> zeroinitializer
  %27 = fdiv fast <4 x float> %9, %26
  %28 = load float, ptr addrspace(2) %6, align 4, !tbaa !41, !alias.scope !42, !noalias !43
  %29 = insertelement <3 x float> poison, float %28, i64 0
  %30 = shufflevector <3 x float> %29, <3 x float> poison, <3 x i32> zeroinitializer
  %31 = shufflevector <4 x float> %27, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %32 = fmul fast <3 x float> %31, %30
  %33 = shufflevector <3 x float> %32, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %34 = shufflevector <4 x float> %33, <4 x float> %27, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %35

35:                                               ; preds = %17, %13
  %36 = phi <4 x float> [ %16, %13 ], [ %34, %17 ]
  ret <4 x float> %36
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.any.v4i1(<4 x i1>) local_unnamed_addr #1

attributes #0 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!15 = !{ptr @resolve_blur_weight_frag_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !24, !26}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(5colorDv4_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"color", !"air.arg_unused"}
!21 = !{i32 2, !"air.fragment_input", !"generated(11texcoord0_0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0_0"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"texture0"}
!23 = !{i32 4, !"air.sampler", !"air.location_index", i32 0, i32 1, !"air.arg_type_name", !"sampler", !"air.arg_name", !"sampler0"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"ResolveBlurWeightUniforms", !"air.arg_name", !"u"}
!25 = !{i32 0, i32 4, i32 0, !"float", !"mask_offset"}
!26 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"edr_scale"}
!27 = !{!28, !30}
!28 = distinct !{!28, !29, !"air-alias-scope-textures"}
!29 = distinct !{!29, !"air-alias-scopes(resolve_blur_weight_frag_lpf)"}
!30 = distinct !{!30, !29, !"air-alias-scope-samplers"}
!31 = !{!32, !33}
!32 = distinct !{!32, !29, !"air-alias-scope-arg(5)"}
!33 = distinct !{!33, !29, !"air-alias-scope-arg(6)"}
!34 = !{!35, !36, i64 0}
!35 = !{!"_ZTS25ResolveBlurWeightUniforms", !36, i64 0}
!36 = !{!"float", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{!32}
!40 = !{!28, !30, !33}
!41 = !{!36, !36, i64 0}
!42 = !{!33}
!43 = !{!28, !30, !32}
