source_filename = "glass_background_r_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassBackgroundUniforms.36.171 = type { <4 x float>, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, float, float, float, float, <2 x float>, float, float, float, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, <2 x float> }
%struct.GlassBackgroundUniformsExt.37.172 = type { float, float, float, float, float, i8, i8, i8, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @glass_background_r_lpf(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) "air-buffer-no-alias" %5, ptr addrspace(2) noundef align 4 dereferenceable(28) "air-buffer-no-alias" %6, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %7) local_unnamed_addr #0 {
  %9 = tail call fast fastcc <4 x float> @_Z25glass_background_base_texILb0ELb1ELb0EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %1, <2 x float> noundef %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) %5, ptr addrspace(2) noundef align 4 dereferenceable(28) %6, ptr addrspace(2) noundef align 4 dereferenceable(4) %7) #6
  ret <4 x float> %9
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x float> @_Z25glass_background_base_texILb0ELb1ELb0EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, ptr addrspace(1) %2, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #0 {
  %8 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %9 = extractvalue { <4 x float>, i8 } %8, 0
  %10 = extractelement <4 x float> %9, i64 0
  %11 = tail call fast float @air.fwidth.f32(float %10) #8
  %12 = tail call fast float @air.fast_fmax.f32(float %11, float 0x3F1A36E2E0000000) #9
  %13 = fdiv fast float %10, %12
  %14 = fsub fast float 5.000000e-01, %13
  %15 = tail call fast float @air.fast_saturate.f32(float %14) #9
  %16 = extractelement <4 x float> %9, i64 3
  %17 = fmul fast float %15, %16
  %18 = fcmp fast olt float %17, 1.000000e+00
  br i1 %18, label %19, label %26

19:                                               ; preds = %7
  %20 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %4, i64 0, i32 13
  %21 = load <2 x float>, ptr addrspace(2) %20, align 16, !tbaa !31
  %22 = fadd fast <2 x float> %21, %1
  %23 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %24 = extractvalue { <4 x float>, i8 } %23, 0
  %25 = shufflevector <4 x float> %24, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %26

26:                                               ; preds = %19, %7
  %27 = phi <2 x float> [ %25, %19 ], [ zeroinitializer, %7 ]
  %28 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %4, i64 0, i32 49
  %29 = load float, ptr addrspace(2) %28, align 16, !tbaa !34
  %30 = fcmp fast ogt float %29, 0.000000e+00
  br i1 %30, label %31, label %44

31:                                               ; preds = %26
  %32 = fcmp fast ogt float %17, 0.000000e+00
  br i1 %32, label %37, label %33

33:                                               ; preds = %31
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %4, i64 0, i32 50
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !38
  %36 = fcmp fast olt float %35, 1.000000e+00
  br i1 %36, label %37, label %44

37:                                               ; preds = %33, %31
  %38 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %4, i64 0, i32 46
  %39 = load <2 x float>, ptr addrspace(2) %38, align 16, !tbaa !31
  %40 = fadd fast <2 x float> %39, %1
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = shufflevector <4 x float> %42, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %44

44:                                               ; preds = %37, %33, %26
  %45 = phi <2 x float> [ %43, %37 ], [ zeroinitializer, %33 ], [ zeroinitializer, %26 ]
  %46 = shufflevector <4 x float> %9, <4 x float> poison, <2 x i32> <i32 1, i32 2>
  %47 = tail call fast fastcc <4 x float> @_Z21glass_background_baseILb0ELb1ELb0EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %27, <2 x float> noundef %45, float noundef %10, float noundef %12, <2 x float> noundef %46, float noundef %17, float noundef %16, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) #6
  ret <4 x float> %47
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x float> @_Z21glass_background_baseILb0ELb1ELb0EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, <2 x float> noundef %2, float noundef %3, float noundef %4, <2 x float> noundef %5, float noundef %6, float noundef %7, ptr addrspace(1) %8, ptr addrspace(2) noundef align 16 dereferenceable(320) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %10, ptr addrspace(2) noundef align 4 dereferenceable(4) %11) unnamed_addr #1 {
  %13 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 0
  %14 = load <4 x float>, ptr addrspace(2) %13, align 16
  %15 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %16 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %15) #9
  %17 = insertelement <2 x float> undef, float %16, i64 0
  %18 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %19 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %18) #9
  %20 = insertelement <2 x float> %17, float %19, i64 1
  %21 = fcmp fast olt float %6, 1.000000e+00
  br i1 %21, label %22, label %70

