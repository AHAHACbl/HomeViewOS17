source_filename = "variable_blur_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.VariableBlurUniforms.14 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, [3 x float] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.5 = internal addrspace(2) constant [2 x i64] [i64 34901797601018002, i64 0], align 8
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @variable_blur_frag_lpf(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5, ptr addrspace(1) readonly captures(none) %6, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(64) "air-buffer-no-alias" %7, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %8) local_unnamed_addr #0 {
  %10 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 9
  %11 = load float, ptr addrspace(2) %10, align 4, !tbaa !32, !alias.scope !37, !noalias !40
  %12 = fcmp fast ogt float %11, 0.000000e+00
  br i1 %12, label %21, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 10
  %15 = load float, ptr addrspace(2) %14, align 4, !tbaa !44, !alias.scope !37, !noalias !40
  %16 = fcmp fast ogt float %15, 0.000000e+00
  br i1 %16, label %21, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 11
  %19 = load float, ptr addrspace(2) %18, align 4, !tbaa !45, !alias.scope !37, !noalias !40
  %20 = fcmp fast ogt float %19, 0.000000e+00
  br label %21

21:                                               ; preds = %17, %13, %9
  %22 = phi i1 [ true, %13 ], [ true, %9 ], [ %20, %17 ]
  br i1 %22, label %23, label %27

23:                                               ; preds = %21
  %24 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %2, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %25 = extractvalue { <4 x float>, i8 } %24, 0
  %26 = shufflevector <4 x float> %25, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  br label %31

27:                                               ; preds = %21
  %28 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %2, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %29 = extractvalue { <4 x float>, i8 } %28, 0
  %30 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 3, i32 3>
  br label %31

31:                                               ; preds = %27, %23
  %32 = phi fast <2 x float> [ %26, %23 ], [ %30, %27 ]
  %33 = tail call fast <2 x float> @air.fast_saturate.v2f32(<2 x float> %32) #6
  %34 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 0
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !46, !alias.scope !37, !noalias !40
  %36 = extractelement <2 x float> %33, i64 0
  %37 = fmul fast float %35, %36
  %38 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 12
  %39 = load float, ptr addrspace(2) %38, align 4, !tbaa !47, !alias.scope !37, !noalias !40
  %40 = fcmp fast une float %39, 0.000000e+00
  %41 = select i1 %40, i32 3, i32 2
  %42 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 4
  %43 = load float, ptr addrspace(2) %42, align 4, !tbaa !48, !alias.scope !37, !noalias !40
  %44 = insertelement <2 x float> undef, float %43, i64 0
  %45 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 5
  %46 = load float, ptr addrspace(2) %45, align 4, !tbaa !49, !alias.scope !37, !noalias !40
  %47 = insertelement <2 x float> %44, float %46, i64 1
  %48 = tail call fast fastcc <4 x float> @_Z27sample_variable_blur_mipmapN5metal9texture2dIfLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_fb19VariableBlurQuality(ptr addrspace(1) %3, <2 x float> noundef %1, <2 x float> noundef %47, float noundef %37, i1 noundef zeroext false, i32 noundef %41) #7
  %49 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 2
  %50 = load float, ptr addrspace(2) %49, align 4, !tbaa !50, !alias.scope !37, !noalias !40
  %51 = fcmp fast oeq float %50, 1.000000e+00
  br i1 %51, label %52, label %62

52:                                               ; preds = %31
  %53 = extractelement <4 x float> %48, i64 3
  %54 = tail call fast float @air.fast_fmax.f32(float 0x3F50624DE0000000, float %53) #6
  %55 = fdiv fast float 1.000000e+00, %54
  %56 = insertelement <3 x float> poison, float %55, i64 0
  %57 = shufflevector <3 x float> %56, <3 x float> poison, <3 x i32> zeroinitializer
  %58 = shufflevector <4 x float> %48, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %59 = fmul fast <3 x float> %57, %58
  %60 = shufflevector <3 x float> %59, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %61 = insertelement <4 x float> %60, float 1.000000e+00, i64 3
  br label %62

62:                                               ; preds = %52, %31
  %63 = phi <4 x float> [ %61, %52 ], [ %48, %31 ]
  br i1 %22, label %64, label %106

