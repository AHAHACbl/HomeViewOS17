source_filename = "narrow_blur_19_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.NarrowBlurUniforms.12.96 = type { [8 x <2 x float>], [2 x <4 x float>], float, [12 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x float> @narrow_blur_19_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(112) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 2
  %8 = load float, ptr addrspace(2) %7, align 16, !tbaa !26, !alias.scope !31, !noalias !34
  %9 = fcmp fast une float %8, 0.000000e+00
  %10 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 0
  %11 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 1, i64 0
  %12 = load float, ptr addrspace(2) %5, align 4, !tbaa !38
  %13 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 4
  %14 = load <2 x float>, ptr addrspace(2) %13, align 16, !tbaa !38
  %15 = fsub fast <2 x float> %1, %14
  br i1 %9, label %16, label %86

16:                                               ; preds = %6
  %17 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %18 = extractvalue { <4 x float>, i8 } %17, 0
  %19 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 3
  %20 = load <2 x float>, ptr addrspace(2) %19, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %21 = fsub fast <2 x float> %1, %20
  %22 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %21, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %23 = extractvalue { <4 x float>, i8 } %22, 0
  %24 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 2
  %25 = load <2 x float>, ptr addrspace(2) %24, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %26 = fsub fast <2 x float> %1, %25
  %27 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %26, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %28 = extractvalue { <4 x float>, i8 } %27, 0
  %29 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %30 = load <2 x float>, ptr addrspace(2) %29, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %31 = fsub fast <2 x float> %1, %30
  %32 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %31, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %33 = extractvalue { <4 x float>, i8 } %32, 0
  %34 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %35 = fsub fast <2 x float> %1, %34
  %36 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %35, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %37 = extractvalue { <4 x float>, i8 } %36, 0
  %38 = fadd fast <2 x float> %34, %1
  %39 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %38, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %40 = extractvalue { <4 x float>, i8 } %39, 0
  %41 = fadd fast <2 x float> %30, %1
  %42 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %43 = extractvalue { <4 x float>, i8 } %42, 0
  %44 = fadd fast <2 x float> %25, %1
  %45 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %46 = extractvalue { <4 x float>, i8 } %45, 0
  %47 = fadd fast <2 x float> %20, %1
  %48 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %47, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %49 = extractvalue { <4 x float>, i8 } %48, 0
  %50 = fadd fast <2 x float> %14, %1
  %51 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %50, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %52 = extractvalue { <4 x float>, i8 } %51, 0
  %53 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %54 = shufflevector <4 x float> %53, <4 x float> poison, <4 x i32> zeroinitializer
  %55 = fadd fast <4 x float> %40, %37
  %56 = fmul fast <4 x float> %54, %55
  %57 = shufflevector <4 x float> %53, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %58 = shufflevector <4 x float> %53, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %59 = shufflevector <4 x float> %53, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %60 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 1, i64 1
  %61 = load <4 x float>, ptr addrspace(2) %60, align 16, !alias.scope !31, !noalias !34
  %62 = shufflevector <4 x float> %61, <4 x float> poison, <4 x i32> zeroinitializer
  %63 = fadd fast <4 x float> %52, %18
  %64 = fmul fast <4 x float> %62, %63
  %65 = fadd fast <4 x float> %49, %23
  %66 = fmul fast <4 x float> %59, %65
  %67 = fadd fast <4 x float> %46, %28
  %68 = fmul fast <4 x float> %58, %67
  %69 = fadd fast <4 x float> %43, %33
  %70 = fmul fast <4 x float> %57, %69
  %71 = fadd fast <4 x float> %66, %56
  %72 = fadd fast <4 x float> %71, %68
  %73 = fadd fast <4 x float> %72, %70
  %74 = fadd fast <4 x float> %73, %64
  %75 = extractelement <4 x float> %74, i64 3
  %76 = tail call fast float @air.fast_fmax.f32(float 0x3F50624DE0000000, float %75) #4
  %77 = insertelement <4 x float> poison, float %76, i64 0
  %78 = shufflevector <4 x float> %77, <4 x float> poison, <4 x i32> zeroinitializer
  %79 = fdiv fast <4 x float> %74, %78
  %80 = insertelement <3 x float> poison, float %12, i64 0
  %81 = shufflevector <3 x float> %80, <3 x float> poison, <3 x i32> zeroinitializer
  %82 = shufflevector <4 x float> %79, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %83 = fmul fast <3 x float> %82, %81
  %84 = shufflevector <3 x float> %83, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %85 = shufflevector <4 x float> %84, <4 x float> %79, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %151

