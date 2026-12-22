source_filename = "glass_foreground_lph"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassForegroundUniforms.39.699 = type { <4 x float>, float, float, float, float, float, float, <2 x float>, float, float, float, float, <2 x float>, [8 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x half> @glass_foreground_lph(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %5, ptr addrspace(2) noundef readonly align 2 captures(none) dereferenceable(2) "air-buffer-no-alias" %6) local_unnamed_addr #0 {
  %8 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %2, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #6
  %9 = extractvalue { <4 x half>, i8 } %8, 0
  %10 = tail call fast fastcc <4 x half> @_Z21glass_foreground_baseDv2_fDv4_DhN5metal9texture2dIDhLNS1_6accessE0ELNS1_16memory_coherenceE0EvEERU11MTLconstantK23GlassForegroundUniformsRU11MTLconstantKDh(<2 x float> noundef %1, <4 x half> noundef %9, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(80) %5, ptr addrspace(2) noundef align 2 dereferenceable(2) %6) #7
  ret <4 x half> %10
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x half> @_Z21glass_foreground_baseDv2_fDv4_DhN5metal9texture2dIDhLNS1_6accessE0ELNS1_16memory_coherenceE0EvEERU11MTLconstantK23GlassForegroundUniformsRU11MTLconstantKDh(<2 x float> noundef %0, <4 x half> noundef %1, ptr addrspace(1) %2, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) %3, ptr addrspace(2) noundef readonly align 2 captures(none) dereferenceable(2) %4) unnamed_addr #1 {
  %6 = extractelement <4 x half> %1, i64 0
  %7 = fpext half %6 to float
  %8 = tail call fast float @air.fwidth.f32(float %7) #8
  %9 = extractelement <4 x half> %1, i64 3
  %10 = fpext half %9 to float
  %11 = fcmp fast olt float %10, 0x3F50624DE0000000
  br i1 %11, label %147, label %12

12:                                               ; preds = %5
  %13 = tail call fast float @air.fast_fmax.f32(float %8, float 0x3F1A36E2E0000000) #9
  %14 = fdiv fast float %7, %13
  %15 = fsub fast float 5.000000e-01, %14
  %16 = tail call fast float @air.fast_saturate.f32(float %15) #9
  %17 = fmul fast float %16, %10
  %18 = fneg fast float %7
  %19 = shufflevector <4 x half> %1, <4 x half> poison, <2 x i32> <i32 1, i32 2>
  %20 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %19) #9
  %21 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 0
  %22 = load <4 x float>, ptr addrspace(2) %21, align 16
  %23 = shufflevector <4 x float> %22, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %24 = shufflevector <4 x float> %22, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %25 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 12
  %26 = load <2 x float>, ptr addrspace(2) %25, align 16
  %27 = tail call fast float @air.dot.v2f32(<2 x float> %23, <2 x float> %26) #9
  %28 = insertelement <2 x float> undef, float %27, i64 0
  %29 = extractelement <4 x float> %22, i64 1
  %30 = extractelement <2 x float> %26, i64 0
  %31 = fmul fast float %30, %29
  %32 = extractelement <4 x float> %22, i64 0
  %33 = extractelement <2 x float> %26, i64 1
  %34 = fmul fast float %33, %32
  %35 = fsub fast float %31, %34
  %36 = insertelement <2 x float> %28, float %35, i64 1
  %37 = tail call fast float @air.dot.v2f32(<2 x float> %24, <2 x float> %26) #9
  %38 = insertelement <2 x float> undef, float %37, i64 0
  %39 = extractelement <4 x float> %22, i64 3
  %40 = fmul fast float %30, %39
  %41 = extractelement <4 x float> %22, i64 2
  %42 = fmul fast float %33, %41
  %43 = fsub fast float %40, %42
  %44 = insertelement <2 x float> %38, float %43, i64 1
  %45 = tail call fast float @air.dot.v2f32(<2 x float> %36, <2 x float> %20) #9
  %46 = insertelement <2 x float> undef, float %45, i64 0
  %47 = tail call fast float @air.dot.v2f32(<2 x float> %44, <2 x float> %20) #9
  %48 = insertelement <2 x float> %46, float %47, i64 1
  %49 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 1
  %50 = load float, ptr addrspace(2) %49, align 16, !tbaa !29
  %51 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 2
  %52 = load float, ptr addrspace(2) %51, align 4, !tbaa !34
  %53 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 3
  %54 = load float, ptr addrspace(2) %53, align 8, !tbaa !35
  %55 = fsub fast float %18, %54
  %56 = fptrunc float %55 to half
  %57 = fptrunc float %52 to half
  %58 = fptrunc float %50 to half
  %59 = fmul fast half %56, %57
  %60 = tail call fast half @air.saturate.f16(half %59) #9
  %61 = fsub fast half 0xH4000, %60
  %62 = fmul fast half %61, %60
  %63 = tail call fast half @air.sqrt.f16(half %62) #9
  %64 = tail call fast half @air.saturate.f16(half %63) #9
  %65 = fmul fast half %64, %58
  %66 = fsub fast half %58, %65
  %67 = fpext half %66 to float
  %68 = insertelement <2 x float> poison, float %67, i64 0
  %69 = shufflevector <2 x float> %68, <2 x float> poison, <2 x i32> zeroinitializer
  %70 = fmul fast <2 x float> %69, %48
  %71 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 7
  %72 = load <2 x float>, ptr addrspace(2) %71, align 8
  %73 = tail call fast float @air.dot.v2f32(<2 x float> %23, <2 x float> %72) #9
  %74 = insertelement <2 x float> undef, float %73, i64 0
  %75 = extractelement <2 x float> %72, i64 0
  %76 = fmul fast float %75, %29
  %77 = extractelement <2 x float> %72, i64 1
  %78 = fmul fast float %77, %32
  %79 = fsub fast float %76, %78
  %80 = insertelement <2 x float> %74, float %79, i64 1
  %81 = tail call fast float @air.dot.v2f32(<2 x float> %24, <2 x float> %72) #9
  %82 = insertelement <2 x float> undef, float %81, i64 0
  %83 = fmul fast float %75, %39
  %84 = fmul fast float %77, %41
  %85 = fsub fast float %83, %84
  %86 = insertelement <2 x float> %82, float %85, i64 1
  %87 = tail call fast float @air.dot.v2f32(<2 x float> %80, <2 x float> %20) #9
  %88 = insertelement <2 x float> undef, float %87, i64 1
  %89 = tail call fast float @air.dot.v2f32(<2 x float> %86, <2 x float> %20) #9
  %90 = insertelement <2 x float> %88, float %89, i64 0
  %91 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 4
  %92 = load float, ptr addrspace(2) %91, align 4, !tbaa !36
  %93 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 5
  %94 = load float, ptr addrspace(2) %93, align 16, !tbaa !37
  %95 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 6
  %96 = load float, ptr addrspace(2) %95, align 4, !tbaa !38
  %97 = fsub fast float %18, %96
  %98 = fptrunc float %97 to half
  %99 = fptrunc float %94 to half
  %100 = fptrunc float %92 to half
  %101 = fmul fast half %98, %99
  %102 = tail call fast half @air.saturate.f16(half %101) #9
  %103 = fsub fast half 0xH4000, %102
  %104 = fmul fast half %103, %102
  %105 = tail call fast half @air.sqrt.f16(half %104) #9
  %106 = tail call fast half @air.saturate.f16(half %105) #9
  %107 = fmul fast half %106, %100
  %108 = fsub fast half %100, %107
  %109 = fpext half %108 to float
  %110 = insertelement <2 x float> poison, float %109, i64 0
  %111 = shufflevector <2 x float> %110, <2 x float> poison, <2 x i32> zeroinitializer
  %112 = fmul fast <2 x float> %111, %90
  %113 = fadd fast <2 x float> %70, %0
  %114 = tail call fast fastcc <4 x half> @_Z16aberrate_textureN5metal9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_bbDhDv2_Dh(ptr addrspace(1) %2, <2 x float> noundef %113, <2 x float> noundef %112, i1 noundef zeroext false, i1 noundef zeroext false, half noundef 0xH0000, <2 x half> noundef zeroinitializer) #7
  %115 = extractelement <4 x half> %114, i64 3
  %116 = fpext half %115 to float
  %117 = fmul fast float %17, %116
  %118 = fptrunc float %117 to half
  %119 = load half, ptr addrspace(2) %4, align 2, !tbaa !39
  %120 = fmul fast half %119, %118
  %121 = insertelement <3 x half> poison, half %120, i64 0
  %122 = shufflevector <3 x half> %121, <3 x half> poison, <3 x i32> zeroinitializer
  %123 = shufflevector <4 x half> %114, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %124 = fmul fast <3 x half> %122, %123
  %125 = shufflevector <3 x half> %124, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %126 = insertelement <4 x half> %125, half %118, i64 3
  %127 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 10
  %128 = load float, ptr addrspace(2) %127, align 8, !tbaa !41
  %129 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 11
  %130 = load float, ptr addrspace(2) %129, align 4, !tbaa !42
  %131 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 8
  %132 = load float, ptr addrspace(2) %131, align 16, !tbaa !43
  %133 = getelementptr inbounds %struct.GlassForegroundUniforms.39.699, ptr addrspace(2) %3, i64 0, i32 9
  %134 = load float, ptr addrspace(2) %133, align 4, !tbaa !44
  %135 = fsub fast float %134, %132
  %136 = fdiv fast float 1.000000e+00, %135
  %137 = fneg fast float %132
  %138 = fdiv fast float %137, %135
  %139 = tail call fast float @air.fma.f32(float %7, float %136, float %138) #9
  %140 = tail call fast float @air.fast_saturate.f32(float %139) #9
  %141 = tail call fast float @air.mix.f32(float %128, float %130, float %140) #9
  %142 = fsub fast float 1.000000e+00, %141
  %143 = fptrunc float %142 to half
  %144 = insertelement <4 x half> poison, half %143, i64 0
  %145 = shufflevector <4 x half> %144, <4 x half> poison, <4 x i32> zeroinitializer
  %146 = fmul fast <4 x half> %145, %126
  br label %147

