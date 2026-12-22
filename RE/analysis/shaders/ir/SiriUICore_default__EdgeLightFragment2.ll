source_filename = "EdgeLightFragment2"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.SUICEdgeLightFragUniforms.29 = type { <2 x float>, <2 x half>, half, half, half, half, half }
%struct.SUICEdgeLightLayoutInfo.30 = type { <2 x float>, float, <4 x float>, float, half, half, half, half }

@_ZL17usePerCornerRadii = internal unnamed_addr addrspace(2) global i8 undef, align 1
@_Z17usePerCornerRadii.MTL_FC_INIT_0_b = internal unnamed_addr addrspace(2) externally_initialized constant i8 undef, section "air.fc_initializer", align 1
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020562, i64 0], align 8
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_SUICIntelligentLightShaders.metal, ptr null }]

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write)
define internal void @_GLOBAL__sub_I_SUICIntelligentLightShaders.metal() #0 section "air.static_init" {
  %1 = load i8, ptr addrspace(2) @_Z17usePerCornerRadii.MTL_FC_INIT_0_b, align 1, !tbaa !30, !range !34
  store i8 %1, ptr addrspace(2) @_ZL17usePerCornerRadii, align 1, !tbaa !30
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <2 x half> @EdgeLightFragment2(<4 x float> %0, <2 x float> %1, <3 x float> %2, <2 x float> %3, ptr addrspace(1) %4, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(24) "air-buffer-no-alias" %5, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(48) "air-buffer-no-alias" %6) local_unnamed_addr #1 {
  %8 = getelementptr inbounds %struct.SUICEdgeLightFragUniforms.29, ptr addrspace(2) %5, i64 0, i32 5
  %9 = load half, ptr addrspace(2) %8, align 2, !tbaa !35, !alias.scope !39, !noalias !42
  %10 = fpext half %9 to float
  %11 = tail call fast float @air.fast_cos.f32(float %10) #6
  %12 = tail call fast float @air.fast_sin.f32(float %10) #6
  %13 = fneg fast float %12
  %14 = insertelement <2 x float> undef, float %11, i64 0
  %15 = insertelement <2 x float> %14, float %12, i64 1
  %16 = insertelement <2 x float> undef, float %13, i64 0
  %17 = insertelement <2 x float> %16, float %11, i64 1
  %18 = shufflevector <3 x float> %2, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %19 = fsub fast <2 x float> %18, %3
  %20 = shufflevector <2 x float> %19, <2 x float> poison, <2 x i32> zeroinitializer
  %21 = fmul fast <2 x float> %15, %20
  %22 = shufflevector <2 x float> %19, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %23 = fmul fast <2 x float> %17, %22
  %24 = fadd fast <2 x float> %21, %3
  %25 = fadd fast <2 x float> %24, %23
  %26 = shufflevector <2 x float> %25, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %27 = shufflevector <3 x float> %26, <3 x float> %2, <3 x i32> <i32 0, i32 1, i32 5>
  %28 = tail call { <4 x half>, i8 } @air.sample_texture_3d.v4f16(ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <3 x float> %27, i1 true, <3 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %29 = getelementptr inbounds %struct.SUICEdgeLightFragUniforms.29, ptr addrspace(2) %5, i64 0, i32 4
  %30 = load half, ptr addrspace(2) %29, align 8, !tbaa !45, !alias.scope !39, !noalias !42
  %31 = fpext half %30 to float
  %32 = fcmp fast olt float %31, 0x4023CCCCC0000000
  br i1 %32, label %33, label %83

33:                                               ; preds = %7
  %34 = shufflevector <4 x float> %0, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %35 = getelementptr inbounds %struct.SUICEdgeLightLayoutInfo.30, ptr addrspace(2) %6, i64 0, i32 0
  %36 = load <2 x float>, ptr addrspace(2) %35, align 16, !alias.scope !46, !noalias !47
  %37 = getelementptr inbounds %struct.SUICEdgeLightFragUniforms.29, ptr addrspace(2) %5, i64 0, i32 0
  %38 = load <2 x float>, ptr addrspace(2) %37, align 8, !tbaa !48, !alias.scope !39, !noalias !42
  %39 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %38) #6
  %40 = fdiv fast <2 x float> %34, %36
  %41 = fadd fast <2 x float> %40, splat (float -5.000000e-01)
  %42 = extractelement <2 x float> %36, i64 1
  %43 = extractelement <2 x float> %36, i64 0
  %44 = extractelement <2 x float> %41, i64 1
  %45 = fmul fast float %44, %42
  %46 = fdiv fast float %45, %43
  %47 = insertelement <2 x float> %41, float %46, i64 1
  %48 = fmul fast half %30, 0xH4733
  %49 = fadd fast half %30, 0xHAD55
  %50 = fmul fast half %49, 0xH3800
  %51 = fmul fast half %50, %50
  %52 = fpext half %51 to float
  %53 = fsub fast float 1.000000e+00, %52
  %54 = tail call fast float @air.fast_pow.f32(float %53, float 1.500000e+01) #6
  %55 = fmul fast float %54, 0x3FD5500000000000
  %56 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %55) #6
  %57 = fmul fast float %56, 2.000000e+00
  %58 = fptrunc float %57 to half
  %59 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %47) #6
  %60 = fsub fast <2 x half> %59, %39
  %61 = tail call fast half @air.dot.v2f16(<2 x half> %60, <2 x half> %60) #6
  %62 = tail call fast half @air.sqrt.f16(half %61) #6
  %63 = fsub fast half %62, %48
  %64 = fmul fast half %63, 0xH4200
  %65 = fcmp fast olt half %64, 0xH0000
  br i1 %65, label %66, label %69