64:                                               ; preds = %62
  %65 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 8
  %66 = load float, ptr addrspace(2) %65, align 4, !tbaa !51, !alias.scope !37, !noalias !40
  %67 = select i1 %40, i32 3, i32 1
  %68 = tail call fast fastcc <4 x float> @_Z27sample_variable_blur_mipmapN5metal9texture2dIfLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_fb19VariableBlurQuality(ptr addrspace(1) %3, <2 x float> noundef %1, <2 x float> noundef %47, float noundef %66, i1 noundef zeroext true, i32 noundef %67) #7
  %69 = extractelement <4 x float> %63, i64 3
  %70 = tail call fast float @air.fast_fmax.f32(float %69, float 0x3EB0C6F7A0000000) #6
  %71 = insertelement <3 x float> poison, float %70, i64 0
  %72 = shufflevector <3 x float> %71, <3 x float> poison, <3 x i32> zeroinitializer
  %73 = shufflevector <4 x float> %63, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %74 = fdiv fast <3 x float> %73, %72
  %75 = shufflevector <4 x float> %68, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %76 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %74, <3 x float> %75) #6
  %77 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %74, <3 x float> %75) #6
  %78 = extractelement <2 x float> %33, i64 1
  %79 = fmul fast float %78, %11
  %80 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 10
  %81 = load float, ptr addrspace(2) %80, align 4, !tbaa !44, !alias.scope !37, !noalias !40
  %82 = fmul fast float %81, %78
  %83 = insertelement <3 x float> poison, float %79, i64 0
  %84 = shufflevector <3 x float> %83, <3 x float> poison, <3 x i32> zeroinitializer
  %85 = fmul fast <3 x float> %76, %84
  %86 = insertelement <3 x float> poison, float %82, i64 0
  %87 = shufflevector <3 x float> %86, <3 x float> poison, <3 x i32> zeroinitializer
  %88 = fmul fast <3 x float> %87, %77
  %89 = fadd fast <3 x float> %88, %85
  %90 = fadd fast float %79, %82
  %91 = fsub fast float 1.000000e+00, %90
  %92 = insertelement <3 x float> poison, float %91, i64 0
  %93 = shufflevector <3 x float> %92, <3 x float> poison, <3 x i32> zeroinitializer
  %94 = fmul fast <3 x float> %93, %74
  %95 = fadd fast <3 x float> %89, %94
  %96 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 11
  %97 = load float, ptr addrspace(2) %96, align 4, !tbaa !45, !alias.scope !37, !noalias !40
  %98 = fmul fast float %97, %78
  %99 = insertelement <3 x float> poison, float %98, i64 0
  %100 = shufflevector <3 x float> %99, <3 x float> poison, <3 x i32> zeroinitializer
  %101 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %95, <3 x float> %75, <3 x float> %100) #6
  %102 = shufflevector <4 x float> %63, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %103 = fmul fast <3 x float> %101, %102
  %104 = shufflevector <3 x float> %103, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %105 = shufflevector <4 x float> %104, <4 x float> %63, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %106

106:                                              ; preds = %64, %62
  %107 = phi <4 x float> [ %105, %64 ], [ %63, %62 ]
  %108 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 6
  %109 = load float, ptr addrspace(2) %108, align 4, !tbaa !52, !alias.scope !37, !noalias !40
  %110 = fmul fast float %109, %37
  %111 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 7
  %112 = load float, ptr addrspace(2) %111, align 4, !tbaa !53, !alias.scope !37, !noalias !40
  %113 = fadd fast float %110, %112
  %114 = tail call fast float @air.fast_saturate.f32(float %113) #6
  %115 = insertelement <4 x float> poison, float %114, i64 0
  %116 = shufflevector <4 x float> %115, <4 x float> poison, <4 x i32> zeroinitializer
  %117 = fmul fast <4 x float> %116, %107
  %118 = load float, ptr addrspace(2) %8, align 4, !tbaa !54, !alias.scope !55, !noalias !56
  %119 = insertelement <3 x float> poison, float %118, i64 0
  %120 = shufflevector <3 x float> %119, <3 x float> poison, <3 x i32> zeroinitializer
  %121 = shufflevector <4 x float> %117, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %122 = fmul fast <3 x float> %121, %120
  %123 = shufflevector <3 x float> %122, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %124 = shufflevector <4 x float> %123, <4 x float> %117, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %125 = getelementptr inbounds %struct.VariableBlurUniforms.14, ptr addrspace(2) %7, i64 0, i32 1
  %126 = load float, ptr addrspace(2) %125, align 4, !tbaa !57, !alias.scope !37, !noalias !40
  %127 = tail call i1 @air.convert.u.i1.f.f32(float %126) #6
  br i1 %127, label %128, label %144

