source_filename = "glass_background_re_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassBackgroundUniforms.36.175 = type { <4 x float>, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, float, float, float, float, <2 x float>, float, float, float, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, <2 x float> }
%struct.GlassBackgroundUniformsExt.37.176 = type { float, float, float, float, float, i8, i8, i8, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @glass_background_re_lpf(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) "air-buffer-no-alias" %5, ptr addrspace(2) noundef align 4 dereferenceable(28) "air-buffer-no-alias" %6, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %7) local_unnamed_addr #0 {
  %9 = tail call fast fastcc <4 x float> @_Z25glass_background_base_texILb0ELb1ELb1EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %1, <2 x float> noundef %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) %5, ptr addrspace(2) noundef align 4 dereferenceable(28) %6, ptr addrspace(2) noundef align 4 dereferenceable(4) %7) #8
  ret <4 x float> %9
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x float> @_Z25glass_background_base_texILb0ELb1ELb1EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, ptr addrspace(1) %2, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #0 {
  %8 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %9 = extractvalue { <4 x float>, i8 } %8, 0
  %10 = extractelement <4 x float> %9, i64 0
  %11 = tail call fast float @air.fwidth.f32(float %10) #10
  %12 = tail call fast float @air.fast_fmax.f32(float %11, float 0x3F1A36E2E0000000) #11
  %13 = fdiv fast float %10, %12
  %14 = fsub fast float 5.000000e-01, %13
  %15 = tail call fast float @air.fast_saturate.f32(float %14) #11
  %16 = extractelement <4 x float> %9, i64 3
  %17 = fmul fast float %15, %16
  %18 = fcmp fast olt float %17, 1.000000e+00
  br i1 %18, label %19, label %26

19:                                               ; preds = %7
  %20 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %4, i64 0, i32 13
  %21 = load <2 x float>, ptr addrspace(2) %20, align 16, !tbaa !31
  %22 = fadd fast <2 x float> %21, %1
  %23 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %24 = extractvalue { <4 x float>, i8 } %23, 0
  %25 = shufflevector <4 x float> %24, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %26

26:                                               ; preds = %19, %7
  %27 = phi <2 x float> [ %25, %19 ], [ zeroinitializer, %7 ]
  %28 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %4, i64 0, i32 49
  %29 = load float, ptr addrspace(2) %28, align 16, !tbaa !34
  %30 = fcmp fast ogt float %29, 0.000000e+00
  br i1 %30, label %31, label %44

31:                                               ; preds = %26
  %32 = fcmp fast ogt float %17, 0.000000e+00
  br i1 %32, label %37, label %33

33:                                               ; preds = %31
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %4, i64 0, i32 50
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !38
  %36 = fcmp fast olt float %35, 1.000000e+00
  br i1 %36, label %37, label %44

37:                                               ; preds = %33, %31
  %38 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %4, i64 0, i32 46
  %39 = load <2 x float>, ptr addrspace(2) %38, align 16, !tbaa !31
  %40 = fadd fast <2 x float> %39, %1
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = shufflevector <4 x float> %42, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %44

44:                                               ; preds = %37, %33, %26
  %45 = phi <2 x float> [ %43, %37 ], [ zeroinitializer, %33 ], [ zeroinitializer, %26 ]
  %46 = shufflevector <4 x float> %9, <4 x float> poison, <2 x i32> <i32 1, i32 2>
  %47 = tail call fast fastcc <4 x float> @_Z21glass_background_baseILb0ELb1ELb1EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %27, <2 x float> noundef %45, float noundef %10, float noundef %12, <2 x float> noundef %46, float noundef %17, float noundef %16, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) #8
  ret <4 x float> %47
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x float> @_Z21glass_background_baseILb0ELb1ELb1EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, <2 x float> noundef %2, float noundef %3, float noundef %4, <2 x float> noundef %5, float noundef %6, float noundef %7, ptr addrspace(1) %8, ptr addrspace(2) noundef align 16 dereferenceable(320) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %10, ptr addrspace(2) noundef align 4 dereferenceable(4) %11) unnamed_addr #1 {
  %13 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 0
  %14 = load <4 x float>, ptr addrspace(2) %13, align 16
  %15 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %16 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %15) #11
  %17 = insertelement <2 x float> undef, float %16, i64 0
  %18 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %19 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %18) #11
  %20 = insertelement <2 x float> %17, float %19, i64 1
  %21 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #12
  %22 = tail call fast float @air.convert.f.f32.u.i32(i32 %21) #11
  %23 = insertelement <2 x float> undef, float %22, i64 0
  %24 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #12
  %25 = tail call fast float @air.convert.f.f32.u.i32(i32 %24) #11
  %26 = insertelement <2 x float> %23, float %25, i64 1
  %27 = fdiv fast <2 x float> splat (float 2.500000e-01), %26
  %28 = fcmp fast olt float %6, 1.000000e+00
  br i1 %28, label %29, label %159

29:                                               ; preds = %12
  %30 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 40
  %31 = load float, ptr addrspace(2) %30, align 8, !tbaa !39
  %32 = fadd fast float %31, %3
  %33 = fneg fast float %32
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 12
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !40
  %36 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 11
  %37 = load float, ptr addrspace(2) %36, align 8, !tbaa !41
  %38 = fmul fast float %35, %33
  %39 = tail call fast float @air.fast_saturate.f32(float %38) #11
  %40 = fsub fast float 2.000000e+00, %39
  %41 = fmul fast float %40, %39
  %42 = tail call fast float @air.fast_sqrt.f32(float %41) #11
  %43 = tail call fast float @air.fast_saturate.f32(float %42) #11
  %44 = fmul fast float %43, %37
  %45 = fsub fast float %37, %44
  %46 = insertelement <2 x float> poison, float %45, i64 0
  %47 = shufflevector <2 x float> %46, <2 x float> poison, <2 x i32> zeroinitializer
  %48 = fmul fast <2 x float> %47, %20
  %49 = fadd fast <2 x float> %48, %0
  %50 = extractelement <2 x float> %1, i64 0
  %51 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 15
  %52 = load float, ptr addrspace(2) %51, align 4, !tbaa !42
  %53 = fmul fast float %52, %50
  %54 = fptrunc float %53 to half
  %55 = fmul fast half %54, 0xH3400
  %56 = fadd fast half %55, 0xH3800
  %57 = tail call fast half @air.saturate.f16(half %56) #11
  %58 = fmul fast half %57, 0xH4400
  %59 = fadd fast half %58, 0xHC000
  %60 = fmul fast half %59, %59
  %61 = tail call fast half @air.fma.f16(half 0xH1A0D, half %60, half 0xHA869) #11
  %62 = tail call fast half @air.fma.f16(half %61, half %60, half 0xH3162) #11
  %63 = tail call fast half @air.fma.f16(half %62, half %60, half 0xHB87C) #11
  %64 = tail call fast half @air.fma.f16(half %63, half %59, half 0xH3800) #11
  %65 = fpext half %64 to float
  %66 = extractelement <2 x float> %1, i64 1
  %67 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 41
  %68 = load float, ptr addrspace(2) %67, align 4, !tbaa !43
  %69 = fmul fast float %68, %66
  %70 = fmul fast float %69, %65
  %71 = fcmp fast oeq float %6, 0.000000e+00
  %72 = fcmp fast olt float %70, 0x3EB0C6F7A0000000
  %73 = select i1 %71, i1 %72, i1 false
  br i1 %73, label %74, label %75