147:                                              ; preds = %12, %5
  %148 = phi <4 x half> [ %146, %12 ], [ zeroinitializer, %5 ]
  ret <4 x half> %148
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fma.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: convergent nofree nounwind memory(read)
define internal fastcc <4 x half> @_Z16aberrate_textureN5metal9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_bbDhDv2_Dh(ptr addrspace(1) %0, <2 x float> noundef %1, <2 x float> noundef %2, i1 noundef zeroext %3, i1 noundef zeroext %4, half noundef %5, <2 x half> noundef %6) unnamed_addr #3 {
  %8 = fcmp fast olt half %5, 0xH4000
  %9 = fpext half %5 to float
  %10 = fmul fast float %9, 5.000000e-01
  %11 = fadd fast float %10, 1.000000e+00
  %12 = fptrunc float %11 to half
  %13 = select i1 %8, half %12, half %5
  br label %14

14:                                               ; preds = %70, %7
  %15 = phi <4 x half> [ zeroinitializer, %7 ], [ %97, %70 ]
  %16 = phi float [ 1.000000e+00, %7 ], [ %98, %70 ]
  %17 = phi i32 [ 0, %7 ], [ %99, %70 ]
  %18 = insertelement <2 x float> poison, float %16, i64 0
  %19 = shufflevector <2 x float> %18, <2 x float> poison, <2 x i32> zeroinitializer
  %20 = fmul fast <2 x float> %19, %2
  %21 = fadd fast <2 x float> %20, %1
  br i1 %4, label %22, label %66