128:                                              ; preds = %106
  %129 = shufflevector <4 x float> %0, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %130 = load float, ptr addrspace(2) %5, align 4, !tbaa !54, !alias.scope !58, !noalias !59
  %131 = fmul fast <2 x float> %129, splat (float 3.125000e-02)
  %132 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %6, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %131, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %133 = extractvalue { <4 x float>, i8 } %132, 0
  %134 = shufflevector <4 x float> %133, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %135 = fadd fast <3 x float> %134, splat (float -5.000000e-01)
  %136 = insertelement <3 x float> poison, float %130, i64 0
  %137 = shufflevector <3 x float> %136, <3 x float> poison, <3 x i32> zeroinitializer
  %138 = shufflevector <4 x float> %117, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %139 = fmul fast <3 x float> %137, %138
  %140 = fmul fast <3 x float> %139, %135
  %141 = fadd fast <3 x float> %140, %122
  %142 = shufflevector <3 x float> %141, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %143 = shufflevector <4 x float> %142, <4 x float> %124, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %144

144:                                              ; preds = %128, %106
  %145 = phi <4 x float> [ %143, %128 ], [ %124, %106 ]
  ret <4 x float> %145
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.convert.u.i1.f.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.mix.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmax.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmin.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

; Function Attrs: convergent inlinehint nounwind
define internal fastcc <4 x float> @_Z27sample_variable_blur_mipmapN5metal9texture2dIfLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_fb19VariableBlurQuality(ptr addrspace(1) %0, <2 x float> noundef %1, <2 x float> noundef %2, float noundef %3, i1 noundef zeroext %4, i32 noundef %5) unnamed_addr #3 {
  %7 = fcmp fast olt float %3, 2.000000e+00
  %8 = fmul fast float %3, 5.000000e-01
  %9 = fadd fast float %8, 1.000000e+00
  %10 = select i1 %7, float %9, float %3
  %11 = tail call fast float @air.fast_log2.f32(float %10) #6
  %12 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %11) #6
  %13 = insertelement <2 x float> poison, float %12, i64 0
  %14 = shufflevector <2 x float> %13, <2 x float> poison, <2 x i32> zeroinitializer
  %15 = fmul fast <2 x float> %14, %2
  switch i32 %5, label %222 [
    i32 3, label %16
    i32 2, label %179
    i32 1, label %204
    i32 0, label %219
  ]

16:                                               ; preds = %6
  %17 = fadd fast float %12, 0xBFBC28F5C0000000
  %18 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %17) #6
  %19 = tail call i32 @air.get_num_mip_levels_texture_2d(ptr addrspace(1) readonly captures(none) %0) #8
  %20 = add i32 %19, -1
  %21 = tail call i32 @air.convert.u.i32.f.f32(float %18) #6
  %22 = tail call i32 @air.min.u.i32(i32 %21, i32 %20) #6
  %23 = add i32 %22, 1
  %24 = tail call i32 @air.min.u.i32(i32 %23, i32 %20) #6
  %25 = icmp eq i32 %22, 0
  br i1 %25, label %26, label %29

26:                                               ; preds = %16
  %27 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 true, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %28 = extractvalue { <4 x float>, i8 } %27, 0
  br label %101