74:                                               ; preds = %29
  tail call void @air.discard_fragment() #13
  br label %75

75:                                               ; preds = %74, %29
  %76 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 25
  %77 = load float, ptr addrspace(2) %76, align 8, !tbaa !44
  %78 = fcmp fast ogt float %77, 0x3EB0C6F7A0000000
  br i1 %78, label %79, label %135

79:                                               ; preds = %75
  %80 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 14
  %81 = load float, ptr addrspace(2) %80, align 8, !tbaa !45
  %82 = fcmp fast olt float %81, 2.000000e+00
  %83 = fmul fast float %81, 5.000000e-01
  %84 = fadd fast float %83, 1.000000e+00
  %85 = select i1 %82, float %84, float %81
  %86 = tail call fast float @air.fast_log2.f32(float %85) #11
  %87 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %86) #11
  %88 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %49, i1 true, <2 x i32> zeroinitializer, i1 true, float %87, float 0.000000e+00, i32 0) #9
  %89 = extractvalue { <4 x float>, i8 } %88, 0
  %90 = extractelement <4 x float> %89, i64 3
  %91 = tail call fast float @air.fast_fmax.f32(float %90, float 0x3EB0C6F7A0000000) #11
  %92 = insertelement <3 x float> poison, float %91, i64 0
  %93 = shufflevector <3 x float> %92, <3 x float> poison, <3 x i32> zeroinitializer
  %94 = shufflevector <4 x float> %89, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %95 = fdiv fast <3 x float> %94, %93
  %96 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %95) #11
  %97 = fcmp fast olt <3 x float> %96, splat (float 0x3EB0C6F7A0000000)
  %98 = select reassoc nsz arcp contract afn <3 x i1> %97, <3 x float> zeroinitializer, <3 x float> %95
  %99 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 22
  %100 = load <4 x half>, ptr addrspace(2) %99, align 16
  %101 = shufflevector <4 x half> %100, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %102 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %101) #11
  %103 = tail call fast float @air.dot.v3f32(<3 x float> %98, <3 x float> %102) #11
  %104 = insertelement <3 x float> undef, float %103, i64 0
  %105 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 23
  %106 = load <4 x half>, ptr addrspace(2) %105, align 8
  %107 = shufflevector <4 x half> %106, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %108 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %107) #11
  %109 = tail call fast float @air.dot.v3f32(<3 x float> %98, <3 x float> %108) #11
  %110 = insertelement <3 x float> %104, float %109, i64 1
  %111 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 24
  %112 = load <4 x half>, ptr addrspace(2) %111, align 16
  %113 = shufflevector <4 x half> %112, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %114 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %113) #11
  %115 = tail call fast float @air.dot.v3f32(<3 x float> %98, <3 x float> %114) #11
  %116 = insertelement <3 x float> %110, float %115, i64 2
  %117 = insertelement <3 x float> poison, float %77, i64 0
  %118 = shufflevector <3 x float> %117, <3 x float> poison, <3 x i32> zeroinitializer
  %119 = fmul fast <3 x float> %116, %118
  %120 = extractelement <4 x half> %100, i64 3
  %121 = fpext half %120 to float
  %122 = insertelement <3 x float> undef, float %121, i64 0
  %123 = extractelement <4 x half> %106, i64 3
  %124 = fpext half %123 to float
  %125 = insertelement <3 x float> %122, float %124, i64 1
  %126 = extractelement <4 x half> %112, i64 3
  %127 = fpext half %126 to float
  %128 = insertelement <3 x float> %125, float %127, i64 2
  %129 = fadd fast <3 x float> %119, %128
  %130 = shufflevector <3 x float> %129, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %131 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 26
  %132 = load float, ptr addrspace(2) %131, align 4, !tbaa !46
  %133 = tail call fast float @air.mix.f32(float %132, float 1.000000e+00, float %77) #11
  %134 = insertelement <4 x float> %130, float %133, i64 3
  br label %154

135:                                              ; preds = %75
  %136 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 22
  %137 = load <4 x half>, ptr addrspace(2) %136, align 16
  %138 = extractelement <4 x half> %137, i64 3
  %139 = fpext half %138 to float
  %140 = insertelement <4 x float> undef, float %139, i64 0
  %141 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 23
  %142 = load <4 x half>, ptr addrspace(2) %141, align 8
  %143 = extractelement <4 x half> %142, i64 3
  %144 = fpext half %143 to float
  %145 = insertelement <4 x float> %140, float %144, i64 1
  %146 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 24
  %147 = load <4 x half>, ptr addrspace(2) %146, align 16
  %148 = extractelement <4 x half> %147, i64 3
  %149 = fpext half %148 to float
  %150 = insertelement <4 x float> %145, float %149, i64 2
  %151 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 26
  %152 = load float, ptr addrspace(2) %151, align 4, !tbaa !46
  %153 = insertelement <4 x float> %150, float %152, i64 3
  br label %154

154:                                              ; preds = %135, %79
  %155 = phi <4 x float> [ %134, %79 ], [ %153, %135 ]
  %156 = insertelement <4 x float> poison, float %70, i64 0
  %157 = shufflevector <4 x float> %156, <4 x float> poison, <4 x i32> zeroinitializer
  %158 = fmul fast <4 x float> %155, %157
  br label %159

159:                                              ; preds = %154, %12
  %160 = phi <4 x float> [ %158, %154 ], [ zeroinitializer, %12 ]
  %161 = fcmp fast ogt float %6, 0.000000e+00
  br i1 %161, label %162, label %512