22:                                               ; preds = %14
  %23 = tail call fast half @air.log2.f16(half %13) #9
  %24 = tail call fast half @air.fmax.f16(half 0xH0000, half %23) #9
  %25 = fpext half %24 to float
  %26 = insertelement <2 x half> poison, half %24, i64 0
  %27 = shufflevector <2 x half> %26, <2 x half> poison, <2 x i32> zeroinitializer
  %28 = fmul fast <2 x half> %27, %6
  %29 = extractelement <2 x half> %28, i64 0
  %30 = fpext half %29 to float
  %31 = insertelement <2 x float> undef, float %30, i64 0
  %32 = extractelement <2 x half> %28, i64 1
  %33 = fpext half %32 to float
  %34 = insertelement <2 x float> %31, float %33, i64 1
  %35 = fadd fast <2 x float> %34, %21
  %36 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %35, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #6
  %37 = extractvalue { <4 x half>, i8 } %36, 0
  %38 = fneg fast half %32
  %39 = fpext half %38 to float
  %40 = insertelement <2 x float> %31, float %39, i64 1
  %41 = fadd fast <2 x float> %40, %21
  %42 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #6
  %43 = extractvalue { <4 x half>, i8 } %42, 0
  %44 = fadd fast <4 x half> %43, %37
  %45 = fneg fast half %29
  %46 = fpext half %45 to float
  %47 = insertelement <2 x float> undef, float %46, i64 0
  %48 = insertelement <2 x float> %47, float %33, i64 1
  %49 = fadd fast <2 x float> %48, %21
  %50 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %49, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #6
  %51 = extractvalue { <4 x half>, i8 } %50, 0
  %52 = fadd fast <4 x half> %44, %51
  %53 = insertelement <2 x float> %47, float %39, i64 1
  %54 = fadd fast <2 x float> %53, %21
  %55 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %54, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #6
  %56 = extractvalue { <4 x half>, i8 } %55, 0
  %57 = fadd fast <4 x half> %52, %56
  %58 = fmul fast <4 x half> %57, splat (half 0xH3400)
  %59 = shufflevector <4 x half> %58, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %60 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %59) #9
  %61 = fcmp fast olt <3 x half> %60, splat (half 0xH068E)
  %62 = select fast <3 x i1> %61, <3 x half> <half 0xH0000, half 0xH0000, half poison>, <3 x half> %59
  %63 = shufflevector <3 x half> %62, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %64 = shufflevector <4 x half> %63, <4 x half> %58, <4 x i32> <i32 0, i32 1, i32 poison, i32 7>
  %65 = shufflevector <4 x half> %64, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 3>
  br label %70