29:                                               ; preds = %16
  %30 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 %22) #8
  %31 = tail call fast float @air.convert.f.f32.u.i32(i32 %30) #6
  %32 = insertelement <2 x float> undef, float %31, i64 0
  %33 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 %22) #8
  %34 = tail call fast float @air.convert.f.f32.u.i32(i32 %33) #6
  %35 = insertelement <2 x float> %32, float %34, i64 1
  %36 = fmul fast <2 x float> %35, %1
  %37 = fadd fast <2 x float> %36, splat (float -5.000000e-01)
  %38 = tail call fast <2 x float> @air.fast_floor.v2f32(<2 x float> %37) #6
  %39 = fsub fast <2 x float> %37, %38
  %40 = fmul fast <2 x float> %39, %39
  %41 = fmul fast <2 x float> %40, %39
  %42 = fmul fast <2 x float> %39, splat (float 3.000000e+00)
  %43 = fmul fast <2 x float> %40, splat (float 3.000000e+00)
  %44 = fadd fast <2 x float> %43, splat (float 1.000000e+00)
  %45 = fadd fast <2 x float> %42, %41
  %46 = fsub fast <2 x float> %44, %45
  %47 = fmul fast <2 x float> %46, splat (float 0x3FC5555560000000)
  %48 = fmul fast <2 x float> %40, splat (float -6.000000e+00)
  %49 = fadd fast <2 x float> %48, splat (float 4.000000e+00)
  %50 = fmul fast <2 x float> %41, splat (float 3.000000e+00)
  %51 = fadd fast <2 x float> %49, %50
  %52 = fmul fast <2 x float> %51, splat (float 0x3FC5555560000000)
  %53 = fadd fast <2 x float> %44, %42
  %54 = fsub fast <2 x float> %53, %50
  %55 = fmul fast <2 x float> %54, splat (float 0x3FC5555560000000)
  %56 = fmul fast <2 x float> %41, splat (float 0x3FC5555560000000)
  %57 = fadd fast <2 x float> %47, %52
  %58 = fadd fast <2 x float> %55, %56
  %59 = fadd fast <2 x float> %38, splat (float -5.000000e-01)
  %60 = fdiv fast <2 x float> %52, %57
  %61 = fadd fast <2 x float> %59, %60
  %62 = fdiv fast <2 x float> %61, %35
  %63 = fadd fast <2 x float> %38, splat (float 1.500000e+00)
  %64 = fdiv fast <2 x float> %56, %58
  %65 = fadd fast <2 x float> %63, %64
  %66 = fdiv fast <2 x float> %65, %35
  %67 = tail call fast float @air.convert.f.f32.u.i32(i32 %22) #6
  %68 = extractelement <2 x float> %57, i64 0
  %69 = extractelement <2 x float> %57, i64 1
  %70 = fmul fast float %68, %69
  %71 = insertelement <4 x float> poison, float %70, i64 0
  %72 = shufflevector <4 x float> %71, <4 x float> poison, <4 x i32> zeroinitializer
  %73 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %62, i1 true, <2 x i32> zeroinitializer, i1 true, float %67, float 0.000000e+00, i32 0) #5
  %74 = extractvalue { <4 x float>, i8 } %73, 0
  %75 = fmul fast <4 x float> %72, %74
  %76 = extractelement <2 x float> %58, i64 0
  %77 = fmul fast float %76, %69
  %78 = insertelement <4 x float> poison, float %77, i64 0
  %79 = shufflevector <4 x float> %78, <4 x float> poison, <4 x i32> zeroinitializer
  %80 = shufflevector <2 x float> %66, <2 x float> %62, <2 x i32> <i32 0, i32 3>
  %81 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %80, i1 true, <2 x i32> zeroinitializer, i1 true, float %67, float 0.000000e+00, i32 0) #5
  %82 = extractvalue { <4 x float>, i8 } %81, 0
  %83 = fmul fast <4 x float> %79, %82
  %84 = extractelement <2 x float> %58, i64 1
  %85 = fmul fast float %84, %68
  %86 = insertelement <4 x float> poison, float %85, i64 0
  %87 = shufflevector <4 x float> %86, <4 x float> poison, <4 x i32> zeroinitializer
  %88 = shufflevector <2 x float> %62, <2 x float> %66, <2 x i32> <i32 0, i32 3>
  %89 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %88, i1 true, <2 x i32> zeroinitializer, i1 true, float %67, float 0.000000e+00, i32 0) #5
  %90 = extractvalue { <4 x float>, i8 } %89, 0
  %91 = fmul fast <4 x float> %87, %90
  %92 = fmul fast float %76, %84
  %93 = insertelement <4 x float> poison, float %92, i64 0
  %94 = shufflevector <4 x float> %93, <4 x float> poison, <4 x i32> zeroinitializer
  %95 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %66, i1 true, <2 x i32> zeroinitializer, i1 true, float %67, float 0.000000e+00, i32 0) #5
  %96 = extractvalue { <4 x float>, i8 } %95, 0
  %97 = fmul fast <4 x float> %94, %96
  %98 = fadd fast <4 x float> %97, %75
  %99 = fadd fast <4 x float> %98, %83
  %100 = fadd fast <4 x float> %99, %91
  br label %101

