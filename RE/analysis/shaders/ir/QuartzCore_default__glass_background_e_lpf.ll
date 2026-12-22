source_filename = "glass_background_e_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassBackgroundUniforms.36.167 = type { <4 x float>, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, float, float, float, float, <2 x float>, float, float, float, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, <2 x float> }
%struct.GlassBackgroundUniformsExt.37.168 = type { float, float, float, float, float, i8, i8, i8, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @glass_background_e_lpf(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) "air-buffer-no-alias" %5, ptr addrspace(2) noundef align 4 dereferenceable(28) "air-buffer-no-alias" %6, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %7) local_unnamed_addr #0 {
  %9 = tail call fast fastcc <4 x float> @_Z25glass_background_base_texILb0ELb0ELb1EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %1, <2 x float> noundef %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) %5, ptr addrspace(2) noundef align 4 dereferenceable(28) %6, ptr addrspace(2) noundef align 4 dereferenceable(4) %7) #6
  ret <4 x float> %9
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x float> @_Z25glass_background_base_texILb0ELb0ELb1EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, ptr addrspace(1) %2, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #0 {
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
  %20 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %4, i64 0, i32 13
  %21 = load <2 x float>, ptr addrspace(2) %20, align 16, !tbaa !31
  %22 = fadd fast <2 x float> %21, %1
  %23 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %24 = extractvalue { <4 x float>, i8 } %23, 0
  %25 = shufflevector <4 x float> %24, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %26

26:                                               ; preds = %19, %7
  %27 = phi <2 x float> [ %25, %19 ], [ zeroinitializer, %7 ]
  %28 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %4, i64 0, i32 49
  %29 = load float, ptr addrspace(2) %28, align 16, !tbaa !34
  %30 = fcmp fast ogt float %29, 0.000000e+00
  br i1 %30, label %31, label %44

31:                                               ; preds = %26
  %32 = fcmp fast ogt float %17, 0.000000e+00
  br i1 %32, label %37, label %33

33:                                               ; preds = %31
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %4, i64 0, i32 50
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !38
  %36 = fcmp fast olt float %35, 1.000000e+00
  br i1 %36, label %37, label %44

37:                                               ; preds = %33, %31
  %38 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %4, i64 0, i32 46
  %39 = load <2 x float>, ptr addrspace(2) %38, align 16, !tbaa !31
  %40 = fadd fast <2 x float> %39, %1
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = shufflevector <4 x float> %42, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %44

44:                                               ; preds = %37, %33, %26
  %45 = phi <2 x float> [ %43, %37 ], [ zeroinitializer, %33 ], [ zeroinitializer, %26 ]
  %46 = shufflevector <4 x float> %9, <4 x float> poison, <2 x i32> <i32 1, i32 2>
  %47 = tail call fast fastcc <4 x float> @_Z21glass_background_baseILb0ELb0ELb1EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %27, <2 x float> noundef %45, float noundef %10, float noundef %12, <2 x float> noundef %46, float noundef %17, float noundef %16, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) #6
  ret <4 x float> %47
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x float> @_Z21glass_background_baseILb0ELb0ELb1EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, <2 x float> noundef %2, float noundef %3, float noundef %4, <2 x float> noundef %5, float noundef %6, float noundef %7, ptr addrspace(1) %8, ptr addrspace(2) noundef align 16 dereferenceable(320) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %10, ptr addrspace(2) noundef align 4 dereferenceable(4) %11) unnamed_addr #1 {
  %13 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 0
  %14 = load <4 x float>, ptr addrspace(2) %13, align 16
  %15 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %16 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %15) #9
  %17 = insertelement <2 x float> undef, float %16, i64 0
  %18 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %19 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %18) #9
  %20 = insertelement <2 x float> %17, float %19, i64 1
  %21 = fcmp fast olt float %6, 1.000000e+00
  br i1 %21, label %22, label %152