162:                                              ; preds = %159
  %163 = fneg fast float %3
  %164 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 2
  %165 = load float, ptr addrspace(2) %164, align 4, !tbaa !47
  %166 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 1
  %167 = load float, ptr addrspace(2) %166, align 16, !tbaa !48
  %168 = fmul fast float %165, %163
  %169 = tail call fast float @air.fast_saturate.f32(float %168) #11
  %170 = fsub fast float 2.000000e+00, %169
  %171 = fmul fast float %170, %169
  %172 = tail call fast float @air.fast_sqrt.f32(float %171) #11
  %173 = tail call fast float @air.fast_saturate.f32(float %172) #11
  %174 = fmul fast float %173, %167
  %175 = fsub fast float %167, %174
  %176 = fadd fast float %175, %3
  %177 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 31
  %178 = load float, ptr addrspace(2) %177, align 16, !tbaa !49
  %179 = insertelement <3 x float> undef, float %178, i64 0
  %180 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 32
  %181 = load float, ptr addrspace(2) %180, align 4, !tbaa !50
  %182 = insertelement <3 x float> %179, float %181, i64 1
  %183 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 33
  %184 = load float, ptr addrspace(2) %183, align 8, !tbaa !51
  %185 = insertelement <3 x float> %182, float %184, i64 2
  %186 = insertelement <3 x float> undef, float %181, i64 0
  %187 = insertelement <3 x float> %186, float %184, i64 1
  %188 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 34
  %189 = load float, ptr addrspace(2) %188, align 4, !tbaa !52
  %190 = insertelement <3 x float> %187, float %189, i64 2
  %191 = insertelement <3 x float> poison, float %176, i64 0
  %192 = shufflevector <3 x float> %191, <3 x float> poison, <3 x i32> zeroinitializer
  %193 = fsub fast <3 x float> %190, %185
  %194 = fdiv fast <3 x float> splat (float 1.000000e+00), %193
  %195 = fneg fast <3 x float> %185
  %196 = fdiv fast <3 x float> %195, %193
  %197 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %192, <3 x float> %194, <3 x float> %196) #11
  %198 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %197) #11
  %199 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 28
  %200 = load float, ptr addrspace(2) %199, align 4, !tbaa !53
  %201 = insertelement <3 x float> undef, float %200, i64 0
  %202 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 29
  %203 = load float, ptr addrspace(2) %202, align 8, !tbaa !54
  %204 = insertelement <3 x float> %201, float %203, i64 1
  %205 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 30
  %206 = load float, ptr addrspace(2) %205, align 4, !tbaa !55
  %207 = insertelement <3 x float> %204, float %206, i64 2
  %208 = fmul fast <3 x float> %207, %198
  %209 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 27
  %210 = load float, ptr addrspace(2) %209, align 16, !tbaa !56
  %211 = extractelement <3 x float> %208, i64 0
  %212 = extractelement <3 x float> %208, i64 1
  %213 = extractelement <3 x float> %208, i64 2
  %214 = fadd fast float %211, %212
  %215 = fadd fast float %214, %213
  %216 = fsub fast float %210, %215
  %217 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 7
  %218 = load float, ptr addrspace(2) %217, align 8, !tbaa !57
  %219 = fmul fast float %216, %218
  %220 = insertelement <2 x float> poison, float %175, i64 0
  %221 = shufflevector <2 x float> %220, <2 x float> poison, <2 x i32> zeroinitializer
  %222 = fmul fast <2 x float> %221, %20
  %223 = fadd fast <2 x float> %222, %0
  %224 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 61
  %225 = load float, ptr addrspace(2) %224, align 4, !tbaa !58
  %226 = tail call i1 @air.convert.u.i1.f.f32(float %225) #11
  br i1 %226, label %242, label %227

227:                                              ; preds = %162
  %228 = fcmp fast olt float %219, 2.000000e+00
  %229 = fmul fast float %219, 5.000000e-01
  %230 = fadd fast float %229, 1.000000e+00
  %231 = select i1 %228, float %230, float %219
  %232 = tail call fast float @air.fast_log2.f32(float %231) #11
  %233 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %232) #11
  %234 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %223, i1 true, <2 x i32> zeroinitializer, i1 true, float %233, float 0.000000e+00, i32 0) #9
  %235 = extractvalue { <4 x float>, i8 } %234, 0
  %236 = shufflevector <4 x float> %235, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %237 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %236) #11
  %238 = fcmp fast olt <3 x float> %237, splat (float 0x3EB0C6F7A0000000)
  %239 = select reassoc nsz arcp contract afn <3 x i1> %238, <3 x float> zeroinitializer, <3 x float> %236
  %240 = shufflevector <3 x float> %239, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %241 = shufflevector <4 x float> %240, <4 x float> %235, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %284

242:                                              ; preds = %162
  %243 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 62
  %244 = load <2 x float>, ptr addrspace(2) %243, align 8, !tbaa !31
  %245 = tail call fast float @air.dot.v2f32(<2 x float> %15, <2 x float> %244) #11
  %246 = insertelement <2 x float> undef, float %245, i64 0
  %247 = extractelement <4 x float> %14, i64 1
  %248 = extractelement <2 x float> %244, i64 0
  %249 = fmul fast float %248, %247
  %250 = extractelement <4 x float> %14, i64 0
  %251 = extractelement <2 x float> %244, i64 1
  %252 = fmul fast float %251, %250
  %253 = fsub fast float %249, %252
  %254 = insertelement <2 x float> %246, float %253, i64 1
  %255 = tail call fast float @air.dot.v2f32(<2 x float> %18, <2 x float> %244) #11
  %256 = insertelement <2 x float> undef, float %255, i64 0
  %257 = extractelement <4 x float> %14, i64 3
  %258 = fmul fast float %248, %257
  %259 = extractelement <4 x float> %14, i64 2
  %260 = fmul fast float %251, %259
  %261 = fsub fast float %258, %260
  %262 = insertelement <2 x float> %256, float %261, i64 1
  %263 = tail call fast float @air.dot.v2f32(<2 x float> %254, <2 x float> %5) #11
  %264 = insertelement <2 x float> undef, float %263, i64 1
  %265 = tail call fast float @air.dot.v2f32(<2 x float> %262, <2 x float> %5) #11
  %266 = insertelement <2 x float> %264, float %265, i64 0
  %267 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.176, ptr addrspace(2) %10, i64 0, i32 1
  %268 = load float, ptr addrspace(2) %267, align 4, !tbaa !59
  %269 = fsub fast float %163, %268
  %270 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.176, ptr addrspace(2) %10, i64 0, i32 0
  %271 = load float, ptr addrspace(2) %270, align 4, !tbaa !62
  %272 = fmul fast float %271, %269
  %273 = tail call fast float @air.fast_saturate.f32(float %272) #11
  %274 = fsub fast float 2.000000e+00, %273
  %275 = fmul fast float %274, %273
  %276 = tail call fast float @air.fast_sqrt.f32(float %275) #11
  %277 = tail call fast float @air.fast_saturate.f32(float %276) #11
  %278 = fmul fast float %277, %225
  %279 = fsub fast float %225, %278
  %280 = insertelement <2 x float> poison, float %279, i64 0
  %281 = shufflevector <2 x float> %280, <2 x float> poison, <2 x i32> zeroinitializer
  %282 = fmul fast <2 x float> %281, %266
  %283 = tail call fast fastcc <4 x float> @_Z16aberrate_textureN5metal9texture2dIfLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_bbfS4_(ptr addrspace(1) %8, <2 x float> noundef %223, <2 x float> noundef %282, i1 noundef zeroext true, i1 noundef zeroext true, float noundef %219, <2 x float> noundef %27) #8
  br label %284

284:                                              ; preds = %242, %227
  %285 = phi <4 x float> [ %283, %242 ], [ %241, %227 ]
  %286 = extractelement <4 x float> %285, i64 3
  %287 = tail call fast float @air.fast_fmax.f32(float %286, float 0x3EB0C6F7A0000000) #11
  %288 = insertelement <3 x float> poison, float %287, i64 0
  %289 = shufflevector <3 x float> %288, <3 x float> poison, <3 x i32> zeroinitializer
  %290 = shufflevector <4 x float> %285, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %291 = fdiv fast <3 x float> %290, %289
  %292 = shufflevector <3 x float> %291, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %293 = insertelement <4 x float> %292, float 1.000000e+00, i64 3
  %294 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 42
  %295 = load float, ptr addrspace(2) %294, align 16, !tbaa !63
  %296 = fcmp fast ogt float %295, 0.000000e+00
  br i1 %296, label %297, label %355