101:                                              ; preds = %29, %26
  %102 = phi fast <4 x float> [ %28, %26 ], [ %100, %29 ]
  %103 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 %24) #8
  %104 = tail call fast float @air.convert.f.f32.u.i32(i32 %103) #6
  %105 = insertelement <2 x float> undef, float %104, i64 0
  %106 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 %24) #8
  %107 = tail call fast float @air.convert.f.f32.u.i32(i32 %106) #6
  %108 = insertelement <2 x float> %105, float %107, i64 1
  %109 = fmul fast <2 x float> %108, %1
  %110 = fadd fast <2 x float> %109, splat (float -5.000000e-01)
  %111 = tail call fast <2 x float> @air.fast_floor.v2f32(<2 x float> %110) #6
  %112 = fsub fast <2 x float> %110, %111
  %113 = fmul fast <2 x float> %112, %112
  %114 = fmul fast <2 x float> %113, %112
  %115 = fmul fast <2 x float> %112, splat (float 3.000000e+00)
  %116 = fmul fast <2 x float> %113, splat (float 3.000000e+00)
  %117 = fadd fast <2 x float> %116, splat (float 1.000000e+00)
  %118 = fadd fast <2 x float> %115, %114
  %119 = fsub fast <2 x float> %117, %118
  %120 = fmul fast <2 x float> %119, splat (float 0x3FC5555560000000)
  %121 = fmul fast <2 x float> %113, splat (float -6.000000e+00)
  %122 = fadd fast <2 x float> %121, splat (float 4.000000e+00)
  %123 = fmul fast <2 x float> %114, splat (float 3.000000e+00)
  %124 = fadd fast <2 x float> %122, %123
  %125 = fmul fast <2 x float> %124, splat (float 0x3FC5555560000000)
  %126 = fadd fast <2 x float> %117, %115
  %127 = fsub fast <2 x float> %126, %123
  %128 = fmul fast <2 x float> %127, splat (float 0x3FC5555560000000)
  %129 = fmul fast <2 x float> %114, splat (float 0x3FC5555560000000)
  %130 = fadd fast <2 x float> %120, %125
  %131 = fadd fast <2 x float> %128, %129
  %132 = fadd fast <2 x float> %111, splat (float -5.000000e-01)
  %133 = fdiv fast <2 x float> %125, %130
  %134 = fadd fast <2 x float> %132, %133
  %135 = fdiv fast <2 x float> %134, %108
  %136 = fadd fast <2 x float> %111, splat (float 1.500000e+00)
  %137 = fdiv fast <2 x float> %129, %131
  %138 = fadd fast <2 x float> %136, %137
  %139 = fdiv fast <2 x float> %138, %108
  %140 = tail call fast float @air.convert.f.f32.u.i32(i32 %24) #6
  %141 = extractelement <2 x float> %130, i64 0
  %142 = extractelement <2 x float> %130, i64 1
  %143 = fmul fast float %141, %142
  %144 = insertelement <4 x float> poison, float %143, i64 0
  %145 = shufflevector <4 x float> %144, <4 x float> poison, <4 x i32> zeroinitializer
  %146 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %135, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #5
  %147 = extractvalue { <4 x float>, i8 } %146, 0
  %148 = fmul fast <4 x float> %145, %147
  %149 = extractelement <2 x float> %131, i64 0
  %150 = fmul fast float %149, %142
  %151 = insertelement <4 x float> poison, float %150, i64 0
  %152 = shufflevector <4 x float> %151, <4 x float> poison, <4 x i32> zeroinitializer
  %153 = shufflevector <2 x float> %139, <2 x float> %135, <2 x i32> <i32 0, i32 3>
  %154 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %153, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #5
  %155 = extractvalue { <4 x float>, i8 } %154, 0
  %156 = fmul fast <4 x float> %152, %155
  %157 = extractelement <2 x float> %131, i64 1
  %158 = fmul fast float %157, %141
  %159 = insertelement <4 x float> poison, float %158, i64 0
  %160 = shufflevector <4 x float> %159, <4 x float> poison, <4 x i32> zeroinitializer
  %161 = shufflevector <2 x float> %135, <2 x float> %139, <2 x i32> <i32 0, i32 3>
  %162 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %161, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #5
  %163 = extractvalue { <4 x float>, i8 } %162, 0
  %164 = fmul fast <4 x float> %160, %163
  %165 = fmul fast float %149, %157
  %166 = insertelement <4 x float> poison, float %165, i64 0
  %167 = shufflevector <4 x float> %166, <4 x float> poison, <4 x i32> zeroinitializer
  %168 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %139, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #5
  %169 = extractvalue { <4 x float>, i8 } %168, 0
  %170 = fmul fast <4 x float> %167, %169
  %171 = fadd fast <4 x float> %170, %148
  %172 = fadd fast <4 x float> %171, %156
  %173 = fadd fast <4 x float> %172, %164
  %174 = tail call fast float @air.fast_floor.f32(float %18) #6
  %175 = fsub fast float %18, %174
  %176 = insertelement <4 x float> poison, float %175, i64 0
  %177 = shufflevector <4 x float> %176, <4 x float> poison, <4 x i32> zeroinitializer
  %178 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %102, <4 x float> %173, <4 x float> %177) #6
  br label %222