66:                                               ; preds = %33
  %67 = fpext half %58 to float
  %68 = fadd fast float %67, 1.000000e+00
  br label %78

69:                                               ; preds = %33
  %70 = fmul fast half %64, %64
  %71 = fsub fast half 0xH3C00, %70
  %72 = tail call fast half @air.fmax.f16(half 0xH0000, half %71) #6
  %73 = fmul fast half %72, %72
  %74 = fpext half %73 to float
  %75 = fpext half %58 to float
  %76 = fadd fast float %75, 1.000000e+00
  %77 = fmul fast float %76, %74
  br label %78

78:                                               ; preds = %69, %66
  %79 = phi float [ %68, %66 ], [ %77, %69 ]
  %80 = phi half [ 0xH3C00, %66 ], [ %73, %69 ]
  %81 = fptrunc float %79 to half
  %82 = fmul fast half %80, %58
  br label %86

83:                                               ; preds = %7
  %84 = getelementptr inbounds %struct.SUICEdgeLightFragUniforms.29, ptr addrspace(2) %5, i64 0, i32 6
  %85 = load half, ptr addrspace(2) %84, align 4, !tbaa !49, !alias.scope !39, !noalias !42
  br label %86

86:                                               ; preds = %83, %78
  %87 = phi half [ %82, %78 ], [ 0xH0000, %83 ]
  %88 = phi half [ %81, %78 ], [ %85, %83 ]
  %89 = extractvalue { <4 x half>, i8 } %28, 0
  %90 = extractelement <4 x half> %89, i64 0
  %91 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %1) #6
  %92 = getelementptr inbounds %struct.SUICEdgeLightFragUniforms.29, ptr addrspace(2) %5, i64 0, i32 1
  %93 = load <2 x half>, ptr addrspace(2) %92, align 8, !alias.scope !39, !noalias !42
  %94 = fsub fast <2 x half> %91, %93
  %95 = getelementptr inbounds %struct.SUICEdgeLightLayoutInfo.30, ptr addrspace(2) %6, i64 0, i32 1
  %96 = load float, ptr addrspace(2) %95, align 8, !tbaa !50, !alias.scope !46, !noalias !47
  %97 = extractelement <2 x half> %94, i64 1
  %98 = fpext half %97 to float
  %99 = fmul fast float %96, %98
  %100 = fptrunc float %99 to half
  %101 = insertelement <2 x half> %94, half %100, i64 1
  %102 = fmul fast <2 x half> %101, %101
  %103 = fmul fast <2 x half> %102, splat (half 0xH30CD)
  %104 = getelementptr inbounds %struct.SUICEdgeLightFragUniforms.29, ptr addrspace(2) %5, i64 0, i32 2
  %105 = load half, ptr addrspace(2) %104, align 4, !tbaa !52, !alias.scope !39, !noalias !42
  %106 = extractelement <2 x half> %103, i64 0
  %107 = extractelement <2 x half> %103, i64 1
  %108 = fadd fast half %107, %106
  %109 = fsub fast half %105, %108
  %110 = tail call fast half @air.fmin.f16(half 0xH3C00, half %109) #6
  %111 = tail call fast half @air.fmax.f16(half 0xH0000, half %110) #6
  %112 = getelementptr inbounds %struct.SUICEdgeLightLayoutInfo.30, ptr addrspace(2) %6, i64 0, i32 2
  %113 = load <4 x float>, ptr addrspace(2) %112, align 16, !tbaa !48, !alias.scope !46, !noalias !47
  %114 = getelementptr inbounds %struct.SUICEdgeLightFragUniforms.29, ptr addrspace(2) %5, i64 0, i32 3
  %115 = load half, ptr addrspace(2) %114, align 2, !tbaa !53, !alias.scope !39, !noalias !42
  %116 = fmul fast half %115, %111
  %117 = fpext half %116 to float
  %118 = getelementptr inbounds %struct.SUICEdgeLightLayoutInfo.30, ptr addrspace(2) %6, i64 0, i32 5
  %119 = load half, ptr addrspace(2) %118, align 2, !tbaa !54, !alias.scope !46, !noalias !47
  %120 = tail call fast fastcc half @_Z17maskForEdgeLight2Dv2_ffDv4_ffDhDh(<2 x float> noundef %1, float noundef %96, <4 x float> noundef %113, float noundef %117, half noundef %119, half noundef %90) #8
  %121 = getelementptr inbounds %struct.SUICEdgeLightLayoutInfo.30, ptr addrspace(2) %6, i64 0, i32 6
  %122 = load half, ptr addrspace(2) %121, align 8, !tbaa !55, !alias.scope !46, !noalias !47
  %123 = fmul fast half %122, %87
  %124 = tail call fast half @air.saturate.f16(half %120) #6
  %125 = fmul fast half %124, %88
  %126 = fadd fast half %125, %123
  %127 = fpext half %126 to float
  %128 = fmul fast float %127, 0x3FE99999A0000000
  %129 = fptrunc float %128 to half
  %130 = fpext half %115 to float
  %131 = fpext half %88 to float
  %132 = fpext half %90 to float
  %133 = fmul fast float %132, %132
  %134 = fmul fast float %133, 0x3FFB333340000000
  %135 = fmul fast float %134, %131
  %136 = fmul fast float %135, %130
  %137 = fadd fast float %136, 0x3FE3333340000000
  %138 = fptrunc float %137 to half
  %139 = tail call fast half @air.fmin.f16(half 0xH3C66, half %138) #6
  %140 = fmul fast half %139, %129
  %141 = insertelement <2 x half> undef, half %140, i64 0
  %142 = getelementptr inbounds %struct.SUICEdgeLightLayoutInfo.30, ptr addrspace(2) %6, i64 0, i32 7
  %143 = load half, ptr addrspace(2) %142, align 2, !tbaa !56, !alias.scope !46, !noalias !47
  %144 = fmul fast half %143, %129
  %145 = insertelement <2 x half> %141, half %144, i64 1
  ret <2 x half> %145
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmin.f16(half, half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nosync nounwind willreturn memory(read)
define internal fastcc half @_Z17maskForEdgeLight2Dv2_ffDv4_ffDhDh(<2 x float> noundef %0, float noundef %1, <4 x float> noundef %2, float noundef %3, half noundef %4, half noundef %5) unnamed_addr #3 {
  %7 = extractelement <2 x float> %0, i64 1
  %8 = fmul fast float %7, %1
  %9 = insertelement <2 x float> %0, float %8, i64 1
  %10 = insertelement <2 x float> <float 1.000000e+00, float poison>, float %1, i64 1
  %11 = fmul fast <4 x float> %2, splat (float 0x3FF306FE00000000)
  %12 = tail call fast fastcc float @_ZL14edgeLightC2SDFDv2_fS_Dv4_f(<2 x float> noundef %9, <2 x float> noundef %10, <4 x float> noundef %11) #9
  %13 = fpext half %4 to float
  %14 = fmul fast float %12, %13
  %15 = fcmp fast olt float %8, -1.500000e+00
  br i1 %15, label %16, label %30

16:                                               ; preds = %6
  %17 = fadd fast <2 x float> %9, <float 0.000000e+00, float 0x4003418940000000>
  %18 = tail call fast <2 x float> @air.fast_fabs.v2f32(<2 x float> %17) #6
  %19 = fadd fast <2 x float> %18, splat (float 0xBFD37CEDA0000000)
  %20 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> %19, <2 x float> zeroinitializer) #6
  %21 = tail call fast float @air.dot.v2f32(<2 x float> %20, <2 x float> %20) #6
  %22 = tail call fast float @air.fast_sqrt.f32(float %21) #6
  %23 = extractelement <2 x float> %19, i64 0
  %24 = extractelement <2 x float> %19, i64 1
  %25 = tail call fast float @air.fast_fmax.f32(float %23, float %24) #6
  %26 = tail call fast float @air.fast_fmin.f32(float %25, float 0.000000e+00) #6
  %27 = fadd fast float %22, %26
  %28 = fsub fast float 0x3FBC28F5C0000000, %27
  %29 = tail call fast float @air.fast_fmax.f32(float %14, float %28) #6
  br label %30

