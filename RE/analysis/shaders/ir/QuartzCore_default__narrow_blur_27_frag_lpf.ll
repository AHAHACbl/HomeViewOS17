source_filename = "narrow_blur_27_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.NarrowBlurUniforms.12.102 = type { [8 x <2 x float>], [2 x <4 x float>], float, [12 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @narrow_blur_27_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) %2, ptr addrspace(2) %3, ptr addrspace(2) noundef align 16 dereferenceable(112) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = getelementptr inbounds %struct.NarrowBlurUniforms.12.102, ptr addrspace(2) %4, i64 0, i32 2
  %8 = load float, ptr addrspace(2) %7, align 16, !tbaa !26, !alias.scope !31, !noalias !34
  %9 = fcmp fast une float %8, 0.000000e+00
  %10 = getelementptr inbounds %struct.NarrowBlurUniforms.12.102, ptr addrspace(2) %4, i64 0, i32 0, i64 0
  %11 = getelementptr inbounds %struct.NarrowBlurUniforms.12.102, ptr addrspace(2) %4, i64 0, i32 1, i64 0
  %12 = load float, ptr addrspace(2) %5, align 4, !tbaa !38
  br i1 %9, label %13, label %15

13:                                               ; preds = %6
  %14 = tail call fast fastcc <4 x float> @_Z21narrow_blur_27_sampleIDv4_fLb1EES0_N5metal9texture2dIfLNS1_6accessE0ELNS1_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_fS6_NS1_7samplerE(ptr addrspace(1) %2, ptr addrspace(2) noundef %10, ptr addrspace(2) noundef %11, float noundef %12, <2 x float> noundef %1, ptr addrspace(2) %3) #4
  br label %17

15:                                               ; preds = %6
  %16 = tail call fast fastcc <4 x float> @_Z21narrow_blur_27_sampleIDv4_fLb0EES0_N5metal9texture2dIfLNS1_6accessE0ELNS1_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_fS6_NS1_7samplerE(ptr addrspace(1) %2, ptr addrspace(2) noundef %10, ptr addrspace(2) noundef %11, float noundef %12, <2 x float> noundef %1, ptr addrspace(2) %3) #4
  br label %17

17:                                               ; preds = %15, %13
  %18 = phi <4 x float> [ %14, %13 ], [ %16, %15 ]
  ret <4 x float> %18
}