22:                                               ; preds = %12
  %23 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 40
  %24 = load float, ptr addrspace(2) %23, align 8, !tbaa !39
  %25 = fadd fast float %24, %3
  %26 = fneg fast float %25
  %27 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 12
  %28 = load float, ptr addrspace(2) %27, align 4, !tbaa !40
  %29 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 11
  %30 = load float, ptr addrspace(2) %29, align 8, !tbaa !41
  %31 = fmul fast float %28, %26
  %32 = tail call fast float @air.fast_saturate.f32(float %31) #9
  %33 = fsub fast float 2.000000e+00, %32
  %34 = fmul fast float %33, %32
  %35 = tail call fast float @air.fast_sqrt.f32(float %34) #9
  %36 = tail call fast float @air.fast_saturate.f32(float %35) #9
  %37 = fmul fast float %36, %30
  %38 = fsub fast float %30, %37
  %39 = insertelement <2 x float> poison, float %38, i64 0
  %40 = shufflevector <2 x float> %39, <2 x float> poison, <2 x i32> zeroinitializer
  %41 = fmul fast <2 x float> %40, %20
  %42 = fadd fast <2 x float> %41, %0
  %43 = extractelement <2 x float> %1, i64 0
  %44 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 15
  %45 = load float, ptr addrspace(2) %44, align 4, !tbaa !42
  %46 = fmul fast float %45, %43
  %47 = fptrunc float %46 to half
  %48 = fmul fast half %47, 0xH3400
  %49 = fadd fast half %48, 0xH3800
  %50 = tail call fast half @air.saturate.f16(half %49) #9
  %51 = fmul fast half %50, 0xH4400
  %52 = fadd fast half %51, 0xHC000
  %53 = fmul fast half %52, %52
  %54 = tail call fast half @air.fma.f16(half 0xH1A0D, half %53, half 0xHA869) #9
  %55 = tail call fast half @air.fma.f16(half %54, half %53, half 0xH3162) #9
  %56 = tail call fast half @air.fma.f16(half %55, half %53, half 0xHB87C) #9
  %57 = tail call fast half @air.fma.f16(half %56, half %52, half 0xH3800) #9
  %58 = fpext half %57 to float
  %59 = extractelement <2 x float> %1, i64 1
  %60 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 41
  %61 = load float, ptr addrspace(2) %60, align 4, !tbaa !43
  %62 = fmul fast float %61, %59
  %63 = fmul fast float %62, %58
  %64 = fcmp fast oeq float %6, 0.000000e+00
  %65 = fcmp fast olt float %63, 0x3EB0C6F7A0000000
  %66 = select i1 %64, i1 %65, i1 false
  br i1 %66, label %67, label %68

67:                                               ; preds = %22
  tail call void @air.discard_fragment() #10
  br label %68

68:                                               ; preds = %67, %22
  %69 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 25
  %70 = load float, ptr addrspace(2) %69, align 8, !tbaa !44
  %71 = fcmp fast ogt float %70, 0x3EB0C6F7A0000000
  br i1 %71, label %72, label %128