30:                                               ; preds = %16, %6
  %31 = phi float [ %29, %16 ], [ %14, %6 ]
  %32 = fneg fast float %31
  %33 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %32) #6
  %34 = fpext half %5 to float
  %35 = fmul fast float %34, %3
  %36 = fmul fast float %35, 2.000000e+00
  %37 = fsub fast float 4.000000e+00, %36
  %38 = fmul fast float %35, 0x3FA99999A0000000
  %39 = fsub fast float %33, %38
  %40 = fmul fast float %39, -6.000000e+01
  %41 = tail call fast float @air.fast_pow.f32(float %37, float %40) #6
  %42 = tail call fast float @air.fast_saturate.f32(float %41) #6
  %43 = tail call fast float @air.mix.f32(float 0x3FE6666660000000, float 0x3FF3333340000000, float %3) #6
  %44 = fmul fast float %43, 9.000000e+01
  %45 = fadd fast float %44, -1.200000e+02
  %46 = fmul fast float %45, %33
  %47 = tail call fast float @air.fast_pow.f32(float 2.000000e+00, float %46) #6
  %48 = fmul fast float %43, 0x3FA99999A0000000
  %49 = fmul fast float %33, 4.000000e+00
  %50 = fsub fast float 1.000000e+00, %49
  %51 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %50) #6
  %52 = fmul fast float %48, %51
  %53 = fsub fast float %47, %52
  %54 = fadd fast float %34, 0x3FE6666660000000
  %55 = fmul fast float %34, 2.000000e+00
  %56 = fmul fast float %42, 0x3FE99999A0000000
  %57 = tail call fast float @air.fast_pow.f32(float %56, float 2.000000e+00) #6
  %58 = tail call fast float @air.fast_pow.f32(float 1.000000e+00, float 2.000000e+00) #6
  %59 = fadd fast float %58, %57
  %60 = fdiv fast float %57, %59
  %61 = tail call fast float @air.fast_pow.f32(float %60, float 5.000000e-01) #6
  %62 = fmul fast float %61, %54
  %63 = tail call fast float @air.fast_pow.f32(float %53, float 2.000000e+00) #6
  %64 = fadd fast float %63, %58
  %65 = fdiv fast float %63, %64
  %66 = tail call fast float @air.fast_pow.f32(float %65, float 5.000000e-01) #6
  %67 = fmul fast float %55, %66
  %68 = fadd fast float %67, %62
  %69 = fptrunc float %68 to half
  ret half %69
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_pow.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fmax.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fabs.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: inlinehint mustprogress nofree nosync nounwind willreturn memory(read)
define internal fastcc float @_ZL14edgeLightC2SDFDv2_fS_Dv4_f(<2 x float> noundef %0, <2 x float> noundef %1, <4 x float> noundef %2) unnamed_addr #4 {
  %4 = load i8, ptr addrspace(2) @_ZL17usePerCornerRadii, align 1, !tbaa !30, !range !34
  %5 = icmp eq i8 %4, 0
  br i1 %5, label %19, label %6