22:                                               ; preds = %12
  %23 = extractelement <2 x float> %1, i64 0
  %24 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 15
  %25 = load float, ptr addrspace(2) %24, align 4, !tbaa !39
  %26 = fmul fast float %25, %23
  %27 = fptrunc float %26 to half
  %28 = fmul fast half %27, 0xH3400
  %29 = fadd fast half %28, 0xH3800
  %30 = tail call fast half @air.saturate.f16(half %29) #9
  %31 = fmul fast half %30, 0xH4400
  %32 = fadd fast half %31, 0xHC000
  %33 = fmul fast half %32, %32
  %34 = tail call fast half @air.fma.f16(half 0xH1A0D, half %33, half 0xHA869) #9
  %35 = tail call fast half @air.fma.f16(half %34, half %33, half 0xH3162) #9
  %36 = tail call fast half @air.fma.f16(half %35, half %33, half 0xHB87C) #9
  %37 = tail call fast half @air.fma.f16(half %36, half %32, half 0xH3800) #9
  %38 = fpext half %37 to float
  %39 = extractelement <2 x float> %1, i64 1
  %40 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 41
  %41 = load float, ptr addrspace(2) %40, align 4, !tbaa !40
  %42 = fmul fast float %41, %39
  %43 = fmul fast float %42, %38
  %44 = fcmp fast oeq float %6, 0.000000e+00
  %45 = fcmp fast olt float %43, 0x3EB0C6F7A0000000
  %46 = select i1 %44, i1 %45, i1 false
  br i1 %46, label %47, label %48

47:                                               ; preds = %22
  tail call void @air.discard_fragment() #10
  br label %48

48:                                               ; preds = %47, %22
  %49 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 22
  %50 = load <4 x half>, ptr addrspace(2) %49, align 16
  %51 = extractelement <4 x half> %50, i64 3
  %52 = fpext half %51 to float
  %53 = insertelement <4 x float> undef, float %52, i64 0
  %54 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 23
  %55 = load <4 x half>, ptr addrspace(2) %54, align 8
  %56 = extractelement <4 x half> %55, i64 3
  %57 = fpext half %56 to float
  %58 = insertelement <4 x float> %53, float %57, i64 1
  %59 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 24
  %60 = load <4 x half>, ptr addrspace(2) %59, align 16
  %61 = extractelement <4 x half> %60, i64 3
  %62 = fpext half %61 to float
  %63 = insertelement <4 x float> %58, float %62, i64 2
  %64 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 26
  %65 = load float, ptr addrspace(2) %64, align 4, !tbaa !41
  %66 = insertelement <4 x float> %63, float %65, i64 3
  %67 = insertelement <4 x float> poison, float %43, i64 0
  %68 = shufflevector <4 x float> %67, <4 x float> poison, <4 x i32> zeroinitializer
  %69 = fmul fast <4 x float> %66, %68
  br label %70

70:                                               ; preds = %48, %12
  %71 = phi <4 x float> [ %69, %48 ], [ zeroinitializer, %12 ]
  %72 = fcmp fast ogt float %6, 0.000000e+00
  br i1 %72, label %73, label %277