72:                                               ; preds = %68
  %73 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 14
  %74 = load float, ptr addrspace(2) %73, align 8, !tbaa !45
  %75 = fcmp fast olt float %74, 2.000000e+00
  %76 = fmul fast float %74, 5.000000e-01
  %77 = fadd fast float %76, 1.000000e+00
  %78 = select i1 %75, float %77, float %74
  %79 = tail call fast float @air.fast_log2.f32(float %78) #9
  %80 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %79) #9
  %81 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %42, i1 true, <2 x i32> zeroinitializer, i1 true, float %80, float 0.000000e+00, i32 0) #7
  %82 = extractvalue { <4 x float>, i8 } %81, 0
  %83 = extractelement <4 x float> %82, i64 3
  %84 = tail call fast float @air.fast_fmax.f32(float %83, float 0x3EB0C6F7A0000000) #9
  %85 = insertelement <3 x float> poison, float %84, i64 0
  %86 = shufflevector <3 x float> %85, <3 x float> poison, <3 x i32> zeroinitializer
  %87 = shufflevector <4 x float> %82, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %88 = fdiv fast <3 x float> %87, %86
  %89 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %88) #9
  %90 = fcmp fast olt <3 x float> %89, splat (float 0x3EB0C6F7A0000000)
  %91 = select reassoc nsz arcp contract afn <3 x i1> %90, <3 x float> zeroinitializer, <3 x float> %88
  %92 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 22
  %93 = load <4 x half>, ptr addrspace(2) %92, align 16
  %94 = shufflevector <4 x half> %93, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %95 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %94) #9
  %96 = tail call fast float @air.dot.v3f32(<3 x float> %91, <3 x float> %95) #9
  %97 = insertelement <3 x float> undef, float %96, i64 0
  %98 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 23
  %99 = load <4 x half>, ptr addrspace(2) %98, align 8
  %100 = shufflevector <4 x half> %99, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %101 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %100) #9
  %102 = tail call fast float @air.dot.v3f32(<3 x float> %91, <3 x float> %101) #9
  %103 = insertelement <3 x float> %97, float %102, i64 1
  %104 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 24
  %105 = load <4 x half>, ptr addrspace(2) %104, align 16
  %106 = shufflevector <4 x half> %105, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %107 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %106) #9
  %108 = tail call fast float @air.dot.v3f32(<3 x float> %91, <3 x float> %107) #9
  %109 = insertelement <3 x float> %103, float %108, i64 2
  %110 = insertelement <3 x float> poison, float %70, i64 0
  %111 = shufflevector <3 x float> %110, <3 x float> poison, <3 x i32> zeroinitializer
  %112 = fmul fast <3 x float> %109, %111
  %113 = extractelement <4 x half> %93, i64 3
  %114 = fpext half %113 to float
  %115 = insertelement <3 x float> undef, float %114, i64 0
  %116 = extractelement <4 x half> %99, i64 3
  %117 = fpext half %116 to float
  %118 = insertelement <3 x float> %115, float %117, i64 1
  %119 = extractelement <4 x half> %105, i64 3
  %120 = fpext half %119 to float
  %121 = insertelement <3 x float> %118, float %120, i64 2
  %122 = fadd fast <3 x float> %112, %121
  %123 = shufflevector <3 x float> %122, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %124 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 26
  %125 = load float, ptr addrspace(2) %124, align 4, !tbaa !46
  %126 = tail call fast float @air.mix.f32(float %125, float 1.000000e+00, float %70) #9
  %127 = insertelement <4 x float> %123, float %126, i64 3
  br label %147

128:                                              ; preds = %68
  %129 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 22
  %130 = load <4 x half>, ptr addrspace(2) %129, align 16
  %131 = extractelement <4 x half> %130, i64 3
  %132 = fpext half %131 to float
  %133 = insertelement <4 x float> undef, float %132, i64 0
  %134 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 23
  %135 = load <4 x half>, ptr addrspace(2) %134, align 8
  %136 = extractelement <4 x half> %135, i64 3
  %137 = fpext half %136 to float
  %138 = insertelement <4 x float> %133, float %137, i64 1
  %139 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 24
  %140 = load <4 x half>, ptr addrspace(2) %139, align 16
  %141 = extractelement <4 x half> %140, i64 3
  %142 = fpext half %141 to float
  %143 = insertelement <4 x float> %138, float %142, i64 2
  %144 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 26
  %145 = load float, ptr addrspace(2) %144, align 4, !tbaa !46
  %146 = insertelement <4 x float> %143, float %145, i64 3
  br label %147

147:                                              ; preds = %128, %72
  %148 = phi <4 x float> [ %127, %72 ], [ %146, %128 ]
  %149 = insertelement <4 x float> poison, float %63, i64 0
  %150 = shufflevector <4 x float> %149, <4 x float> poison, <4 x i32> zeroinitializer
  %151 = fmul fast <4 x float> %148, %150
  br label %152