179:                                              ; preds = %6
  %180 = extractelement <2 x float> %15, i64 0
  %181 = extractelement <2 x float> %15, i64 1
  %182 = fadd fast <2 x float> %15, %1
  %183 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %182, i1 true, <2 x i32> zeroinitializer, i1 true, float %12, float 0.000000e+00, i32 0) #5
  %184 = extractvalue { <4 x float>, i8 } %183, 0
  %185 = fneg fast float %181
  %186 = insertelement <2 x float> %15, float %185, i64 1
  %187 = fadd fast <2 x float> %186, %1
  %188 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %187, i1 true, <2 x i32> zeroinitializer, i1 true, float %12, float 0.000000e+00, i32 0) #5
  %189 = extractvalue { <4 x float>, i8 } %188, 0
  %190 = fadd fast <4 x float> %189, %184
  %191 = fneg fast float %180
  %192 = insertelement <2 x float> undef, float %191, i64 0
  %193 = insertelement <2 x float> %15, float %191, i64 0
  %194 = fadd fast <2 x float> %193, %1
  %195 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %194, i1 true, <2 x i32> zeroinitializer, i1 true, float %12, float 0.000000e+00, i32 0) #5
  %196 = extractvalue { <4 x float>, i8 } %195, 0
  %197 = fadd fast <4 x float> %190, %196
  %198 = insertelement <2 x float> %192, float %185, i64 1
  %199 = fadd fast <2 x float> %198, %1
  %200 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %199, i1 true, <2 x i32> zeroinitializer, i1 true, float %12, float 0.000000e+00, i32 0) #5
  %201 = extractvalue { <4 x float>, i8 } %200, 0
  %202 = fadd fast <4 x float> %197, %201
  %203 = fmul fast <4 x float> %202, splat (float 2.500000e-01)
  br label %222

204:                                              ; preds = %6
  %205 = extractelement <2 x float> %15, i64 0
  %206 = extractelement <2 x float> %15, i64 1
  %207 = fadd fast <2 x float> %15, %1
  %208 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %207, i1 true, <2 x i32> zeroinitializer, i1 true, float %12, float 0.000000e+00, i32 0) #5
  %209 = extractvalue { <4 x float>, i8 } %208, 0
  %210 = fneg fast float %205
  %211 = insertelement <2 x float> undef, float %210, i64 0
  %212 = fneg fast float %206
  %213 = insertelement <2 x float> %211, float %212, i64 1
  %214 = fadd fast <2 x float> %213, %1
  %215 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %214, i1 true, <2 x i32> zeroinitializer, i1 true, float %12, float 0.000000e+00, i32 0) #5
  %216 = extractvalue { <4 x float>, i8 } %215, 0
  %217 = fadd fast <4 x float> %216, %209
  %218 = fmul fast <4 x float> %217, splat (float 5.000000e-01)
  br label %222

219:                                              ; preds = %6
  %220 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 true, float %12, float 0.000000e+00, i32 0) #5
  %221 = extractvalue { <4 x float>, i8 } %220, 0
  br label %222

222:                                              ; preds = %219, %204, %179, %101, %6
  %223 = phi <4 x float> [ zeroinitializer, %6 ], [ %221, %219 ], [ %218, %204 ], [ %203, %179 ], [ %178, %101 ]
  br i1 %4, label %224, label %233

224:                                              ; preds = %222
  %225 = extractelement <4 x float> %223, i64 3
  %226 = tail call fast float @air.fast_fmax.f32(float %225, float 0x3EB0C6F7A0000000) #6
  %227 = insertelement <3 x float> poison, float %226, i64 0
  %228 = shufflevector <3 x float> %227, <3 x float> poison, <3 x i32> zeroinitializer
  %229 = shufflevector <4 x float> %223, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %230 = fdiv fast <3 x float> %229, %228
  %231 = shufflevector <3 x float> %230, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %232 = insertelement <4 x float> %231, float 1.000000e+00, i64 3
  br label %233