73:                                               ; preds = %70
  %74 = fneg fast float %3
  %75 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 2
  %76 = load float, ptr addrspace(2) %75, align 4, !tbaa !42
  %77 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 1
  %78 = load float, ptr addrspace(2) %77, align 16, !tbaa !43
  %79 = fmul fast float %76, %74
  %80 = tail call fast float @air.fast_saturate.f32(float %79) #9
  %81 = fsub fast float 2.000000e+00, %80
  %82 = fmul fast float %81, %80
  %83 = tail call fast float @air.fast_sqrt.f32(float %82) #9
  %84 = tail call fast float @air.fast_saturate.f32(float %83) #9
  %85 = fmul fast float %84, %78
  %86 = fsub fast float %78, %85
  %87 = fadd fast float %86, %3
  %88 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 31
  %89 = load float, ptr addrspace(2) %88, align 16, !tbaa !44
  %90 = insertelement <3 x float> undef, float %89, i64 0
  %91 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 32
  %92 = load float, ptr addrspace(2) %91, align 4, !tbaa !45
  %93 = insertelement <3 x float> %90, float %92, i64 1
  %94 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 33
  %95 = load float, ptr addrspace(2) %94, align 8, !tbaa !46
  %96 = insertelement <3 x float> %93, float %95, i64 2
  %97 = insertelement <3 x float> undef, float %92, i64 0
  %98 = insertelement <3 x float> %97, float %95, i64 1
  %99 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 34
  %100 = load float, ptr addrspace(2) %99, align 4, !tbaa !47
  %101 = insertelement <3 x float> %98, float %100, i64 2
  %102 = insertelement <3 x float> poison, float %87, i64 0
  %103 = shufflevector <3 x float> %102, <3 x float> poison, <3 x i32> zeroinitializer
  %104 = fsub fast <3 x float> %101, %96
  %105 = fdiv fast <3 x float> splat (float 1.000000e+00), %104
  %106 = fneg fast <3 x float> %96
  %107 = fdiv fast <3 x float> %106, %104
  %108 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %103, <3 x float> %105, <3 x float> %107) #9
  %109 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %108) #9
  %110 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 28
  %111 = load float, ptr addrspace(2) %110, align 4, !tbaa !48
  %112 = insertelement <3 x float> undef, float %111, i64 0
  %113 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 29
  %114 = load float, ptr addrspace(2) %113, align 8, !tbaa !49
  %115 = insertelement <3 x float> %112, float %114, i64 1
  %116 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 30
  %117 = load float, ptr addrspace(2) %116, align 4, !tbaa !50
  %118 = insertelement <3 x float> %115, float %117, i64 2
  %119 = fmul fast <3 x float> %118, %109
  %120 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 27
  %121 = load float, ptr addrspace(2) %120, align 16, !tbaa !51
  %122 = extractelement <3 x float> %119, i64 0
  %123 = extractelement <3 x float> %119, i64 1
  %124 = extractelement <3 x float> %119, i64 2
  %125 = fadd fast float %122, %123
  %126 = fadd fast float %125, %124
  %127 = fsub fast float %121, %126
  %128 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 7
  %129 = load float, ptr addrspace(2) %128, align 8, !tbaa !52
  %130 = fmul fast float %127, %129
  %131 = insertelement <2 x float> poison, float %86, i64 0
  %132 = shufflevector <2 x float> %131, <2 x float> poison, <2 x i32> zeroinitializer
  %133 = fmul fast <2 x float> %132, %20
  %134 = fadd fast <2 x float> %133, %0
  %135 = fcmp fast olt float %130, 2.000000e+00
  %136 = fmul fast float %130, 5.000000e-01
  %137 = fadd fast float %136, 1.000000e+00
  %138 = select i1 %135, float %137, float %130
  %139 = tail call fast float @air.fast_log2.f32(float %138) #9
  %140 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %139) #9
  %141 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %134, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #7
  %142 = extractvalue { <4 x float>, i8 } %141, 0
  %143 = shufflevector <4 x float> %142, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %144 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %143) #9
  %145 = fcmp fast olt <3 x float> %144, splat (float 0x3EB0C6F7A0000000)
  %146 = select reassoc nsz arcp contract afn <3 x i1> %145, <3 x float> zeroinitializer, <3 x float> %143
  %147 = extractelement <4 x float> %142, i64 3
  %148 = tail call fast float @air.fast_fmax.f32(float %147, float 0x3EB0C6F7A0000000) #9
  %149 = insertelement <3 x float> poison, float %148, i64 0
  %150 = shufflevector <3 x float> %149, <3 x float> poison, <3 x i32> zeroinitializer
  %151 = fdiv fast <3 x float> %146, %150
  %152 = shufflevector <3 x float> %151, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %153 = insertelement <4 x float> %152, float 1.000000e+00, i64 3
  %154 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 42
  %155 = load float, ptr addrspace(2) %154, align 16, !tbaa !53
  %156 = fcmp fast ogt float %155, 0.000000e+00
  br i1 %156, label %157, label %215