152:                                              ; preds = %147, %12
  %153 = phi <4 x float> [ %151, %147 ], [ zeroinitializer, %12 ]
  %154 = fcmp fast ogt float %6, 0.000000e+00
  br i1 %154, label %155, label %335

155:                                              ; preds = %152
  %156 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 7
  %157 = load float, ptr addrspace(2) %156, align 8, !tbaa !47
  %158 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 27
  %159 = load float, ptr addrspace(2) %158, align 16, !tbaa !48
  %160 = fmul fast float %159, %157
  %161 = fcmp fast olt float %160, 2.000000e+00
  %162 = fmul fast float %160, 5.000000e-01
  %163 = fadd fast float %162, 1.000000e+00
  %164 = select i1 %161, float %163, float %160
  %165 = tail call fast float @air.fast_log2.f32(float %164) #9
  %166 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %165) #9
  %167 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 true, float %166, float 0.000000e+00, i32 0) #7
  %168 = extractvalue { <4 x float>, i8 } %167, 0
  %169 = shufflevector <4 x float> %168, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %170 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %169) #9
  %171 = fcmp fast olt <3 x float> %170, splat (float 0x3EB0C6F7A0000000)
  %172 = select reassoc nsz arcp contract afn <3 x i1> %171, <3 x float> zeroinitializer, <3 x float> %169
  %173 = extractelement <4 x float> %168, i64 3
  %174 = tail call fast float @air.fast_fmax.f32(float %173, float 0x3EB0C6F7A0000000) #9
  %175 = insertelement <3 x float> poison, float %174, i64 0
  %176 = shufflevector <3 x float> %175, <3 x float> poison, <3 x i32> zeroinitializer
  %177 = fdiv fast <3 x float> %172, %176
  %178 = shufflevector <3 x float> %177, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %179 = insertelement <4 x float> %178, float 1.000000e+00, i64 3
  %180 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 38
  %181 = load float, ptr addrspace(2) %180, align 4, !tbaa !49
  %182 = fcmp fast ogt float %181, 0.000000e+00
  br i1 %182, label %183, label %239

183:                                              ; preds = %155
  %184 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.168, ptr addrspace(2) %10, i64 0, i32 4
  %185 = load float, ptr addrspace(2) %184, align 4, !tbaa !50
  %186 = fcmp fast ogt float %185, 0.000000e+00
  br i1 %186, label %187, label %204

187:                                              ; preds = %183
  %188 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %177) #9
  %189 = fmul fast float %188, %185
  %190 = fsub fast float 1.000000e+00, %189
  %191 = tail call fast float @air.fast_saturate.f32(float %190) #9
  %192 = insertelement <3 x float> poison, float %191, i64 0
  %193 = shufflevector <3 x float> %192, <3 x float> poison, <3 x i32> zeroinitializer
  %194 = fmul fast <3 x float> %193, %177
  %195 = fsub fast float 1.000000e+00, %191
  %196 = fmul fast float %195, 0x3FD3333340000000
  %197 = fadd fast float %196, 1.000000e+00
  %198 = fmul fast float %191, %188
  %199 = insertelement <3 x float> poison, float %198, i64 0
  %200 = shufflevector <3 x float> %199, <3 x float> poison, <3 x i32> zeroinitializer
  %201 = insertelement <3 x float> poison, float %197, i64 0
  %202 = shufflevector <3 x float> %201, <3 x float> poison, <3 x i32> zeroinitializer
  %203 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %200, <3 x float> %194, <3 x float> %202) #9
  br label %204