233:                                              ; preds = %224, %222
  %234 = phi <4 x float> [ %232, %224 ], [ %223, %222 ]
  %235 = shufflevector <4 x float> %234, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %236 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %235) #6
  %237 = fcmp fast olt <3 x float> %236, splat (float 0x3EB0C6F7A0000000)
  %238 = select reassoc nsz arcp contract afn <3 x i1> %237, <3 x float> zeroinitializer, <3 x float> %235
  %239 = shufflevector <3 x float> %238, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %240 = shufflevector <4 x float> %239, <4 x float> %234, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %240
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.mix.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_floor.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_floor.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.min.u.i32(i32, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.convert.u.i32.f.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_num_mip_levels_texture_2d(ptr addrspace(1) readonly captures(none)) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_log2.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_saturate.v2f32(<2 x float>) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent inlinehint nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { convergent nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { convergent nobuiltin "no-builtins" }
attributes #8 = { nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!29, !30, !31}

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
!15 = !{ptr @variable_blur_frag_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !28}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.fragment_input", !"generated(9texcoord1Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord1"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"source_texture"}
!23 = !{i32 4, !"air.texture", !"air.location_index", i32 4, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"mask_texture"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 5, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"noise_scale"}
!25 = !{i32 6, !"air.texture", !"air.location_index", i32 9, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"noise_texture"}
!26 = !{i32 7, !"air.buffer", !"air.buffer_size", i32 64, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !27, !"air.arg_type_size", i32 64, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"VariableBlurUniforms", !"air.arg_name", !"u"}
!27 = !{i32 0, i32 4, i32 0, !"float", !"max_blur", i32 4, i32 4, i32 0, !"float", !"noise", i32 8, i32 4, i32 0, !"float", !"divide", i32 12, i32 4, i32 0, !"float", !"offset", i32 16, i32 4, i32 0, !"float", !"dx", i32 20, i32 4, i32 0, !"float", !"dy", i32 24, i32 4, i32 0, !"float", !"fade_mul", i32 28, i32 4, i32 0, !"float", !"fade_add", i32 32, i32 4, i32 0, !"float", !"fill_radius", i32 36, i32 4, i32 0, !"float", !"fill_darken_opacity", i32 40, i32 4, i32 0, !"float", !"fill_lighten_opacity", i32 44, i32 4, i32 0, !"float", !"fill_normal_opacity", i32 48, i32 4, i32 0, !"float", !"high_quality", i32 52, i32 4, i32 3, !"float", !"reserved"}
!28 = !{i32 8, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"edr_scale"}
!29 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.5}
!30 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.4}
!31 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!32 = !{!33, !34, i64 36}
!33 = !{!"_ZTS20VariableBlurUniforms", !34, i64 0, !34, i64 4, !34, i64 8, !34, i64 12, !34, i64 16, !34, i64 20, !34, i64 24, !34, i64 28, !34, i64 32, !34, i64 36, !34, i64 40, !34, i64 44, !34, i64 48, !35, i64 52}
!34 = !{!"float", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !{!38}
!38 = distinct !{!38, !39, !"air-alias-scope-arg(7)"}
!39 = distinct !{!39, !"air-alias-scopes(variable_blur_frag_lpf)"}
!40 = !{!41, !42, !43}
!41 = distinct !{!41, !39, !"air-alias-scope-textures"}
!42 = distinct !{!42, !39, !"air-alias-scope-arg(5)"}
!43 = distinct !{!43, !39, !"air-alias-scope-arg(8)"}
!44 = !{!33, !34, i64 40}
!45 = !{!33, !34, i64 44}
!46 = !{!33, !34, i64 0}
!47 = !{!33, !34, i64 48}
!48 = !{!33, !34, i64 16}
!49 = !{!33, !34, i64 20}
!50 = !{!33, !34, i64 8}
!51 = !{!33, !34, i64 32}
!52 = !{!33, !34, i64 24}
!53 = !{!33, !34, i64 28}
!54 = !{!34, !34, i64 0}
!55 = !{!43}
!56 = !{!41, !42, !38}
!57 = !{!33, !34, i64 4}
!58 = !{!42}
!59 = !{!41, !38, !43}