297:                                              ; preds = %284
  %298 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 4
  %299 = load float, ptr addrspace(2) %298, align 4, !tbaa !64
  %300 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 3
  %301 = load float, ptr addrspace(2) %300, align 8, !tbaa !65
  %302 = fmul fast float %299, %163
  %303 = tail call fast float @air.fast_saturate.f32(float %302) #11
  %304 = fsub fast float 2.000000e+00, %303
  %305 = fmul fast float %304, %303
  %306 = tail call fast float @air.fast_sqrt.f32(float %305) #11
  %307 = tail call fast float @air.fast_saturate.f32(float %306) #11
  %308 = fmul fast float %307, %301
  %309 = fsub fast float %301, %308
  %310 = fadd fast float %309, %3
  %311 = insertelement <3 x float> poison, float %310, i64 0
  %312 = shufflevector <3 x float> %311, <3 x float> poison, <3 x i32> zeroinitializer
  %313 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %312, <3 x float> %194, <3 x float> %196) #11
  %314 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %313) #11
  %315 = fmul fast <3 x float> %314, %207
  %316 = extractelement <3 x float> %315, i64 0
  %317 = extractelement <3 x float> %315, i64 1
  %318 = extractelement <3 x float> %315, i64 2
  %319 = fadd fast float %316, %317
  %320 = fadd fast float %319, %318
  %321 = fsub fast float %210, %320
  %322 = fmul fast float %321, %218
  %323 = insertelement <2 x float> poison, float %309, i64 0
  %324 = shufflevector <2 x float> %323, <2 x float> poison, <2 x i32> zeroinitializer
  %325 = fmul fast <2 x float> %324, %20
  %326 = fadd fast <2 x float> %325, %0
  %327 = fcmp fast olt float %322, 2.000000e+00
  %328 = fmul fast float %322, 5.000000e-01
  %329 = fadd fast float %328, 1.000000e+00
  %330 = select i1 %327, float %329, float %322
  %331 = tail call fast float @air.fast_log2.f32(float %330) #11
  %332 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %331) #11
  %333 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %326, i1 true, <2 x i32> zeroinitializer, i1 true, float %332, float 0.000000e+00, i32 0) #9
  %334 = extractvalue { <4 x float>, i8 } %333, 0
  %335 = shufflevector <4 x float> %334, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %336 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %335) #11
  %337 = fcmp fast olt <3 x float> %336, splat (float 0x3EB0C6F7A0000000)
  %338 = select reassoc nsz arcp contract afn <3 x i1> %337, <3 x float> zeroinitializer, <3 x float> %335
  %339 = shufflevector <3 x float> %338, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %340 = shufflevector <4 x float> %339, <4 x float> %334, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %341 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 5
  %342 = load float, ptr addrspace(2) %341, align 16, !tbaa !66
  %343 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 6
  %344 = load float, ptr addrspace(2) %343, align 4, !tbaa !67
  %345 = fsub fast float %344, %342
  %346 = fdiv fast float 1.000000e+00, %345
  %347 = fneg fast float %342
  %348 = fdiv fast float %347, %345
  %349 = tail call fast float @air.fma.f32(float %3, float %346, float %348) #11
  %350 = tail call fast float @air.fast_saturate.f32(float %349) #11
  %351 = fmul fast float %350, %295
  %352 = insertelement <4 x float> poison, float %351, i64 0
  %353 = shufflevector <4 x float> %352, <4 x float> poison, <4 x i32> zeroinitializer
  %354 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %293, <4 x float> %340, <4 x float> %353) #11
  br label %355

355:                                              ; preds = %297, %284
  %356 = phi <4 x float> [ %354, %297 ], [ %293, %284 ]
  %357 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 38
  %358 = load float, ptr addrspace(2) %357, align 4, !tbaa !68
  %359 = fcmp fast ogt float %358, 0.000000e+00
  br i1 %359, label %360, label %417

360:                                              ; preds = %355
  %361 = shufflevector <4 x float> %356, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %362 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.176, ptr addrspace(2) %10, i64 0, i32 4
  %363 = load float, ptr addrspace(2) %362, align 4, !tbaa !69
  %364 = fcmp fast ogt float %363, 0.000000e+00
  br i1 %364, label %365, label %382

365:                                              ; preds = %360
  %366 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %361) #11
  %367 = fmul fast float %366, %363
  %368 = fsub fast float 1.000000e+00, %367
  %369 = tail call fast float @air.fast_saturate.f32(float %368) #11
  %370 = insertelement <3 x float> poison, float %369, i64 0
  %371 = shufflevector <3 x float> %370, <3 x float> poison, <3 x i32> zeroinitializer
  %372 = fmul fast <3 x float> %371, %361
  %373 = fsub fast float 1.000000e+00, %369
  %374 = fmul fast float %373, 0x3FD3333340000000
  %375 = fadd fast float %374, 1.000000e+00
  %376 = fmul fast float %369, %366
  %377 = insertelement <3 x float> poison, float %376, i64 0
  %378 = shufflevector <3 x float> %377, <3 x float> poison, <3 x i32> zeroinitializer
  %379 = insertelement <3 x float> poison, float %375, i64 0
  %380 = shufflevector <3 x float> %379, <3 x float> poison, <3 x i32> zeroinitializer
  %381 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %378, <3 x float> %372, <3 x float> %380) #11
  br label %382

382:                                              ; preds = %365, %360
  %383 = phi <3 x float> [ %381, %365 ], [ %361, %360 ]
  %384 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 16
  %385 = load <4 x half>, ptr addrspace(2) %384, align 16
  %386 = shufflevector <4 x half> %385, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %387 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %386) #11
  %388 = tail call fast float @air.dot.v3f32(<3 x float> %383, <3 x float> %387) #11
  %389 = insertelement <3 x float> undef, float %388, i64 0
  %390 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 17
  %391 = load <4 x half>, ptr addrspace(2) %390, align 8
  %392 = shufflevector <4 x half> %391, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %393 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %392) #11
  %394 = tail call fast float @air.dot.v3f32(<3 x float> %383, <3 x float> %393) #11
  %395 = insertelement <3 x float> %389, float %394, i64 1
  %396 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 18
  %397 = load <4 x half>, ptr addrspace(2) %396, align 16
  %398 = shufflevector <4 x half> %397, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %399 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %398) #11
  %400 = tail call fast float @air.dot.v3f32(<3 x float> %383, <3 x float> %399) #11
  %401 = insertelement <3 x float> %395, float %400, i64 2
  %402 = extractelement <4 x half> %385, i64 3
  %403 = fpext half %402 to float
  %404 = insertelement <3 x float> undef, float %403, i64 0
  %405 = extractelement <4 x half> %391, i64 3
  %406 = fpext half %405 to float
  %407 = insertelement <3 x float> %404, float %406, i64 1
  %408 = extractelement <4 x half> %397, i64 3
  %409 = fpext half %408 to float
  %410 = insertelement <3 x float> %407, float %409, i64 2
  %411 = fadd fast <3 x float> %401, %410
  %412 = insertelement <3 x float> poison, float %358, i64 0
  %413 = shufflevector <3 x float> %412, <3 x float> poison, <3 x i32> zeroinitializer
  %414 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %361, <3 x float> %411, <3 x float> %413) #11
  %415 = shufflevector <3 x float> %414, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %416 = shufflevector <4 x float> %415, <4 x float> %356, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %417