204:                                              ; preds = %187, %183
  %205 = phi <3 x float> [ %203, %187 ], [ %177, %183 ]
  %206 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 16
  %207 = load <4 x half>, ptr addrspace(2) %206, align 16
  %208 = shufflevector <4 x half> %207, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %209 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %208) #9
  %210 = tail call fast float @air.dot.v3f32(<3 x float> %205, <3 x float> %209) #9
  %211 = insertelement <3 x float> undef, float %210, i64 0
  %212 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 17
  %213 = load <4 x half>, ptr addrspace(2) %212, align 8
  %214 = shufflevector <4 x half> %213, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %215 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %214) #9
  %216 = tail call fast float @air.dot.v3f32(<3 x float> %205, <3 x float> %215) #9
  %217 = insertelement <3 x float> %211, float %216, i64 1
  %218 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 18
  %219 = load <4 x half>, ptr addrspace(2) %218, align 16
  %220 = shufflevector <4 x half> %219, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %221 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %220) #9
  %222 = tail call fast float @air.dot.v3f32(<3 x float> %205, <3 x float> %221) #9
  %223 = insertelement <3 x float> %217, float %222, i64 2
  %224 = extractelement <4 x half> %207, i64 3
  %225 = fpext half %224 to float
  %226 = insertelement <3 x float> undef, float %225, i64 0
  %227 = extractelement <4 x half> %213, i64 3
  %228 = fpext half %227 to float
  %229 = insertelement <3 x float> %226, float %228, i64 1
  %230 = extractelement <4 x half> %219, i64 3
  %231 = fpext half %230 to float
  %232 = insertelement <3 x float> %229, float %231, i64 2
  %233 = fadd fast <3 x float> %223, %232
  %234 = insertelement <3 x float> poison, float %181, i64 0
  %235 = shufflevector <3 x float> %234, <3 x float> poison, <3 x i32> zeroinitializer
  %236 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %177, <3 x float> %233, <3 x float> %235) #9
  %237 = shufflevector <3 x float> %236, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %238 = insertelement <4 x float> %237, float 1.000000e+00, i64 3
  br label %239