86:                                               ; preds = %6
  %87 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %88 = extractvalue { <4 x float>, i8 } %87, 0
  %89 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 3
  %90 = load <2 x float>, ptr addrspace(2) %89, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %91 = fsub fast <2 x float> %1, %90
  %92 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %91, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %93 = extractvalue { <4 x float>, i8 } %92, 0
  %94 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 2
  %95 = load <2 x float>, ptr addrspace(2) %94, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %96 = fsub fast <2 x float> %1, %95
  %97 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %96, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %98 = extractvalue { <4 x float>, i8 } %97, 0
  %99 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %100 = load <2 x float>, ptr addrspace(2) %99, align 8, !tbaa !38, !alias.scope !31, !noalias !34
  %101 = fsub fast <2 x float> %1, %100
  %102 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %101, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %103 = extractvalue { <4 x float>, i8 } %102, 0
  %104 = load <2 x float>, ptr addrspace(2) %10, align 16, !tbaa !38, !alias.scope !31, !noalias !34
  %105 = fsub fast <2 x float> %1, %104
  %106 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %105, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %107 = extractvalue { <4 x float>, i8 } %106, 0
  %108 = fadd fast <2 x float> %104, %1
  %109 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %108, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %110 = extractvalue { <4 x float>, i8 } %109, 0
  %111 = fadd fast <2 x float> %100, %1
  %112 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %111, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %113 = extractvalue { <4 x float>, i8 } %112, 0
  %114 = fadd fast <2 x float> %95, %1
  %115 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %114, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %116 = extractvalue { <4 x float>, i8 } %115, 0
  %117 = fadd fast <2 x float> %90, %1
  %118 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %117, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %119 = extractvalue { <4 x float>, i8 } %118, 0
  %120 = fadd fast <2 x float> %14, %1
  %121 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %120, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3, !alias.scope !39, !noalias !40
  %122 = extractvalue { <4 x float>, i8 } %121, 0
  %123 = load <4 x float>, ptr addrspace(2) %11, align 16, !alias.scope !31, !noalias !34
  %124 = shufflevector <4 x float> %123, <4 x float> poison, <4 x i32> zeroinitializer
  %125 = fadd fast <4 x float> %110, %107
  %126 = fmul fast <4 x float> %124, %125
  %127 = shufflevector <4 x float> %123, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %128 = shufflevector <4 x float> %123, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %129 = shufflevector <4 x float> %123, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %130 = getelementptr inbounds %struct.NarrowBlurUniforms.12.96, ptr addrspace(2) %4, i64 0, i32 1, i64 1
  %131 = load <4 x float>, ptr addrspace(2) %130, align 16, !alias.scope !31, !noalias !34
  %132 = shufflevector <4 x float> %131, <4 x float> poison, <4 x i32> zeroinitializer
  %133 = fadd fast <4 x float> %122, %88
  %134 = fmul fast <4 x float> %132, %133
  %135 = fadd fast <4 x float> %119, %93
  %136 = fmul fast <4 x float> %129, %135
  %137 = fadd fast <4 x float> %116, %98
  %138 = fmul fast <4 x float> %128, %137
  %139 = fadd fast <4 x float> %113, %103
  %140 = fmul fast <4 x float> %127, %139
  %141 = fadd fast <4 x float> %136, %126
  %142 = fadd fast <4 x float> %141, %138
  %143 = fadd fast <4 x float> %142, %140
  %144 = fadd fast <4 x float> %143, %134
  %145 = insertelement <3 x float> poison, float %12, i64 0
  %146 = shufflevector <3 x float> %145, <3 x float> poison, <3 x i32> zeroinitializer
  %147 = shufflevector <4 x float> %144, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %148 = fmul fast <3 x float> %147, %146
  %149 = shufflevector <3 x float> %148, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %150 = shufflevector <4 x float> %149, <4 x float> %144, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %151

151:                                              ; preds = %86, %16
  %152 = phi <4 x float> [ %85, %16 ], [ %150, %86 ]
  ret <4 x float> %152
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
!15 = !{ptr @narrow_blur_19_frag_lpf, !16, !18}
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
!33 = distinct !{!33, !"air-alias-scopes(narrow_blur_19_frag_lpf)"}
!34 = !{!35, !36, !37}
!35 = distinct !{!35, !33, !"air-alias-scope-textures"}
!36 = distinct !{!36, !33, !"air-alias-scope-samplers"}
!37 = distinct !{!37, !33, !"air-alias-scope-arg(5)"}
!38 = !{!30, !30, i64 0}
!39 = !{!35, !36}
!40 = !{!32, !37}