6:                                                ; preds = %3
  %7 = extractelement <2 x float> %0, i64 0
  %8 = fcmp fast olt float %7, 0.000000e+00
  %9 = extractelement <2 x float> %0, i64 1
  %10 = fcmp fast olt float %9, 0.000000e+00
  br i1 %8, label %11, label %15

11:                                               ; preds = %6
  %12 = extractelement <4 x float> %2, i64 0
  %13 = extractelement <4 x float> %2, i64 2
  %14 = select fast i1 %10, float %12, float %13
  br label %21

15:                                               ; preds = %6
  %16 = extractelement <4 x float> %2, i64 1
  %17 = extractelement <4 x float> %2, i64 3
  %18 = select fast i1 %10, float %16, float %17
  br label %21

19:                                               ; preds = %3
  %20 = extractelement <4 x float> %2, i64 0
  br label %21

21:                                               ; preds = %19, %15, %11
  %22 = phi float [ %20, %19 ], [ %14, %11 ], [ %18, %15 ]
  %23 = tail call fast <2 x float> @air.fast_fabs.v2f32(<2 x float> %0) #6
  %24 = fsub fast <2 x float> %23, %1
  %25 = insertelement <2 x float> poison, float %22, i64 0
  %26 = shufflevector <2 x float> %25, <2 x float> poison, <2 x i32> zeroinitializer
  %27 = fadd fast <2 x float> %24, %26
  %28 = extractelement <2 x float> %27, i64 0
  %29 = extractelement <2 x float> %27, i64 1
  %30 = tail call fast float @air.fast_fmin.f32(float %28, float %29) #6
  %31 = fcmp fast olt float %30, 0.000000e+00
  br i1 %31, label %32, label %35

