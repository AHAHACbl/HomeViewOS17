source_filename = "narrow_blur_11_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.NarrowBlurUniforms.12.90 = type { [8 x <2 x float>], [2 x <4 x float>], float, [12 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x float> @narrow_blur_11_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(112) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = getelementptr inbounds %struct.NarrowBlurUniforms.12.90, ptr addrspace(2) %4, i64 0, i32 2
  %8 = load float, ptr addrspace(2) %7, align 16, !tbaa !26, !alias.scope !31, !noalias !34
  %9 = fcmp fast une float %8, 0.000000e+00
  %10 = getelementptr inbounds %struct.NarrowBlurUniforms.12.90, ptr addrspace(2) %4, i64 0, i32 0, i64 0
  %11 = getelementptr inbounds %struct.NarrowBlurUniforms.12.90, ptr addrspace(2) %4, i64 0, i32 1, i64 0
  %12 = load float, ptr addrspace(2) %5, align 4, !tbaa !38
  %13 = getelementptr inbounds %struct.NarrowBlurUniforms.12.90, ptr addrspace(2) %4, i64 0, i32 0, i64 2
  %14 = load <2 x float>, ptr addrspace(2) %13, align 16, !tbaa !38
  %15 = fsub fast <2 x float> %1, %14
  br i1 %9, label %16, label %60

16:                                               ; preds = %6
  %17 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %18 = extractvalue { <4 x float>, i8 } %17, 0
  %19 = getelementptr inbounds %struct.NarrowBlurUniforms.12.90, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %20 = load <2 x float>, ptr addrspace(2) %19, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %21 = fsub fast <2 x float> %1, %20
  %22 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %21, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %23 = extractvalue { <4 x float>, i8 } %22, 0
  %24 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %25 = fsub fast <2 x float> %1, %24
  %26 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %25, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %27 = extractvalue { <4 x float>, i8 } %26, 0
  %28 = fadd fast <2 x float> %24, %1
  %29 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %28, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %30 = extractvalue { <4 x float>, i8 } %29, 0
  %31 = fadd fast <2 x float> %20, %1
  %32 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %31, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %33 = extractvalue { <4 x float>, i8 } %32, 0
  %34 = fadd fast <2 x float> %14, %1
  %35 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %34, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %36 = extractvalue { <4 x float>, i8 } %35, 0
  %37 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %38 = shufflevector <4 x float> %37, <4 x float> poison, <4 x i32> zeroinitializer
  %39 = fadd fast <4 x float> %30, %27
  %40 = fmul fast <4 x float> %38, %39
  %41 = shufflevector <4 x float> %37, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %42 = shufflevector <4 x float> %37, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %43 = fadd fast <4 x float> %36, %18
  %44 = fmul fast <4 x float> %43, %42
  %45 = fadd fast <4 x float> %33, %23
  %46 = fmul fast <4 x float> %41, %45
  %47 = fadd fast <4 x float> %44, %40
  %48 = fadd fast <4 x float> %47, %46
  %49 = extractelement <4 x float> %48, i64 3
  %50 = tail call fast float @air.fast_fmax.f32(float 0x3F50624DE0000000, float %49) #4
  %51 = insertelement <4 x float> poison, float %50, i64 0
  %52 = shufflevector <4 x float> %51, <4 x float> poison, <4 x i32> zeroinitializer
  %53 = fdiv fast <4 x float> %48, %52
  %54 = insertelement <3 x float> poison, float %12, i64 0
  %55 = shufflevector <3 x float> %54, <3 x float> poison, <3 x i32> zeroinitializer
  %56 = shufflevector <4 x float> %53, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %57 = fmul fast <3 x float> %56, %55
  %58 = shufflevector <3 x float> %57, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %59 = shufflevector <4 x float> %58, <4 x float> %53, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %99

60:                                               ; preds = %6
  %61 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %62 = extractvalue { <4 x float>, i8 } %61, 0
  %63 = getelementptr inbounds %struct.NarrowBlurUniforms.12.90, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %64 = load <2 x float>, ptr addrspace(2) %63, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %65 = fsub fast <2 x float> %1, %64
  %66 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %65, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %67 = extractvalue { <4 x float>, i8 } %66, 0
  %68 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %69 = fsub fast <2 x float> %1, %68
  %70 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %69, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %71 = extractvalue { <4 x float>, i8 } %70, 0
  %72 = fadd fast <2 x float> %68, %1
  %73 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %72, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %74 = extractvalue { <4 x float>, i8 } %73, 0
  %75 = fadd fast <2 x float> %64, %1
  %76 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %75, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %77 = extractvalue { <4 x float>, i8 } %76, 0
  %78 = fadd fast <2 x float> %14, %1
  %79 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %78, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %80 = extractvalue { <4 x float>, i8 } %79, 0
  %81 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %82 = shufflevector <4 x float> %81, <4 x float> poison, <4 x i32> zeroinitializer
  %83 = fadd fast <4 x float> %74, %71
  %84 = fmul fast <4 x float> %82, %83
  %85 = shufflevector <4 x float> %81, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %86 = shufflevector <4 x float> %81, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %87 = fadd fast <4 x float> %80, %62
  %88 = fmul fast <4 x float> %87, %86
  %89 = fadd fast <4 x float> %77, %67
  %90 = fmul fast <4 x float> %85, %89
  %91 = fadd fast <4 x float> %88, %84
  %92 = fadd fast <4 x float> %91, %90
  %93 = insertelement <3 x float> poison, float %12, i64 0
  %94 = shufflevector <3 x float> %93, <3 x float> poison, <3 x i32> zeroinitializer
  %95 = shufflevector <4 x float> %92, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %96 = fmul fast <3 x float> %95, %94
  %97 = shufflevector <3 x float> %96, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %98 = shufflevector <4 x float> %97, <4 x float> %92, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %99

99:                                               ; preds = %60, %16
  %100 = phi <4 x float> [ %59, %16 ], [ %98, %60 ]
  ret <4 x float> %100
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
!15 = !{ptr @narrow_blur_11_frag_lpf, !16, !18}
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
!33 = distinct !{!33, !"air-alias-scopes(narrow_blur_11_frag_lpf)"}
!34 = !{!35, !36, !37}
!35 = distinct !{!35, !33, !"air-alias-scope-textures"}
!36 = distinct !{!36, !33, !"air-alias-scope-samplers"}
!37 = distinct !{!37, !33, !"air-alias-scope-arg(5)"}
!38 = !{!30, !30, i64 0}
!39 = !{!35, !36}
!40 = !{!32, !37}
