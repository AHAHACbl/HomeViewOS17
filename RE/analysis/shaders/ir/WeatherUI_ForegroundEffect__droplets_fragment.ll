source_filename = "droplets_fragment"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ForegroundEffectShaderParameters.2 = type { i32, <2 x float>, <2 x float>, <2 x float>, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x half> @droplets_fragment(<4 x float> %0, <2 x float> %1, <2 x float> %2, <2 x float> %3, <2 x half> %4, <2 x half> %5, <2 x half> %6, <2 x float> %7, <2 x float> %8, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %9, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(112) "air-buffer-no-alias" %10, ptr addrspace(1) readonly %11, ptr addrspace(1) readonly captures(none) %12) local_unnamed_addr #0 {
  %14 = extractelement <2 x float> %2, i64 1
  %15 = fsub fast float 1.000000e+00, %14
  %16 = insertelement <2 x float> %2, float %15, i64 1
  %17 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %12, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %16, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %18 = extractvalue { <4 x half>, i8 } %17, 0
  %19 = extractelement <4 x half> %18, i64 0
  %20 = fmul fast half %19, 0xH32CE
  %21 = extractelement <4 x half> %18, i64 1
  %22 = fmul fast half %21, 0xH39B9
  %23 = fadd fast half %20, %22
  %24 = extractelement <4 x half> %18, i64 2
  %25 = fmul fast half %24, 0xH2C9F
  %26 = fadd fast half %23, %25
  %27 = fsub fast half 0xH3C00, %26
  %28 = fmul fast half %27, %27
  %29 = fmul fast half %26, %26
  %30 = fmul fast half %28, 0xH3400
  %31 = fmul fast half %28, 0xH34CC
  %32 = fmul fast half %29, 0xH4000
  %33 = fmul fast half %29, 0xH3548
  %34 = fadd fast half %30, %32
  %35 = fmul fast half %34, %27
  %36 = fadd fast half %31, %33
  %37 = fmul fast half %36, %26
  %38 = fadd fast half %37, %35
  %39 = insertelement <4 x half> undef, half %38, i64 0
  %40 = shufflevector <4 x half> %39, <4 x half> poison, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %41 = shufflevector <4 x half> %40, <4 x half> %18, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %42 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %18, <4 x half> %41, <4 x half> splat (half 0xH3666)) #2
  %43 = shufflevector <4 x half> %42, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %44 = tail call fast half @air.dot.v3f16(<3 x half> %43, <3 x half> <half 0xH34C9, half 0xH38B2, half 0xH2F4C>) #2
  %45 = insertelement <4 x half> <half poison, half poison, half poison, half 0xH3C00>, half %44, i64 0
  %46 = insertelement <4 x half> %45, half %44, i64 1
  %47 = insertelement <4 x half> %46, half %44, i64 2
  %48 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %47, <4 x half> %42, <4 x half> splat (half 0xH4000)) #2
  %49 = tail call fast float @air.dot.v2f32(<2 x float> %1, <2 x float> <float 0x402BD8FC60000000, float 0x40373BA5E0000000>) #2
  %50 = tail call fast float @air.fast_sin.f32(float %49) #2
  %51 = fmul fast float %50, 0x40AB051740000000
  %52 = tail call fast float @air.fast_fract.f32(float %51) #2
  %53 = fptrunc float %52 to half
  %54 = tail call fast half @air.mix.f16(half 0xH9804, half 0xH1804, half %53) #2
  %55 = insertelement <4 x half> poison, half %54, i64 0
  %56 = shufflevector <4 x half> %55, <4 x half> poison, <4 x i32> zeroinitializer
  %57 = fadd fast <4 x half> %56, %48
  %58 = load float, ptr addrspace(2) %9, align 4, !tbaa !34, !alias.scope !38, !noalias !41
  %59 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.2, ptr addrspace(2) %10, i64 0, i32 0
  %60 = load i32, ptr addrspace(2) %59, align 8, !tbaa !44, !alias.scope !47, !noalias !48
  %61 = tail call fast float @air.convert.f.f32.s.i32(i32 %60) #2
  %62 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.2, ptr addrspace(2) %10, i64 0, i32 14
  %63 = load float, ptr addrspace(2) %62, align 8, !tbaa !49, !alias.scope !47, !noalias !48
  %64 = fptrunc float %63 to half
  %65 = tail call fast fastcc <4 x half> @_Z14RainDropsLayerDv2_fDv2_DhS_ffDhS_(<2 x float> noundef %8, <2 x half> noundef %4, <2 x float> noundef %7, float noundef %58, float noundef %61, half noundef %64, <2 x float> noundef <float 2.000000e+00, float 1.000000e+00>) #10
  %66 = fmul fast float %58, 0x3FE99999A0000000
  %67 = fadd fast float %61, 1.500000e+01
  %68 = tail call fast fastcc <4 x half> @_Z14RainDropsLayerDv2_fDv2_DhS_ffDhS_(<2 x float> noundef %8, <2 x half> noundef %4, <2 x float> noundef %7, float noundef %66, float noundef %67, half noundef %64, <2 x float> noundef <float 2.000000e+00, float 1.000000e+00>) #10
  %69 = extractelement <4 x half> %68, i64 2
  %70 = fsub fast half 0xH3C00, %69
  %71 = tail call fast half @air.saturate.f16(half %70) #2
  %72 = insertelement <4 x half> poison, half %71, i64 0
  %73 = shufflevector <4 x half> %72, <4 x half> poison, <4 x i32> zeroinitializer
  %74 = fmul fast <4 x half> %73, %65
  %75 = fadd fast <4 x half> %74, %68
  %76 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.2, ptr addrspace(2) %10, i64 0, i32 15
  %77 = load float, ptr addrspace(2) %76, align 4, !tbaa !50, !alias.scope !47, !noalias !48
  %78 = fmul fast float %77, %58
  %79 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %7) #2
  %80 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.2, ptr addrspace(2) %10, i64 0, i32 13
  %81 = load float, ptr addrspace(2) %80, align 4, !tbaa !51, !alias.scope !47, !noalias !48
  %82 = fptrunc float %81 to half
  %83 = tail call fast fastcc <4 x half> @_Z18RainDropsNotMovingDv2_DhfDhf(<2 x half> noundef %79, float noundef %78, half noundef %82, float noundef %61) #10
  %84 = fmul fast <2 x float> %7, splat (float 0x3FF3333340000000)
  %85 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %84) #2
  %86 = fadd fast float %61, 0x4035FBA5E0000000
  %87 = tail call fast fastcc <4 x half> @_Z18RainDropsNotMovingDv2_DhfDhf(<2 x half> noundef %85, float noundef %78, half noundef %82, float noundef %86) #10
  %88 = extractelement <4 x half> %87, i64 2
  %89 = fsub fast half 0xH3C00, %88
  %90 = insertelement <4 x half> poison, half %89, i64 0
  %91 = shufflevector <4 x half> %90, <4 x half> poison, <4 x i32> zeroinitializer
  %92 = fmul fast <4 x half> %91, %83
  %93 = fadd fast <4 x half> %92, %87
  %94 = extractelement <4 x half> %93, i64 2
  %95 = extractelement <4 x half> %75, i64 2
  %96 = fadd fast half %94, %95
  %97 = fcmp fast ogt half %96, 0xH0000
  br i1 %97, label %98, label %107

