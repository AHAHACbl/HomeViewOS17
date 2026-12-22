source_filename = "glass_background_cr_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassBackgroundUniforms.36.187 = type { <4 x float>, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, float, float, float, float, <2 x float>, float, float, float, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, <2 x float> }
%struct.GlassBackgroundUniformsExt.37.188 = type { float, float, float, float, float, i8, i8, i8, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @glass_background_cr_lpf(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) "air-buffer-no-alias" %5, ptr addrspace(2) noundef align 4 dereferenceable(28) "air-buffer-no-alias" %6, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %7) local_unnamed_addr #0 {
  %9 = tail call fast fastcc <4 x float> @_Z25glass_background_base_texILb1ELb1ELb0EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %1, <2 x float> noundef %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) %5, ptr addrspace(2) noundef align 4 dereferenceable(28) %6, ptr addrspace(2) noundef align 4 dereferenceable(4) %7) #7
  ret <4 x float> %9
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x float> @_Z25glass_background_base_texILb1ELb1ELb0EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, ptr addrspace(1) %2, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #0 {
  %8 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %9 = extractvalue { <4 x float>, i8 } %8, 0
  %10 = extractelement <4 x float> %9, i64 0
  %11 = tail call fast float @air.fwidth.f32(float %10) #9
  %12 = tail call fast float @air.fast_fmax.f32(float %11, float 0x3F1A36E2E0000000) #10
  %13 = fdiv fast float %10, %12
  %14 = fsub fast float 5.000000e-01, %13
  %15 = tail call fast float @air.fast_saturate.f32(float %14) #10
  %16 = extractelement <4 x float> %9, i64 3
  %17 = fmul fast float %15, %16
  %18 = fcmp fast olt float %17, 1.000000e+00
  br i1 %18, label %19, label %26

19:                                               ; preds = %7
  %20 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %4, i64 0, i32 13
  %21 = load <2 x float>, ptr addrspace(2) %20, align 16, !tbaa !31
  %22 = fadd fast <2 x float> %21, %1
  %23 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %24 = extractvalue { <4 x float>, i8 } %23, 0
  %25 = shufflevector <4 x float> %24, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %26

26:                                               ; preds = %19, %7
  %27 = phi <2 x float> [ %25, %19 ], [ zeroinitializer, %7 ]
  %28 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %4, i64 0, i32 49
  %29 = load float, ptr addrspace(2) %28, align 16, !tbaa !34
  %30 = fcmp fast ogt float %29, 0.000000e+00
  br i1 %30, label %31, label %44

31:                                               ; preds = %26
  %32 = fcmp fast ogt float %17, 0.000000e+00
  br i1 %32, label %37, label %33

33:                                               ; preds = %31
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %4, i64 0, i32 50
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !38
  %36 = fcmp fast olt float %35, 1.000000e+00
  br i1 %36, label %37, label %44

37:                                               ; preds = %33, %31
  %38 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %4, i64 0, i32 46
  %39 = load <2 x float>, ptr addrspace(2) %38, align 16, !tbaa !31
  %40 = fadd fast <2 x float> %39, %1
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = shufflevector <4 x float> %42, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %44

44:                                               ; preds = %37, %33, %26
  %45 = phi <2 x float> [ %43, %37 ], [ zeroinitializer, %33 ], [ zeroinitializer, %26 ]
  %46 = shufflevector <4 x float> %9, <4 x float> poison, <2 x i32> <i32 1, i32 2>
  %47 = tail call fast fastcc <4 x float> @_Z21glass_background_baseILb1ELb1ELb0EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %27, <2 x float> noundef %45, float noundef %10, float noundef %12, <2 x float> noundef %46, float noundef %17, float noundef %16, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) #7
  ret <4 x float> %47
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x float> @_Z21glass_background_baseILb1ELb1ELb0EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, <2 x float> noundef %2, float noundef %3, float noundef %4, <2 x float> noundef %5, float noundef %6, float noundef %7, ptr addrspace(1) %8, ptr addrspace(2) noundef align 16 dereferenceable(320) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %10, ptr addrspace(2) noundef align 4 dereferenceable(4) %11) unnamed_addr #1 {
  %13 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 0
  %14 = load <4 x float>, ptr addrspace(2) %13, align 16
  %15 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %16 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %15) #10
  %17 = insertelement <2 x float> undef, float %16, i64 0
  %18 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %19 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %18) #10
  %20 = insertelement <2 x float> %17, float %19, i64 1
  %21 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #11
  %22 = tail call fast float @air.convert.f.f32.u.i32(i32 %21) #10
  %23 = insertelement <2 x float> undef, float %22, i64 0
  %24 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #11
  %25 = tail call fast float @air.convert.f.f32.u.i32(i32 %24) #10
  %26 = insertelement <2 x float> %23, float %25, i64 1
  %27 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 52
  %28 = load float, ptr addrspace(2) %27, align 16, !tbaa !39
  %29 = fcmp fast ogt float %28, 0.000000e+00
  br i1 %29, label %30, label %104

30:                                               ; preds = %12
  %31 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 55
  %32 = load float, ptr addrspace(2) %31, align 4, !tbaa !40
  %33 = fadd fast float %32, %3
  %34 = fneg fast float %33
  %35 = fmul fast float %4, 5.000000e-01
  %36 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 7
  %37 = load i8, ptr addrspace(2) %36, align 2, !tbaa !41, !range !44
  %38 = icmp eq i8 %37, 0
  %39 = fcmp fast uge float %6, 1.000000e+00
  %40 = fadd fast float %28, %35
  %41 = fcmp fast ule float %40, %34
  %42 = select i1 %38, i1 %41, i1 %39
  %43 = fcmp fast uge float %33, %35
  %44 = select i1 %43, i1 true, i1 %42
  br i1 %44, label %104, label %45

45:                                               ; preds = %30
  %46 = tail call i1 @air.convert.u.i1.f.f32(float %7) #10
  br i1 %46, label %47, label %104

47:                                               ; preds = %45
  %48 = fdiv fast float 1.000000e+00, %4
  br i1 %38, label %49, label %56

49:                                               ; preds = %47
  %50 = fdiv fast float %34, %28
  %51 = tail call fast float @air.fast_saturate.f32(float %50) #10
  %52 = fsub fast float 1.000000e+00, %51
  %53 = tail call i1 @air.convert.u.i1.f.f32(float %52) #10
  %54 = select fast i1 %53, float 1.000000e+00, float 0.000000e+00
  %55 = tail call fast float @air.mix.f32(float %54, float %52, float 7.500000e-01) #10
  br label %56