157:                                              ; preds = %73
  %158 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 4
  %159 = load float, ptr addrspace(2) %158, align 4, !tbaa !54
  %160 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 3
  %161 = load float, ptr addrspace(2) %160, align 8, !tbaa !55
  %162 = fmul fast float %159, %74
  %163 = tail call fast float @air.fast_saturate.f32(float %162) #9
  %164 = fsub fast float 2.000000e+00, %163
  %165 = fmul fast float %164, %163
  %166 = tail call fast float @air.fast_sqrt.f32(float %165) #9
  %167 = tail call fast float @air.fast_saturate.f32(float %166) #9
  %168 = fmul fast float %167, %161
  %169 = fsub fast float %161, %168
  %170 = fadd fast float %169, %3
  %171 = insertelement <3 x float> poison, float %170, i64 0
  %172 = shufflevector <3 x float> %171, <3 x float> poison, <3 x i32> zeroinitializer
  %173 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %172, <3 x float> %105, <3 x float> %107) #9
  %174 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %173) #9
  %175 = fmul fast <3 x float> %174, %118
  %176 = extractelement <3 x float> %175, i64 0
  %177 = extractelement <3 x float> %175, i64 1
  %178 = extractelement <3 x float> %175, i64 2
  %179 = fadd fast float %176, %177
  %180 = fadd fast float %179, %178
  %181 = fsub fast float %121, %180
  %182 = fmul fast float %181, %129
  %183 = insertelement <2 x float> poison, float %169, i64 0
  %184 = shufflevector <2 x float> %183, <2 x float> poison, <2 x i32> zeroinitializer
  %185 = fmul fast <2 x float> %184, %20
  %186 = fadd fast <2 x float> %185, %0
  %187 = fcmp fast olt float %182, 2.000000e+00
  %188 = fmul fast float %182, 5.000000e-01
  %189 = fadd fast float %188, 1.000000e+00
  %190 = select i1 %187, float %189, float %182
  %191 = tail call fast float @air.fast_log2.f32(float %190) #9
  %192 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %191) #9
  %193 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %186, i1 true, <2 x i32> zeroinitializer, i1 true, float %192, float 0.000000e+00, i32 0) #7
  %194 = extractvalue { <4 x float>, i8 } %193, 0
  %195 = shufflevector <4 x float> %194, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %196 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %195) #9
  %197 = fcmp fast olt <3 x float> %196, splat (float 0x3EB0C6F7A0000000)
  %198 = select reassoc nsz arcp contract afn <3 x i1> %197, <3 x float> zeroinitializer, <3 x float> %195
  %199 = shufflevector <3 x float> %198, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %200 = shufflevector <4 x float> %199, <4 x float> %194, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %201 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 5
  %202 = load float, ptr addrspace(2) %201, align 16, !tbaa !56
  %203 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 6
  %204 = load float, ptr addrspace(2) %203, align 4, !tbaa !57
  %205 = fsub fast float %204, %202
  %206 = fdiv fast float 1.000000e+00, %205
  %207 = fneg fast float %202
  %208 = fdiv fast float %207, %205
  %209 = tail call fast float @air.fma.f32(float %3, float %206, float %208) #9
  %210 = tail call fast float @air.fast_saturate.f32(float %209) #9
  %211 = fmul fast float %210, %155
  %212 = insertelement <4 x float> poison, float %211, i64 0
  %213 = shufflevector <4 x float> %212, <4 x float> poison, <4 x i32> zeroinitializer
  %214 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %153, <4 x float> %200, <4 x float> %213) #9
  br label %215

215:                                              ; preds = %157, %73
  %216 = phi <4 x float> [ %214, %157 ], [ %153, %73 ]
  %217 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 38
  %218 = load float, ptr addrspace(2) %217, align 4, !tbaa !58
  %219 = fcmp fast ogt float %218, 0.000000e+00
  br i1 %219, label %220, label %277

220:                                              ; preds = %215
  %221 = shufflevector <4 x float> %216, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %222 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.172, ptr addrspace(2) %10, i64 0, i32 4
  %223 = load float, ptr addrspace(2) %222, align 4, !tbaa !59
  %224 = fcmp fast ogt float %223, 0.000000e+00
  br i1 %224, label %225, label %242

225:                                              ; preds = %220
  %226 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %221) #9
  %227 = fmul fast float %226, %223
  %228 = fsub fast float 1.000000e+00, %227
  %229 = tail call fast float @air.fast_saturate.f32(float %228) #9
  %230 = insertelement <3 x float> poison, float %229, i64 0
  %231 = shufflevector <3 x float> %230, <3 x float> poison, <3 x i32> zeroinitializer
  %232 = fmul fast <3 x float> %231, %221
  %233 = fsub fast float 1.000000e+00, %229
  %234 = fmul fast float %233, 0x3FD3333340000000
  %235 = fadd fast float %234, 1.000000e+00
  %236 = fmul fast float %229, %226
  %237 = insertelement <3 x float> poison, float %236, i64 0
  %238 = shufflevector <3 x float> %237, <3 x float> poison, <3 x i32> zeroinitializer
  %239 = insertelement <3 x float> poison, float %235, i64 0
  %240 = shufflevector <3 x float> %239, <3 x float> poison, <3 x i32> zeroinitializer
  %241 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %238, <3 x float> %232, <3 x float> %240) #9
  br label %242