98:                                               ; preds = %13
  %99 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.2, ptr addrspace(2) %10, i64 0, i32 12
  %100 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.2, ptr addrspace(2) %10, i64 0, i32 11
  %101 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.2, ptr addrspace(2) %10, i64 0, i32 10
  %102 = insertelement <4 x half> %75, half %96, i64 2
  %103 = load float, ptr addrspace(2) %101, align 8, !tbaa.struct !52, !alias.scope !47, !noalias !48
  %104 = load float, ptr addrspace(2) %100, align 4, !tbaa.struct !53, !alias.scope !47, !noalias !48
  %105 = load float, ptr addrspace(2) %99, align 8, !tbaa.struct !54, !alias.scope !47, !noalias !48
  %106 = tail call fast fastcc <4 x half> @_Z27composit_droplets_over_blurDv4_DhS_S_DhDv2_f32ForegroundEffectShaderParametersN5metal7samplerENS2_9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEE(<4 x half> noundef %57, <4 x half> noundef %102, <4 x half> noundef %93, half noundef %96, <2 x float> noundef %2, i32 undef, <2 x float> undef, <2 x float> undef, <2 x float> undef, float undef, <2 x float> undef, float undef, float undef, float undef, float undef, float %103, float %104, float %105, float undef, float undef, float undef, float undef, float undef, float undef, float undef, float undef, float undef, ptr addrspace(2) @__air_sampler_state, ptr addrspace(1) %11) #10
  br label %107