239:                                              ; preds = %204, %155
  %240 = phi <4 x float> [ %238, %204 ], [ %179, %155 ]
  %241 = fneg fast float %3
  %242 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 10
  %243 = load float, ptr addrspace(2) %242, align 4, !tbaa !53
  %244 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 9
  %245 = load float, ptr addrspace(2) %244, align 16, !tbaa !54
  %246 = fmul fast float %243, %241
  %247 = tail call fast float @air.fast_saturate.f32(float %246) #9
  %248 = fsub fast float 2.000000e+00, %247
  %249 = fmul fast float %248, %247
  %250 = tail call fast float @air.fast_sqrt.f32(float %249) #9
  %251 = tail call fast float @air.fast_saturate.f32(float %250) #9
  %252 = fmul fast float %251, %245
  %253 = fsub fast float %245, %252
  %254 = insertelement <2 x float> poison, float %253, i64 0
  %255 = shufflevector <2 x float> %254, <2 x float> poison, <2 x i32> zeroinitializer
  %256 = fmul fast <2 x float> %255, %20
  %257 = fadd fast <2 x float> %256, %0
  %258 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 8
  %259 = load float, ptr addrspace(2) %258, align 4, !tbaa !55
  %260 = fcmp fast olt float %259, 2.000000e+00
  %261 = fmul fast float %259, 5.000000e-01
  %262 = fadd fast float %261, 1.000000e+00
  %263 = select i1 %260, float %262, float %259
  %264 = tail call fast float @air.fast_log2.f32(float %263) #9
  %265 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %264) #9
  %266 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %257, i1 true, <2 x i32> zeroinitializer, i1 true, float %265, float 0.000000e+00, i32 0) #7
  %267 = extractvalue { <4 x float>, i8 } %266, 0
  %268 = extractelement <4 x float> %267, i64 3
  %269 = tail call fast float @air.fast_fmax.f32(float %268, float 0x3EB0C6F7A0000000) #9
  %270 = insertelement <3 x float> poison, float %269, i64 0
  %271 = shufflevector <3 x float> %270, <3 x float> poison, <3 x i32> zeroinitializer
  %272 = shufflevector <4 x float> %267, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %273 = fdiv fast <3 x float> %272, %271
  %274 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %273) #9
  %275 = fcmp fast olt <3 x float> %274, splat (float 0x3EB0C6F7A0000000)
  %276 = select reassoc nsz arcp contract afn <3 x i1> %275, <3 x float> zeroinitializer, <3 x float> %273
  %277 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 19
  %278 = load <4 x half>, ptr addrspace(2) %277, align 8
  %279 = shufflevector <4 x half> %278, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %280 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %279) #9
  %281 = tail call fast float @air.dot.v3f32(<3 x float> %276, <3 x float> %280) #9
  %282 = insertelement <3 x float> undef, float %281, i64 0
  %283 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 20
  %284 = load <4 x half>, ptr addrspace(2) %283, align 16
  %285 = shufflevector <4 x half> %284, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %286 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %285) #9
  %287 = tail call fast float @air.dot.v3f32(<3 x float> %276, <3 x float> %286) #9
  %288 = insertelement <3 x float> %282, float %287, i64 1
  %289 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 21
  %290 = load <4 x half>, ptr addrspace(2) %289, align 8
  %291 = shufflevector <4 x half> %290, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %292 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %291) #9
  %293 = tail call fast float @air.dot.v3f32(<3 x float> %276, <3 x float> %292) #9
  %294 = insertelement <3 x float> %288, float %293, i64 2
  %295 = extractelement <4 x half> %278, i64 3
  %296 = fpext half %295 to float
  %297 = insertelement <3 x float> undef, float %296, i64 0
  %298 = extractelement <4 x half> %284, i64 3
  %299 = fpext half %298 to float
  %300 = insertelement <3 x float> %297, float %299, i64 1
  %301 = extractelement <4 x half> %290, i64 3
  %302 = fpext half %301 to float
  %303 = insertelement <3 x float> %300, float %302, i64 2
  %304 = fadd fast <3 x float> %294, %303
  %305 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 35
  %306 = load float, ptr addrspace(2) %305, align 16, !tbaa !56
  %307 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 36
  %308 = load float, ptr addrspace(2) %307, align 4, !tbaa !57
  %309 = fsub fast float %308, %306
  %310 = fdiv fast float 1.000000e+00, %309
  %311 = fneg fast float %306
  %312 = fdiv fast float %311, %309
  %313 = tail call fast float @air.fma.f32(float %3, float %310, float %312) #9
  %314 = tail call fast float @air.fast_saturate.f32(float %313) #9
  %315 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 37
  %316 = load float, ptr addrspace(2) %315, align 8, !tbaa !58
  %317 = shufflevector <4 x float> %240, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %318 = tail call fast float @air.dot.v3f32(<3 x float> %317, <3 x float> <float 0x3FCB333340000000, float 0x3FE6E48E80000000, float 0x3FB2752540000000>) #9
  %319 = tail call fast float @air.fast_saturate.f32(float %318) #9
  %320 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 39
  %321 = load <2 x float>, ptr addrspace(2) %320, align 16
  %322 = extractelement <2 x float> %321, i64 0
  %323 = fmul fast float %322, %319
  %324 = extractelement <2 x float> %321, i64 1
  %325 = fadd fast float %323, %324
  %326 = fmul fast float %325, %325
  %327 = fmul fast float %326, %314
  %328 = fmul fast float %327, %327
  %329 = fmul fast float %328, %316
  %330 = insertelement <3 x float> poison, float %329, i64 0
  %331 = shufflevector <3 x float> %330, <3 x float> poison, <3 x i32> zeroinitializer
  %332 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %317, <3 x float> %304, <3 x float> %331) #9
  %333 = shufflevector <3 x float> %332, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %334 = shufflevector <4 x float> %333, <4 x float> %240, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %335

335:                                              ; preds = %239, %152
  %336 = phi <4 x float> [ %334, %239 ], [ zeroinitializer, %152 ]
  %337 = insertelement <4 x float> poison, float %6, i64 0
  %338 = shufflevector <4 x float> %337, <4 x float> poison, <4 x i32> zeroinitializer
  %339 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %153, <4 x float> %336, <4 x float> %338) #9
  %340 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 43
  %341 = load float, ptr addrspace(2) %340, align 4, !tbaa !59
  %342 = fcmp fast ogt float %341, 0.000000e+00
  br i1 %342, label %343, label %373