242:                                              ; preds = %225, %220
  %243 = phi <3 x float> [ %241, %225 ], [ %221, %220 ]
  %244 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 16
  %245 = load <4 x half>, ptr addrspace(2) %244, align 16
  %246 = shufflevector <4 x half> %245, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %247 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %246) #9
  %248 = tail call fast float @air.dot.v3f32(<3 x float> %243, <3 x float> %247) #9
  %249 = insertelement <3 x float> undef, float %248, i64 0
  %250 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 17
  %251 = load <4 x half>, ptr addrspace(2) %250, align 8
  %252 = shufflevector <4 x half> %251, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %253 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %252) #9
  %254 = tail call fast float @air.dot.v3f32(<3 x float> %243, <3 x float> %253) #9
  %255 = insertelement <3 x float> %249, float %254, i64 1
  %256 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 18
  %257 = load <4 x half>, ptr addrspace(2) %256, align 16
  %258 = shufflevector <4 x half> %257, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %259 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %258) #9
  %260 = tail call fast float @air.dot.v3f32(<3 x float> %243, <3 x float> %259) #9
  %261 = insertelement <3 x float> %255, float %260, i64 2
  %262 = extractelement <4 x half> %245, i64 3
  %263 = fpext half %262 to float
  %264 = insertelement <3 x float> undef, float %263, i64 0
  %265 = extractelement <4 x half> %251, i64 3
  %266 = fpext half %265 to float
  %267 = insertelement <3 x float> %264, float %266, i64 1
  %268 = extractelement <4 x half> %257, i64 3
  %269 = fpext half %268 to float
  %270 = insertelement <3 x float> %267, float %269, i64 2
  %271 = fadd fast <3 x float> %261, %270
  %272 = insertelement <3 x float> poison, float %218, i64 0
  %273 = shufflevector <3 x float> %272, <3 x float> poison, <3 x i32> zeroinitializer
  %274 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %221, <3 x float> %271, <3 x float> %273) #9
  %275 = shufflevector <3 x float> %274, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %276 = shufflevector <4 x float> %275, <4 x float> %216, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %277

277:                                              ; preds = %242, %215, %70
  %278 = phi <4 x float> [ %276, %242 ], [ %216, %215 ], [ zeroinitializer, %70 ]
  %279 = insertelement <4 x float> poison, float %6, i64 0
  %280 = shufflevector <4 x float> %279, <4 x float> poison, <4 x i32> zeroinitializer
  %281 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %71, <4 x float> %278, <4 x float> %280) #9
  %282 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 43
  %283 = load float, ptr addrspace(2) %282, align 4, !tbaa !62
  %284 = fcmp fast ogt float %283, 0.000000e+00
  br i1 %284, label %285, label %315

285:                                              ; preds = %277
  %286 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 44
  %287 = load float, ptr addrspace(2) %286, align 8, !tbaa !63
  %288 = fsub fast float %3, %287
  %289 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.171, ptr addrspace(2) %9, i64 0, i32 45
  %290 = load float, ptr addrspace(2) %289, align 4, !tbaa !64
  %291 = fmul fast float %288, %290
  %292 = tail call fast float @air.fast_saturate.f32(float %291) #9
  %293 = fsub fast float 1.000000e+00, %292
  %294 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.172, ptr addrspace(2) %10, i64 0, i32 2
  %295 = load float, ptr addrspace(2) %294, align 4, !tbaa !65
  %296 = extractelement <4 x float> %281, i64 3
  %297 = tail call fast float @air.fast_fmax.f32(float %296, float 0x3EB0C6F7A0000000) #9
  %298 = insertelement <3 x float> poison, float %297, i64 0
  %299 = shufflevector <3 x float> %298, <3 x float> poison, <3 x i32> zeroinitializer
  %300 = shufflevector <4 x float> %281, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %301 = insertelement <3 x float> poison, float %295, i64 0
  %302 = shufflevector <3 x float> %301, <3 x float> poison, <3 x i32> zeroinitializer
  %303 = fmul fast <3 x float> %302, %300
  %304 = tail call fast float @air.fast_saturate.f32(float %296) #9
  %305 = insertelement <3 x float> poison, float %304, i64 0
  %306 = shufflevector <3 x float> %305, <3 x float> poison, <3 x i32> zeroinitializer
  %307 = fmul fast <3 x float> %303, %306
  %308 = fdiv fast <3 x float> %307, %299
  %309 = shufflevector <3 x float> %308, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %310 = insertelement <4 x float> %309, float %304, i64 3
  %311 = fmul fast float %293, %283
  %312 = insertelement <4 x float> poison, float %311, i64 0
  %313 = shufflevector <4 x float> %312, <4 x float> poison, <4 x i32> zeroinitializer
  %314 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %281, <4 x float> %310, <4 x float> %313) #9
  br label %315

315:                                              ; preds = %285, %277
  %316 = phi <4 x float> [ %314, %285 ], [ %281, %277 ]
  %317 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.172, ptr addrspace(2) %10, i64 0, i32 3
  %318 = load float, ptr addrspace(2) %317, align 4, !tbaa !66
  %319 = fcmp fast ogt float %318, 0.000000e+00
  br i1 %319, label %320, label %367