56:                                               ; preds = %49, %47
  %57 = phi fast float [ %55, %49 ], [ 1.000000e+00, %47 ]
  br i1 %38, label %60, label %58

58:                                               ; preds = %56
  %59 = fsub fast float 1.000000e+00, %6
  br label %64

60:                                               ; preds = %56
  %61 = fadd fast float %33, %28
  %62 = tail call fast float @air.fma.f32(float %61, float %48, float 5.000000e-01) #10
  %63 = tail call fast float @air.fast_saturate.f32(float %62) #10
  br label %64

64:                                               ; preds = %60, %58
  %65 = phi fast float [ %59, %58 ], [ %63, %60 ]
  %66 = fmul fast float %57, %7
  %67 = tail call fast float @air.fma.f32(float %34, float %48, float 5.000000e-01) #10
  %68 = tail call fast float @air.fast_saturate.f32(float %67) #10
  %69 = fmul fast float %66, %65
  %70 = fmul fast float %69, %68
  %71 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 53
  %72 = load float, ptr addrspace(2) %71, align 4, !tbaa !45
  %73 = fsub fast float 1.000000e+00, %72
  %74 = tail call fast float @air.fast_fmax.f32(float %73, float 0x3EB0C6F7A0000000) #10
  %75 = fdiv fast float 1.000000e+00, %74
  %76 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 51
  %77 = load <2 x float>, ptr addrspace(2) %76, align 8, !tbaa !31
  %78 = tail call fast float @air.dot.v2f32(<2 x float> %77, <2 x float> %5) #10
  %79 = insertelement <2 x float> poison, float %70, i64 0
  %80 = shufflevector <2 x float> %79, <2 x float> poison, <2 x i32> zeroinitializer
  %81 = insertelement <2 x float> undef, float %78, i64 0
  %82 = fneg fast float %78
  %83 = insertelement <2 x float> %81, float %82, i64 1
  %84 = insertelement <2 x float> poison, float %72, i64 0
  %85 = shufflevector <2 x float> %84, <2 x float> poison, <2 x i32> zeroinitializer
  %86 = fsub fast <2 x float> %83, %85
  %87 = insertelement <2 x float> poison, float %75, i64 0
  %88 = shufflevector <2 x float> %87, <2 x float> poison, <2 x i32> zeroinitializer
  %89 = fmul fast <2 x float> %86, %88
  %90 = tail call fast <2 x float> @air.fast_saturate.v2f32(<2 x float> %89) #10
  %91 = fmul fast <2 x float> %90, %80
  %92 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 54
  %93 = load float, ptr addrspace(2) %92, align 8, !tbaa !46
  %94 = insertelement <2 x float> poison, float %93, i64 0
  %95 = shufflevector <2 x float> %94, <2 x float> poison, <2 x i32> zeroinitializer
  %96 = fsub fast <2 x float> splat (float 1.000000e+00), %91
  %97 = fmul fast <2 x float> %95, %96
  %98 = fadd fast <2 x float> %97, splat (float 1.000000e+00)
  %99 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> %98, <2 x float> splat (float 0x3EB0C6F7A0000000)) #10
  %100 = fdiv fast <2 x float> %91, %99
  %101 = extractelement <2 x float> %100, i64 0
  %102 = extractelement <2 x float> %100, i64 1
  %103 = fadd fast float %101, %102
  br label %104

104:                                              ; preds = %64, %45, %30, %12
  %105 = phi float [ 0.000000e+00, %12 ], [ %103, %64 ], [ 0.000000e+00, %45 ], [ 0.000000e+00, %30 ]
  %106 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 49
  %107 = load float, ptr addrspace(2) %106, align 16, !tbaa !34
  %108 = fcmp fast ogt float %107, 0.000000e+00
  br i1 %108, label %109, label %158

109:                                              ; preds = %104
  %110 = fcmp fast ogt float %6, 0.000000e+00
  %111 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 50
  %112 = load float, ptr addrspace(2) %111, align 4, !tbaa !38
  %113 = fcmp fast olt float %112, 1.000000e+00
  %114 = select i1 %110, i1 true, i1 %113
  br i1 %114, label %115, label %158

115:                                              ; preds = %109
  %116 = extractelement <2 x float> %2, i64 0
  %117 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 48
  %118 = load float, ptr addrspace(2) %117, align 4, !tbaa !47
  %119 = tail call fast float @air.fast_fmax.f32(float %118, float 0x3EB0C6F7A0000000) #10
  %120 = fdiv fast float 1.000000e+00, %119
  %121 = fmul fast float %120, %116
  %122 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 47
  %123 = load float, ptr addrspace(2) %122, align 8, !tbaa !48
  %124 = fmul fast float %123, %120
  %125 = fadd fast float %121, %124
  %126 = fmul fast float %121, 0x3FE6A09020000000
  %127 = fptrunc float %126 to half
  %128 = fmul fast half %127, 0xH3400
  %129 = fadd fast half %128, 0xH3800
  %130 = tail call fast half @air.saturate.f16(half %129) #10
  %131 = fmul fast half %130, 0xH4400
  %132 = fadd fast half %131, 0xHC000
  %133 = fmul fast half %132, %132
  %134 = tail call fast half @air.fma.f16(half 0xH1A0D, half %133, half 0xHA869) #10
  %135 = tail call fast half @air.fma.f16(half %134, half %133, half 0xH3162) #10
  %136 = tail call fast half @air.fma.f16(half %135, half %133, half 0xHB87C) #10
  %137 = tail call fast half @air.fma.f16(half %136, half %132, half 0xH3800) #10
  %138 = fmul fast float %125, 0x3FE6A09020000000
  %139 = fptrunc float %138 to half
  %140 = fmul fast half %139, 0xH3400
  %141 = fadd fast half %140, 0xH3800
  %142 = tail call fast half @air.saturate.f16(half %141) #10
  %143 = fmul fast half %142, 0xH4400
  %144 = fadd fast half %143, 0xHC000
  %145 = fmul fast half %144, %144
  %146 = tail call fast half @air.fma.f16(half 0xH1A0D, half %145, half 0xHA869) #10
  %147 = tail call fast half @air.fma.f16(half %146, half %145, half 0xH3162) #10
  %148 = tail call fast half @air.fma.f16(half %147, half %145, half 0xHB87C) #10
  %149 = tail call fast half @air.fma.f16(half %148, half %144, half 0xH3800) #10
  %150 = fsub fast half %137, %149
  %151 = tail call fast half @air.saturate.f16(half %150) #10
  %152 = fpext half %151 to float
  %153 = tail call fast float @air.mix.f32(float 1.000000e+00, float %6, float %112) #10
  %154 = extractelement <2 x float> %2, i64 1
  %155 = fmul fast float %107, %154
  %156 = fmul fast float %155, %152
  %157 = fmul fast float %156, %153
  br label %158