66:                                               ; preds = %14
  %67 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %21, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #6
  %68 = extractvalue { <4 x half>, i8 } %67, 0
  %69 = shufflevector <4 x half> %68, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 3>
  br label %70

70:                                               ; preds = %66, %22
  %71 = phi <3 x half> [ %65, %22 ], [ %69, %66 ]
  %72 = extractelement <3 x half> %71, i64 2
  %73 = tail call fast half @air.fmax.f16(half %72, half 0xH068E) #9
  %74 = insertelement <2 x half> poison, half %73, i64 0
  %75 = shufflevector <2 x half> %74, <2 x half> poison, <2 x i32> zeroinitializer
  %76 = shufflevector <3 x half> %71, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %77 = fdiv fast <2 x half> %76, %75
  %78 = extractelement <2 x half> %77, i64 0
  %79 = fpext half %78 to float
  %80 = fmul fast float %16, %79
  %81 = extractelement <4 x half> %15, i64 0
  %82 = fpext half %81 to float
  %83 = fadd fast float %80, %82
  %84 = fptrunc float %83 to half
  %85 = insertelement <4 x half> %15, half %84, i64 0
  %86 = extractelement <2 x half> %77, i64 1
  %87 = fpext half %86 to float
  %88 = fsub fast float 1.000000e+00, %16
  %89 = fmul fast float %88, %87
  %90 = extractelement <4 x half> %15, i64 1
  %91 = fpext half %90 to float
  %92 = fadd fast float %89, %91
  %93 = fptrunc float %92 to half
  %94 = insertelement <4 x half> %85, half %93, i64 1
  %95 = extractelement <4 x half> %15, i64 3
  %96 = fadd fast half %72, %95
  %97 = insertelement <4 x half> %94, half %96, i64 3
  %98 = fadd fast float %16, 0xBFD5555560000000
  %99 = add nuw nsw i32 %17, 1
  %100 = icmp eq i32 %99, 3
  br i1 %100, label %116, label %14, !llvm.loop !45

101:                                              ; preds = %172
  %102 = fpext half %198 to float
  %103 = fmul fast float %102, 0x3FC24924A0000000
  %104 = fptrunc float %103 to half
  %105 = shufflevector <4 x half> %196, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %106 = fmul fast <3 x half> %105, <half 0xH3800, half 0xH3555, half 0xH3800>
  %107 = shufflevector <3 x half> %106, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %108 = insertelement <4 x half> %107, half %104, i64 3
  %109 = insertelement <3 x half> poison, half %104, i64 0
  %110 = shufflevector <3 x half> %109, <3 x half> poison, <3 x i32> zeroinitializer
  %111 = shufflevector <4 x half> %108, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 3>
  %112 = fmul fast <3 x half> %111, %110
  %113 = shufflevector <3 x half> %112, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %114 = shufflevector <4 x half> %107, <4 x half> %113, <4 x i32> <i32 4, i32 5, i32 2, i32 6>
  %115 = select i1 %3, <4 x half> %114, <4 x half> %108
  ret <4 x half> %115

