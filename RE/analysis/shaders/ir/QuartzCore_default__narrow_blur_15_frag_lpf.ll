source_filename = "narrow_blur_15_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.NarrowBlurUniforms.12.93 = type { [8 x <2 x float>], [2 x <4 x float>], float, [12 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x float> @narrow_blur_15_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(112) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 2
  %8 = load float, ptr addrspace(2) %7, align 16, !tbaa !26, !alias.scope !31, !noalias !34
  %9 = fcmp fast une float %8, 0.000000e+00
  %10 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 0, i64 0
  %11 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 1, i64 0
  %12 = load float, ptr addrspace(2) %5, align 4, !tbaa !38
  %13 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 0, i64 3
  %14 = load <2 x float>, ptr addrspace(2) %13, align 8, !tbaa !38
  %15 = fsub fast <2 x float> %1, %14
  br i1 %9, label %16, label %72

16:                                               ; preds = %6
  %17 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %18 = extractvalue { <4 x float>, i8 } %17, 0
  %19 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 0, i64 2
  %20 = load <2 x float>, ptr addrspace(2) %19, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %21 = fsub fast <2 x float> %1, %20
  %22 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %21, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %23 = extractvalue { <4 x float>, i8 } %22, 0
  %24 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %25 = load <2 x float>, ptr addrspace(2) %24, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %26 = fsub fast <2 x float> %1, %25
  %27 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %26, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %28 = extractvalue { <4 x float>, i8 } %27, 0
  %29 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %30 = fsub fast <2 x float> %1, %29
  %31 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %30, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %32 = extractvalue { <4 x float>, i8 } %31, 0
  %33 = fadd fast <2 x float> %29, %1
  %34 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %33, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %35 = extractvalue { <4 x float>, i8 } %34, 0
  %36 = fadd fast <2 x float> %25, %1
  %37 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %36, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %38 = extractvalue { <4 x float>, i8 } %37, 0
  %39 = fadd fast <2 x float> %20, %1
  %40 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %39, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %41 = extractvalue { <4 x float>, i8 } %40, 0
  %42 = fadd fast <2 x float> %14, %1
  %43 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %42, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %44 = extractvalue { <4 x float>, i8 } %43, 0
  %45 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %46 = shufflevector <4 x float> %45, <4 x float> poison, <4 x i32> zeroinitializer
  %47 = fadd fast <4 x float> %35, %32
  %48 = fmul fast <4 x float> %46, %47
  %49 = shufflevector <4 x float> %45, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %50 = shufflevector <4 x float> %45, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %51 = shufflevector <4 x float> %45, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %52 = fadd fast <4 x float> %44, %18
  %53 = fmul fast <4 x float> %52, %51
  %54 = fadd fast <4 x float> %41, %23
  %55 = fmul fast <4 x float> %50, %54
  %56 = fadd fast <4 x float> %38, %28
  %57 = fmul fast <4 x float> %49, %56
  %58 = fadd fast <4 x float> %53, %48
  %59 = fadd fast <4 x float> %58, %55
  %60 = fadd fast <4 x float> %59, %57
  %61 = extractelement <4 x float> %60, i64 3
  %62 = tail call fast float @air.fast_fmax.f32(float 0x3F50624DE0000000, float %61) #4
  %63 = insertelement <4 x float> poison, float %62, i64 0
  %64 = shufflevector <4 x float> %63, <4 x float> poison, <4 x i32> zeroinitializer
  %65 = fdiv fast <4 x float> %60, %64
  %66 = insertelement <3 x float> poison, float %12, i64 0
  %67 = shufflevector <3 x float> %66, <3 x float> poison, <3 x i32> zeroinitializer
  %68 = shufflevector <4 x float> %65, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %69 = fmul fast <3 x float> %68, %67
  %70 = shufflevector <3 x float> %69, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %71 = shufflevector <4 x float> %70, <4 x float> %65, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %123

72:                                               ; preds = %6
  %73 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %74 = extractvalue { <4 x float>, i8 } %73, 0
  %75 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 0, i64 2
  %76 = load <2 x float>, ptr addrspace(2) %75, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %77 = fsub fast <2 x float> %1, %76
  %78 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %77, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %79 = extractvalue { <4 x float>, i8 } %78, 0
  %80 = getelementptr inbounds %struct.NarrowBlurUniforms.12.93, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %81 = load <2 x float>, ptr addrspace(2) %80, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %82 = fsub fast <2 x float> %1, %81
  %83 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %82, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %84 = extractvalue { <4 x float>, i8 } %83, 0
  %85 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %86 = fsub fast <2 x float> %1, %85
  %87 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %86, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %88 = extractvalue { <4 x float>, i8 } %87, 0
  %89 = fadd fast <2 x float> %85, %1
  %90 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %89, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %91 = extractvalue { <4 x float>, i8 } %90, 0
  %92 = fadd fast <2 x float> %81, %1
  %93 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %92, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %94 = extractvalue { <4 x float>, i8 } %93, 0
  %95 = fadd fast <2 x float> %76, %1
  %96 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %95, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %97 = extractvalue { <4 x float>, i8 } %96, 0
  %98 = fadd fast <2 x float> %14, %1
  %99 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %98, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %100 = extractvalue { <4 x float>, i8 } %99, 0
  %101 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %102 = shufflevector <4 x float> %101, <4 x float> poison, <4 x i32> zeroinitializer
  %103 = fadd fast <4 x float> %91, %88
  %104 = fmul fast <4 x float> %102, %103
  %105 = shufflevector <4 x float> %101, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %106 = shufflevector <4 x float> %101, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %107 = shufflevector <4 x float> %101, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %108 = fadd fast <4 x float> %100, %74
  %109 = fmul fast <4 x float> %108, %107
  %110 = fadd fast <4 x float> %97, %79
  %111 = fmul fast <4 x float> %106, %110
  %112 = fadd fast <4 x float> %94, %84
  %113 = fmul fast <4 x float> %105, %112
  %114 = fadd fast <4 x float> %109, %104
  %115 = fadd fast <4 x float> %114, %111
  %116 = fadd fast <4 x float> %115, %113
  %117 = insertelement <3 x float> poison, float %12, i64 0
  %118 = shufflevector <3 x float> %117, <3 x float> poison, <3 x i32> zeroinitializer
  %119 = shufflevector <4 x float> %116, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %120 = fmul fast <3 x float> %119, %118
  %121 = shufflevector <3 x float> %120, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %122 = shufflevector <4 x float> %121, <4 x float> %116, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %123

123:                                              ; preds = %72, %16
  %124 = phi <4 x float> [ %71, %16 ], [ %122, %72 ]
  ret <4 x float> %124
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
!15 = !{ptr @narrow_blur_15_frag_lpf, !16, !18}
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
!33 = distinct !{!33, !"air-alias-scopes(narrow_blur_15_frag_lpf)"}
!34 = !{!35, !36, !37}
!35 = distinct !{!35, !33, !"air-alias-scope-textures"}
!36 = distinct !{!36, !33, !"air-alias-scope-samplers"}
!37 = distinct !{!37, !33, !"air-alias-scope-arg(5)"}
!38 = !{!30, !30, i64 0}
!39 = !{!35, !36}
!40 = !{!32, !37}