158:                                              ; preds = %115, %109, %104
  %159 = phi float [ %157, %115 ], [ 0.000000e+00, %104 ], [ 0.000000e+00, %109 ]
  %160 = fcmp fast olt float %6, 1.000000e+00
  br i1 %160, label %161, label %213

161:                                              ; preds = %158
  %162 = extractelement <2 x float> %1, i64 0
  %163 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 15
  %164 = load float, ptr addrspace(2) %163, align 4, !tbaa !49
  %165 = fmul fast float %164, %162
  %166 = fptrunc float %165 to half
  %167 = fmul fast half %166, 0xH3400
  %168 = fadd fast half %167, 0xH3800
  %169 = tail call fast half @air.saturate.f16(half %168) #10
  %170 = fmul fast half %169, 0xH4400
  %171 = fadd fast half %170, 0xHC000
  %172 = fmul fast half %171, %171
  %173 = tail call fast half @air.fma.f16(half 0xH1A0D, half %172, half 0xHA869) #10
  %174 = tail call fast half @air.fma.f16(half %173, half %172, half 0xH3162) #10
  %175 = tail call fast half @air.fma.f16(half %174, half %172, half 0xHB87C) #10
  %176 = tail call fast half @air.fma.f16(half %175, half %171, half 0xH3800) #10
  %177 = fpext half %176 to float
  %178 = extractelement <2 x float> %1, i64 1
  %179 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 41
  %180 = load float, ptr addrspace(2) %179, align 4, !tbaa !50
  %181 = fmul fast float %180, %178
  %182 = fmul fast float %181, %177
  %183 = fcmp fast oeq float %6, 0.000000e+00
  %184 = fcmp fast olt float %182, 0x3EB0C6F7A0000000
  %185 = select i1 %183, i1 %184, i1 false
  %186 = fcmp fast olt float %105, 0x3EB0C6F7A0000000
  %187 = select i1 %185, i1 %186, i1 false
  %188 = fcmp fast olt float %159, 0x3EB0C6F7A0000000
  %189 = select i1 %187, i1 %188, i1 false
  br i1 %189, label %190, label %191

190:                                              ; preds = %161
  tail call void @air.discard_fragment() #12
  br label %191

191:                                              ; preds = %190, %161
  %192 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 22
  %193 = load <4 x half>, ptr addrspace(2) %192, align 16
  %194 = extractelement <4 x half> %193, i64 3
  %195 = fpext half %194 to float
  %196 = insertelement <4 x float> undef, float %195, i64 0
  %197 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 23
  %198 = load <4 x half>, ptr addrspace(2) %197, align 8
  %199 = extractelement <4 x half> %198, i64 3
  %200 = fpext half %199 to float
  %201 = insertelement <4 x float> %196, float %200, i64 1
  %202 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 24
  %203 = load <4 x half>, ptr addrspace(2) %202, align 16
  %204 = extractelement <4 x half> %203, i64 3
  %205 = fpext half %204 to float
  %206 = insertelement <4 x float> %201, float %205, i64 2
  %207 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 26
  %208 = load float, ptr addrspace(2) %207, align 4, !tbaa !51
  %209 = insertelement <4 x float> %206, float %208, i64 3
  %210 = insertelement <4 x float> poison, float %182, i64 0
  %211 = shufflevector <4 x float> %210, <4 x float> poison, <4 x i32> zeroinitializer
  %212 = fmul fast <4 x float> %209, %211
  br label %213

213:                                              ; preds = %191, %158
  %214 = phi <4 x float> [ %212, %191 ], [ zeroinitializer, %158 ]
  %215 = fcmp fast ogt float %6, 0.000000e+00
  br i1 %215, label %216, label %487