116:                                              ; preds = %172, %70
  %117 = phi <4 x half> [ %199, %172 ], [ %97, %70 ]
  %118 = phi float [ %200, %172 ], [ 0.000000e+00, %70 ]
  %119 = phi i32 [ %201, %172 ], [ 0, %70 ]
  %120 = insertelement <2 x float> poison, float %118, i64 0
  %121 = shufflevector <2 x float> %120, <2 x float> poison, <2 x i32> zeroinitializer
  %122 = fmul fast <2 x float> %121, %2
  %123 = fsub fast <2 x float> %1, %122
  br i1 %4, label %124, label %168

124:                                              ; preds = %116
  %125 = tail call fast half @air.log2.f16(half %13) #9
  %126 = tail call fast half @air.fmax.f16(half 0xH0000, half %125) #9
  %127 = fpext half %126 to float
  %128 = insertelement <2 x half> poison, half %126, i64 0
  %129 = shufflevector <2 x half> %128, <2 x half> poison, <2 x i32> zeroinitializer
  %130 = fmul fast <2 x half> %129, %6
  %131 = extractelement <2 x half> %130, i64 0
  %132 = fpext half %131 to float
  %133 = insertelement <2 x float> undef, float %132, i64 0
  %134 = extractelement <2 x half> %130, i64 1
  %135 = fpext half %134 to float
  %136 = insertelement <2 x float> %133, float %135, i64 1
  %137 = fadd fast <2 x float> %136, %123
  %138 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %137, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #6
  %139 = extractvalue { <4 x half>, i8 } %138, 0
  %140 = fneg fast half %134
  %141 = fpext half %140 to float
  %142 = insertelement <2 x float> %133, float %141, i64 1
  %143 = fadd fast <2 x float> %142, %123
  %144 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %143, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #6
  %145 = extractvalue { <4 x half>, i8 } %144, 0
  %146 = fadd fast <4 x half> %145, %139
  %147 = fneg fast half %131
  %148 = fpext half %147 to float
  %149 = insertelement <2 x float> undef, float %148, i64 0
  %150 = insertelement <2 x float> %149, float %135, i64 1
  %151 = fadd fast <2 x float> %150, %123
  %152 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %151, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #6
  %153 = extractvalue { <4 x half>, i8 } %152, 0
  %154 = fadd fast <4 x half> %146, %153
  %155 = insertelement <2 x float> %149, float %141, i64 1
  %156 = fadd fast <2 x float> %155, %123
  %157 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %156, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #6
  %158 = extractvalue { <4 x half>, i8 } %157, 0
  %159 = fadd fast <4 x half> %154, %158
  %160 = fmul fast <4 x half> %159, splat (half 0xH3400)
  %161 = shufflevector <4 x half> %160, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %162 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %161) #9
  %163 = fcmp fast olt <3 x half> %162, splat (half 0xH068E)
  %164 = select fast <3 x i1> %163, <3 x half> <half poison, half 0xH0000, half 0xH0000>, <3 x half> %161
  %165 = shufflevector <3 x half> %164, <3 x half> poison, <4 x i32> <i32 poison, i32 1, i32 2, i32 poison>
  %166 = shufflevector <4 x half> %165, <4 x half> %160, <4 x i32> <i32 poison, i32 1, i32 2, i32 7>
  %167 = shufflevector <4 x half> %166, <4 x half> poison, <3 x i32> <i32 1, i32 2, i32 3>
  br label %172

168:                                              ; preds = %116
  %169 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %123, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #6
  %170 = extractvalue { <4 x half>, i8 } %169, 0
  %171 = shufflevector <4 x half> %170, <4 x half> poison, <3 x i32> <i32 1, i32 2, i32 3>
  br label %172