417:                                              ; preds = %382, %355
  %418 = phi <4 x float> [ %416, %382 ], [ %356, %355 ]
  %419 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 10
  %420 = load float, ptr addrspace(2) %419, align 4, !tbaa !70
  %421 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 9
  %422 = load float, ptr addrspace(2) %421, align 16, !tbaa !71
  %423 = fmul fast float %420, %163
  %424 = tail call fast float @air.fast_saturate.f32(float %423) #11
  %425 = fsub fast float 2.000000e+00, %424
  %426 = fmul fast float %425, %424
  %427 = tail call fast float @air.fast_sqrt.f32(float %426) #11
  %428 = tail call fast float @air.fast_saturate.f32(float %427) #11
  %429 = fmul fast float %428, %422
  %430 = fsub fast float %422, %429
  %431 = insertelement <2 x float> poison, float %430, i64 0
  %432 = shufflevector <2 x float> %431, <2 x float> poison, <2 x i32> zeroinitializer
  %433 = fmul fast <2 x float> %432, %20
  %434 = fadd fast <2 x float> %433, %0
  %435 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 8
  %436 = load float, ptr addrspace(2) %435, align 4, !tbaa !72
  %437 = fcmp fast olt float %436, 2.000000e+00
  %438 = fmul fast float %436, 5.000000e-01
  %439 = fadd fast float %438, 1.000000e+00
  %440 = select i1 %437, float %439, float %436
  %441 = tail call fast float @air.fast_log2.f32(float %440) #11
  %442 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %441) #11
  %443 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %434, i1 true, <2 x i32> zeroinitializer, i1 true, float %442, float 0.000000e+00, i32 0) #9
  %444 = extractvalue { <4 x float>, i8 } %443, 0
  %445 = extractelement <4 x float> %444, i64 3
  %446 = tail call fast float @air.fast_fmax.f32(float %445, float 0x3EB0C6F7A0000000) #11
  %447 = insertelement <3 x float> poison, float %446, i64 0
  %448 = shufflevector <3 x float> %447, <3 x float> poison, <3 x i32> zeroinitializer
  %449 = shufflevector <4 x float> %444, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %450 = fdiv fast <3 x float> %449, %448
  %451 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %450) #11
  %452 = fcmp fast olt <3 x float> %451, splat (float 0x3EB0C6F7A0000000)
  %453 = select reassoc nsz arcp contract afn <3 x i1> %452, <3 x float> zeroinitializer, <3 x float> %450
  %454 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 19
  %455 = load <4 x half>, ptr addrspace(2) %454, align 8
  %456 = shufflevector <4 x half> %455, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %457 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %456) #11
  %458 = tail call fast float @air.dot.v3f32(<3 x float> %453, <3 x float> %457) #11
  %459 = insertelement <3 x float> undef, float %458, i64 0
  %460 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 20
  %461 = load <4 x half>, ptr addrspace(2) %460, align 16
  %462 = shufflevector <4 x half> %461, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %463 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %462) #11
  %464 = tail call fast float @air.dot.v3f32(<3 x float> %453, <3 x float> %463) #11
  %465 = insertelement <3 x float> %459, float %464, i64 1
  %466 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 21
  %467 = load <4 x half>, ptr addrspace(2) %466, align 8
  %468 = shufflevector <4 x half> %467, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %469 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %468) #11
  %470 = tail call fast float @air.dot.v3f32(<3 x float> %453, <3 x float> %469) #11
  %471 = insertelement <3 x float> %465, float %470, i64 2
  %472 = extractelement <4 x half> %455, i64 3
  %473 = fpext half %472 to float
  %474 = insertelement <3 x float> undef, float %473, i64 0
  %475 = extractelement <4 x half> %461, i64 3
  %476 = fpext half %475 to float
  %477 = insertelement <3 x float> %474, float %476, i64 1
  %478 = extractelement <4 x half> %467, i64 3
  %479 = fpext half %478 to float
  %480 = insertelement <3 x float> %477, float %479, i64 2
  %481 = fadd fast <3 x float> %471, %480
  %482 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 35
  %483 = load float, ptr addrspace(2) %482, align 16, !tbaa !73
  %484 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 36
  %485 = load float, ptr addrspace(2) %484, align 4, !tbaa !74
  %486 = fsub fast float %485, %483
  %487 = fdiv fast float 1.000000e+00, %486
  %488 = fneg fast float %483
  %489 = fdiv fast float %488, %486
  %490 = tail call fast float @air.fma.f32(float %3, float %487, float %489) #11
  %491 = tail call fast float @air.fast_saturate.f32(float %490) #11
  %492 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 37
  %493 = load float, ptr addrspace(2) %492, align 8, !tbaa !75
  %494 = shufflevector <4 x float> %418, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %495 = tail call fast float @air.dot.v3f32(<3 x float> %494, <3 x float> <float 0x3FCB333340000000, float 0x3FE6E48E80000000, float 0x3FB2752540000000>) #11
  %496 = tail call fast float @air.fast_saturate.f32(float %495) #11
  %497 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 39
  %498 = load <2 x float>, ptr addrspace(2) %497, align 16
  %499 = extractelement <2 x float> %498, i64 0
  %500 = fmul fast float %499, %496
  %501 = extractelement <2 x float> %498, i64 1
  %502 = fadd fast float %500, %501
  %503 = fmul fast float %502, %502
  %504 = fmul fast float %503, %491
  %505 = fmul fast float %504, %504
  %506 = fmul fast float %505, %493
  %507 = insertelement <3 x float> poison, float %506, i64 0
  %508 = shufflevector <3 x float> %507, <3 x float> poison, <3 x i32> zeroinitializer
  %509 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %494, <3 x float> %481, <3 x float> %508) #11
  %510 = shufflevector <3 x float> %509, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %511 = shufflevector <4 x float> %510, <4 x float> %418, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %512

512:                                              ; preds = %417, %159
  %513 = phi <4 x float> [ %511, %417 ], [ zeroinitializer, %159 ]
  %514 = insertelement <4 x float> poison, float %6, i64 0
  %515 = shufflevector <4 x float> %514, <4 x float> poison, <4 x i32> zeroinitializer
  %516 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %160, <4 x float> %513, <4 x float> %515) #11
  %517 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 43
  %518 = load float, ptr addrspace(2) %517, align 4, !tbaa !76
  %519 = fcmp fast ogt float %518, 0.000000e+00
  br i1 %519, label %520, label %550