216:                                              ; preds = %213
  %217 = fneg fast float %3
  %218 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 2
  %219 = load float, ptr addrspace(2) %218, align 4, !tbaa !52
  %220 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 1
  %221 = load float, ptr addrspace(2) %220, align 16, !tbaa !53
  %222 = fmul fast float %219, %217
  %223 = tail call fast float @air.fast_saturate.f32(float %222) #10
  %224 = fsub fast float 2.000000e+00, %223
  %225 = fmul fast float %224, %223
  %226 = tail call fast float @air.fast_sqrt.f32(float %225) #10
  %227 = tail call fast float @air.fast_saturate.f32(float %226) #10
  %228 = fmul fast float %227, %221
  %229 = fsub fast float %221, %228
  %230 = fadd fast float %229, %3
  %231 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 31
  %232 = load float, ptr addrspace(2) %231, align 16, !tbaa !54
  %233 = insertelement <3 x float> undef, float %232, i64 0
  %234 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 32
  %235 = load float, ptr addrspace(2) %234, align 4, !tbaa !55
  %236 = insertelement <3 x float> %233, float %235, i64 1
  %237 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 33
  %238 = load float, ptr addrspace(2) %237, align 8, !tbaa !56
  %239 = insertelement <3 x float> %236, float %238, i64 2
  %240 = insertelement <3 x float> undef, float %235, i64 0
  %241 = insertelement <3 x float> %240, float %238, i64 1
  %242 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 34
  %243 = load float, ptr addrspace(2) %242, align 4, !tbaa !57
  %244 = insertelement <3 x float> %241, float %243, i64 2
  %245 = insertelement <3 x float> poison, float %230, i64 0
  %246 = shufflevector <3 x float> %245, <3 x float> poison, <3 x i32> zeroinitializer
  %247 = fsub fast <3 x float> %244, %239
  %248 = fdiv fast <3 x float> splat (float 1.000000e+00), %247
  %249 = fneg fast <3 x float> %239
  %250 = fdiv fast <3 x float> %249, %247
  %251 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %246, <3 x float> %248, <3 x float> %250) #10
  %252 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %251) #10
  %253 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 28
  %254 = load float, ptr addrspace(2) %253, align 4, !tbaa !58
  %255 = insertelement <3 x float> undef, float %254, i64 0
  %256 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 29
  %257 = load float, ptr addrspace(2) %256, align 8, !tbaa !59
  %258 = insertelement <3 x float> %255, float %257, i64 1
  %259 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 30
  %260 = load float, ptr addrspace(2) %259, align 4, !tbaa !60
  %261 = insertelement <3 x float> %258, float %260, i64 2
  %262 = fmul fast <3 x float> %261, %252
  %263 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 27
  %264 = load float, ptr addrspace(2) %263, align 16, !tbaa !61
  %265 = extractelement <3 x float> %262, i64 0
  %266 = extractelement <3 x float> %262, i64 1
  %267 = extractelement <3 x float> %262, i64 2
  %268 = fadd fast float %265, %266
  %269 = fadd fast float %268, %267
  %270 = fsub fast float %264, %269
  %271 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 7
  %272 = load float, ptr addrspace(2) %271, align 8, !tbaa !62
  %273 = fmul fast float %270, %272
  %274 = insertelement <2 x float> poison, float %229, i64 0
  %275 = shufflevector <2 x float> %274, <2 x float> poison, <2 x i32> zeroinitializer
  %276 = fmul fast <2 x float> %275, %20
  %277 = fadd fast <2 x float> %276, %0
  %278 = fcmp fast olt float %273, 2.000000e+00
  %279 = fmul fast float %273, 5.000000e-01
  %280 = fadd fast float %279, 1.000000e+00
  %281 = select i1 %278, float %280, float %273
  %282 = tail call fast float @air.fast_log2.f32(float %281) #10
  %283 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %282) #10
  %284 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %277, i1 true, <2 x i32> zeroinitializer, i1 true, float %283, float 0.000000e+00, i32 0) #8
  %285 = extractvalue { <4 x float>, i8 } %284, 0
  %286 = shufflevector <4 x float> %285, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %287 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %286) #10
  %288 = fcmp fast olt <3 x float> %287, splat (float 0x3EB0C6F7A0000000)
  %289 = select reassoc nsz arcp contract afn <3 x i1> %288, <3 x float> zeroinitializer, <3 x float> %286
  %290 = extractelement <4 x float> %285, i64 3
  %291 = tail call fast float @air.fast_fmax.f32(float %290, float 0x3EB0C6F7A0000000) #10
  %292 = insertelement <3 x float> poison, float %291, i64 0
  %293 = shufflevector <3 x float> %292, <3 x float> poison, <3 x i32> zeroinitializer
  %294 = fdiv fast <3 x float> %289, %293
  %295 = shufflevector <3 x float> %294, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %296 = insertelement <4 x float> %295, float 1.000000e+00, i64 3
  %297 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 6
  %298 = load i8, ptr addrspace(2) %297, align 1, !tbaa !63, !range !44
  %299 = icmp eq i8 %298, 0
  br i1 %299, label %362, label %300

300:                                              ; preds = %216
  %301 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 57
  %302 = load float, ptr addrspace(2) %301, align 4, !tbaa !64
  %303 = fcmp fast olt float %302, 2.000000e+00
  %304 = fmul fast float %302, 5.000000e-01
  %305 = fadd fast float %304, 1.000000e+00
  %306 = select i1 %303, float %305, float %302
  %307 = tail call fast float @air.fast_log2.f32(float %306) #10
  %308 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %307) #10
  %309 = insertelement <2 x float> poison, float %308, i64 0
  %310 = fmul fast <2 x float> %309, <float 2.500000e-01, float poison>
  %311 = shufflevector <2 x float> %310, <2 x float> poison, <2 x i32> zeroinitializer
  %312 = fdiv fast <2 x float> %311, %26
  %313 = extractelement <2 x float> %312, i64 0
  %314 = extractelement <2 x float> %312, i64 1
  %315 = fadd fast <2 x float> %312, %0
  %316 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %315, i1 true, <2 x i32> zeroinitializer, i1 true, float %308, float 0.000000e+00, i32 0) #8
  %317 = extractvalue { <4 x float>, i8 } %316, 0
  %318 = fneg fast float %313
  %319 = insertelement <2 x float> undef, float %318, i64 0
  %320 = fneg fast float %314
  %321 = insertelement <2 x float> %319, float %320, i64 1
  %322 = fadd fast <2 x float> %321, %0
  %323 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %322, i1 true, <2 x i32> zeroinitializer, i1 true, float %308, float 0.000000e+00, i32 0) #8
  %324 = extractvalue { <4 x float>, i8 } %323, 0
  %325 = fadd fast <4 x float> %324, %317
  %326 = fmul fast <4 x float> %325, splat (float 5.000000e-01)
  %327 = extractelement <4 x float> %326, i64 3
  %328 = tail call fast float @air.fast_fmax.f32(float %327, float 0x3EB0C6F7A0000000) #10
  %329 = insertelement <3 x float> poison, float %328, i64 0
  %330 = shufflevector <3 x float> %329, <3 x float> poison, <3 x i32> zeroinitializer
  %331 = shufflevector <4 x float> %326, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %332 = fdiv fast <3 x float> %331, %330
  %333 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %332) #10
  %334 = fcmp fast olt <3 x float> %333, splat (float 0x3EB0C6F7A0000000)
  %335 = select reassoc nsz arcp contract afn <3 x i1> %334, <3 x float> zeroinitializer, <3 x float> %332
  %336 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %294, <3 x float> %335) #10
  %337 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %294, <3 x float> %335) #10
  %338 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 59
  %339 = load float, ptr addrspace(2) %338, align 4, !tbaa !65
  %340 = insertelement <3 x float> poison, float %339, i64 0
  %341 = shufflevector <3 x float> %340, <3 x float> poison, <3 x i32> zeroinitializer
  %342 = fmul fast <3 x float> %341, %336
  %343 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 58
  %344 = load float, ptr addrspace(2) %343, align 8, !tbaa !66
  %345 = insertelement <3 x float> poison, float %344, i64 0
  %346 = shufflevector <3 x float> %345, <3 x float> poison, <3 x i32> zeroinitializer
  %347 = fmul fast <3 x float> %346, %337
  %348 = fadd fast <3 x float> %347, %342
  %349 = fadd fast float %339, %344
  %350 = fsub fast float 1.000000e+00, %349
  %351 = insertelement <3 x float> poison, float %350, i64 0
  %352 = shufflevector <3 x float> %351, <3 x float> poison, <3 x i32> zeroinitializer
  %353 = fmul fast <3 x float> %352, %294
  %354 = fadd fast <3 x float> %348, %353
  %355 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 60
  %356 = load float, ptr addrspace(2) %355, align 16, !tbaa !67
  %357 = insertelement <3 x float> poison, float %356, i64 0
  %358 = shufflevector <3 x float> %357, <3 x float> poison, <3 x i32> zeroinitializer
  %359 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %354, <3 x float> %335, <3 x float> %358) #10
  %360 = shufflevector <3 x float> %359, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %361 = insertelement <4 x float> %360, float 1.000000e+00, i64 3
  br label %362