; Function Attrs: convergent inlinehint mustprogress nounwind
define internal fastcc <4 x float> @_Z21narrow_blur_27_sampleIDv4_fLb0EES0_N5metal9texture2dIfLNS1_6accessE0ELNS1_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_fS6_NS1_7samplerE(ptr addrspace(1) %0, ptr addrspace(2) noundef %1, ptr addrspace(2) noundef %2, float noundef %3, <2 x float> noundef %4, ptr addrspace(2) %5) unnamed_addr #1 {
  %7 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 6
  %8 = load <2 x float>, ptr addrspace(2) %7, align 8, !tbaa !38
  %9 = fsub fast <2 x float> %4, %8
  %10 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %9, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %11 = extractvalue { <4 x float>, i8 } %10, 0
  %12 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 5
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !38
  %14 = fsub fast <2 x float> %4, %13
  %15 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %14, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %16 = extractvalue { <4 x float>, i8 } %15, 0
  %17 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 4
  %18 = load <2 x float>, ptr addrspace(2) %17, align 8, !tbaa !38
  %19 = fsub fast <2 x float> %4, %18
  %20 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %21 = extractvalue { <4 x float>, i8 } %20, 0
  %22 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 3
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !38
  %24 = fsub fast <2 x float> %4, %23
  %25 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %24, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %26 = extractvalue { <4 x float>, i8 } %25, 0
  %27 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 2
  %28 = load <2 x float>, ptr addrspace(2) %27, align 8, !tbaa !38
  %29 = fsub fast <2 x float> %4, %28
  %30 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %29, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %31 = extractvalue { <4 x float>, i8 } %30, 0
  %32 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 1
  %33 = load <2 x float>, ptr addrspace(2) %32, align 8, !tbaa !38
  %34 = fsub fast <2 x float> %4, %33
  %35 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %34, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %36 = extractvalue { <4 x float>, i8 } %35, 0
  %37 = load <2 x float>, ptr addrspace(2) %1, align 8, !tbaa !38
  %38 = fsub fast <2 x float> %4, %37
  %39 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %38, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %40 = extractvalue { <4 x float>, i8 } %39, 0
  %41 = fadd fast <2 x float> %37, %4
  %42 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %43 = extractvalue { <4 x float>, i8 } %42, 0
  %44 = fadd fast <2 x float> %33, %4
  %45 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %46 = extractvalue { <4 x float>, i8 } %45, 0
  %47 = fadd fast <2 x float> %28, %4
  %48 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %47, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %49 = extractvalue { <4 x float>, i8 } %48, 0
  %50 = fadd fast <2 x float> %23, %4
  %51 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %50, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %52 = extractvalue { <4 x float>, i8 } %51, 0
  %53 = fadd fast <2 x float> %18, %4
  %54 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %53, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %55 = extractvalue { <4 x float>, i8 } %54, 0
  %56 = fadd fast <2 x float> %13, %4
  %57 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %56, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %58 = extractvalue { <4 x float>, i8 } %57, 0
  %59 = fadd fast <2 x float> %8, %4
  %60 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %61 = extractvalue { <4 x float>, i8 } %60, 0
  %62 = load <4 x float>, ptr addrspace(2) %2, align 16
  %63 = shufflevector <4 x float> %62, <4 x float> poison, <4 x i32> zeroinitializer
  %64 = fadd fast <4 x float> %43, %40
  %65 = fmul fast <4 x float> %63, %64
  %66 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %67 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %68 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %69 = getelementptr inbounds <4 x float>, ptr addrspace(2) %2, i64 1
  %70 = load <4 x float>, ptr addrspace(2) %69, align 16
  %71 = shufflevector <4 x float> %70, <4 x float> poison, <4 x i32> zeroinitializer
  %72 = shufflevector <4 x float> %70, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %73 = shufflevector <4 x float> %70, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %74 = fadd fast <4 x float> %61, %11
  %75 = fmul fast <4 x float> %73, %74
  %76 = fadd fast <4 x float> %58, %16
  %77 = fmul fast <4 x float> %72, %76
  %78 = fadd fast <4 x float> %55, %21
  %79 = fmul fast <4 x float> %71, %78
  %80 = fadd fast <4 x float> %52, %26
  %81 = fmul fast <4 x float> %68, %80
  %82 = fadd fast <4 x float> %49, %31
  %83 = fmul fast <4 x float> %67, %82
  %84 = fadd fast <4 x float> %46, %36
  %85 = fmul fast <4 x float> %66, %84
  %86 = fadd fast <4 x float> %81, %65
  %87 = fadd fast <4 x float> %86, %83
  %88 = fadd fast <4 x float> %87, %85
  %89 = fadd fast <4 x float> %88, %75
  %90 = fadd fast <4 x float> %89, %77
  %91 = fadd fast <4 x float> %90, %79
  %92 = insertelement <3 x float> poison, float %3, i64 0
  %93 = shufflevector <3 x float> %92, <3 x float> poison, <3 x i32> zeroinitializer
  %94 = shufflevector <4 x float> %91, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %95 = fmul fast <3 x float> %94, %93
  %96 = shufflevector <3 x float> %95, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %97 = shufflevector <4 x float> %96, <4 x float> %91, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %97
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: convergent inlinehint mustprogress nounwind
define internal fastcc <4 x float> @_Z21narrow_blur_27_sampleIDv4_fLb1EES0_N5metal9texture2dIfLNS1_6accessE0ELNS1_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_fS6_NS1_7samplerE(ptr addrspace(1) %0, ptr addrspace(2) noundef %1, ptr addrspace(2) noundef %2, float noundef %3, <2 x float> noundef %4, ptr addrspace(2) %5) unnamed_addr #1 {
  %7 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 6
  %8 = load <2 x float>, ptr addrspace(2) %7, align 8, !tbaa !38
  %9 = fsub fast <2 x float> %4, %8
  %10 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %9, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %11 = extractvalue { <4 x float>, i8 } %10, 0
  %12 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 5
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !38
  %14 = fsub fast <2 x float> %4, %13
  %15 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %14, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %16 = extractvalue { <4 x float>, i8 } %15, 0
  %17 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 4
  %18 = load <2 x float>, ptr addrspace(2) %17, align 8, !tbaa !38
  %19 = fsub fast <2 x float> %4, %18
  %20 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %21 = extractvalue { <4 x float>, i8 } %20, 0
  %22 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 3
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !38
  %24 = fsub fast <2 x float> %4, %23
  %25 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %24, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %26 = extractvalue { <4 x float>, i8 } %25, 0
  %27 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 2
  %28 = load <2 x float>, ptr addrspace(2) %27, align 8, !tbaa !38
  %29 = fsub fast <2 x float> %4, %28
  %30 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %29, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %31 = extractvalue { <4 x float>, i8 } %30, 0
  %32 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 1
  %33 = load <2 x float>, ptr addrspace(2) %32, align 8, !tbaa !38
  %34 = fsub fast <2 x float> %4, %33
  %35 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %34, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %36 = extractvalue { <4 x float>, i8 } %35, 0
  %37 = load <2 x float>, ptr addrspace(2) %1, align 8, !tbaa !38
  %38 = fsub fast <2 x float> %4, %37
  %39 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %38, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %40 = extractvalue { <4 x float>, i8 } %39, 0
  %41 = fadd fast <2 x float> %37, %4
  %42 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %43 = extractvalue { <4 x float>, i8 } %42, 0
  %44 = fadd fast <2 x float> %33, %4
  %45 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %46 = extractvalue { <4 x float>, i8 } %45, 0
  %47 = fadd fast <2 x float> %28, %4
  %48 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %47, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %49 = extractvalue { <4 x float>, i8 } %48, 0
  %50 = fadd fast <2 x float> %23, %4
  %51 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %50, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %52 = extractvalue { <4 x float>, i8 } %51, 0
  %53 = fadd fast <2 x float> %18, %4
  %54 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %53, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %55 = extractvalue { <4 x float>, i8 } %54, 0
  %56 = fadd fast <2 x float> %13, %4
  %57 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %56, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %58 = extractvalue { <4 x float>, i8 } %57, 0
  %59 = fadd fast <2 x float> %8, %4
  %60 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %61 = extractvalue { <4 x float>, i8 } %60, 0
  %62 = load <4 x float>, ptr addrspace(2) %2, align 16
  %63 = shufflevector <4 x float> %62, <4 x float> poison, <4 x i32> zeroinitializer
  %64 = fadd fast <4 x float> %43, %40
  %65 = fmul fast <4 x float> %63, %64
  %66 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %67 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %68 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %69 = getelementptr inbounds <4 x float>, ptr addrspace(2) %2, i64 1
  %70 = load <4 x float>, ptr addrspace(2) %69, align 16
  %71 = shufflevector <4 x float> %70, <4 x float> poison, <4 x i32> zeroinitializer
  %72 = shufflevector <4 x float> %70, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %73 = shufflevector <4 x float> %70, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %74 = fadd fast <4 x float> %61, %11
  %75 = fmul fast <4 x float> %73, %74
  %76 = fadd fast <4 x float> %58, %16
  %77 = fmul fast <4 x float> %72, %76
  %78 = fadd fast <4 x float> %55, %21
  %79 = fmul fast <4 x float> %71, %78
  %80 = fadd fast <4 x float> %52, %26
  %81 = fmul fast <4 x float> %68, %80
  %82 = fadd fast <4 x float> %49, %31
  %83 = fmul fast <4 x float> %67, %82
  %84 = fadd fast <4 x float> %46, %36
  %85 = fmul fast <4 x float> %66, %84
  %86 = fadd fast <4 x float> %81, %65
  %87 = fadd fast <4 x float> %86, %83
  %88 = fadd fast <4 x float> %87, %85
  %89 = fadd fast <4 x float> %88, %75
  %90 = fadd fast <4 x float> %89, %77
  %91 = fadd fast <4 x float> %90, %79
  %92 = extractelement <4 x float> %91, i64 3
  %93 = tail call fast float @air.fast_fmax.f32(float 0x3F50624DE0000000, float %92) #6
  %94 = insertelement <4 x float> poison, float %93, i64 0
  %95 = shufflevector <4 x float> %94, <4 x float> poison, <4 x i32> zeroinitializer
  %96 = fdiv fast <4 x float> %91, %95
  %97 = insertelement <3 x float> poison, float %3, i64 0
  %98 = shufflevector <3 x float> %97, <3 x float> poison, <3 x i32> zeroinitializer
  %99 = shufflevector <4 x float> %96, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %100 = fmul fast <3 x float> %99, %98
  %101 = shufflevector <3 x float> %100, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %102 = shufflevector <4 x float> %101, <4 x float> %96, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %102
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #3

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent inlinehint mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { convergent nobuiltin "no-builtins" }
attributes #5 = { convergent nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }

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
!15 = !{ptr @narrow_blur_27_frag_lpf, !16, !18}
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
!33 = distinct !{!33, !"air-alias-scopes(narrow_blur_27_frag_lpf)"}
!34 = !{!35, !36, !37}
!35 = distinct !{!35, !33, !"air-alias-scope-textures"}
!36 = distinct !{!36, !33, !"air-alias-scope-samplers"}
!37 = distinct !{!37, !33, !"air-alias-scope-arg(5)"}
!38 = !{!30, !30, i64 0}