32:                                               ; preds = %21
  %33 = tail call fast float @air.fast_fmax.f32(float %28, float %29) #6
  %34 = fsub fast float %33, %22
  br label %75

35:                                               ; preds = %21
  %36 = fsub fast float %28, %29
  %37 = tail call fast float @air.fast_fabs.f32(float %36) #6
  %38 = insertelement <2 x float> undef, float %37, i64 0
  %39 = fsub fast float %29, %22
  %40 = fadd fast float %39, %28
  %41 = insertelement <2 x float> %38, float %40, i64 1
  %42 = fdiv fast <2 x float> %41, %26
  %43 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %42) #6
  %44 = extractelement <2 x half> %43, i64 1
  %45 = fadd fast half %44, 0xH3800
  %46 = fmul fast half %45, 0xH3955
  %47 = extractelement <2 x half> %43, i64 0
  %48 = fmul fast half %47, %47
  %49 = fmul fast half %46, %46
  %50 = fmul fast half %49, %46
  %51 = fadd fast half %50, %48
  %52 = tail call fast half @air.fabs.f16(half %51) #6
  %53 = tail call fast half @air.sqrt.f16(half %52) #6
  %54 = fadd fast half %53, %47
  %55 = tail call fast half @air.pow.f16(half %54, half 0xH3555) #6
  %56 = fpext half %55 to float
  %57 = fadd fast float %56, 0x3E7AD7F2A0000000
  %58 = fptrunc float %57 to half
  %59 = fdiv fast half %46, %58
  %60 = fsub fast half %58, %59
  %61 = insertelement <2 x half> undef, half %60, i64 0
  %62 = fmul fast half %60, %60
  %63 = fsub fast half 0xH3C00, %62
  %64 = fmul fast half %63, 0xH3800
  %65 = insertelement <2 x half> %61, half %64, i64 1
  %66 = fsub fast <2 x half> %43, %65
  %67 = tail call fast half @air.dot.v2f16(<2 x half> %66, <2 x half> %66) #6
  %68 = tail call fast half @air.sqrt.f16(half %67) #6
  %69 = fsub fast half %44, %64
  %70 = tail call fast half @air.sign.f16(half %69) #6
  %71 = fmul fast half %70, %68
  %72 = fpext half %71 to float
  %73 = fmul fast float %22, 0x3FE6A09E60000000
  %74 = fmul fast float %73, %72
  br label %75