520:                                              ; preds = %512
  %521 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 44
  %522 = load float, ptr addrspace(2) %521, align 8, !tbaa !77
  %523 = fsub fast float %3, %522
  %524 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.175, ptr addrspace(2) %9, i64 0, i32 45
  %525 = load float, ptr addrspace(2) %524, align 4, !tbaa !78
  %526 = fmul fast float %523, %525
  %527 = tail call fast float @air.fast_saturate.f32(float %526) #11
  %528 = fsub fast float 1.000000e+00, %527
  %529 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.176, ptr addrspace(2) %10, i64 0, i32 2
  %530 = load float, ptr addrspace(2) %529, align 4, !tbaa !79
  %531 = extractelement <4 x float> %516, i64 3
  %532 = tail call fast float @air.fast_fmax.f32(float %531, float 0x3EB0C6F7A0000000) #11
  %533 = insertelement <3 x float> poison, float %532, i64 0
  %534 = shufflevector <3 x float> %533, <3 x float> poison, <3 x i32> zeroinitializer
  %535 = shufflevector <4 x float> %516, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %536 = insertelement <3 x float> poison, float %530, i64 0
  %537 = shufflevector <3 x float> %536, <3 x float> poison, <3 x i32> zeroinitializer
  %538 = fmul fast <3 x float> %537, %535
  %539 = tail call fast float @air.fast_saturate.f32(float %531) #11
  %540 = insertelement <3 x float> poison, float %539, i64 0
  %541 = shufflevector <3 x float> %540, <3 x float> poison, <3 x i32> zeroinitializer
  %542 = fmul fast <3 x float> %538, %541
  %543 = fdiv fast <3 x float> %542, %534
  %544 = shufflevector <3 x float> %543, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %545 = insertelement <4 x float> %544, float %539, i64 3
  %546 = fmul fast float %528, %518
  %547 = insertelement <4 x float> poison, float %546, i64 0
  %548 = shufflevector <4 x float> %547, <4 x float> poison, <4 x i32> zeroinitializer
  %549 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %516, <4 x float> %545, <4 x float> %548) #11
  br label %550

550:                                              ; preds = %520, %512
  %551 = phi <4 x float> [ %549, %520 ], [ %516, %512 ]
  %552 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.176, ptr addrspace(2) %10, i64 0, i32 3
  %553 = load float, ptr addrspace(2) %552, align 4, !tbaa !80
  %554 = fcmp fast ogt float %553, 0.000000e+00
  br i1 %554, label %555, label %602

555:                                              ; preds = %550
  %556 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.176, ptr addrspace(2) %10, i64 0, i32 5
  %557 = load i8, ptr addrspace(2) %556, align 4, !tbaa !81, !range !82
  %558 = icmp eq i8 %557, 0
  br i1 %558, label %588, label %559

559:                                              ; preds = %555
  %560 = shufflevector <4 x float> %551, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %561 = extractelement <4 x float> %551, i64 3
  %562 = tail call fast float @air.fast_fmax.f32(float %561, float 0x3EB0C6F7A0000000) #11
  %563 = insertelement <3 x float> poison, float %562, i64 0
  %564 = shufflevector <3 x float> %563, <3 x float> poison, <3 x i32> zeroinitializer
  %565 = fdiv fast <3 x float> %560, %564
  %566 = shufflevector <3 x float> %565, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %567 = shufflevector <4 x float> %566, <4 x float> %551, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %568 = extractelement <3 x float> %565, i64 0
  %569 = extractelement <3 x float> %565, i64 1
  %570 = tail call fast float @air.fast_fmax.f32(float %568, float %569) #11
  %571 = extractelement <3 x float> %565, i64 2
  %572 = tail call fast float @air.fast_fmax.f32(float %570, float %571) #11
  %573 = fcmp fast ogt float %572, %553
  br i1 %573, label %574, label %581

574:                                              ; preds = %559
  %575 = fdiv fast float %553, %572
  %576 = insertelement <3 x float> poison, float %575, i64 0
  %577 = shufflevector <3 x float> %576, <3 x float> poison, <3 x i32> zeroinitializer
  %578 = fmul fast <3 x float> %577, %565
  %579 = shufflevector <3 x float> %578, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %580 = shufflevector <4 x float> %579, <4 x float> %567, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %581

581:                                              ; preds = %574, %559
  %582 = phi <4 x float> [ %580, %574 ], [ %567, %559 ]
  %583 = shufflevector <4 x float> %551, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %584 = shufflevector <4 x float> %582, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %585 = fmul fast <3 x float> %584, %583
  %586 = shufflevector <3 x float> %585, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %587 = shufflevector <4 x float> %586, <4 x float> %582, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %602

588:                                              ; preds = %555
  %589 = extractelement <4 x float> %551, i64 3
  %590 = tail call fast float @air.fast_fmax.f32(float %589, float 0x3EB0C6F7A0000000) #11
  %591 = insertelement <3 x float> poison, float %590, i64 0
  %592 = shufflevector <3 x float> %591, <3 x float> poison, <3 x i32> zeroinitializer
  %593 = shufflevector <4 x float> %551, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %594 = fdiv fast <3 x float> %593, %592
  %595 = insertelement <3 x float> poison, float %553, i64 0
  %596 = shufflevector <3 x float> %595, <3 x float> poison, <3 x i32> zeroinitializer
  %597 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %594, <3 x float> splat (float -7.500000e-01), <3 x float> %596) #11
  %598 = shufflevector <4 x float> %551, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %599 = fmul fast <3 x float> %597, %598
  %600 = shufflevector <3 x float> %599, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %601 = shufflevector <4 x float> %600, <4 x float> %551, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %602

602:                                              ; preds = %588, %581, %550
  %603 = phi <4 x float> [ %587, %581 ], [ %601, %588 ], [ %551, %550 ]
  %604 = load float, ptr addrspace(2) %11, align 4, !tbaa !83
  %605 = insertelement <3 x float> poison, float %604, i64 0
  %606 = shufflevector <3 x float> %605, <3 x float> poison, <3 x i32> zeroinitializer
  %607 = shufflevector <4 x float> %603, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %608 = fmul fast <3 x float> %606, %607
  %609 = shufflevector <3 x float> %608, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %610 = shufflevector <4 x float> %609, <4 x float> %603, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %610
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
declare float @air.fma.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_log2.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_saturate.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fma.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: convergent nofree nounwind memory(read)
define internal fastcc <4 x float> @_Z16aberrate_textureN5metal9texture2dIfLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_bbfS4_(ptr addrspace(1) %0, <2 x float> noundef %1, <2 x float> noundef %2, i1 noundef zeroext %3, i1 noundef zeroext %4, float noundef %5, <2 x float> noundef %6) unnamed_addr #4 {
  %8 = fcmp fast olt float %5, 2.000000e+00
  %9 = fmul fast float %5, 5.000000e-01
  %10 = fadd fast float %9, 1.000000e+00
  %11 = select i1 %8, float %10, float %5
  br label %12

12:                                               ; preds = %61, %7
  %13 = phi <4 x float> [ zeroinitializer, %7 ], [ %82, %61 ]
  %14 = phi float [ 1.000000e+00, %7 ], [ %83, %61 ]
  %15 = phi i32 [ 0, %7 ], [ %84, %61 ]
  %16 = insertelement <2 x float> poison, float %14, i64 0
  %17 = shufflevector <2 x float> %16, <2 x float> poison, <2 x i32> zeroinitializer
  %18 = fmul fast <2 x float> %17, %2
  %19 = fadd fast <2 x float> %18, %1
  br i1 %4, label %20, label %57