343:                                              ; preds = %335
  %344 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 44
  %345 = load float, ptr addrspace(2) %344, align 8, !tbaa !60
  %346 = fsub fast float %3, %345
  %347 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.167, ptr addrspace(2) %9, i64 0, i32 45
  %348 = load float, ptr addrspace(2) %347, align 4, !tbaa !61
  %349 = fmul fast float %346, %348
  %350 = tail call fast float @air.fast_saturate.f32(float %349) #9
  %351 = fsub fast float 1.000000e+00, %350
  %352 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.168, ptr addrspace(2) %10, i64 0, i32 2
  %353 = load float, ptr addrspace(2) %352, align 4, !tbaa !62
  %354 = extractelement <4 x float> %339, i64 3
  %355 = tail call fast float @air.fast_fmax.f32(float %354, float 0x3EB0C6F7A0000000) #9
  %356 = insertelement <3 x float> poison, float %355, i64 0
  %357 = shufflevector <3 x float> %356, <3 x float> poison, <3 x i32> zeroinitializer
  %358 = shufflevector <4 x float> %339, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %359 = insertelement <3 x float> poison, float %353, i64 0
  %360 = shufflevector <3 x float> %359, <3 x float> poison, <3 x i32> zeroinitializer
  %361 = fmul fast <3 x float> %360, %358
  %362 = tail call fast float @air.fast_saturate.f32(float %354) #9
  %363 = insertelement <3 x float> poison, float %362, i64 0
  %364 = shufflevector <3 x float> %363, <3 x float> poison, <3 x i32> zeroinitializer
  %365 = fmul fast <3 x float> %361, %364
  %366 = fdiv fast <3 x float> %365, %357
  %367 = shufflevector <3 x float> %366, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %368 = insertelement <4 x float> %367, float %362, i64 3
  %369 = fmul fast float %351, %341
  %370 = insertelement <4 x float> poison, float %369, i64 0
  %371 = shufflevector <4 x float> %370, <4 x float> poison, <4 x i32> zeroinitializer
  %372 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %339, <4 x float> %368, <4 x float> %371) #9
  br label %373

373:                                              ; preds = %343, %335
  %374 = phi <4 x float> [ %372, %343 ], [ %339, %335 ]
  %375 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.168, ptr addrspace(2) %10, i64 0, i32 3
  %376 = load float, ptr addrspace(2) %375, align 4, !tbaa !63
  %377 = fcmp fast ogt float %376, 0.000000e+00
  br i1 %377, label %378, label %425

378:                                              ; preds = %373
  %379 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.168, ptr addrspace(2) %10, i64 0, i32 5
  %380 = load i8, ptr addrspace(2) %379, align 4, !tbaa !64, !range !65
  %381 = icmp eq i8 %380, 0
  br i1 %381, label %411, label %382

382:                                              ; preds = %378
  %383 = shufflevector <4 x float> %374, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %384 = extractelement <4 x float> %374, i64 3
  %385 = tail call fast float @air.fast_fmax.f32(float %384, float 0x3EB0C6F7A0000000) #9
  %386 = insertelement <3 x float> poison, float %385, i64 0
  %387 = shufflevector <3 x float> %386, <3 x float> poison, <3 x i32> zeroinitializer
  %388 = fdiv fast <3 x float> %383, %387
  %389 = shufflevector <3 x float> %388, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %390 = shufflevector <4 x float> %389, <4 x float> %374, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %391 = extractelement <3 x float> %388, i64 0
  %392 = extractelement <3 x float> %388, i64 1
  %393 = tail call fast float @air.fast_fmax.f32(float %391, float %392) #9
  %394 = extractelement <3 x float> %388, i64 2
  %395 = tail call fast float @air.fast_fmax.f32(float %393, float %394) #9
  %396 = fcmp fast ogt float %395, %376
  br i1 %396, label %397, label %404