362:                                              ; preds = %300, %216
  %363 = phi <4 x float> [ %361, %300 ], [ %296, %216 ]
  %364 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 42
  %365 = load float, ptr addrspace(2) %364, align 16, !tbaa !68
  %366 = fcmp fast ogt float %365, 0.000000e+00
  br i1 %366, label %367, label %425

367:                                              ; preds = %362
  %368 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 4
  %369 = load float, ptr addrspace(2) %368, align 4, !tbaa !69
  %370 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 3
  %371 = load float, ptr addrspace(2) %370, align 8, !tbaa !70
  %372 = fmul fast float %369, %217
  %373 = tail call fast float @air.fast_saturate.f32(float %372) #10
  %374 = fsub fast float 2.000000e+00, %373
  %375 = fmul fast float %374, %373
  %376 = tail call fast float @air.fast_sqrt.f32(float %375) #10
  %377 = tail call fast float @air.fast_saturate.f32(float %376) #10
  %378 = fmul fast float %377, %371
  %379 = fsub fast float %371, %378
  %380 = fadd fast float %379, %3
  %381 = insertelement <3 x float> poison, float %380, i64 0
  %382 = shufflevector <3 x float> %381, <3 x float> poison, <3 x i32> zeroinitializer
  %383 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %382, <3 x float> %248, <3 x float> %250) #10
  %384 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %383) #10
  %385 = fmul fast <3 x float> %384, %261
  %386 = extractelement <3 x float> %385, i64 0
  %387 = extractelement <3 x float> %385, i64 1
  %388 = extractelement <3 x float> %385, i64 2
  %389 = fadd fast float %386, %387
  %390 = fadd fast float %389, %388
  %391 = fsub fast float %264, %390
  %392 = fmul fast float %391, %272
  %393 = insertelement <2 x float> poison, float %379, i64 0
  %394 = shufflevector <2 x float> %393, <2 x float> poison, <2 x i32> zeroinitializer
  %395 = fmul fast <2 x float> %394, %20
  %396 = fadd fast <2 x float> %395, %0
  %397 = fcmp fast olt float %392, 2.000000e+00
  %398 = fmul fast float %392, 5.000000e-01
  %399 = fadd fast float %398, 1.000000e+00
  %400 = select i1 %397, float %399, float %392
  %401 = tail call fast float @air.fast_log2.f32(float %400) #10
  %402 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %401) #10
  %403 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %396, i1 true, <2 x i32> zeroinitializer, i1 true, float %402, float 0.000000e+00, i32 0) #8
  %404 = extractvalue { <4 x float>, i8 } %403, 0
  %405 = shufflevector <4 x float> %404, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %406 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %405) #10
  %407 = fcmp fast olt <3 x float> %406, splat (float 0x3EB0C6F7A0000000)
  %408 = select reassoc nsz arcp contract afn <3 x i1> %407, <3 x float> zeroinitializer, <3 x float> %405
  %409 = shufflevector <3 x float> %408, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %410 = shufflevector <4 x float> %409, <4 x float> %404, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %411 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 5
  %412 = load float, ptr addrspace(2) %411, align 16, !tbaa !71
  %413 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 6
  %414 = load float, ptr addrspace(2) %413, align 4, !tbaa !72
  %415 = fsub fast float %414, %412
  %416 = fdiv fast float 1.000000e+00, %415
  %417 = fneg fast float %412
  %418 = fdiv fast float %417, %415
  %419 = tail call fast float @air.fma.f32(float %3, float %416, float %418) #10
  %420 = tail call fast float @air.fast_saturate.f32(float %419) #10
  %421 = fmul fast float %420, %365
  %422 = insertelement <4 x float> poison, float %421, i64 0
  %423 = shufflevector <4 x float> %422, <4 x float> poison, <4 x i32> zeroinitializer
  %424 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %363, <4 x float> %410, <4 x float> %423) #10
  br label %425

425:                                              ; preds = %367, %362
  %426 = phi <4 x float> [ %424, %367 ], [ %363, %362 ]
  %427 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 38
  %428 = load float, ptr addrspace(2) %427, align 4, !tbaa !73
  %429 = fcmp fast ogt float %428, 0.000000e+00
  br i1 %429, label %430, label %487

430:                                              ; preds = %425
  %431 = shufflevector <4 x float> %426, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %432 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 4
  %433 = load float, ptr addrspace(2) %432, align 4, !tbaa !74
  %434 = fcmp fast ogt float %433, 0.000000e+00
  br i1 %434, label %435, label %452

435:                                              ; preds = %430
  %436 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %431) #10
  %437 = fmul fast float %436, %433
  %438 = fsub fast float 1.000000e+00, %437
  %439 = tail call fast float @air.fast_saturate.f32(float %438) #10
  %440 = insertelement <3 x float> poison, float %439, i64 0
  %441 = shufflevector <3 x float> %440, <3 x float> poison, <3 x i32> zeroinitializer
  %442 = fmul fast <3 x float> %441, %431
  %443 = fsub fast float 1.000000e+00, %439
  %444 = fmul fast float %443, 0x3FD3333340000000
  %445 = fadd fast float %444, 1.000000e+00
  %446 = fmul fast float %439, %436
  %447 = insertelement <3 x float> poison, float %446, i64 0
  %448 = shufflevector <3 x float> %447, <3 x float> poison, <3 x i32> zeroinitializer
  %449 = insertelement <3 x float> poison, float %445, i64 0
  %450 = shufflevector <3 x float> %449, <3 x float> poison, <3 x i32> zeroinitializer
  %451 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %448, <3 x float> %442, <3 x float> %450) #10
  br label %452