20:                                               ; preds = %12
  %21 = tail call fast float @air.fast_log2.f32(float %11) #11
  %22 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %21) #11
  %23 = insertelement <2 x float> poison, float %22, i64 0
  %24 = shufflevector <2 x float> %23, <2 x float> poison, <2 x i32> zeroinitializer
  %25 = fmul fast <2 x float> %24, %6
  %26 = extractelement <2 x float> %25, i64 0
  %27 = extractelement <2 x float> %25, i64 1
  %28 = fadd fast <2 x float> %25, %19
  %29 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %28, i1 true, <2 x i32> zeroinitializer, i1 true, float %22, float 0.000000e+00, i32 0) #9
  %30 = extractvalue { <4 x float>, i8 } %29, 0
  %31 = fneg fast float %27
  %32 = insertelement <2 x float> %25, float %31, i64 1
  %33 = fadd fast <2 x float> %32, %19
  %34 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %33, i1 true, <2 x i32> zeroinitializer, i1 true, float %22, float 0.000000e+00, i32 0) #9
  %35 = extractvalue { <4 x float>, i8 } %34, 0
  %36 = fadd fast <4 x float> %35, %30
  %37 = fneg fast float %26
  %38 = insertelement <2 x float> undef, float %37, i64 0
  %39 = insertelement <2 x float> %25, float %37, i64 0
  %40 = fadd fast <2 x float> %39, %19
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 true, float %22, float 0.000000e+00, i32 0) #9
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = fadd fast <4 x float> %36, %42
  %44 = insertelement <2 x float> %38, float %31, i64 1
  %45 = fadd fast <2 x float> %44, %19
  %46 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %45, i1 true, <2 x i32> zeroinitializer, i1 true, float %22, float 0.000000e+00, i32 0) #9
  %47 = extractvalue { <4 x float>, i8 } %46, 0
  %48 = fadd fast <4 x float> %43, %47
  %49 = fmul fast <4 x float> %48, splat (float 2.500000e-01)
  %50 = shufflevector <4 x float> %49, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %51 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %50) #11
  %52 = fcmp fast olt <3 x float> %51, splat (float 0x3EB0C6F7A0000000)
  %53 = select reassoc nsz arcp contract afn <3 x i1> %52, <3 x float> <float 0.000000e+00, float 0.000000e+00, float poison>, <3 x float> %50
  %54 = shufflevector <3 x float> %53, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %55 = shufflevector <4 x float> %54, <4 x float> %49, <4 x i32> <i32 0, i32 1, i32 poison, i32 7>
  %56 = shufflevector <4 x float> %55, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 3>
  br label %61

57:                                               ; preds = %12
  %58 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %59 = extractvalue { <4 x float>, i8 } %58, 0
  %60 = shufflevector <4 x float> %59, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 3>
  br label %61

61:                                               ; preds = %57, %20
  %62 = phi <3 x float> [ %56, %20 ], [ %60, %57 ]
  %63 = extractelement <3 x float> %62, i64 2
  %64 = tail call fast float @air.fast_fmax.f32(float %63, float 0x3EB0C6F7A0000000) #11
  %65 = insertelement <2 x float> poison, float %64, i64 0
  %66 = shufflevector <2 x float> %65, <2 x float> poison, <2 x i32> zeroinitializer
  %67 = shufflevector <3 x float> %62, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %68 = fdiv fast <2 x float> %67, %66
  %69 = extractelement <2 x float> %68, i64 0
  %70 = fmul fast float %69, %14
  %71 = extractelement <4 x float> %13, i64 0
  %72 = fadd fast float %70, %71
  %73 = insertelement <4 x float> %13, float %72, i64 0
  %74 = extractelement <2 x float> %68, i64 1
  %75 = fsub fast float 1.000000e+00, %14
  %76 = fmul fast float %74, %75
  %77 = extractelement <4 x float> %13, i64 1
  %78 = fadd fast float %76, %77
  %79 = insertelement <4 x float> %73, float %78, i64 1
  %80 = extractelement <4 x float> %13, i64 3
  %81 = fadd fast float %63, %80
  %82 = insertelement <4 x float> %79, float %81, i64 3
  %83 = fadd fast float %14, 0xBFD5555560000000
  %84 = add nuw nsw i32 %15, 1
  %85 = icmp eq i32 %84, 3
  br i1 %85, label %99, label %12, !llvm.loop !84

86:                                               ; preds = %148
  %87 = fmul fast float %168, 0x3FC24924A0000000
  %88 = shufflevector <4 x float> %166, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %89 = fmul fast <3 x float> %88, <float 5.000000e-01, float 0x3FD5555560000000, float 5.000000e-01>
  %90 = shufflevector <3 x float> %89, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %91 = insertelement <4 x float> %90, float %87, i64 3
  %92 = insertelement <3 x float> poison, float %87, i64 0
  %93 = shufflevector <3 x float> %92, <3 x float> poison, <3 x i32> zeroinitializer
  %94 = shufflevector <4 x float> %91, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 3>
  %95 = fmul fast <3 x float> %94, %93
  %96 = shufflevector <3 x float> %95, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %97 = shufflevector <4 x float> %90, <4 x float> %96, <4 x i32> <i32 4, i32 5, i32 2, i32 6>
  %98 = select i1 %3, <4 x float> %97, <4 x float> %91
  ret <4 x float> %98

99:                                               ; preds = %148, %61
  %100 = phi <4 x float> [ %169, %148 ], [ %82, %61 ]
  %101 = phi float [ %170, %148 ], [ 0.000000e+00, %61 ]
  %102 = phi i32 [ %171, %148 ], [ 0, %61 ]
  %103 = insertelement <2 x float> poison, float %101, i64 0
  %104 = shufflevector <2 x float> %103, <2 x float> poison, <2 x i32> zeroinitializer
  %105 = fmul fast <2 x float> %104, %2
  %106 = fsub fast <2 x float> %1, %105
  br i1 %4, label %107, label %144