320:                                              ; preds = %315
  %321 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.172, ptr addrspace(2) %10, i64 0, i32 5
  %322 = load i8, ptr addrspace(2) %321, align 4, !tbaa !67, !range !68
  %323 = icmp eq i8 %322, 0
  br i1 %323, label %353, label %324

324:                                              ; preds = %320
  %325 = shufflevector <4 x float> %316, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %326 = extractelement <4 x float> %316, i64 3
  %327 = tail call fast float @air.fast_fmax.f32(float %326, float 0x3EB0C6F7A0000000) #9
  %328 = insertelement <3 x float> poison, float %327, i64 0
  %329 = shufflevector <3 x float> %328, <3 x float> poison, <3 x i32> zeroinitializer
  %330 = fdiv fast <3 x float> %325, %329
  %331 = shufflevector <3 x float> %330, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %332 = shufflevector <4 x float> %331, <4 x float> %316, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %333 = extractelement <3 x float> %330, i64 0
  %334 = extractelement <3 x float> %330, i64 1
  %335 = tail call fast float @air.fast_fmax.f32(float %333, float %334) #9
  %336 = extractelement <3 x float> %330, i64 2
  %337 = tail call fast float @air.fast_fmax.f32(float %335, float %336) #9
  %338 = fcmp fast ogt float %337, %318
  br i1 %338, label %339, label %346

339:                                              ; preds = %324
  %340 = fdiv fast float %318, %337
  %341 = insertelement <3 x float> poison, float %340, i64 0
  %342 = shufflevector <3 x float> %341, <3 x float> poison, <3 x i32> zeroinitializer
  %343 = fmul fast <3 x float> %342, %330
  %344 = shufflevector <3 x float> %343, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %345 = shufflevector <4 x float> %344, <4 x float> %332, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %346

346:                                              ; preds = %339, %324
  %347 = phi <4 x float> [ %345, %339 ], [ %332, %324 ]
  %348 = shufflevector <4 x float> %316, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %349 = shufflevector <4 x float> %347, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %350 = fmul fast <3 x float> %349, %348
  %351 = shufflevector <3 x float> %350, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %352 = shufflevector <4 x float> %351, <4 x float> %347, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %367

353:                                              ; preds = %320
  %354 = extractelement <4 x float> %316, i64 3
  %355 = tail call fast float @air.fast_fmax.f32(float %354, float 0x3EB0C6F7A0000000) #9
  %356 = insertelement <3 x float> poison, float %355, i64 0
  %357 = shufflevector <3 x float> %356, <3 x float> poison, <3 x i32> zeroinitializer
  %358 = shufflevector <4 x float> %316, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %359 = fdiv fast <3 x float> %358, %357
  %360 = insertelement <3 x float> poison, float %318, i64 0
  %361 = shufflevector <3 x float> %360, <3 x float> poison, <3 x i32> zeroinitializer
  %362 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %359, <3 x float> splat (float -7.500000e-01), <3 x float> %361) #9
  %363 = shufflevector <4 x float> %316, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %364 = fmul fast <3 x float> %362, %363
  %365 = shufflevector <3 x float> %364, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %366 = shufflevector <4 x float> %365, <4 x float> %316, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %367

