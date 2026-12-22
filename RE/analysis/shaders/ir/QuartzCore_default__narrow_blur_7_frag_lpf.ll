source_filename = "narrow_blur_7_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.NarrowBlurUniforms.12 = type { [8 x <2 x float>], [2 x <4 x float>], float, [12 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x float> @narrow_blur_7_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(112) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = getelementptr inbounds %struct.NarrowBlurUniforms.12, ptr addrspace(2) %4, i64 0, i32 2
  %8 = load float, ptr addrspace(2) %7, align 16, !tbaa !26, !alias.scope !31, !noalias !34
  %9 = fcmp fast une float %8, 0.000000e+00
  %10 = getelementptr inbounds %struct.NarrowBlurUniforms.12, ptr addrspace(2) %4, i64 0, i32 0, i64 0
  %11 = getelementptr inbounds %struct.NarrowBlurUniforms.12, ptr addrspace(2) %4, i64 0, i32 1, i64 0
  %12 = load float, ptr addrspace(2) %5, align 4, !tbaa !38
  %13 = getelementptr inbounds %struct.NarrowBlurUniforms.12, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %14 = load <2 x float>, ptr addrspace(2) %13, align 8, !tbaa !38
  %15 = fsub fast <2 x float> %1, %14
  br i1 %9, label %16, label %48

16:                                               ; preds = %6
  %17 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %18 = extractvalue { <4 x float>, i8 } %17, 0
  %19 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %20 = fsub fast <2 x float> %1, %19
  %21 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %20, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %22 = extractvalue { <4 x float>, i8 } %21, 0
  %23 = fadd fast <2 x float> %19, %1
  %24 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %23, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %25 = extractvalue { <4 x float>, i8 } %24, 0
  %26 = fadd fast <2 x float> %14, %1
  %27 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %26, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %28 = extractvalue { <4 x float>, i8 } %27, 0
  %29 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %30 = shufflevector <4 x float> %29, <4 x float> poison, <4 x i32> zeroinitializer
  %31 = fadd fast <4 x float> %25, %22
  %32 = fmul fast <4 x float> %30, %31
  %33 = shufflevector <4 x float> %29, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %34 = fadd fast <4 x float> %28, %18
  %35 = fmul fast <4 x float> %34, %33
  %36 = fadd fast <4 x float> %35, %32
  %37 = extractelement <4 x float> %36, i64 3
  %38 = tail call fast float @air.fast_fmax.f32(float 0x3F50624DE0000000, float %37) #4
  %39 = insertelement <4 x float> poison, float %38, i64 0
  %40 = shufflevector <4 x float> %39, <4 x float> poison, <4 x i32> zeroinitializer
  %41 = fdiv fast <4 x float> %36, %40
  %42 = insertelement <3 x float> poison, float %12, i64 0
  %43 = shufflevector <3 x float> %42, <3 x float> poison, <3 x i32> zeroinitializer
  %44 = shufflevector <4 x float> %41, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %45 = fmul fast <3 x float> %44, %43
  %46 = shufflevector <3 x float> %45, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %47 = shufflevector <4 x float> %46, <4 x float> %41, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %75

48:                                               ; preds = %6
  %49 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %50 = extractvalue { <4 x float>, i8 } %49, 0
  %51 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %52 = fsub fast <2 x float> %1, %51
  %53 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %52, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %54 = extractvalue { <4 x float>, i8 } %53, 0
  %55 = fadd fast <2 x float> %51, %1
  %56 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %55, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %57 = extractvalue { <4 x float>, i8 } %56, 0
  %58 = fadd fast <2 x float> %14, %1
  %59 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %58, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %60 = extractvalue { <4 x float>, i8 } %59, 0
  %61 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %62 = shufflevector <4 x float> %61, <4 x float> poison, <4 x i32> zeroinitializer
  %63 = fadd fast <4 x float> %57, %54
  %64 = fmul fast <4 x float> %62, %63
  %65 = shufflevector <4 x float> %61, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %66 = fadd fast <4 x float> %60, %50
  %67 = fmul fast <4 x float> %66, %65
  %68 = fadd fast <4 x float> %67, %64
  %69 = insertelement <3 x float> poison, float %12, i64 0
  %70 = shufflevector <3 x float> %69, <3 x float> poison, <3 x i32> zeroinitializer
  %71 = shufflevector <4 x float> %68, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %72 = fmul fast <3 x float> %71, %70
  %73 = shufflevector <3 x float> %72, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %74 = shufflevector <4 x float> %73, <4 x float> %68, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %75

75:                                               ; preds = %48, %16
  %76 = phi <4 x float> [ %47, %16 ], [ %74, %48 ]
  ret <4 x float> %76
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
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
!15 = !{ptr @narrow_blur_7_frag_lpf, !16, !18}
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
!26 = !{!27, !30, i64 96}
!27 = !{!"_ZTS18NarrowBlurUniforms", !28, i64 0, !28, i64 64, !30, i64 96}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!"float", !28, i64 0}
!31 = !{!32}
!32 = distinct !{!32, !33, !"air-alias-scope-arg(4)"}
!33 = distinct !{!33, !"air-alias-scopes(narrow_blur_7_frag_lpf)"}
!34 = !{!35, !36, !37}
!35 = distinct !{!35, !33, !"air-alias-scope-textures"}
!36 = distinct !{!36, !33, !"air-alias-scope-samplers"}
!37 = distinct !{!37, !33, !"air-alias-scope-arg(5)"}
!38 = !{!30, !30, i64 0}
!39 = !{!35, !36}
!40 = !{!32, !37}