452:                                              ; preds = %435, %430
  %453 = phi <3 x float> [ %451, %435 ], [ %431, %430 ]
  %454 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 16
  %455 = load <4 x half>, ptr addrspace(2) %454, align 16
  %456 = shufflevector <4 x half> %455, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %457 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %456) #10
  %458 = tail call fast float @air.dot.v3f32(<3 x float> %453, <3 x float> %457) #10
  %459 = insertelement <3 x float> undef, float %458, i64 0
  %460 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 17
  %461 = load <4 x half>, ptr addrspace(2) %460, align 8
  %462 = shufflevector <4 x half> %461, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %463 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %462) #10
  %464 = tail call fast float @air.dot.v3f32(<3 x float> %453, <3 x float> %463) #10
  %465 = insertelement <3 x float> %459, float %464, i64 1
  %466 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 18
  %467 = load <4 x half>, ptr addrspace(2) %466, align 16
  %468 = shufflevector <4 x half> %467, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %469 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %468) #10
  %470 = tail call fast float @air.dot.v3f32(<3 x float> %453, <3 x float> %469) #10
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
  %482 = insertelement <3 x float> poison, float %428, i64 0
  %483 = shufflevector <3 x float> %482, <3 x float> poison, <3 x i32> zeroinitializer
  %484 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %431, <3 x float> %481, <3 x float> %483) #10
  %485 = shufflevector <3 x float> %484, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %486 = shufflevector <4 x float> %485, <4 x float> %426, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %487

487:                                              ; preds = %452, %425, %213
  %488 = phi <4 x float> [ %486, %452 ], [ %426, %425 ], [ zeroinitializer, %213 ]
  %489 = insertelement <4 x float> poison, float %6, i64 0
  %490 = shufflevector <4 x float> %489, <4 x float> poison, <4 x i32> zeroinitializer
  %491 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %214, <4 x float> %488, <4 x float> %490) #10
  %492 = insertelement <4 x float> <float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float poison>, float %159, i64 3
  %493 = fsub fast float 1.000000e+00, %159
  %494 = insertelement <4 x float> poison, float %493, i64 0
  %495 = shufflevector <4 x float> %494, <4 x float> poison, <4 x i32> zeroinitializer
  %496 = fmul fast <4 x float> %491, %495
  %497 = fadd fast <4 x float> %496, %492
  %498 = fcmp fast ogt float %105, 0x3EB0C6F7A0000000
  br i1 %498, label %499, label %626

499:                                              ; preds = %487
  %500 = shufflevector <4 x float> %497, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %501 = extractelement <4 x float> %497, i64 3
  %502 = fcmp fast olt float %501, 1.000000e+00
  br i1 %502, label %505, label %503

503:                                              ; preds = %499
  %504 = fsub fast float 1.000000e+00, %501
  br label %599

505:                                              ; preds = %499
  %506 = tail call fast float @air.fast_log2.f32(float 1.000000e+00) #10
  %507 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %506) #10
  %508 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 true, float %507, float 0.000000e+00, i32 0) #8
  %509 = extractvalue { <4 x float>, i8 } %508, 0
  %510 = extractelement <4 x float> %509, i64 3
  %511 = tail call fast float @air.fast_fmax.f32(float %510, float 0x3EB0C6F7A0000000) #10
  %512 = insertelement <3 x float> poison, float %511, i64 0
  %513 = shufflevector <3 x float> %512, <3 x float> poison, <3 x i32> zeroinitializer
  %514 = shufflevector <4 x float> %509, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %515 = fdiv fast <3 x float> %514, %513
  %516 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %515) #10
  %517 = fcmp fast olt <3 x float> %516, splat (float 0x3EB0C6F7A0000000)
  %518 = select reassoc nsz arcp contract afn <3 x i1> %517, <3 x float> zeroinitializer, <3 x float> %515
  %519 = shufflevector <3 x float> %518, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %520 = insertelement <4 x float> %519, float 1.000000e+00, i64 3
  %521 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 38
  %522 = load float, ptr addrspace(2) %521, align 4, !tbaa !73
  %523 = fcmp fast ogt float %522, 0.000000e+00
  br i1 %523, label %524, label %592

524:                                              ; preds = %505
  %525 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 4
  %526 = load float, ptr addrspace(2) %525, align 4, !tbaa !74
  %527 = fcmp fast ogt float %526, 0.000000e+00
  br i1 %527, label %528, label %545

528:                                              ; preds = %524
  %529 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %518) #10
  %530 = fmul fast float %529, %526
  %531 = fsub fast float 1.000000e+00, %530
  %532 = tail call fast float @air.fast_saturate.f32(float %531) #10
  %533 = insertelement <3 x float> poison, float %532, i64 0
  %534 = shufflevector <3 x float> %533, <3 x float> poison, <3 x i32> zeroinitializer
  %535 = fmul fast <3 x float> %534, %518
  %536 = fsub fast float 1.000000e+00, %532
  %537 = fmul fast float %536, 0x3FD3333340000000
  %538 = fadd fast float %537, 1.000000e+00
  %539 = fmul fast float %532, %529
  %540 = insertelement <3 x float> poison, float %539, i64 0
  %541 = shufflevector <3 x float> %540, <3 x float> poison, <3 x i32> zeroinitializer
  %542 = insertelement <3 x float> poison, float %538, i64 0
  %543 = shufflevector <3 x float> %542, <3 x float> poison, <3 x i32> zeroinitializer
  %544 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %541, <3 x float> %535, <3 x float> %543) #10
  br label %545

545:                                              ; preds = %528, %524
  %546 = phi <3 x float> [ %544, %528 ], [ %518, %524 ]
  %547 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 16
  %548 = load <4 x half>, ptr addrspace(2) %547, align 16
  %549 = shufflevector <4 x half> %548, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %550 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %549) #10
  %551 = tail call fast float @air.dot.v3f32(<3 x float> %546, <3 x float> %550) #10
  %552 = insertelement <3 x float> undef, float %551, i64 0
  %553 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 17
  %554 = load <4 x half>, ptr addrspace(2) %553, align 8
  %555 = shufflevector <4 x half> %554, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %556 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %555) #10
  %557 = tail call fast float @air.dot.v3f32(<3 x float> %546, <3 x float> %556) #10
  %558 = insertelement <3 x float> %552, float %557, i64 1
  %559 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 18
  %560 = load <4 x half>, ptr addrspace(2) %559, align 16
  %561 = shufflevector <4 x half> %560, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %562 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %561) #10
  %563 = tail call fast float @air.dot.v3f32(<3 x float> %546, <3 x float> %562) #10
  %564 = insertelement <3 x float> %558, float %563, i64 2
  %565 = extractelement <4 x half> %548, i64 3
  %566 = fpext half %565 to float
  %567 = insertelement <3 x float> undef, float %566, i64 0
  %568 = extractelement <4 x half> %554, i64 3
  %569 = fpext half %568 to float
  %570 = insertelement <3 x float> %567, float %569, i64 1
  %571 = extractelement <4 x half> %560, i64 3
  %572 = fpext half %571 to float
  %573 = insertelement <3 x float> %570, float %572, i64 2
  %574 = fadd fast <3 x float> %564, %573
  %575 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 9
  %576 = load i8, ptr addrspace(2) %575, align 4, !tbaa !75, !range !44
  %577 = icmp eq i8 %576, 0
  br i1 %577, label %586, label %578