367:                                              ; preds = %353, %346, %315
  %368 = phi <4 x float> [ %352, %346 ], [ %366, %353 ], [ %316, %315 ]
  %369 = load float, ptr addrspace(2) %11, align 4, !tbaa !69
  %370 = insertelement <3 x float> poison, float %369, i64 0
  %371 = shufflevector <3 x float> %370, <3 x float> poison, <3 x i32> zeroinitializer
  %372 = shufflevector <4 x float> %368, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %373 = fmul fast <3 x float> %371, %372
  %374 = shufflevector <3 x float> %373, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %375 = shufflevector <4 x float> %374, <4 x float> %368, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %375
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_clamp.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.mix.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.mix.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fma.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_log2.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_saturate.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fma.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind willreturn
declare void @air.discard_fragment() local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fma.f16(half, half, half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nounwind willreturn
declare float @air.fwidth.f32(float) local_unnamed_addr #5

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { mustprogress nounwind willreturn }
attributes #5 = { convergent mustprogress nounwind willreturn }
attributes #6 = { convergent nobuiltin "no-builtins" }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { convergent nounwind willreturn }
attributes #9 = { nounwind willreturn memory(none) }
attributes #10 = { nounwind willreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!29, !30}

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
!15 = !{ptr @glass_background_r_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !24, !26, !28}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.fragment_input", !"generated(9texcoord1Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord1"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"source_texture"}
!23 = !{i32 4, !"air.texture", !"air.location_index", i32 4, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"sdf_texture"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 320, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 320, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"GlassBackgroundUniforms", !"air.arg_name", !"u"}
!25 = !{i32 0, i32 16, i32 0, !"float4", !"displacement_mat", i32 16, i32 4, i32 0, !"float", !"inner_refraction_amount", i32 20, i32 4, i32 0, !"float", !"inner_refraction_inv_height", i32 24, i32 4, i32 0, !"float", !"outer_refraction_amount", i32 28, i32 4, i32 0, !"float", !"outer_refraction_inv_height", i32 32, i32 4, i32 0, !"float", !"refraction_threshold0", i32 36, i32 4, i32 0, !"float", !"refraction_threshold1", i32 40, i32 4, i32 0, !"float", !"blur_radius", i32 44, i32 4, i32 0, !"float", !"edge_bleed_blur_radius", i32 48, i32 4, i32 0, !"float", !"edge_bleed_amount", i32 52, i32 4, i32 0, !"float", !"edge_bleed_inv_height", i32 56, i32 4, i32 0, !"float", !"shadow_amount", i32 60, i32 4, i32 0, !"float", !"shadow_inv_height", i32 64, i32 8, i32 0, !"float2", !"shadow_offset", i32 72, i32 4, i32 0, !"float", !"shadow_blur_radius", i32 76, i32 4, i32 0, !"float", !"shadow_inv_radius", i32 80, i32 8, i32 0, !"half4", !"face_cm0", i32 88, i32 8, i32 0, !"half4", !"face_cm1", i32 96, i32 8, i32 0, !"half4", !"face_cm2", i32 104, i32 8, i32 0, !"half4", !"bleed_cm0", i32 112, i32 8, i32 0, !"half4", !"bleed_cm1", i32 120, i32 8, i32 0, !"half4", !"bleed_cm2", i32 128, i32 8, i32 0, !"half4", !"shadow_cm0", i32 136, i32 8, i32 0, !"half4", !"shadow_cm1", i32 144, i32 8, i32 0, !"half4", !"shadow_cm2", i32 152, i32 4, i32 0, !"float", !"shadow_contribution", i32 156, i32 4, i32 0, !"float", !"shadow_face_opacity", i32 160, i32 4, i32 0, !"float", !"blur_alpha0", i32 164, i32 4, i32 0, !"float", !"blur_alpha1", i32 168, i32 4, i32 0, !"float", !"blur_alpha2", i32 172, i32 4, i32 0, !"float", !"blur_alpha3", i32 176, i32 4, i32 0, !"float", !"blur_dist0", i32 180, i32 4, i32 0, !"float", !"blur_dist1", i32 184, i32 4, i32 0, !"float", !"blur_dist2", i32 188, i32 4, i32 0, !"float", !"blur_dist3", i32 192, i32 4, i32 0, !"float", !"edge_bleed_dist0", i32 196, i32 4, i32 0, !"float", !"edge_bleed_dist1", i32 200, i32 4, i32 0, !"float", !"edge_bleed_opacity", i32 204, i32 4, i32 0, !"float", !"face_opacity", i32 208, i32 8, i32 0, !"float2", !"bleed_darken", i32 216, i32 4, i32 0, !"float", !"shadow_dist_offset", i32 220, i32 4, i32 0, !"float", !"shadow_opacity", i32 224, i32 4, i32 0, !"float", !"refraction_opacity", i32 228, i32 4, i32 0, !"float", !"holding_tone_opacity", i32 232, i32 4, i32 0, !"float", !"sdr_shadow_dist0", i32 236, i32 4, i32 0, !"float", !"sdr_shadow_inv", i32 240, i32 8, i32 0, !"float2", !"ring_shadow_offset", i32 248, i32 4, i32 0, !"float", !"ring_shadow_stroke_width", i32 252, i32 4, i32 0, !"float", !"ring_shadow_radius", i32 256, i32 4, i32 0, !"float", !"ring_shadow_opacity", i32 260, i32 4, i32 0, !"float", !"ring_shadow_mask", i32 264, i32 8, i32 0, !"float2", !"key_fill_highlight_dir", i32 272, i32 4, i32 0, !"float", !"key_fill_highlight_height", i32 276, i32 4, i32 0, !"float", !"key_fill_highlight_spread", i32 280, i32 4, i32 0, !"float", !"key_fill_highlight_amount", i32 284, i32 4, i32 0, !"float", !"key_fill_highlight_effect_offset", i32 288, i32 4, i32 0, !"float", !"key_fill_highlight_color_bias", i32 292, i32 4, i32 0, !"float", !"blur_fill_blur_radius", i32 296, i32 4, i32 0, !"float", !"blur_fill_lighten_opacity", i32 300, i32 4, i32 0, !"float", !"blur_fill_darken_opacity", i32 304, i32 4, i32 0, !"float", !"blur_fill_normal_opacity", i32 308, i32 4, i32 0, !"float", !"aberration_amount", i32 312, i32 8, i32 0, !"float2", !"aberration_dir"}
!26 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 28, !"air.location_index", i32 9, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !27, !"air.arg_type_size", i32 28, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"GlassBackgroundUniformsExt", !"air.arg_name", !"u_ext"}
!27 = !{i32 0, i32 4, i32 0, !"float", !"inv_aberration_height", i32 4, i32 4, i32 0, !"float", !"aberration_offset", i32 8, i32 4, i32 0, !"float", !"sdr_white_value", i32 12, i32 4, i32 0, !"float", !"clamp_limit", i32 16, i32 4, i32 0, !"float", !"face_color_matrix_max_luma_complement", i32 20, i32 1, i32 0, !"bool", !"preserve_hue", i32 21, i32 1, i32 0, !"bool", !"blur_fill_enabled", i32 22, i32 1, i32 0, !"bool", !"stroke_mode", i32 23, i32 1, i32 0, !"bool", !"highlight_extension", i32 24, i32 1, i32 0, !"bool", !"wants_highlight_bias_correction"}
!28 = !{i32 7, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"edr_scale"}
!29 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.4}
!30 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!31 = !{!32, !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !{!35, !36, i64 256}
!35 = !{!"_ZTS23GlassBackgroundUniforms", !36, i64 0, !36, i64 16, !36, i64 20, !36, i64 24, !36, i64 28, !36, i64 32, !36, i64 36, !36, i64 40, !36, i64 44, !36, i64 48, !36, i64 52, !36, i64 56, !36, i64 60, !36, i64 64, !36, i64 72, !36, i64 76, !37, i64 80, !37, i64 88, !37, i64 96, !37, i64 104, !37, i64 112, !37, i64 120, !37, i64 128, !37, i64 136, !37, i64 144, !36, i64 152, !36, i64 156, !36, i64 160, !36, i64 164, !36, i64 168, !36, i64 172, !36, i64 176, !36, i64 180, !36, i64 184, !36, i64 188, !36, i64 192, !36, i64 196, !36, i64 200, !36, i64 204, !36, i64 208, !36, i64 216, !36, i64 220, !36, i64 224, !36, i64 228, !36, i64 232, !36, i64 236, !36, i64 240, !36, i64 248, !36, i64 252, !36, i64 256, !36, i64 260, !36, i64 264, !36, i64 272, !36, i64 276, !36, i64 280, !36, i64 284, !36, i64 288, !36, i64 292, !36, i64 296, !36, i64 300, !36, i64 304, !36, i64 308, !36, i64 312}
!36 = !{!"float", !32, i64 0}
!37 = !{!"half", !32, i64 0}
!38 = !{!35, !36, i64 260}
!39 = !{!35, !36, i64 76}
!40 = !{!35, !36, i64 220}
!41 = !{!35, !36, i64 156}
!42 = !{!35, !36, i64 20}
!43 = !{!35, !36, i64 16}
!44 = !{!35, !36, i64 176}
!45 = !{!35, !36, i64 180}
!46 = !{!35, !36, i64 184}
!47 = !{!35, !36, i64 188}
!48 = !{!35, !36, i64 164}
!49 = !{!35, !36, i64 168}
!50 = !{!35, !36, i64 172}
!51 = !{!35, !36, i64 160}
!52 = !{!35, !36, i64 40}
!53 = !{!35, !36, i64 224}
!54 = !{!35, !36, i64 28}
!55 = !{!35, !36, i64 24}
!56 = !{!35, !36, i64 32}
!57 = !{!35, !36, i64 36}
!58 = !{!35, !36, i64 204}
!59 = !{!60, !36, i64 16}
!60 = !{!"_ZTS26GlassBackgroundUniformsExt", !36, i64 0, !36, i64 4, !36, i64 8, !36, i64 12, !36, i64 16, !61, i64 20, !61, i64 21, !61, i64 22, !61, i64 23, !61, i64 24}
!61 = !{!"bool", !32, i64 0}
!62 = !{!35, !36, i64 228}
!63 = !{!35, !36, i64 232}
!64 = !{!35, !36, i64 236}
!65 = !{!60, !36, i64 8}
!66 = !{!60, !36, i64 12}
!67 = !{!60, !61, i64 20}
!68 = !{i8 0, i8 2}
!69 = !{!36, !36, i64 0}