107:                                              ; preds = %98, %13
  %108 = phi fast <4 x half> [ %106, %98 ], [ %57, %13 ]
  ret <4 x half> %108
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define internal fastcc <4 x half> @_Z27composit_droplets_over_blurDv4_DhS_S_DhDv2_f32ForegroundEffectShaderParametersN5metal7samplerENS2_9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEE(<4 x half> noundef %0, <4 x half> noundef %1, <4 x half> noundef %2, half noundef %3, <2 x float> noundef %4, i32 %5, <2 x float> %6, <2 x float> %7, <2 x float> %8, float %9, <2 x float> %10, float %11, float %12, float %13, float %14, float %15, float %16, float %17, float %18, float %19, float %20, float %21, float %22, float %23, float %24, float %25, float %26, ptr addrspace(2) readonly captures(none) %27, ptr addrspace(1) %28) unnamed_addr #1 {
  %30 = fadd fast <4 x half> %2, %1
  %31 = shufflevector <4 x half> %30, <4 x half> poison, <2 x i32> <i32 0, i32 1>
  %32 = extractelement <2 x float> %4, i64 1
  %33 = fsub fast float 2.000000e+00, %32
  %34 = fmul fast float %33, %15
  %35 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %31) #2
  %36 = insertelement <2 x float> poison, float %34, i64 0
  %37 = shufflevector <2 x float> %36, <2 x float> poison, <2 x i32> zeroinitializer
  %38 = fmul fast <2 x float> %35, %37
  %39 = fsub fast <2 x float> %4, %38
  %40 = extractelement <2 x float> %39, i64 1
  %41 = fsub fast float 1.000000e+00, %40
  %42 = insertelement <2 x float> %39, float %41, i64 1
  %43 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %28, ptr addrspace(2) readonly captures(none) %27, <2 x float> %42, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %44 = extractvalue { <4 x half>, i8 } %43, 0
  %45 = extractelement <4 x half> %0, i64 0
  %46 = extractelement <4 x half> %0, i64 1
  %47 = extractelement <4 x half> %0, i64 2
  %48 = tail call fast half @air.fmax.f16(half %45, half %46) #2
  %49 = tail call fast half @air.fmax.f16(half %48, half %47) #2
  %50 = tail call fast half @air.fmin.f16(half %45, half %46) #2
  %51 = tail call fast half @air.fmin.f16(half %50, half %47) #2
  %52 = fadd fast half %51, %49
  %53 = fmul fast half %52, 0xH3800
  %54 = fsub fast half 0xH3C00, %53
  %55 = extractelement <4 x half> %44, i64 0
  %56 = fmul fast half %55, 0xH32CE
  %57 = extractelement <4 x half> %44, i64 1
  %58 = fmul fast half %57, 0xH39B9
  %59 = fadd fast half %56, %58
  %60 = extractelement <4 x half> %44, i64 2
  %61 = fmul fast half %60, 0xH2C9F
  %62 = fadd fast half %59, %61
  %63 = fsub fast half 0xH3C00, %62
  %64 = fmul fast half %63, %63
  %65 = fmul fast half %62, %62
  %66 = fmul fast half %64, 0xH3400
  %67 = fmul fast half %64, 0xH34CC
  %68 = fmul fast half %65, 0xH4000
  %69 = fmul fast half %65, 0xH3548
  %70 = fadd fast half %66, %68
  %71 = fmul fast half %70, %63
  %72 = fadd fast half %67, %69
  %73 = fmul fast half %72, %62
  %74 = fadd fast half %73, %71
  %75 = insertelement <4 x half> undef, half %74, i64 0
  %76 = shufflevector <4 x half> %75, <4 x half> poison, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %77 = shufflevector <4 x half> %76, <4 x half> %44, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %78 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %44, <4 x half> %77, <4 x half> splat (half 0xH3666)) #2
  %79 = shufflevector <4 x half> %78, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %80 = tail call fast half @air.dot.v3f16(<3 x half> %79, <3 x half> <half 0xH34C9, half 0xH38B2, half 0xH2F4C>) #2
  %81 = insertelement <4 x half> <half poison, half poison, half poison, half 0xH3C00>, half %80, i64 0
  %82 = insertelement <4 x half> %81, half %80, i64 1
  %83 = insertelement <4 x half> %82, half %80, i64 2
  %84 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %83, <4 x half> %78, <4 x half> splat (half 0xH4000)) #2
  %85 = tail call fast float @air.dot.v2f32(<2 x float> zeroinitializer, <2 x float> <float 0x402BD8FC60000000, float 0x40373BA5E0000000>) #2
  %86 = tail call fast float @air.fast_sin.f32(float %85) #2
  %87 = fmul fast float %86, 0x40AB051740000000
  %88 = tail call fast float @air.fast_fract.f32(float %87) #2
  %89 = fptrunc float %88 to half
  %90 = tail call fast half @air.mix.f16(half 0xH9804, half 0xH1804, half %89) #2
  %91 = insertelement <4 x half> poison, half %90, i64 0
  %92 = shufflevector <4 x half> %91, <4 x half> poison, <4 x i32> zeroinitializer
  %93 = fadd fast <4 x half> %92, %84
  %94 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %93, <4 x half> %44, <4 x half> splat (half 0xH359A)) #2
  %95 = insertelement <4 x half> poison, half %3, i64 0
  %96 = shufflevector <4 x half> %95, <4 x half> poison, <4 x i32> zeroinitializer
  %97 = fmul fast <4 x half> %94, %96
  %98 = extractelement <4 x half> %2, i64 0
  %99 = tail call fast half @air.fmin.f16(half 0xH0000, half %98) #2
  %100 = fmul fast half %99, 0xHC300
  %101 = fneg fast half %98
  %102 = tail call fast half @air.fmin.f16(half 0xH0000, half %101) #2
  %103 = fsub fast half %100, %102
  %104 = extractelement <4 x half> %2, i64 1
  %105 = tail call fast half @air.fmin.f16(half 0xH0000, half %104) #2
  %106 = fmul fast half %105, 0xHC600
  %107 = fadd fast half %103, %106
  %108 = extractelement <4 x half> %2, i64 3
  %109 = fmul fast half %107, %108
  %110 = fpext half %109 to float
  %111 = fmul fast float %16, 5.000000e-01
  %112 = fpext half %54 to float
  %113 = fadd fast float %111, %112
  %114 = fmul fast float %113, %110
  %115 = fptrunc float %114 to half
  %116 = insertelement <4 x half> poison, half %115, i64 0
  %117 = shufflevector <4 x half> %116, <4 x half> poison, <4 x i32> zeroinitializer
  %118 = fadd fast <4 x half> %117, %97
  %119 = extractelement <4 x half> %1, i64 0
  %120 = tail call fast half @air.fmin.f16(half 0xH0000, half %119) #2
  %121 = fmul fast half %120, 0xHC300
  %122 = fneg fast half %119
  %123 = tail call fast half @air.fmin.f16(half 0xH0000, half %122) #2
  %124 = fsub fast half %121, %123
  %125 = extractelement <4 x half> %1, i64 1
  %126 = tail call fast half @air.fmin.f16(half 0xH0000, half %125) #2
  %127 = fmul fast half %126, 0xHC600
  %128 = fadd fast half %124, %127
  %129 = extractelement <4 x half> %1, i64 3
  %130 = fmul fast half %128, %129
  %131 = fpext half %130 to float
  %132 = fadd fast float %112, %16
  %133 = fmul fast float %132, %131
  %134 = fptrunc float %133 to half
  %135 = insertelement <4 x half> poison, half %134, i64 0
  %136 = shufflevector <4 x half> %135, <4 x half> poison, <4 x i32> zeroinitializer
  %137 = fadd fast <4 x half> %118, %136
  %138 = fneg fast half %125
  %139 = tail call fast half @air.fmin.f16(half 0xH0000, half %138) #2
  %140 = fmul fast half %139, 0xH3D00
  %141 = fmul fast half %123, 0xHB800
  %142 = fsub fast half %141, %140
  %143 = fpext half %142 to float
  %144 = fmul fast float %16, 2.000000e+00
  %145 = fadd fast float %144, %112
  %146 = fmul fast float %145, %143
  %147 = fptrunc float %146 to half
  %148 = insertelement <4 x half> poison, half %147, i64 0
  %149 = fneg fast half %104
  %150 = tail call fast half @air.fmin.f16(half 0xH0000, half %149) #2
  %151 = fmul fast half %150, 0xH4100
  %152 = fmul fast half %102, 0xHB800
  %153 = fsub fast half %152, %151
  %154 = fpext half %153 to float
  %155 = fmul fast float %132, %154
  %156 = fptrunc float %155 to half
  %157 = insertelement <4 x half> poison, half %156, i64 0
  %158 = fadd fast <4 x half> %157, %148
  %159 = shufflevector <4 x half> %158, <4 x half> poison, <4 x i32> zeroinitializer
  %160 = fsub fast <4 x half> %137, %159
  %161 = fptrunc float %17 to half
  %162 = insertelement <4 x half> poison, half %161, i64 0
  %163 = shufflevector <4 x half> %162, <4 x half> poison, <4 x i32> zeroinitializer
  %164 = fmul fast <4 x half> %160, %163
  %165 = extractelement <4 x half> %164, i64 3
  %166 = fsub fast half 0xH3C00, %165
  %167 = insertelement <4 x half> poison, half %166, i64 0
  %168 = shufflevector <4 x half> %167, <4 x half> poison, <4 x i32> zeroinitializer
  %169 = fmul fast <4 x half> %168, %0
  %170 = fadd fast <4 x half> %169, %164
  ret <4 x half> %170
}