578:                                              ; preds = %545
  %579 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 56
  %580 = load float, ptr addrspace(2) %579, align 16, !tbaa !76
  %581 = fcmp fast olt float %580, 0.000000e+00
  br i1 %581, label %582, label %584

582:                                              ; preds = %578
  %583 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %574, <3 x float> %518) #10
  br label %586

584:                                              ; preds = %578
  %585 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %574, <3 x float> %518) #10
  br label %586

586:                                              ; preds = %584, %582, %545
  %587 = phi <3 x float> [ %574, %545 ], [ %583, %582 ], [ %585, %584 ]
  %588 = fmul fast float %522, %105
  %589 = insertelement <3 x float> poison, float %588, i64 0
  %590 = shufflevector <3 x float> %589, <3 x float> poison, <3 x i32> zeroinitializer
  %591 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %518, <3 x float> %587, <3 x float> %590) #10
  br label %592

592:                                              ; preds = %586, %505
  %593 = phi <3 x float> [ %591, %586 ], [ %518, %505 ]
  %594 = fsub fast float 1.000000e+00, %501
  %595 = insertelement <3 x float> poison, float %594, i64 0
  %596 = shufflevector <3 x float> %595, <3 x float> poison, <3 x i32> zeroinitializer
  %597 = fmul fast <3 x float> %593, %596
  %598 = fadd fast <3 x float> %597, %500
  br label %599

599:                                              ; preds = %592, %503
  %600 = phi float [ %504, %503 ], [ %594, %592 ]
  %601 = phi <4 x float> [ zeroinitializer, %503 ], [ %520, %592 ]
  %602 = phi <3 x float> [ %500, %503 ], [ %598, %592 ]
  %603 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 56
  %604 = load float, ptr addrspace(2) %603, align 16, !tbaa !76
  %605 = fmul fast float %604, %105
  %606 = insertelement <3 x float> poison, float %605, i64 0
  %607 = shufflevector <3 x float> %606, <3 x float> poison, <3 x i32> zeroinitializer
  %608 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> splat (float -2.000000e+00), <3 x float> %602, <3 x float> splat (float 3.000000e+00)) #10
  %609 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %607, <3 x float> %608, <3 x float> splat (float 1.000000e+00)) #10
  %610 = fmul fast <3 x float> %609, %602
  %611 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 8
  %612 = load i8, ptr addrspace(2) %611, align 1, !tbaa !77, !range !44
  %613 = zext i8 %612 to i32
  %614 = tail call fast float @air.convert.f.f32.s.i32(i32 %613) #10
  %615 = fmul fast float %600, %105
  %616 = fmul fast float %615, %614
  %617 = fadd fast float %616, %501
  %618 = shufflevector <4 x float> %601, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %619 = fsub fast float 1.000000e+00, %617
  %620 = insertelement <3 x float> poison, float %619, i64 0
  %621 = shufflevector <3 x float> %620, <3 x float> poison, <3 x i32> zeroinitializer
  %622 = fmul fast <3 x float> %621, %618
  %623 = fsub fast <3 x float> %610, %622
  %624 = shufflevector <3 x float> %623, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %625 = insertelement <4 x float> %624, float %617, i64 3
  br label %626

626:                                              ; preds = %599, %487
  %627 = phi <4 x float> [ %625, %599 ], [ %497, %487 ]
  %628 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 43
  %629 = load float, ptr addrspace(2) %628, align 4, !tbaa !78
  %630 = fcmp fast ogt float %629, 0.000000e+00
  br i1 %630, label %631, label %661

631:                                              ; preds = %626
  %632 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 44
  %633 = load float, ptr addrspace(2) %632, align 8, !tbaa !79
  %634 = fsub fast float %3, %633
  %635 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.187, ptr addrspace(2) %9, i64 0, i32 45
  %636 = load float, ptr addrspace(2) %635, align 4, !tbaa !80
  %637 = fmul fast float %634, %636
  %638 = tail call fast float @air.fast_saturate.f32(float %637) #10
  %639 = fsub fast float 1.000000e+00, %638
  %640 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 2
  %641 = load float, ptr addrspace(2) %640, align 4, !tbaa !81
  %642 = extractelement <4 x float> %627, i64 3
  %643 = tail call fast float @air.fast_fmax.f32(float %642, float 0x3EB0C6F7A0000000) #10
  %644 = insertelement <3 x float> poison, float %643, i64 0
  %645 = shufflevector <3 x float> %644, <3 x float> poison, <3 x i32> zeroinitializer
  %646 = shufflevector <4 x float> %627, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %647 = insertelement <3 x float> poison, float %641, i64 0
  %648 = shufflevector <3 x float> %647, <3 x float> poison, <3 x i32> zeroinitializer
  %649 = fmul fast <3 x float> %648, %646
  %650 = tail call fast float @air.fast_saturate.f32(float %642) #10
  %651 = insertelement <3 x float> poison, float %650, i64 0
  %652 = shufflevector <3 x float> %651, <3 x float> poison, <3 x i32> zeroinitializer
  %653 = fmul fast <3 x float> %649, %652
  %654 = fdiv fast <3 x float> %653, %645
  %655 = shufflevector <3 x float> %654, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %656 = insertelement <4 x float> %655, float %650, i64 3
  %657 = fmul fast float %639, %629
  %658 = insertelement <4 x float> poison, float %657, i64 0
  %659 = shufflevector <4 x float> %658, <4 x float> poison, <4 x i32> zeroinitializer
  %660 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %627, <4 x float> %656, <4 x float> %659) #10
  br label %661

661:                                              ; preds = %631, %626
  %662 = phi <4 x float> [ %660, %631 ], [ %627, %626 ]
  %663 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 3
  %664 = load float, ptr addrspace(2) %663, align 4, !tbaa !82
  %665 = fcmp fast ogt float %664, 0.000000e+00
  br i1 %665, label %666, label %713

666:                                              ; preds = %661
  %667 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.188, ptr addrspace(2) %10, i64 0, i32 5
  %668 = load i8, ptr addrspace(2) %667, align 4, !tbaa !83, !range !44
  %669 = icmp eq i8 %668, 0
  br i1 %669, label %699, label %670