172:                                              ; preds = %168, %124
  %173 = phi <3 x half> [ %167, %124 ], [ %171, %168 ]
  %174 = extractelement <3 x half> %173, i64 2
  %175 = tail call fast half @air.fmax.f16(half %174, half 0xH068E) #9
  %176 = insertelement <2 x half> poison, half %175, i64 0
  %177 = shufflevector <2 x half> %176, <2 x half> poison, <2 x i32> zeroinitializer
  %178 = shufflevector <3 x half> %173, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %179 = fdiv fast <2 x half> %178, %177
  %180 = extractelement <2 x half> %179, i64 0
  %181 = fpext half %180 to float
  %182 = fsub fast float 1.000000e+00, %118
  %183 = fmul fast float %182, %181
  %184 = extractelement <4 x half> %117, i64 1
  %185 = fpext half %184 to float
  %186 = fadd fast float %183, %185
  %187 = fptrunc float %186 to half
  %188 = insertelement <4 x half> %117, half %187, i64 1
  %189 = extractelement <2 x half> %179, i64 1
  %190 = fpext half %189 to float
  %191 = fmul fast float %118, %190
  %192 = extractelement <4 x half> %117, i64 2
  %193 = fpext half %192 to float
  %194 = fadd fast float %191, %193
  %195 = fptrunc float %194 to half
  %196 = insertelement <4 x half> %188, half %195, i64 2
  %197 = extractelement <4 x half> %117, i64 3
  %198 = fadd fast half %174, %197
  %199 = insertelement <4 x half> %196, half %198, i64 3
  %200 = fadd fast float %118, 0x3FD5555560000000
  %201 = add nuw nsw i32 %119, 1
  %202 = icmp eq i32 %201, 4
  br i1 %202, label %101, label %116, !llvm.loop !47
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fabs.v3f16(<3 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.log2.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sqrt.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nounwind willreturn
declare float @air.fwidth.f32(float) local_unnamed_addr #5

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent nofree nounwind memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { convergent mustprogress nounwind willreturn }
attributes #6 = { convergent nounwind willreturn memory(argmem: read) }
attributes #7 = { convergent nobuiltin "no-builtins" }
attributes #8 = { convergent nounwind willreturn }
attributes #9 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!27, !28}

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
!15 = !{ptr @glass_foreground_lph, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !26}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.fragment_input", !"generated(9texcoord1Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord1"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"source_texture"}
!23 = !{i32 4, !"air.texture", !"air.location_index", i32 4, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"sdf_texture"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"GlassForegroundUniforms", !"air.arg_name", !"u"}
!25 = !{i32 0, i32 16, i32 0, !"float4", !"displacement_mat", i32 16, i32 4, i32 0, !"float", !"refraction_amount", i32 20, i32 4, i32 0, !"float", !"inv_refraction_height", i32 24, i32 4, i32 0, !"float", !"refraction_offset", i32 28, i32 4, i32 0, !"float", !"aberration_amount", i32 32, i32 4, i32 0, !"float", !"inv_aberration_height", i32 36, i32 4, i32 0, !"float", !"aberration_offset", i32 40, i32 8, i32 0, !"float2", !"aberration_dir", i32 48, i32 4, i32 0, !"float", !"edge_start", i32 52, i32 4, i32 0, !"float", !"edge_end", i32 56, i32 4, i32 0, !"float", !"edge_opacity_start", i32 60, i32 4, i32 0, !"float", !"edge_opacity_end", i32 64, i32 8, i32 0, !"float2", !"refraction_dir"}
!26 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 2, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"half", !"air.arg_name", !"edr_scale"}
!27 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.4}
!28 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!29 = !{!30, !31, i64 16}
!30 = !{!"_ZTS23GlassForegroundUniforms", !31, i64 0, !31, i64 16, !31, i64 20, !31, i64 24, !31, i64 28, !31, i64 32, !31, i64 36, !31, i64 40, !31, i64 48, !31, i64 52, !31, i64 56, !31, i64 60, !31, i64 64}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !{!30, !31, i64 20}
!35 = !{!30, !31, i64 24}
!36 = !{!30, !31, i64 28}
!37 = !{!30, !31, i64 32}
!38 = !{!30, !31, i64 36}
!39 = !{!40, !40, i64 0}
!40 = !{!"half", !32, i64 0}
!41 = !{!30, !31, i64 56}
!42 = !{!30, !31, i64 60}
!43 = !{!30, !31, i64 48}
!44 = !{!30, !31, i64 52}
!45 = distinct !{!45, !46}
!46 = !{!"llvm.loop.mustprogress"}
!47 = distinct !{!47, !46}