; Function Attrs: nounwind willreturn memory(none)
declare half @air.fmin.f16(half, half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.mix.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #3

; Function Attrs: nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x half> @_Z18RainDropsNotMovingDv2_DhfDhf(<2 x half> noundef %0, float noundef %1, half noundef %2, float noundef %3) unnamed_addr #5 {
  %5 = fmul fast <2 x half> %0, splat (half 0xH4D00)
  %6 = tail call fast fastcc <2 x half> @___metal_fract_v2half(<2 x half> %5, i32 0) #11
  %7 = tail call fast <2 x half> @air.floor.v2f16(<2 x half> %5) #2
  %8 = fmul fast float %3, 0x40290C0000000000
  %9 = tail call fast float @air.fast_fract.f32(float %8) #2
  %10 = insertelement <2 x float> undef, float %9, i64 0
  %11 = fmul fast float %3, 3.518750e+01
  %12 = tail call fast float @air.fast_fract.f32(float %11) #2
  %13 = insertelement <2 x float> %10, float %12, i64 1
  %14 = fadd fast <2 x float> %13, splat (float 0x4039880000000000)
  %15 = tail call fast float @air.dot.v2f32(<2 x float> %13, <2 x float> %14) #2
  %16 = insertelement <2 x float> poison, float %15, i64 0
  %17 = shufflevector <2 x float> %16, <2 x float> poison, <2 x i32> zeroinitializer
  %18 = fadd fast <2 x float> %17, %13
  %19 = extractelement <2 x float> %18, i64 0
  %20 = extractelement <2 x float> %18, i64 1
  %21 = fmul fast float %19, %20
  %22 = tail call fast float @air.fast_fract.f32(float %21) #2
  %23 = extractelement <2 x half> %7, i64 0
  %24 = fpext half %23 to float
  %25 = fadd fast float %22, %24
  %26 = insertelement <2 x float> undef, float %25, i64 0
  %27 = extractelement <2 x half> %7, i64 1
  %28 = fpext half %27 to float
  %29 = fadd fast float %22, %28
  %30 = insertelement <2 x float> %26, float %29, i64 1
  %31 = fmul fast <2 x float> %30, <float 0x4040AC0000000000, float 7.956250e+01>
  %32 = tail call fast fastcc <2 x float> @___metal_fract_v2float(<2 x float> %31, i32 0) #11
  %33 = fadd fast <2 x float> %32, splat (float 9.687500e+01)
  %34 = tail call fast float @air.dot.v2f32(<2 x float> %32, <2 x float> %33) #2
  %35 = insertelement <2 x float> poison, float %34, i64 0
  %36 = shufflevector <2 x float> %35, <2 x float> poison, <2 x i32> zeroinitializer
  %37 = fadd fast <2 x float> %36, %32
  %38 = extractelement <2 x float> %37, i64 0
  %39 = extractelement <2 x float> %37, i64 1
  %40 = fmul fast float %38, %39
  %41 = tail call fast float @air.fast_fract.f32(float %40) #2
  %42 = fptrunc float %41 to half
  %43 = fmul fast half %42, 0xH516B
  %44 = tail call fast half @air.fract.f16(half %43) #2
  %45 = fcmp fast ult half %44, %2
  br i1 %45, label %46, label %160

46:                                               ; preds = %4
  %47 = fadd fast <2 x half> %6, splat (half 0xHB800)
  %48 = fmul fast float %1, 0x3FB47C0000000000
  %49 = fmul fast half %42, 0xH5008
  %50 = tail call fast half @air.fract.f16(half %49) #2
  %51 = fpext half %50 to float
  %52 = fadd fast float %48, %51
  %53 = tail call fast float @air.fast_fract.f32(float %52) #2
  %54 = fptrunc float %53 to half
  %55 = tail call fast half @air.mix.f16(half 0xH3C00, half 0xH2E66, half %54) #2
  %56 = fmul fast half %55, 0xH38CD
  %57 = fadd fast half %56, 0xH3666
  %58 = fadd fast half %54, 0xHBC00
  %59 = fmul fast half %58, 0xHC400
  %60 = tail call fast half @air.clamp.f16(half %59, half 0xH0000, half 0xH3C00) #2
  %61 = fmul fast half %60, 0xH4000
  %62 = fsub fast half 0xH4200, %61
  %63 = fcmp fast olt half %54, 0xH2E66
  %64 = select fast i1 %63, half 0xH068E, half %57
  %65 = fadd fast half %42, 0xHB800
  %66 = fmul fast half %65, 0xH3B33
  %67 = fmul fast half %42, 0xH5B56
  %68 = tail call fast half @air.fract.f16(half %67) #2
  %69 = fadd fast half %68, 0xHB800
  %70 = fmul fast half %69, 0xH3B33
  %71 = fmul fast half %42, 0xH52DF
  %72 = tail call fast half @air.fract.f16(half %71) #2
  %73 = fmul fast half %72, 0xH3800
  %74 = fadd fast half %73, 0xH3800
  %75 = fmul fast half %42, 0xH5027
  %76 = tail call fast half @air.fract.f16(half %75) #2
  %77 = fmul fast half %76, 0xH3800
  %78 = fadd fast half %77, 0xH3800
  %79 = fmul fast half %42, 0xH4CAC
  %80 = tail call fast half @air.fract.f16(half %79) #2
  %81 = fmul fast half %80, 0xH3800
  %82 = fadd fast half %81, 0xH3800
  %83 = fmul fast half %42, 0xH4B7D
  %84 = tail call fast half @air.fract.f16(half %83) #2
  %85 = fmul fast half %84, 0xH3800
  %86 = fadd fast half %85, 0xH3800
  %87 = extractelement <2 x half> %47, i64 0
  %88 = fmul fast half %87, 0xH4D80
  %89 = fmul fast half %88, %74
  %90 = tail call fast half @air.sin.f16(half %89) #2
  %91 = fmul fast half %78, 0xH26E9
  %92 = fmul fast half %91, %90
  %93 = fadd fast half %92, %70
  %94 = extractelement <2 x half> %47, i64 1
  %95 = fmul fast half %94, 0xH4B80
  %96 = fmul fast half %95, %82
  %97 = tail call fast half @air.sin.f16(half %96) #2
  %98 = fmul fast half %97, 0xH2819
  %99 = fmul fast half %98, %86
  %100 = fadd fast half %99, %66
  %101 = fmul fast half %87, 0xH5460
  %102 = fmul fast half %101, %82
  %103 = tail call fast half @air.cos.f16(half %102) #2
  %104 = fmul fast half %86, 0xH21A2
  %105 = fmul fast half %104, %103
  %106 = fadd fast half %93, %105
  %107 = fmul fast half %94, 0xH5460
  %108 = fmul fast half %107, %78
  %109 = tail call fast half @air.cos.f16(half %108) #2
  %110 = fmul fast half %74, 0xH211F
  %111 = fmul fast half %110, %109
  %112 = fadd fast half %100, %111
  %113 = fmul fast half %42, 0xH699D
  %114 = tail call fast half @air.fract.f16(half %113) #2
  %115 = fmul fast half %114, 0xH251F
  %116 = fpext half %115 to float
  %117 = fadd fast float %116, 0x3FA99999A0000000
  %118 = fptrunc float %117 to half
  %119 = fadd fast half %118, 0xHB6B8
  %120 = tail call fast half @air.fmax.f16(half %119, half %112) #2
  %121 = fsub fast half 0xH36B8, %118
  %122 = tail call fast half @air.fmin.f16(half %120, half %121) #2
  %123 = tail call fast half @air.fmax.f16(half %119, half %106) #2
  %124 = tail call fast half @air.fmin.f16(half %123, half %121) #2
  %125 = insertelement <2 x half> undef, half %122, i64 0
  %126 = insertelement <2 x half> %125, half %124, i64 1
  %127 = fsub fast <2 x half> %47, %126
  %128 = fadd fast half %118, 0xH2D1F
  %129 = fmul fast half %128, %64
  %130 = fadd fast half %118, 0xH291F
  %131 = fmul fast half %130, %64
  %132 = tail call fast half @air.dot.v2f16(<2 x half> %127, <2 x half> %127) #2
  %133 = tail call fast half @air.sqrt.f16(half %132) #2
  %134 = fsub fast half %133, %129
  %135 = fsub fast half %131, %129
  %136 = fdiv fast half %134, %135
  %137 = tail call fast half @air.clamp.f16(half %136, half 0xH0000, half 0xH3C00) #2
  %138 = fmul fast half %137, 0xH4000
  %139 = fsub fast half 0xH4200, %138
  %140 = fmul fast half %137, %60
  %141 = fmul fast half %140, %140
  %142 = fmul fast half %141, %62
  %143 = fmul fast half %142, %139
  %144 = fmul fast half %143, 0xH2A66
  %145 = fdiv fast half %144, %128
  %146 = insertelement <2 x half> poison, half %145, i64 0
  %147 = shufflevector <2 x half> %146, <2 x half> poison, <2 x i32> zeroinitializer
  %148 = fmul fast <2 x half> %147, %127
  %149 = fdiv fast half %133, %129
  %150 = tail call fast half @air.clamp.f16(half %149, half 0xH0000, half 0xH3C00) #2
  %151 = fmul fast half %150, %150
  %152 = fmul fast half %150, 0xH4000
  %153 = fsub fast half 0xH4200, %152
  %154 = fmul fast half %151, %153
  %155 = fcmp fast oeq half %154, 0xH3C00
  %156 = select fast i1 %155, half 0xH0000, half %154
  %157 = shufflevector <2 x half> %148, <2 x half> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %158 = insertelement <4 x half> %157, half %143, i64 2
  %159 = insertelement <4 x half> %158, half %156, i64 3
  br label %160

160:                                              ; preds = %46, %4
  %161 = phi <4 x half> [ %159, %46 ], [ zeroinitializer, %4 ]
  ret <4 x half> %161
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sqrt.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #3

; Function Attrs: nounwind willreturn memory(none)
declare half @air.fract.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.cos.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sin.f16(half) local_unnamed_addr #3

define internal fastcc <2 x float> @___metal_fract_v2float(<2 x float> %0, i32 %1) unnamed_addr #6 {
  %3 = tail call fastcc <2 x float> @_ZN11_fract_implIDv2_fvE4implIJLi0ELi1EEEES0_S0_i17_integer_sequenceIiJXspT_EEE(<2 x float> %0, i32 %1)
  ret <2 x float> %3
}