670:                                              ; preds = %666
  %671 = shufflevector <4 x float> %662, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %672 = extractelement <4 x float> %662, i64 3
  %673 = tail call fast float @air.fast_fmax.f32(float %672, float 0x3EB0C6F7A0000000) #10
  %674 = insertelement <3 x float> poison, float %673, i64 0
  %675 = shufflevector <3 x float> %674, <3 x float> poison, <3 x i32> zeroinitializer
  %676 = fdiv fast <3 x float> %671, %675
  %677 = shufflevector <3 x float> %676, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %678 = shufflevector <4 x float> %677, <4 x float> %662, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %679 = extractelement <3 x float> %676, i64 0
  %680 = extractelement <3 x float> %676, i64 1
  %681 = tail call fast float @air.fast_fmax.f32(float %679, float %680) #10
  %682 = extractelement <3 x float> %676, i64 2
  %683 = tail call fast float @air.fast_fmax.f32(float %681, float %682) #10
  %684 = fcmp fast ogt float %683, %664
  br i1 %684, label %685, label %692

685:                                              ; preds = %670
  %686 = fdiv fast float %664, %683
  %687 = insertelement <3 x float> poison, float %686, i64 0
  %688 = shufflevector <3 x float> %687, <3 x float> poison, <3 x i32> zeroinitializer
  %689 = fmul fast <3 x float> %688, %676
  %690 = shufflevector <3 x float> %689, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %691 = shufflevector <4 x float> %690, <4 x float> %678, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %692

692:                                              ; preds = %685, %670
  %693 = phi <4 x float> [ %691, %685 ], [ %678, %670 ]
  %694 = shufflevector <4 x float> %662, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %695 = shufflevector <4 x float> %693, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %696 = fmul fast <3 x float> %695, %694
  %697 = shufflevector <3 x float> %696, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %698 = shufflevector <4 x float> %697, <4 x float> %693, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %713

699:                                              ; preds = %666
  %700 = extractelement <4 x float> %662, i64 3
  %701 = tail call fast float @air.fast_fmax.f32(float %700, float 0x3EB0C6F7A0000000) #10
  %702 = insertelement <3 x float> poison, float %701, i64 0
  %703 = shufflevector <3 x float> %702, <3 x float> poison, <3 x i32> zeroinitializer
  %704 = shufflevector <4 x float> %662, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %705 = fdiv fast <3 x float> %704, %703
  %706 = insertelement <3 x float> poison, float %664, i64 0
  %707 = shufflevector <3 x float> %706, <3 x float> poison, <3 x i32> zeroinitializer
  %708 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %705, <3 x float> splat (float -7.500000e-01), <3 x float> %707) #10
  %709 = shufflevector <4 x float> %662, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %710 = fmul fast <3 x float> %708, %709
  %711 = shufflevector <3 x float> %710, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %712 = shufflevector <4 x float> %711, <4 x float> %662, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %713

713:                                              ; preds = %699, %692, %661
  %714 = phi <4 x float> [ %698, %692 ], [ %712, %699 ], [ %662, %661 ]
  %715 = load float, ptr addrspace(2) %11, align 4, !tbaa !84
  %716 = insertelement <3 x float> poison, float %715, i64 0
  %717 = shufflevector <3 x float> %716, <3 x float> poison, <3 x i32> zeroinitializer
  %718 = shufflevector <4 x float> %714, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %719 = fmul fast <3 x float> %717, %718
  %720 = shufflevector <3 x float> %719, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %721 = shufflevector <4 x float> %720, <4 x float> %714, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %721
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
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fma.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.mix.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmax.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmin.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_log2.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fma.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_saturate.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nounwind willreturn
declare void @air.discard_fragment() local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fma.f16(half, half, half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fmax.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_saturate.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.convert.u.i1.f.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #5

; Function Attrs: convergent mustprogress nounwind willreturn
declare float @air.fwidth.f32(float) local_unnamed_addr #6

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { mustprogress nounwind willreturn }
attributes #5 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { convergent mustprogress nounwind willreturn }
attributes #7 = { convergent nobuiltin "no-builtins" }
attributes #8 = { convergent nounwind willreturn memory(argmem: read) }
attributes #9 = { convergent nounwind willreturn }
attributes #10 = { nounwind willreturn memory(none) }
attributes #11 = { nounwind willreturn memory(argmem: read) }
attributes #12 = { nounwind willreturn }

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
!15 = !{ptr @glass_background_cr_lpf, !16, !18}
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
!39 = !{!35, !36, i64 272}
!40 = !{!35, !36, i64 284}
!41 = !{!42, !43, i64 22}
!42 = !{!"_ZTS26GlassBackgroundUniformsExt", !36, i64 0, !36, i64 4, !36, i64 8, !36, i64 12, !36, i64 16, !43, i64 20, !43, i64 21, !43, i64 22, !43, i64 23, !43, i64 24}
!43 = !{!"bool", !32, i64 0}
!44 = !{i8 0, i8 2}
!45 = !{!35, !36, i64 276}
!46 = !{!35, !36, i64 280}
!47 = !{!35, !36, i64 252}
!48 = !{!35, !36, i64 248}
!49 = !{!35, !36, i64 76}
!50 = !{!35, !36, i64 220}
!51 = !{!35, !36, i64 156}
!52 = !{!35, !36, i64 20}
!53 = !{!35, !36, i64 16}
!54 = !{!35, !36, i64 176}
!55 = !{!35, !36, i64 180}
!56 = !{!35, !36, i64 184}
!57 = !{!35, !36, i64 188}
!58 = !{!35, !36, i64 164}
!59 = !{!35, !36, i64 168}
!60 = !{!35, !36, i64 172}
!61 = !{!35, !36, i64 160}
!62 = !{!35, !36, i64 40}
!63 = !{!42, !43, i64 21}
!64 = !{!35, !36, i64 292}
!65 = !{!35, !36, i64 300}
!66 = !{!35, !36, i64 296}
!67 = !{!35, !36, i64 304}
!68 = !{!35, !36, i64 224}
!69 = !{!35, !36, i64 28}
!70 = !{!35, !36, i64 24}
!71 = !{!35, !36, i64 32}
!72 = !{!35, !36, i64 36}
!73 = !{!35, !36, i64 204}
!74 = !{!42, !36, i64 16}
!75 = !{!42, !43, i64 24}
!76 = !{!35, !36, i64 288}
!77 = !{!42, !43, i64 23}
!78 = !{!35, !36, i64 228}
!79 = !{!35, !36, i64 232}
!80 = !{!35, !36, i64 236}
!81 = !{!42, !36, i64 8}
!82 = !{!42, !36, i64 12}
!83 = !{!42, !43, i64 20}
!84 = !{!36, !36, i64 0}