75:                                               ; preds = %35, %32
  %76 = phi float [ %34, %32 ], [ %74, %35 ]
  ret float %76
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sign.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sqrt.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.pow.f16(half, half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fabs.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_3d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <3 x float>, i1, <3 x i32>, i1, float, float, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_cos.f32(float) local_unnamed_addr #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nosync nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { inlinehint mustprogress nofree nosync nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { convergent nobuiltin "no-builtins" }
attributes #9 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.function_constants = !{!28}
!air.sampler_states = !{!29}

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
!15 = !{ptr @EdgeLightFragment2, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half2"}
!18 = !{!19, !20, !21, !22, !23, !24, !26}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.fragment_input", !"generated(18normalizedPositionDv2_f)", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"normalizedPosition"}
!21 = !{i32 2, !"air.fragment_input", !"generated(14noiseTexOffsetDv3_f)", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"noiseTexOffset"}
!22 = !{i32 3, !"air.fragment_input", !"generated(11noiseCenterDv2_f)", !"air.flat", !"air.arg_type_name", !"float2", !"air.arg_name", !"noiseCenter"}
!23 = !{i32 4, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture3d<half, sample>", !"air.arg_name", !"noiseTexture"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 24, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 24, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"SUICEdgeLightFragUniforms", !"air.arg_name", !"uniforms"}
!25 = !{i32 0, i32 8, i32 0, !"float2", !"burstCenter", i32 8, i32 4, i32 0, !"half2", !"direction", i32 12, i32 2, i32 0, !"half", !"directionRadius", i32 14, i32 2, i32 0, !"half", !"falloffScale", i32 16, i32 2, i32 0, !"half", !"time", i32 18, i32 2, i32 0, !"half", !"noiseRotation", i32 20, i32 2, i32 0, !"half", !"defaultFlameOpacity"}
!26 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 48, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !27, !"air.arg_type_size", i32 48, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"SUICEdgeLightLayoutInfo", !"air.arg_name", !"layoutInfo"}
!27 = !{i32 0, i32 8, i32 0, !"float2", !"resolution", i32 8, i32 4, i32 0, !"float", !"yxRatio", i32 16, i32 16, i32 0, !"float4", !"screenRadii", i32 32, i32 4, i32 0, !"float", !"falloffCoefficient", i32 36, i32 2, i32 0, !"half", !"flameScale", i32 38, i32 2, i32 0, !"half", !"flameScaleDucked", i32 40, i32 2, i32 0, !"half", !"burstOpacity", i32 42, i32 2, i32 0, !"half", !"contrast"}
!28 = !{ptr addrspace(2) @_Z17usePerCornerRadii.MTL_FC_INIT_0_b, !"bool", !"usePerCornerRadii", i32 0, i1 true}
!29 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!30 = !{!31, !31, i64 0}
!31 = !{!"bool", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !{i8 0, i8 2}
!35 = !{!36, !38, i64 18}
!36 = !{!"_ZTS25SUICEdgeLightFragUniforms", !37, i64 0, !38, i64 8, !38, i64 12, !38, i64 14, !38, i64 16, !38, i64 18, !38, i64 20}
!37 = !{!"float", !32, i64 0}
!38 = !{!"half", !32, i64 0}
!39 = !{!40}
!40 = distinct !{!40, !41, !"air-alias-scope-arg(5)"}
!41 = distinct !{!41, !"air-alias-scopes(EdgeLightFragment2)"}
!42 = !{!43, !44}
!43 = distinct !{!43, !41, !"air-alias-scope-textures"}
!44 = distinct !{!44, !41, !"air-alias-scope-arg(6)"}
!45 = !{!36, !38, i64 16}
!46 = !{!44}
!47 = !{!43, !40}
!48 = !{!32, !32, i64 0}
!49 = !{!36, !38, i64 20}
!50 = !{!51, !37, i64 8}
!51 = !{!"_ZTS23SUICEdgeLightLayoutInfo", !37, i64 0, !37, i64 8, !37, i64 16, !37, i64 32, !38, i64 36, !38, i64 38, !38, i64 40, !38, i64 42}
!52 = !{!36, !38, i64 12}
!53 = !{!36, !38, i64 14}
!54 = !{!51, !38, i64 38}
!55 = !{!51, !38, i64 40}
!56 = !{!51, !38, i64 42}