define internal fastcc <2 x float> @_ZN11_fract_implIDv2_fvE4implIJLi0ELi1EEEES0_S0_i17_integer_sequenceIiJXspT_EEE(<2 x float> %0, i32 %1) unnamed_addr #6 align 2 {
  %3 = extractelement <2 x float> %0, i64 0
  %4 = icmp eq i32 %1, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call fastcc float @_Z18_target_fast_fractf(float %3)
  br label %20

7:                                                ; preds = %2
  %8 = bitcast float %3 to i32
  %9 = and i32 %8, 2147483647
  %10 = icmp eq i32 %9, 2139095040
  br i1 %10, label %11, label %14

11:                                               ; preds = %7
  %12 = and i32 %8, -2147483648
  %13 = bitcast i32 %12 to float
  br label %20

14:                                               ; preds = %7
  %15 = icmp ugt i32 %9, 2139095040
  br i1 %15, label %20, label %16

16:                                               ; preds = %14
  %17 = tail call fastcc float @_Z13_target_floorf(float %3)
  %18 = fsub float %3, %17
  %19 = tail call fastcc float @_Z11_target_minff(float %18, float 0x3FEFFFFFE0000000)
  br label %20

20:                                               ; preds = %16, %14, %11, %5
  %21 = phi float [ %6, %5 ], [ %13, %11 ], [ %19, %16 ], [ %3, %14 ]
  %22 = extractelement <2 x float> %0, i64 1
  br i1 %4, label %23, label %25

23:                                               ; preds = %20
  %24 = tail call fastcc float @_Z18_target_fast_fractf(float %22)
  br label %38

25:                                               ; preds = %20
  %26 = bitcast float %22 to i32
  %27 = and i32 %26, 2147483647
  %28 = icmp eq i32 %27, 2139095040
  br i1 %28, label %29, label %32

29:                                               ; preds = %25
  %30 = and i32 %26, -2147483648
  %31 = bitcast i32 %30 to float
  br label %38

32:                                               ; preds = %25
  %33 = icmp ugt i32 %27, 2139095040
  br i1 %33, label %38, label %34

34:                                               ; preds = %32
  %35 = tail call fastcc float @_Z13_target_floorf(float %22)
  %36 = fsub float %22, %35
  %37 = tail call fastcc float @_Z11_target_minff(float %36, float 0x3FEFFFFFE0000000)
  br label %38

38:                                               ; preds = %34, %32, %29, %23
  %39 = phi float [ %24, %23 ], [ %31, %29 ], [ %37, %34 ], [ %22, %32 ]
  %40 = insertelement <2 x float> undef, float %21, i64 0
  %41 = insertelement <2 x float> %40, float %39, i64 1
  ret <2 x float> %41
}

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z11_target_minff(float %0, float %1) unnamed_addr #7 {
  %3 = tail call float @air.fmin.f32(float %0, float %1) #12
  ret float %3
}

; Function Attrs: nounwind willreturn memory(none)
declare float @air.fmin.f32(float, float) local_unnamed_addr #2

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z13_target_floorf(float %0) unnamed_addr #7 {
  %2 = tail call float @air.floor.f32(float %0) #12
  ret float %2
}

; Function Attrs: nounwind willreturn memory(none)
declare float @air.floor.f32(float) local_unnamed_addr #2

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z18_target_fast_fractf(float %0) unnamed_addr #7 {
  %2 = tail call float @air.fast_fract.f32(float %0) #12
  ret float %2
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.floor.v2f16(<2 x half>) local_unnamed_addr #3

define internal fastcc <2 x half> @___metal_fract_v2half(<2 x half> %0, i32 %1) unnamed_addr #8 {
  %3 = extractelement <2 x half> %0, i64 0
  %4 = tail call fastcc half @_Z13_target_fractDh(half %3)
  %5 = insertelement <2 x half> undef, half %4, i64 0
  %6 = extractelement <2 x half> %0, i64 1
  %7 = tail call fastcc half @_Z13_target_fractDh(half %6)
  %8 = insertelement <2 x half> %5, half %7, i64 1
  ret <2 x half> %8
}