397:                                              ; preds = %382
  %398 = fdiv fast float %376, %395
  %399 = insertelement <3 x float> poison, float %398, i64 0
  %400 = shufflevector <3 x float> %399, <3 x float> poison, <3 x i32> zeroinitializer
  %401 = fmul fast <3 x float> %400, %388
  %402 = shufflevector <3 x float> %401, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %403 = shufflevector <4 x float> %402, <4 x float> %390, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %404

404:                                              ; preds = %397, %382
  %405 = phi <4 x float> [ %403, %397 ], [ %390, %382 ]
  %406 = shufflevector <4 x float> %374, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %407 = shufflevector <4 x float> %405, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %408 = fmul fast <3 x float> %407, %406
  %409 = shufflevector <3 x float> %408, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %410 = shufflevector <4 x float> %409, <4 x float> %405, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %425

411:                                              ; preds = %378
  %412 = extractelement <4 x float> %374, i64 3
  %413 = tail call fast float @air.fast_fmax.f32(float %412, float 0x3EB0C6F7A0000000) #9
  %414 = insertelement <3 x float> poison, float %413, i64 0
  %415 = shufflevector <3 x float> %414, <3 x float> poison, <3 x i32> zeroinitializer
  %416 = shufflevector <4 x float> %374, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %417 = fdiv fast <3 x float> %416, %415
  %418 = insertelement <3 x float> poison, float %376, i64 0
  %419 = shufflevector <3 x float> %418, <3 x float> poison, <3 x i32> zeroinitializer
  %420 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %417, <3 x float> splat (float -7.500000e-01), <3 x float> %419) #9
  %421 = shufflevector <4 x float> %374, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %422 = fmul fast <3 x float> %420, %421
  %423 = shufflevector <3 x float> %422, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %424 = shufflevector <4 x float> %423, <4 x float> %374, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %425

425:                                              ; preds = %411, %404, %373
  %426 = phi <4 x float> [ %410, %404 ], [ %424, %411 ], [ %374, %373 ]
  %427 = load float, ptr addrspace(2) %11, align 4, !tbaa !66
  %428 = insertelement <3 x float> poison, float %427, i64 0
  %429 = shufflevector <3 x float> %428, <3 x float> poison, <3 x i32> zeroinitializer
  %430 = shufflevector <4 x float> %426, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %431 = fmul fast <3 x float> %429, %430
  %432 = shufflevector <3 x float> %431, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %433 = shufflevector <4 x float> %432, <4 x float> %426, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %433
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
declare float @air.mix.f32(float, float, float) local_unnamed_addr #2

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
!15 = !{ptr @glass_background_e_lpf, !16, !18}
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
!47 = !{!35, !36, i64 40}
!48 = !{!35, !36, i64 160}
!49 = !{!35, !36, i64 204}
!50 = !{!51, !36, i64 16}
!51 = !{!"_ZTS26GlassBackgroundUniformsExt", !36, i64 0, !36, i64 4, !36, i64 8, !36, i64 12, !36, i64 16, !52, i64 20, !52, i64 21, !52, i64 22, !52, i64 23, !52, i64 24}
!52 = !{!"bool", !32, i64 0}
!53 = !{!35, !36, i64 52}
!54 = !{!35, !36, i64 48}
!55 = !{!35, !36, i64 44}
!56 = !{!35, !36, i64 192}
!57 = !{!35, !36, i64 196}
!58 = !{!35, !36, i64 200}
!59 = !{!35, !36, i64 228}
!60 = !{!35, !36, i64 232}
!61 = !{!35, !36, i64 236}
!62 = !{!51, !36, i64 8}
!63 = !{!51, !36, i64 12}
!64 = !{!51, !52, i64 20}
!65 = !{i8 0, i8 2}
!66 = !{!36, !36, i64 0}
