source_filename = "single_pass_blur_3_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.NarrowBlurUniforms.12.105 = type { [8 x <2 x float>], [2 x <4 x float>], float, [12 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x float> @single_pass_blur_3_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) %2, ptr addrspace(2) readonly captures(none) %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(112) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = getelementptr inbounds %struct.NarrowBlurUniforms.12.105, ptr addrspace(2) %4, i64 0, i32 0, i64 0
  %8 = load <2 x float>, ptr addrspace(2) %7, align 16, !tbaa !26, !alias.scope !30, !noalias !33
  %9 = fadd fast <2 x float> %8, %1
  %10 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %9, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !37, !noalias !38
  %11 = extractvalue { <4 x float>, i8 } %10, 0
  %12 = getelementptr inbounds %struct.NarrowBlurUniforms.12.105, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !26, !alias.scope !30, !noalias !33
  %14 = fadd fast <2 x float> %13, %1
  %15 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %14, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !37, !noalias !38
  %16 = extractvalue { <4 x float>, i8 } %15, 0
  %17 = getelementptr inbounds %struct.NarrowBlurUniforms.12.105, ptr addrspace(2) %4, i64 0, i32 0, i64 2
  %18 = load <2 x float>, ptr addrspace(2) %17, align 16, !tbaa !26, !alias.scope !30, !noalias !33
  %19 = fadd fast <2 x float> %18, %1
  %20 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !37, !noalias !38
  %21 = extractvalue { <4 x float>, i8 } %20, 0
  %22 = getelementptr inbounds %struct.NarrowBlurUniforms.12.105, ptr addrspace(2) %4, i64 0, i32 0, i64 3
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !26, !alias.scope !30, !noalias !33
  %24 = fadd fast <2 x float> %23, %1
  %25 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %24, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !37, !noalias !38
  %26 = extractvalue { <4 x float>, i8 } %25, 0
  %27 = fadd fast <4 x float> %16, %11
  %28 = fadd fast <4 x float> %27, %21
  %29 = fadd fast <4 x float> %28, %26
  %30 = getelementptr inbounds %struct.NarrowBlurUniforms.12.105, ptr addrspace(2) %4, i64 0, i32 1, i64 0
  %31 = load <4 x float>, ptr addrspace(2) %30, align 16, !alias.scope !30, !noalias !33
  %32 = shufflevector <4 x float> %31, <4 x float> poison, <4 x i32> zeroinitializer
  %33 = fmul fast <4 x float> %29, %32
  %34 = getelementptr inbounds %struct.NarrowBlurUniforms.12.105, ptr addrspace(2) %4, i64 0, i32 2
  %35 = load float, ptr addrspace(2) %34, align 16, !tbaa !39, !alias.scope !30, !noalias !33
  %36 = fcmp fast une float %35, 0.000000e+00
  br i1 %36, label %37, label %43

37:                                               ; preds = %6
  %38 = extractelement <4 x float> %33, i64 3
  %39 = tail call fast float @air.fast_fmax.f32(float 0x3F50624DE0000000, float %38) #4
  %40 = insertelement <4 x float> poison, float %39, i64 0
  %41 = shufflevector <4 x float> %40, <4 x float> poison, <4 x i32> zeroinitializer
  %42 = fdiv fast <4 x float> %33, %41
  br label %43

43:                                               ; preds = %37, %6
  %44 = phi <4 x float> [ %42, %37 ], [ %33, %6 ]
  %45 = load float, ptr addrspace(2) %5, align 4, !tbaa !26, !alias.scope !41, !noalias !42
  %46 = insertelement <3 x float> poison, float %45, i64 0
  %47 = shufflevector <3 x float> %46, <3 x float> poison, <3 x i32> zeroinitializer
  %48 = shufflevector <4 x float> %44, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %49 = fmul fast <3 x float> %47, %48
  %50 = shufflevector <3 x float> %49, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %51 = shufflevector <4 x float> %50, <4 x float> %44, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %51
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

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
!15 = !{ptr @single_pass_blur_3_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !25}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"texture0"}
!22 = !{i32 3, !"air.sampler", !"air.location_index", i32 0, i32 1, !"air.arg_type_name", !"sampler", !"air.arg_name", !"sampler0"}
!23 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 112, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !24, !"air.arg_type_size", i32 112, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"NarrowBlurUniforms", !"air.arg_name", !"u"}
!24 = !{i32 0, i32 8, i32 8, !"float2", !"offset", i32 64, i32 16, i32 2, !"float4", !"weight", i32 96, i32 4, i32 0, !"float", !"divide"}
!25 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"edr_scale"}
!26 = !{!27, !27, i64 0}
!27 = !{!"float", !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!31}
!31 = distinct !{!31, !32, !"air-alias-scope-arg(4)"}
!32 = distinct !{!32, !"air-alias-scopes(single_pass_blur_3_lpf)"}
!33 = !{!34, !35, !36}
!34 = distinct !{!34, !32, !"air-alias-scope-textures"}
!35 = distinct !{!35, !32, !"air-alias-scope-samplers"}
!36 = distinct !{!36, !32, !"air-alias-scope-arg(5)"}
!37 = !{!34, !35}
!38 = !{!31, !36}
!39 = !{!40, !27, i64 96}
!40 = !{!"_ZTS18NarrowBlurUniforms", !28, i64 0, !28, i64 64, !27, i64 96}
!41 = !{!36}
!42 = !{!34, !35, !31}