; Function Attrs: nounwind memory(none)
define internal fastcc half @_Z13_target_fractDh(half %0) unnamed_addr #7 {
  %2 = tail call half @air.fract.f16(half %0) #12
  ret half %2
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x half> @_Z14RainDropsLayerDv2_fDv2_DhS_ffDhS_(<2 x float> noundef %0, <2 x half> noundef %1, <2 x float> noundef %2, float noundef %3, float noundef %4, half noundef %5, <2 x float> noundef %6) unnamed_addr #5 {
  %8 = fmul fast float %3, 2.500000e-01
  %9 = extractelement <2 x float> %0, i64 1
  %10 = fadd fast float %8, %9
  %11 = insertelement <2 x float> %0, float %10, i64 1
  %12 = tail call fast fastcc <2 x float> @___metal_fract_v2float(<2 x float> %11, i32 0) #11
  %13 = tail call fast <2 x float> @air.fast_floor.v2f32(<2 x float> %11) #2
  %14 = fmul fast float %4, 0x40290C0000000000
  %15 = tail call fast float @air.fast_fract.f32(float %14) #2
  %16 = insertelement <2 x float> undef, float %15, i64 0
  %17 = fmul fast float %4, 3.518750e+01
  %18 = tail call fast float @air.fast_fract.f32(float %17) #2
  %19 = insertelement <2 x float> %16, float %18, i64 1
  %20 = fadd fast <2 x float> %19, splat (float 0x4039880000000000)
  %21 = tail call fast float @air.dot.v2f32(<2 x float> %19, <2 x float> %20) #2
  %22 = insertelement <2 x float> poison, float %21, i64 0
  %23 = shufflevector <2 x float> %22, <2 x float> poison, <2 x i32> zeroinitializer
  %24 = fadd fast <2 x float> %23, %19
  %25 = extractelement <2 x float> %24, i64 0
  %26 = extractelement <2 x float> %24, i64 1
  %27 = fmul fast float %25, %26
  %28 = tail call fast float @air.fast_fract.f32(float %27) #2
  %29 = extractelement <2 x float> %13, i64 0
  %30 = fadd fast float %28, %29
  %31 = insertelement <2 x float> undef, float %30, i64 0
  %32 = extractelement <2 x float> %13, i64 1
  %33 = fadd fast float %28, %32
  %34 = insertelement <2 x float> %31, float %33, i64 1
  %35 = fmul fast <2 x float> %34, <float 0x4040AC0000000000, float 7.956250e+01>
  %36 = tail call fast fastcc <2 x float> @___metal_fract_v2float(<2 x float> %35, i32 0) #11
  %37 = fadd fast <2 x float> %36, splat (float 9.687500e+01)
  %38 = tail call fast float @air.dot.v2f32(<2 x float> %36, <2 x float> %37) #2
  %39 = insertelement <2 x float> poison, float %38, i64 0
  %40 = shufflevector <2 x float> %39, <2 x float> poison, <2 x i32> zeroinitializer
  %41 = fadd fast <2 x float> %40, %36
  %42 = extractelement <2 x float> %41, i64 0
  %43 = extractelement <2 x float> %41, i64 1
  %44 = fmul fast float %42, %43
  %45 = tail call fast float @air.fast_fract.f32(float %44) #2
  %46 = fmul fast float %45, 0x407B26C5E0000000
  %47 = tail call fast float @air.fast_fract.f32(float %46) #2
  %48 = fptrunc float %47 to half
  %49 = fcmp fast ult half %48, %5
  br i1 %49, label %50, label %227