107:                                              ; preds = %99
  %108 = tail call fast float @air.fast_log2.f32(float %11) #11
  %109 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %108) #11
  %110 = insertelement <2 x float> poison, float %109, i64 0
  %111 = shufflevector <2 x float> %110, <2 x float> poison, <2 x i32> zeroinitializer
  %112 = fmul fast <2 x float> %111, %6
  %113 = extractelement <2 x float> %112, i64 0
  %114 = extractelement <2 x float> %112, i64 1
  %115 = fadd fast <2 x float> %112, %106
  %116 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %115, i1 true, <2 x i32> zeroinitializer, i1 true, float %109, float 0.000000e+00, i32 0) #9
  %117 = extractvalue { <4 x float>, i8 } %116, 0
  %118 = fneg fast float %114
  %119 = insertelement <2 x float> %112, float %118, i64 1
  %120 = fadd fast <2 x float> %119, %106
  %121 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %120, i1 true, <2 x i32> zeroinitializer, i1 true, float %109, float 0.000000e+00, i32 0) #9
  %122 = extractvalue { <4 x float>, i8 } %121, 0
  %123 = fadd fast <4 x float> %122, %117
  %124 = fneg fast float %113
  %125 = insertelement <2 x float> undef, float %124, i64 0
  %126 = insertelement <2 x float> %112, float %124, i64 0
  %127 = fadd fast <2 x float> %126, %106
  %128 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %127, i1 true, <2 x i32> zeroinitializer, i1 true, float %109, float 0.000000e+00, i32 0) #9
  %129 = extractvalue { <4 x float>, i8 } %128, 0
  %130 = fadd fast <4 x float> %123, %129
  %131 = insertelement <2 x float> %125, float %118, i64 1
  %132 = fadd fast <2 x float> %131, %106
  %133 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %132, i1 true, <2 x i32> zeroinitializer, i1 true, float %109, float 0.000000e+00, i32 0) #9
  %134 = extractvalue { <4 x float>, i8 } %133, 0
  %135 = fadd fast <4 x float> %130, %134
  %136 = fmul fast <4 x float> %135, splat (float 2.500000e-01)
  %137 = shufflevector <4 x float> %136, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %138 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %137) #11
  %139 = fcmp fast olt <3 x float> %138, splat (float 0x3EB0C6F7A0000000)
  %140 = select reassoc nsz arcp contract afn <3 x i1> %139, <3 x float> <float poison, float 0.000000e+00, float 0.000000e+00>, <3 x float> %137
  %141 = shufflevector <3 x float> %140, <3 x float> poison, <4 x i32> <i32 poison, i32 1, i32 2, i32 poison>
  %142 = shufflevector <4 x float> %141, <4 x float> %136, <4 x i32> <i32 poison, i32 1, i32 2, i32 7>
  %143 = shufflevector <4 x float> %142, <4 x float> poison, <3 x i32> <i32 1, i32 2, i32 3>
  br label %148

144:                                              ; preds = %99
  %145 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %106, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %146 = extractvalue { <4 x float>, i8 } %145, 0
  %147 = shufflevector <4 x float> %146, <4 x float> poison, <3 x i32> <i32 1, i32 2, i32 3>
  br label %148

148:                                              ; preds = %144, %107
  %149 = phi <3 x float> [ %143, %107 ], [ %147, %144 ]
  %150 = extractelement <3 x float> %149, i64 2
  %151 = tail call fast float @air.fast_fmax.f32(float %150, float 0x3EB0C6F7A0000000) #11
  %152 = insertelement <2 x float> poison, float %151, i64 0
  %153 = shufflevector <2 x float> %152, <2 x float> poison, <2 x i32> zeroinitializer
  %154 = shufflevector <3 x float> %149, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %155 = fdiv fast <2 x float> %154, %153
  %156 = extractelement <2 x float> %155, i64 0
  %157 = fsub fast float 1.000000e+00, %101
  %158 = fmul fast float %156, %157
  %159 = extractelement <4 x float> %100, i64 1
  %160 = fadd fast float %158, %159
  %161 = insertelement <4 x float> %100, float %160, i64 1
  %162 = extractelement <2 x float> %155, i64 1
  %163 = fmul fast float %162, %101
  %164 = extractelement <4 x float> %100, i64 2
  %165 = fadd fast float %163, %164
  %166 = insertelement <4 x float> %161, float %165, i64 2
  %167 = extractelement <4 x float> %100, i64 3
  %168 = fadd fast float %150, %167
  %169 = insertelement <4 x float> %166, float %168, i64 3
  %170 = fadd fast float %101, 0x3FD5555560000000
  %171 = add nuw nsw i32 %102, 1
  %172 = icmp eq i32 %171, 4
  br i1 %172, label %86, label %99, !llvm.loop !86
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.convert.u.i1.f.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind willreturn
declare void @air.discard_fragment() local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fma.f16(half, half, half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #6

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #6

; Function Attrs: convergent mustprogress nounwind willreturn
declare float @air.fwidth.f32(float) local_unnamed_addr #7

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { convergent nofree nounwind memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #5 = { mustprogress nounwind willreturn }
attributes #6 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #7 = { convergent mustprogress nounwind willreturn }
attributes #8 = { convergent nobuiltin "no-builtins" }
attributes #9 = { convergent nounwind willreturn memory(argmem: read) }
attributes #10 = { convergent nounwind willreturn }
attributes #11 = { nounwind willreturn memory(none) }
attributes #12 = { nounwind willreturn memory(argmem: read) }
attributes #13 = { nounwind willreturn }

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
!15 = !{ptr @glass_background_re_lpf, !16, !18}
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
!39 = !{!35, !36, i64 216}
!40 = !{!35, !36, i64 60}
!41 = !{!35, !36, i64 56}
!42 = !{!35, !36, i64 76}
!43 = !{!35, !36, i64 220}
!44 = !{!35, !36, i64 152}
!45 = !{!35, !36, i64 72}
!46 = !{!35, !36, i64 156}
!47 = !{!35, !36, i64 20}
!48 = !{!35, !36, i64 16}
!49 = !{!35, !36, i64 176}
!50 = !{!35, !36, i64 180}
!51 = !{!35, !36, i64 184}
!52 = !{!35, !36, i64 188}
!53 = !{!35, !36, i64 164}
!54 = !{!35, !36, i64 168}
!55 = !{!35, !36, i64 172}
!56 = !{!35, !36, i64 160}
!57 = !{!35, !36, i64 40}
!58 = !{!35, !36, i64 308}
!59 = !{!60, !36, i64 4}
!60 = !{!"_ZTS26GlassBackgroundUniformsExt", !36, i64 0, !36, i64 4, !36, i64 8, !36, i64 12, !36, i64 16, !61, i64 20, !61, i64 21, !61, i64 22, !61, i64 23, !61, i64 24}
!61 = !{!"bool", !32, i64 0}
!62 = !{!60, !36, i64 0}
!63 = !{!35, !36, i64 224}
!64 = !{!35, !36, i64 28}
!65 = !{!35, !36, i64 24}
!66 = !{!35, !36, i64 32}
!67 = !{!35, !36, i64 36}
!68 = !{!35, !36, i64 204}
!69 = !{!60, !36, i64 16}
!70 = !{!35, !36, i64 52}
!71 = !{!35, !36, i64 48}
!72 = !{!35, !36, i64 44}
!73 = !{!35, !36, i64 192}
!74 = !{!35, !36, i64 196}
!75 = !{!35, !36, i64 200}
!76 = !{!35, !36, i64 228}
!77 = !{!35, !36, i64 232}
!78 = !{!35, !36, i64 236}
!79 = !{!60, !36, i64 8}
!80 = !{!60, !36, i64 12}
!81 = !{!60, !61, i64 20}
!82 = !{i8 0, i8 2}
!83 = !{!36, !36, i64 0}
!84 = distinct !{!84, !85}
!85 = !{!"llvm.loop.mustprogress"}
!86 = distinct !{!86, !85}