50:                                               ; preds = %7
  %51 = fadd fast <2 x float> %12, splat (float -5.000000e-01)
  %52 = fmul fast float %45, 0x401922D0E0000000
  %53 = fadd fast float %52, %3
  %54 = extractelement <2 x float> %2, i64 1
  %55 = fmul fast float %54, 1.000000e+01
  %56 = fadd fast float %45, -5.000000e-01
  %57 = fmul fast float %56, 0x3FE99999A0000000
  %58 = tail call fast float @air.fast_fabs.f32(float %57) #2
  %59 = fsub fast float 0x3FD99999A0000000, %58
  %60 = fmul fast float %54, 3.000000e+01
  %61 = tail call fast float @air.fast_sin.f32(float %60) #2
  %62 = tail call fast float @air.fast_sin.f32(float %55) #2
  %63 = tail call fast float @air.fast_pow.f32(float %62, float 6.000000e+00) #2
  %64 = fmul fast float %61, 0x3FDCCCCCC0000000
  %65 = fmul fast float %64, %59
  %66 = fmul fast float %65, %63
  %67 = fadd fast float %66, %57
  %68 = tail call fast float @air.fast_sin.f32(float %53) #2
  %69 = fmul fast float %68, 5.000000e-01
  %70 = fadd fast float %69, %53
  %71 = tail call fast float @air.fast_sin.f32(float %70) #2
  %72 = fadd fast float %71, %53
  %73 = tail call fast float @air.fast_sin.f32(float %72) #2
  %74 = fmul fast float %73, 0xBFDCCCCCC0000000
  %75 = extractelement <2 x float> %51, i64 0
  %76 = fsub fast float %75, %67
  %77 = fmul fast float %76, %76
  %78 = fsub fast float %74, %77
  %79 = extractelement <2 x half> %1, i64 1
  %80 = fpext half %79 to float
  %81 = fmul fast float %80, 3.000000e+02
  %82 = tail call fast float @air.fast_sin.f32(float %81) #2
  %83 = fmul fast float %82, 0x3F76872B00000000
  %84 = fadd fast float %83, %67
  %85 = fmul fast float %80, 2.500000e+02
  %86 = tail call fast float @air.fast_sin.f32(float %85) #2
  %87 = fmul fast float %86, 0x3F589374C0000000
  %88 = fadd fast float %87, %78
  %89 = insertelement <2 x float> undef, float %84, i64 0
  %90 = insertelement <2 x float> %89, float %88, i64 1
  %91 = fsub fast <2 x float> %51, %90
  %92 = fdiv fast <2 x float> %91, %6
  %93 = tail call fast float @air.dot.v2f32(<2 x float> %92, <2 x float> %92) #2
  %94 = tail call fast float @air.fast_sqrt.f32(float %93) #2
  %95 = fadd fast float %94, 0xBFA99999A0000000
  %96 = fmul fast float %95, 0xC048FFFFE0000000
  %97 = tail call fast float @air.fast_clamp.f32(float %96, float 0.000000e+00, float 1.000000e+00) #2
  %98 = fmul fast float %97, %97
  %99 = fmul fast float %97, 2.000000e+00
  %100 = fsub fast float 3.000000e+00, %99
  %101 = fmul fast float %98, %100
  %102 = fmul fast float %53, 2.500000e-01
  %103 = insertelement <2 x float> %89, float %102, i64 1
  %104 = fsub fast <2 x float> %51, %103
  %105 = fdiv fast <2 x float> %104, %6
  %106 = extractelement <2 x float> %105, i64 1
  %107 = fmul fast float %106, 8.000000e+00
  %108 = tail call fast float @air.fast_floor.f32(float %107) #2
  %109 = fadd fast float %45, %28
  %110 = fadd fast float %109, %108
  %111 = insertelement <2 x float> undef, float %110, i64 0
  %112 = shufflevector <2 x float> %111, <2 x float> poison, <2 x i32> zeroinitializer
  %113 = fmul fast <2 x float> %112, <float 0x4040AC0000000000, float 7.956250e+01>
  %114 = tail call fast fastcc <2 x float> @___metal_fract_v2float(<2 x float> %113, i32 0) #11
  %115 = fadd fast <2 x float> %114, splat (float 9.687500e+01)
  %116 = tail call fast float @air.dot.v2f32(<2 x float> %114, <2 x float> %115) #2
  %117 = insertelement <2 x float> poison, float %116, i64 0
  %118 = shufflevector <2 x float> %117, <2 x float> poison, <2 x i32> zeroinitializer
  %119 = fadd fast <2 x float> %118, %114
  %120 = extractelement <2 x float> %119, i64 0
  %121 = extractelement <2 x float> %119, i64 1
  %122 = fmul fast float %120, %121
  %123 = tail call fast float @air.fast_fract.f32(float %122) #2
  %124 = fmul fast float %123, 0x3F9EB851E0000000
  %125 = tail call fast float @air.fast_fract.f32(float %107) #2
  %126 = fadd fast float %125, -5.000000e-01
  %127 = fmul fast float %126, 1.250000e-01
  %128 = insertelement <2 x float> poison, float %127, i64 1
  %129 = fadd fast float %124, %4
  %130 = fadd fast float %129, %127
  %131 = fmul fast float %130, 1.500000e+02
  %132 = tail call fast float @air.fast_sin.f32(float %131) #2
  %133 = fmul fast float %132, 0x3F60624DE0000000
  %134 = extractelement <2 x float> %105, i64 0
  %135 = fadd fast float %133, %134
  %136 = insertelement <2 x float> %128, float %135, i64 0
  %137 = tail call fast float @air.dot.v2f32(<2 x float> %136, <2 x float> %136) #2
  %138 = tail call fast float @air.fast_sqrt.f32(float %137) #2
  %139 = fsub fast float 0xBF947AE140000000, %124
  %140 = fadd fast float %139, %138
  %141 = fsub fast float 0xBF847AE140000000, %124
  %142 = fdiv fast float %140, %141
  %143 = tail call fast float @air.fast_clamp.f32(float %142, float 0.000000e+00, float 1.000000e+00) #2
  %144 = fmul fast float %143, %143
  %145 = fmul fast float %143, 2.000000e+00
  %146 = fsub fast float 3.000000e+00, %145
  %147 = fmul fast float %144, %146
  %148 = extractelement <2 x float> %92, i64 1
  %149 = fadd fast float %148, 0x3FA99999A0000000
  %150 = fmul fast float %149, 1.000000e+01
  %151 = tail call fast float @air.fast_clamp.f32(float %150, float 0.000000e+00, float 1.000000e+00) #2
  %152 = fmul fast float %151, 2.000000e+00
  %153 = fsub fast float 3.000000e+00, %152
  %154 = extractelement <2 x float> %51, i64 1
  %155 = fadd fast float %154, -5.000000e-01
  %156 = fadd fast float %88, -5.000000e-01
  %157 = fdiv fast float %155, %156
  %158 = tail call fast float @air.fast_clamp.f32(float %157, float 0.000000e+00, float 1.000000e+00) #2
  %159 = fmul fast float %158, 2.000000e+00
  %160 = fsub fast float 3.000000e+00, %159
  %161 = fmul fast float %158, %151
  %162 = fmul fast float %161, %161
  %163 = fmul fast float %162, %153
  %164 = fmul fast float %163, %160
  %165 = fmul fast float %147, %164
  %166 = fsub fast float %10, %102
  %167 = fmul fast float %166, 3.000000e+01
  %168 = fadd fast float %167, %45
  %169 = tail call fast float @air.fast_sin.f32(float %168) #2
  %170 = fmul fast float %166, 1.500000e+01
  %171 = fadd fast float %170, %45
  %172 = tail call fast float @air.fast_sin.f32(float %171) #2
  %173 = fmul fast float %166, 8.500000e+01
  %174 = fadd fast float %173, %45
  %175 = tail call fast float @air.fast_sin.f32(float %174) #2
  %176 = extractelement <2 x float> %92, i64 0
  %177 = tail call fast float @air.fast_fabs.f32(float %176) #2
  %178 = fmul fast float %148, 0x3F9EB851E0000000
  %179 = fmul fast float %169, 0xBF747AE140000000
  %180 = fmul fast float %172, 0xBF689374C0000000
  %181 = fmul fast float %175, 0xBF589374C0000000
  %182 = fadd fast float %178, 0xBFAC28F5C0000000
  %183 = fadd fast float %182, %179
  %184 = fadd fast float %183, %180
  %185 = fadd fast float %184, %181
  %186 = fadd fast float %185, %177
  %187 = fmul fast float %186, -5.000000e+01
  %188 = tail call fast float @air.fast_clamp.f32(float %187, float 0.000000e+00, float 1.000000e+00) #2
  %189 = fmul fast float %188, 2.000000e+00
  %190 = fsub fast float 3.000000e+00, %189
  %191 = fmul fast float %188, %188
  %192 = fmul fast float %191, %164
  %193 = fmul fast float %192, %190
  %194 = insertelement <2 x float> poison, float %101, i64 0
  %195 = shufflevector <2 x float> %194, <2 x float> poison, <2 x i32> zeroinitializer
  %196 = fmul fast <2 x float> %195, %92
  %197 = insertelement <2 x float> poison, float %165, i64 0
  %198 = shufflevector <2 x float> %197, <2 x float> poison, <2 x i32> zeroinitializer
  %199 = fmul fast <2 x float> %198, %136
  %200 = fadd fast <2 x float> %199, %196
  %201 = fadd fast float %193, %101
  %202 = fmul fast float %94, 2.000000e+01
  %203 = tail call fast float @air.fast_clamp.f32(float %202, float 0.000000e+00, float 1.000000e+00) #2
  %204 = fmul fast float %203, %203
  %205 = fmul fast float %203, 2.000000e+00
  %206 = fsub fast float 3.000000e+00, %205
  %207 = fmul fast float %204, %206
  %208 = fcmp fast oeq float %207, 1.000000e+00
  %209 = select fast i1 %208, float 0.000000e+00, float %207
  %210 = fmul fast float %138, 0x4040AAAAC0000000
  %211 = tail call fast float @air.fast_clamp.f32(float %210, float 0.000000e+00, float 1.000000e+00) #2
  %212 = fmul fast float %211, %211
  %213 = fmul fast float %211, 2.000000e+00
  %214 = fsub fast float 3.000000e+00, %213
  %215 = fmul fast float %212, %214
  %216 = fcmp fast oeq float %215, 1.000000e+00
  %217 = fcmp fast ogt float %101, 0x3F50624DE0000000
  %218 = select i1 %217, i1 true, i1 %216
  %219 = select fast i1 %218, float 0.000000e+00, float %215
  %220 = fadd fast float %219, %209
  %221 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %200) #2
  %222 = shufflevector <2 x half> %221, <2 x half> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %223 = fptrunc float %201 to half
  %224 = insertelement <4 x half> %222, half %223, i64 2
  %225 = fptrunc float %220 to half
  %226 = insertelement <4 x half> %224, half %225, i64 3
  br label %227

227:                                              ; preds = %50, %7
  %228 = phi <4 x half> [ %226, %50 ], [ zeroinitializer, %7 ]
  ret <4 x half> %228
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_floor.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_pow.f32(float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_floor.v2f32(<2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #3

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { nounwind willreturn memory(none) }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #6 = { "frame-pointer"="all" "min-legal-vector-width"="64" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nounwind memory(none) "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { "frame-pointer"="all" "min-legal-vector-width"="32" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { convergent nounwind willreturn memory(argmem: read) }
attributes #10 = { convergent nobuiltin "no-builtins" }
attributes #11 = { nounwind }
attributes #12 = { nounwind memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!33}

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
!15 = !{ptr @droplets_fragment, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !31, !32}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(2uvDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"uv"}
!21 = !{i32 2, !"air.fragment_input", !"generated(12backgroundUVDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"backgroundUV"}
!22 = !{i32 3, !"air.fragment_input", !"generated(8aspectUVDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"aspectUV", !"air.arg_unused"}
!23 = !{i32 4, !"air.fragment_input", !"generated(14initalAspactUVDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"initalAspactUV"}
!24 = !{i32 5, !"air.fragment_input", !"generated(9croppedUVDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"croppedUV", !"air.arg_unused"}
!25 = !{i32 6, !"air.fragment_input", !"generated(6borderDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"border", !"air.arg_unused"}
!26 = !{i32 7, !"air.fragment_input", !"generated(15dropletUVScaledDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaled"}
!27 = !{i32 8, !"air.fragment_input", !"generated(17dropletUVScaledUpDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaledUp"}
!28 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"myTime"}
!29 = !{i32 10, !"air.buffer", !"air.buffer_size", i32 112, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !30, !"air.arg_type_size", i32 112, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"ForegroundEffectShaderParameters", !"air.arg_name", !"fc"}
!30 = !{i32 0, i32 4, i32 0, !"int", !"randomSeed", i32 8, i32 8, i32 0, !"float2", !"drawableSizeRatioWithBackground", i32 16, i32 8, i32 0, !"float2", !"drawableSize", i32 24, i32 8, i32 0, !"float2", !"normalizedPositionInBackground", i32 32, i32 4, i32 0, !"float", !"drawableAspectRatio", i32 40, i32 8, i32 0, !"float2", !"initalDrawableSize", i32 48, i32 4, i32 0, !"float", !"initalAspectRatio", i32 52, i32 4, i32 0, !"float", !"invertedInitalAspectRatio", i32 56, i32 4, i32 0, !"float", !"horizontalScaleFactor", i32 60, i32 4, i32 0, !"float", !"dropletsScale", i32 64, i32 4, i32 0, !"float", !"dropletsRefractionStrength", i32 68, i32 4, i32 0, !"float", !"dropletsHighlightStrength", i32 72, i32 4, i32 0, !"float", !"dropletsLayer1Opacity", i32 76, i32 4, i32 0, !"float", !"dropletsStillDensity", i32 80, i32 4, i32 0, !"float", !"dropletsMovingDensity", i32 84, i32 4, i32 0, !"float", !"dropletsNotMovingTimeMultiplyer", i32 88, i32 4, i32 0, !"float", !"frostScale", i32 92, i32 4, i32 0, !"float", !"frostLayer1OverlayOpacity", i32 96, i32 4, i32 0, !"float", !"frostLayer2AdditivetOpacity", i32 100, i32 4, i32 0, !"float", !"frostAdditiveMaskTop", i32 104, i32 4, i32 0, !"float", !"frostAdditiveMaskBottom", i32 108, i32 4, i32 0, !"float", !"frostAdditiveMaskAmount"}
!31 = !{i32 11, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"backgroundTexture"}
!32 = !{i32 12, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"backgroundBlurTexture"}
!33 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!34 = !{!35, !35, i64 0}
!35 = !{!"float", !36, i64 0}
!36 = !{!"omnipotent char", !37, i64 0}
!37 = !{!"Simple C++ TBAA"}
!38 = !{!39}
!39 = distinct !{!39, !40, !"air-alias-scope-arg(9)"}
!40 = distinct !{!40, !"air-alias-scopes(droplets_fragment)"}
!41 = !{!42, !43}
!42 = distinct !{!42, !40, !"air-alias-scope-arg(10)"}
!43 = distinct !{!43, !40, !"air-alias-scope-textures"}
!44 = !{!45, !46, i64 0}
!45 = !{!"_ZTS32ForegroundEffectShaderParameters", !46, i64 0, !35, i64 8, !35, i64 16, !35, i64 24, !35, i64 32, !35, i64 40, !35, i64 48, !35, i64 52, !35, i64 56, !35, i64 60, !35, i64 64, !35, i64 68, !35, i64 72, !35, i64 76, !35, i64 80, !35, i64 84, !35, i64 88, !35, i64 92, !35, i64 96, !35, i64 100, !35, i64 104, !35, i64 108}
!46 = !{!"int", !36, i64 0}
!47 = !{!42}
!48 = !{!39, !43}
!49 = !{!45, !35, i64 80}
!50 = !{!45, !35, i64 84}
!51 = !{!45, !35, i64 76}
!52 = !{i64 0, i64 4, !34, i64 4, i64 4, !34, i64 8, i64 4, !34, i64 12, i64 4, !34, i64 16, i64 4, !34, i64 20, i64 4, !34, i64 24, i64 4, !34, i64 28, i64 4, !34, i64 32, i64 4, !34, i64 36, i64 4, !34, i64 40, i64 4, !34, i64 44, i64 4, !34}
!53 = !{i64 0, i64 4, !34, i64 4, i64 4, !34, i64 8, i64 4, !34, i64 12, i64 4, !34, i64 16, i64 4, !34, i64 20, i64 4, !34, i64 24, i64 4, !34, i64 28, i64 4, !34, i64 32, i64 4, !34, i64 36, i64 4, !34, i64 40, i64 4, !34}
!54 = !{i64 0, i64 4, !34, i64 4, i64 4, !34, i64 8, i64 4, !34, i64 12, i64 4, !34, i64 16, i64 4, !34, i64 20, i64 4, !34, i64 24, i64 4, !34, i64 28, i64 4, !34, i64 32, i64 4, !34, i64 36, i64 4, !34}
