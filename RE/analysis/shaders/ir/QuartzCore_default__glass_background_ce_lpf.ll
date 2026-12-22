source_filename = "glass_background_ce_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassBackgroundUniforms.36.183 = type { <4 x float>, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, float, float, float, float, <2 x float>, float, float, float, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, <2 x float> }
%struct.GlassBackgroundUniformsExt.37.184 = type { float, float, float, float, float, i8, i8, i8, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @glass_background_ce_lpf(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) "air-buffer-no-alias" %5, ptr addrspace(2) noundef align 4 dereferenceable(28) "air-buffer-no-alias" %6, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %7) local_unnamed_addr #0 {
  %9 = tail call fast fastcc <4 x float> @_Z25glass_background_base_texILb1ELb0ELb1EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %1, <2 x float> noundef %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) %5, ptr addrspace(2) noundef align 4 dereferenceable(28) %6, ptr addrspace(2) noundef align 4 dereferenceable(4) %7) #7
  ret <4 x float> %9
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x float> @_Z25glass_background_base_texILb1ELb0ELb1EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, ptr addrspace(1) %2, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #0 {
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
  %20 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %4, i64 0, i32 13
  %21 = load <2 x float>, ptr addrspace(2) %20, align 16, !tbaa !31
  %22 = fadd fast <2 x float> %21, %1
  %23 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %24 = extractvalue { <4 x float>, i8 } %23, 0
  %25 = shufflevector <4 x float> %24, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %26

26:                                               ; preds = %19, %7
  %27 = phi <2 x float> [ %25, %19 ], [ zeroinitializer, %7 ]
  %28 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %4, i64 0, i32 49
  %29 = load float, ptr addrspace(2) %28, align 16, !tbaa !34
  %30 = fcmp fast ogt float %29, 0.000000e+00
  br i1 %30, label %31, label %44

31:                                               ; preds = %26
  %32 = fcmp fast ogt float %17, 0.000000e+00
  br i1 %32, label %37, label %33

33:                                               ; preds = %31
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %4, i64 0, i32 50
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !38
  %36 = fcmp fast olt float %35, 1.000000e+00
  br i1 %36, label %37, label %44

37:                                               ; preds = %33, %31
  %38 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %4, i64 0, i32 46
  %39 = load <2 x float>, ptr addrspace(2) %38, align 16, !tbaa !31
  %40 = fadd fast <2 x float> %39, %1
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = shufflevector <4 x float> %42, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %44

44:                                               ; preds = %37, %33, %26
  %45 = phi <2 x float> [ %43, %37 ], [ zeroinitializer, %33 ], [ zeroinitializer, %26 ]
  %46 = shufflevector <4 x float> %9, <4 x float> poison, <2 x i32> <i32 1, i32 2>
  %47 = tail call fast fastcc <4 x float> @_Z21glass_background_baseILb1ELb0ELb1EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %27, <2 x float> noundef %45, float noundef %10, float noundef %12, <2 x float> noundef %46, float noundef %17, float noundef %16, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) #7
  ret <4 x float> %47
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x float> @_Z21glass_background_baseILb1ELb0ELb1EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, <2 x float> noundef %2, float noundef %3, float noundef %4, <2 x float> noundef %5, float noundef %6, float noundef %7, ptr addrspace(1) %8, ptr addrspace(2) noundef align 16 dereferenceable(320) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %10, ptr addrspace(2) noundef align 4 dereferenceable(4) %11) unnamed_addr #1 {
  %13 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 0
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
  %27 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 52
  %28 = load float, ptr addrspace(2) %27, align 16, !tbaa !39
  %29 = fcmp fast ogt float %28, 0.000000e+00
  br i1 %29, label %30, label %104

30:                                               ; preds = %12
  %31 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 55
  %32 = load float, ptr addrspace(2) %31, align 4, !tbaa !40
  %33 = fadd fast float %32, %3
  %34 = fneg fast float %33
  %35 = fmul fast float %4, 5.000000e-01
  %36 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 7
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
  %71 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 53
  %72 = load float, ptr addrspace(2) %71, align 4, !tbaa !45
  %73 = fsub fast float 1.000000e+00, %72
  %74 = tail call fast float @air.fast_fmax.f32(float %73, float 0x3EB0C6F7A0000000) #10
  %75 = fdiv fast float 1.000000e+00, %74
  %76 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 51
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
  %92 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 54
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
  %106 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 49
  %107 = load float, ptr addrspace(2) %106, align 16, !tbaa !34
  %108 = fcmp fast ogt float %107, 0.000000e+00
  br i1 %108, label %109, label %158

109:                                              ; preds = %104
  %110 = fcmp fast ogt float %6, 0.000000e+00
  %111 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 50
  %112 = load float, ptr addrspace(2) %111, align 4, !tbaa !38
  %113 = fcmp fast olt float %112, 1.000000e+00
  %114 = select i1 %110, i1 true, i1 %113
  br i1 %114, label %115, label %158

115:                                              ; preds = %109
  %116 = extractelement <2 x float> %2, i64 0
  %117 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 48
  %118 = load float, ptr addrspace(2) %117, align 4, !tbaa !47
  %119 = tail call fast float @air.fast_fmax.f32(float %118, float 0x3EB0C6F7A0000000) #10
  %120 = fdiv fast float 1.000000e+00, %119
  %121 = fmul fast float %120, %116
  %122 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 47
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
  br i1 %160, label %161, label %295

161:                                              ; preds = %158
  %162 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 40
  %163 = load float, ptr addrspace(2) %162, align 8, !tbaa !49
  %164 = fadd fast float %163, %3
  %165 = fneg fast float %164
  %166 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 12
  %167 = load float, ptr addrspace(2) %166, align 4, !tbaa !50
  %168 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 11
  %169 = load float, ptr addrspace(2) %168, align 8, !tbaa !51
  %170 = fmul fast float %167, %165
  %171 = tail call fast float @air.fast_saturate.f32(float %170) #10
  %172 = fsub fast float 2.000000e+00, %171
  %173 = fmul fast float %172, %171
  %174 = tail call fast float @air.fast_sqrt.f32(float %173) #10
  %175 = tail call fast float @air.fast_saturate.f32(float %174) #10
  %176 = fmul fast float %175, %169
  %177 = fsub fast float %169, %176
  %178 = insertelement <2 x float> poison, float %177, i64 0
  %179 = shufflevector <2 x float> %178, <2 x float> poison, <2 x i32> zeroinitializer
  %180 = fmul fast <2 x float> %179, %20
  %181 = fadd fast <2 x float> %180, %0
  %182 = extractelement <2 x float> %1, i64 0
  %183 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 15
  %184 = load float, ptr addrspace(2) %183, align 4, !tbaa !52
  %185 = fmul fast float %184, %182
  %186 = fptrunc float %185 to half
  %187 = fmul fast half %186, 0xH3400
  %188 = fadd fast half %187, 0xH3800
  %189 = tail call fast half @air.saturate.f16(half %188) #10
  %190 = fmul fast half %189, 0xH4400
  %191 = fadd fast half %190, 0xHC000
  %192 = fmul fast half %191, %191
  %193 = tail call fast half @air.fma.f16(half 0xH1A0D, half %192, half 0xHA869) #10
  %194 = tail call fast half @air.fma.f16(half %193, half %192, half 0xH3162) #10
  %195 = tail call fast half @air.fma.f16(half %194, half %192, half 0xHB87C) #10
  %196 = tail call fast half @air.fma.f16(half %195, half %191, half 0xH3800) #10
  %197 = fpext half %196 to float
  %198 = extractelement <2 x float> %1, i64 1
  %199 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 41
  %200 = load float, ptr addrspace(2) %199, align 4, !tbaa !53
  %201 = fmul fast float %200, %198
  %202 = fmul fast float %201, %197
  %203 = fcmp fast oeq float %6, 0.000000e+00
  %204 = fcmp fast olt float %202, 0x3EB0C6F7A0000000
  %205 = select i1 %203, i1 %204, i1 false
  %206 = fcmp fast olt float %105, 0x3EB0C6F7A0000000
  %207 = select i1 %205, i1 %206, i1 false
  %208 = fcmp fast olt float %159, 0x3EB0C6F7A0000000
  %209 = select i1 %207, i1 %208, i1 false
  br i1 %209, label %210, label %211

210:                                              ; preds = %161
  tail call void @air.discard_fragment() #12
  br label %211

211:                                              ; preds = %210, %161
  %212 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 25
  %213 = load float, ptr addrspace(2) %212, align 8, !tbaa !54
  %214 = fcmp fast ogt float %213, 0x3EB0C6F7A0000000
  br i1 %214, label %215, label %271

215:                                              ; preds = %211
  %216 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 14
  %217 = load float, ptr addrspace(2) %216, align 8, !tbaa !55
  %218 = fcmp fast olt float %217, 2.000000e+00
  %219 = fmul fast float %217, 5.000000e-01
  %220 = fadd fast float %219, 1.000000e+00
  %221 = select i1 %218, float %220, float %217
  %222 = tail call fast float @air.fast_log2.f32(float %221) #10
  %223 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %222) #10
  %224 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %181, i1 true, <2 x i32> zeroinitializer, i1 true, float %223, float 0.000000e+00, i32 0) #8
  %225 = extractvalue { <4 x float>, i8 } %224, 0
  %226 = extractelement <4 x float> %225, i64 3
  %227 = tail call fast float @air.fast_fmax.f32(float %226, float 0x3EB0C6F7A0000000) #10
  %228 = insertelement <3 x float> poison, float %227, i64 0
  %229 = shufflevector <3 x float> %228, <3 x float> poison, <3 x i32> zeroinitializer
  %230 = shufflevector <4 x float> %225, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %231 = fdiv fast <3 x float> %230, %229
  %232 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %231) #10
  %233 = fcmp fast olt <3 x float> %232, splat (float 0x3EB0C6F7A0000000)
  %234 = select reassoc nsz arcp contract afn <3 x i1> %233, <3 x float> zeroinitializer, <3 x float> %231
  %235 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 22
  %236 = load <4 x half>, ptr addrspace(2) %235, align 16
  %237 = shufflevector <4 x half> %236, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %238 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %237) #10
  %239 = tail call fast float @air.dot.v3f32(<3 x float> %234, <3 x float> %238) #10
  %240 = insertelement <3 x float> undef, float %239, i64 0
  %241 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 23
  %242 = load <4 x half>, ptr addrspace(2) %241, align 8
  %243 = shufflevector <4 x half> %242, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %244 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %243) #10
  %245 = tail call fast float @air.dot.v3f32(<3 x float> %234, <3 x float> %244) #10
  %246 = insertelement <3 x float> %240, float %245, i64 1
  %247 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 24
  %248 = load <4 x half>, ptr addrspace(2) %247, align 16
  %249 = shufflevector <4 x half> %248, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %250 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %249) #10
  %251 = tail call fast float @air.dot.v3f32(<3 x float> %234, <3 x float> %250) #10
  %252 = insertelement <3 x float> %246, float %251, i64 2
  %253 = insertelement <3 x float> poison, float %213, i64 0
  %254 = shufflevector <3 x float> %253, <3 x float> poison, <3 x i32> zeroinitializer
  %255 = fmul fast <3 x float> %252, %254
  %256 = extractelement <4 x half> %236, i64 3
  %257 = fpext half %256 to float
  %258 = insertelement <3 x float> undef, float %257, i64 0
  %259 = extractelement <4 x half> %242, i64 3
  %260 = fpext half %259 to float
  %261 = insertelement <3 x float> %258, float %260, i64 1
  %262 = extractelement <4 x half> %248, i64 3
  %263 = fpext half %262 to float
  %264 = insertelement <3 x float> %261, float %263, i64 2
  %265 = fadd fast <3 x float> %255, %264
  %266 = shufflevector <3 x float> %265, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %267 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 26
  %268 = load float, ptr addrspace(2) %267, align 4, !tbaa !56
  %269 = tail call fast float @air.mix.f32(float %268, float 1.000000e+00, float %213) #10
  %270 = insertelement <4 x float> %266, float %269, i64 3
  br label %290

271:                                              ; preds = %211
  %272 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 22
  %273 = load <4 x half>, ptr addrspace(2) %272, align 16
  %274 = extractelement <4 x half> %273, i64 3
  %275 = fpext half %274 to float
  %276 = insertelement <4 x float> undef, float %275, i64 0
  %277 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 23
  %278 = load <4 x half>, ptr addrspace(2) %277, align 8
  %279 = extractelement <4 x half> %278, i64 3
  %280 = fpext half %279 to float
  %281 = insertelement <4 x float> %276, float %280, i64 1
  %282 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 24
  %283 = load <4 x half>, ptr addrspace(2) %282, align 16
  %284 = extractelement <4 x half> %283, i64 3
  %285 = fpext half %284 to float
  %286 = insertelement <4 x float> %281, float %285, i64 2
  %287 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 26
  %288 = load float, ptr addrspace(2) %287, align 4, !tbaa !56
  %289 = insertelement <4 x float> %286, float %288, i64 3
  br label %290

290:                                              ; preds = %271, %215
  %291 = phi <4 x float> [ %270, %215 ], [ %289, %271 ]
  %292 = insertelement <4 x float> poison, float %202, i64 0
  %293 = shufflevector <4 x float> %292, <4 x float> poison, <4 x i32> zeroinitializer
  %294 = fmul fast <4 x float> %291, %293
  br label %295

295:                                              ; preds = %290, %158
  %296 = phi <4 x float> [ %294, %290 ], [ zeroinitializer, %158 ]
  %297 = fcmp fast ogt float %6, 0.000000e+00
  br i1 %297, label %298, label %546

298:                                              ; preds = %295
  %299 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 7
  %300 = load float, ptr addrspace(2) %299, align 8, !tbaa !57
  %301 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 27
  %302 = load float, ptr addrspace(2) %301, align 16, !tbaa !58
  %303 = fmul fast float %302, %300
  %304 = fcmp fast olt float %303, 2.000000e+00
  %305 = fmul fast float %303, 5.000000e-01
  %306 = fadd fast float %305, 1.000000e+00
  %307 = select i1 %304, float %306, float %303
  %308 = tail call fast float @air.fast_log2.f32(float %307) #10
  %309 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %308) #10
  %310 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 true, float %309, float 0.000000e+00, i32 0) #8
  %311 = extractvalue { <4 x float>, i8 } %310, 0
  %312 = shufflevector <4 x float> %311, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %313 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %312) #10
  %314 = fcmp fast olt <3 x float> %313, splat (float 0x3EB0C6F7A0000000)
  %315 = select reassoc nsz arcp contract afn <3 x i1> %314, <3 x float> zeroinitializer, <3 x float> %312
  %316 = extractelement <4 x float> %311, i64 3
  %317 = tail call fast float @air.fast_fmax.f32(float %316, float 0x3EB0C6F7A0000000) #10
  %318 = insertelement <3 x float> poison, float %317, i64 0
  %319 = shufflevector <3 x float> %318, <3 x float> poison, <3 x i32> zeroinitializer
  %320 = fdiv fast <3 x float> %315, %319
  %321 = shufflevector <3 x float> %320, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %322 = insertelement <4 x float> %321, float 1.000000e+00, i64 3
  %323 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 6
  %324 = load i8, ptr addrspace(2) %323, align 1, !tbaa !59, !range !44
  %325 = icmp eq i8 %324, 0
  br i1 %325, label %388, label %326

326:                                              ; preds = %298
  %327 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 57
  %328 = load float, ptr addrspace(2) %327, align 4, !tbaa !60
  %329 = fcmp fast olt float %328, 2.000000e+00
  %330 = fmul fast float %328, 5.000000e-01
  %331 = fadd fast float %330, 1.000000e+00
  %332 = select i1 %329, float %331, float %328
  %333 = tail call fast float @air.fast_log2.f32(float %332) #10
  %334 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %333) #10
  %335 = insertelement <2 x float> poison, float %334, i64 0
  %336 = fmul fast <2 x float> %335, <float 2.500000e-01, float poison>
  %337 = shufflevector <2 x float> %336, <2 x float> poison, <2 x i32> zeroinitializer
  %338 = fdiv fast <2 x float> %337, %26
  %339 = extractelement <2 x float> %338, i64 0
  %340 = extractelement <2 x float> %338, i64 1
  %341 = fadd fast <2 x float> %338, %0
  %342 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %341, i1 true, <2 x i32> zeroinitializer, i1 true, float %334, float 0.000000e+00, i32 0) #8
  %343 = extractvalue { <4 x float>, i8 } %342, 0
  %344 = fneg fast float %339
  %345 = insertelement <2 x float> undef, float %344, i64 0
  %346 = fneg fast float %340
  %347 = insertelement <2 x float> %345, float %346, i64 1
  %348 = fadd fast <2 x float> %347, %0
  %349 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %348, i1 true, <2 x i32> zeroinitializer, i1 true, float %334, float 0.000000e+00, i32 0) #8
  %350 = extractvalue { <4 x float>, i8 } %349, 0
  %351 = fadd fast <4 x float> %350, %343
  %352 = fmul fast <4 x float> %351, splat (float 5.000000e-01)
  %353 = extractelement <4 x float> %352, i64 3
  %354 = tail call fast float @air.fast_fmax.f32(float %353, float 0x3EB0C6F7A0000000) #10
  %355 = insertelement <3 x float> poison, float %354, i64 0
  %356 = shufflevector <3 x float> %355, <3 x float> poison, <3 x i32> zeroinitializer
  %357 = shufflevector <4 x float> %352, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %358 = fdiv fast <3 x float> %357, %356
  %359 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %358) #10
  %360 = fcmp fast olt <3 x float> %359, splat (float 0x3EB0C6F7A0000000)
  %361 = select reassoc nsz arcp contract afn <3 x i1> %360, <3 x float> zeroinitializer, <3 x float> %358
  %362 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %320, <3 x float> %361) #10
  %363 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %320, <3 x float> %361) #10
  %364 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 59
  %365 = load float, ptr addrspace(2) %364, align 4, !tbaa !61
  %366 = insertelement <3 x float> poison, float %365, i64 0
  %367 = shufflevector <3 x float> %366, <3 x float> poison, <3 x i32> zeroinitializer
  %368 = fmul fast <3 x float> %367, %362
  %369 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 58
  %370 = load float, ptr addrspace(2) %369, align 8, !tbaa !62
  %371 = insertelement <3 x float> poison, float %370, i64 0
  %372 = shufflevector <3 x float> %371, <3 x float> poison, <3 x i32> zeroinitializer
  %373 = fmul fast <3 x float> %372, %363
  %374 = fadd fast <3 x float> %373, %368
  %375 = fadd fast float %365, %370
  %376 = fsub fast float 1.000000e+00, %375
  %377 = insertelement <3 x float> poison, float %376, i64 0
  %378 = shufflevector <3 x float> %377, <3 x float> poison, <3 x i32> zeroinitializer
  %379 = fmul fast <3 x float> %378, %320
  %380 = fadd fast <3 x float> %374, %379
  %381 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 60
  %382 = load float, ptr addrspace(2) %381, align 16, !tbaa !63
  %383 = insertelement <3 x float> poison, float %382, i64 0
  %384 = shufflevector <3 x float> %383, <3 x float> poison, <3 x i32> zeroinitializer
  %385 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %380, <3 x float> %361, <3 x float> %384) #10
  %386 = shufflevector <3 x float> %385, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %387 = insertelement <4 x float> %386, float 1.000000e+00, i64 3
  br label %388

388:                                              ; preds = %326, %298
  %389 = phi <4 x float> [ %387, %326 ], [ %322, %298 ]
  %390 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 38
  %391 = load float, ptr addrspace(2) %390, align 4, !tbaa !64
  %392 = fcmp fast ogt float %391, 0.000000e+00
  br i1 %392, label %393, label %450

393:                                              ; preds = %388
  %394 = shufflevector <4 x float> %389, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %395 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 4
  %396 = load float, ptr addrspace(2) %395, align 4, !tbaa !65
  %397 = fcmp fast ogt float %396, 0.000000e+00
  br i1 %397, label %398, label %415

398:                                              ; preds = %393
  %399 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %394) #10
  %400 = fmul fast float %399, %396
  %401 = fsub fast float 1.000000e+00, %400
  %402 = tail call fast float @air.fast_saturate.f32(float %401) #10
  %403 = insertelement <3 x float> poison, float %402, i64 0
  %404 = shufflevector <3 x float> %403, <3 x float> poison, <3 x i32> zeroinitializer
  %405 = fmul fast <3 x float> %404, %394
  %406 = fsub fast float 1.000000e+00, %402
  %407 = fmul fast float %406, 0x3FD3333340000000
  %408 = fadd fast float %407, 1.000000e+00
  %409 = fmul fast float %402, %399
  %410 = insertelement <3 x float> poison, float %409, i64 0
  %411 = shufflevector <3 x float> %410, <3 x float> poison, <3 x i32> zeroinitializer
  %412 = insertelement <3 x float> poison, float %408, i64 0
  %413 = shufflevector <3 x float> %412, <3 x float> poison, <3 x i32> zeroinitializer
  %414 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %411, <3 x float> %405, <3 x float> %413) #10
  br label %415

415:                                              ; preds = %398, %393
  %416 = phi <3 x float> [ %414, %398 ], [ %394, %393 ]
  %417 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 16
  %418 = load <4 x half>, ptr addrspace(2) %417, align 16
  %419 = shufflevector <4 x half> %418, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %420 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %419) #10
  %421 = tail call fast float @air.dot.v3f32(<3 x float> %416, <3 x float> %420) #10
  %422 = insertelement <3 x float> undef, float %421, i64 0
  %423 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 17
  %424 = load <4 x half>, ptr addrspace(2) %423, align 8
  %425 = shufflevector <4 x half> %424, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %426 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %425) #10
  %427 = tail call fast float @air.dot.v3f32(<3 x float> %416, <3 x float> %426) #10
  %428 = insertelement <3 x float> %422, float %427, i64 1
  %429 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 18
  %430 = load <4 x half>, ptr addrspace(2) %429, align 16
  %431 = shufflevector <4 x half> %430, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %432 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %431) #10
  %433 = tail call fast float @air.dot.v3f32(<3 x float> %416, <3 x float> %432) #10
  %434 = insertelement <3 x float> %428, float %433, i64 2
  %435 = extractelement <4 x half> %418, i64 3
  %436 = fpext half %435 to float
  %437 = insertelement <3 x float> undef, float %436, i64 0
  %438 = extractelement <4 x half> %424, i64 3
  %439 = fpext half %438 to float
  %440 = insertelement <3 x float> %437, float %439, i64 1
  %441 = extractelement <4 x half> %430, i64 3
  %442 = fpext half %441 to float
  %443 = insertelement <3 x float> %440, float %442, i64 2
  %444 = fadd fast <3 x float> %434, %443
  %445 = insertelement <3 x float> poison, float %391, i64 0
  %446 = shufflevector <3 x float> %445, <3 x float> poison, <3 x i32> zeroinitializer
  %447 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %394, <3 x float> %444, <3 x float> %446) #10
  %448 = shufflevector <3 x float> %447, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %449 = shufflevector <4 x float> %448, <4 x float> %389, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %450

450:                                              ; preds = %415, %388
  %451 = phi <4 x float> [ %449, %415 ], [ %389, %388 ]
  %452 = fneg fast float %3
  %453 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 10
  %454 = load float, ptr addrspace(2) %453, align 4, !tbaa !66
  %455 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 9
  %456 = load float, ptr addrspace(2) %455, align 16, !tbaa !67
  %457 = fmul fast float %454, %452
  %458 = tail call fast float @air.fast_saturate.f32(float %457) #10
  %459 = fsub fast float 2.000000e+00, %458
  %460 = fmul fast float %459, %458
  %461 = tail call fast float @air.fast_sqrt.f32(float %460) #10
  %462 = tail call fast float @air.fast_saturate.f32(float %461) #10
  %463 = fmul fast float %462, %456
  %464 = fsub fast float %456, %463
  %465 = insertelement <2 x float> poison, float %464, i64 0
  %466 = shufflevector <2 x float> %465, <2 x float> poison, <2 x i32> zeroinitializer
  %467 = fmul fast <2 x float> %466, %20
  %468 = fadd fast <2 x float> %467, %0
  %469 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 8
  %470 = load float, ptr addrspace(2) %469, align 4, !tbaa !68
  %471 = fcmp fast olt float %470, 2.000000e+00
  %472 = fmul fast float %470, 5.000000e-01
  %473 = fadd fast float %472, 1.000000e+00
  %474 = select i1 %471, float %473, float %470
  %475 = tail call fast float @air.fast_log2.f32(float %474) #10
  %476 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %475) #10
  %477 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %468, i1 true, <2 x i32> zeroinitializer, i1 true, float %476, float 0.000000e+00, i32 0) #8
  %478 = extractvalue { <4 x float>, i8 } %477, 0
  %479 = extractelement <4 x float> %478, i64 3
  %480 = tail call fast float @air.fast_fmax.f32(float %479, float 0x3EB0C6F7A0000000) #10
  %481 = insertelement <3 x float> poison, float %480, i64 0
  %482 = shufflevector <3 x float> %481, <3 x float> poison, <3 x i32> zeroinitializer
  %483 = shufflevector <4 x float> %478, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %484 = fdiv fast <3 x float> %483, %482
  %485 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %484) #10
  %486 = fcmp fast olt <3 x float> %485, splat (float 0x3EB0C6F7A0000000)
  %487 = select reassoc nsz arcp contract afn <3 x i1> %486, <3 x float> zeroinitializer, <3 x float> %484
  %488 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 19
  %489 = load <4 x half>, ptr addrspace(2) %488, align 8
  %490 = shufflevector <4 x half> %489, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %491 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %490) #10
  %492 = tail call fast float @air.dot.v3f32(<3 x float> %487, <3 x float> %491) #10
  %493 = insertelement <3 x float> undef, float %492, i64 0
  %494 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 20
  %495 = load <4 x half>, ptr addrspace(2) %494, align 16
  %496 = shufflevector <4 x half> %495, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %497 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %496) #10
  %498 = tail call fast float @air.dot.v3f32(<3 x float> %487, <3 x float> %497) #10
  %499 = insertelement <3 x float> %493, float %498, i64 1
  %500 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 21
  %501 = load <4 x half>, ptr addrspace(2) %500, align 8
  %502 = shufflevector <4 x half> %501, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %503 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %502) #10
  %504 = tail call fast float @air.dot.v3f32(<3 x float> %487, <3 x float> %503) #10
  %505 = insertelement <3 x float> %499, float %504, i64 2
  %506 = extractelement <4 x half> %489, i64 3
  %507 = fpext half %506 to float
  %508 = insertelement <3 x float> undef, float %507, i64 0
  %509 = extractelement <4 x half> %495, i64 3
  %510 = fpext half %509 to float
  %511 = insertelement <3 x float> %508, float %510, i64 1
  %512 = extractelement <4 x half> %501, i64 3
  %513 = fpext half %512 to float
  %514 = insertelement <3 x float> %511, float %513, i64 2
  %515 = fadd fast <3 x float> %505, %514
  %516 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 35
  %517 = load float, ptr addrspace(2) %516, align 16, !tbaa !69
  %518 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 36
  %519 = load float, ptr addrspace(2) %518, align 4, !tbaa !70
  %520 = fsub fast float %519, %517
  %521 = fdiv fast float 1.000000e+00, %520
  %522 = fneg fast float %517
  %523 = fdiv fast float %522, %520
  %524 = tail call fast float @air.fma.f32(float %3, float %521, float %523) #10
  %525 = tail call fast float @air.fast_saturate.f32(float %524) #10
  %526 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 37
  %527 = load float, ptr addrspace(2) %526, align 8, !tbaa !71
  %528 = shufflevector <4 x float> %451, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %529 = tail call fast float @air.dot.v3f32(<3 x float> %528, <3 x float> <float 0x3FCB333340000000, float 0x3FE6E48E80000000, float 0x3FB2752540000000>) #10
  %530 = tail call fast float @air.fast_saturate.f32(float %529) #10
  %531 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 39
  %532 = load <2 x float>, ptr addrspace(2) %531, align 16
  %533 = extractelement <2 x float> %532, i64 0
  %534 = fmul fast float %533, %530
  %535 = extractelement <2 x float> %532, i64 1
  %536 = fadd fast float %534, %535
  %537 = fmul fast float %536, %536
  %538 = fmul fast float %537, %525
  %539 = fmul fast float %538, %538
  %540 = fmul fast float %539, %527
  %541 = insertelement <3 x float> poison, float %540, i64 0
  %542 = shufflevector <3 x float> %541, <3 x float> poison, <3 x i32> zeroinitializer
  %543 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %528, <3 x float> %515, <3 x float> %542) #10
  %544 = shufflevector <3 x float> %543, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %545 = shufflevector <4 x float> %544, <4 x float> %451, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %546

546:                                              ; preds = %450, %295
  %547 = phi <4 x float> [ %545, %450 ], [ zeroinitializer, %295 ]
  %548 = insertelement <4 x float> poison, float %6, i64 0
  %549 = shufflevector <4 x float> %548, <4 x float> poison, <4 x i32> zeroinitializer
  %550 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %296, <4 x float> %547, <4 x float> %549) #10
  %551 = insertelement <4 x float> <float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float poison>, float %159, i64 3
  %552 = fsub fast float 1.000000e+00, %159
  %553 = insertelement <4 x float> poison, float %552, i64 0
  %554 = shufflevector <4 x float> %553, <4 x float> poison, <4 x i32> zeroinitializer
  %555 = fmul fast <4 x float> %550, %554
  %556 = fadd fast <4 x float> %555, %551
  %557 = fcmp fast ogt float %105, 0x3EB0C6F7A0000000
  br i1 %557, label %558, label %685

558:                                              ; preds = %546
  %559 = shufflevector <4 x float> %556, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %560 = extractelement <4 x float> %556, i64 3
  %561 = fcmp fast olt float %560, 1.000000e+00
  br i1 %561, label %564, label %562

562:                                              ; preds = %558
  %563 = fsub fast float 1.000000e+00, %560
  br label %658

564:                                              ; preds = %558
  %565 = tail call fast float @air.fast_log2.f32(float 1.000000e+00) #10
  %566 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %565) #10
  %567 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 true, float %566, float 0.000000e+00, i32 0) #8
  %568 = extractvalue { <4 x float>, i8 } %567, 0
  %569 = extractelement <4 x float> %568, i64 3
  %570 = tail call fast float @air.fast_fmax.f32(float %569, float 0x3EB0C6F7A0000000) #10
  %571 = insertelement <3 x float> poison, float %570, i64 0
  %572 = shufflevector <3 x float> %571, <3 x float> poison, <3 x i32> zeroinitializer
  %573 = shufflevector <4 x float> %568, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %574 = fdiv fast <3 x float> %573, %572
  %575 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %574) #10
  %576 = fcmp fast olt <3 x float> %575, splat (float 0x3EB0C6F7A0000000)
  %577 = select reassoc nsz arcp contract afn <3 x i1> %576, <3 x float> zeroinitializer, <3 x float> %574
  %578 = shufflevector <3 x float> %577, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %579 = insertelement <4 x float> %578, float 1.000000e+00, i64 3
  %580 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 38
  %581 = load float, ptr addrspace(2) %580, align 4, !tbaa !64
  %582 = fcmp fast ogt float %581, 0.000000e+00
  br i1 %582, label %583, label %651

583:                                              ; preds = %564
  %584 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 4
  %585 = load float, ptr addrspace(2) %584, align 4, !tbaa !65
  %586 = fcmp fast ogt float %585, 0.000000e+00
  br i1 %586, label %587, label %604

587:                                              ; preds = %583
  %588 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %577) #10
  %589 = fmul fast float %588, %585
  %590 = fsub fast float 1.000000e+00, %589
  %591 = tail call fast float @air.fast_saturate.f32(float %590) #10
  %592 = insertelement <3 x float> poison, float %591, i64 0
  %593 = shufflevector <3 x float> %592, <3 x float> poison, <3 x i32> zeroinitializer
  %594 = fmul fast <3 x float> %593, %577
  %595 = fsub fast float 1.000000e+00, %591
  %596 = fmul fast float %595, 0x3FD3333340000000
  %597 = fadd fast float %596, 1.000000e+00
  %598 = fmul fast float %591, %588
  %599 = insertelement <3 x float> poison, float %598, i64 0
  %600 = shufflevector <3 x float> %599, <3 x float> poison, <3 x i32> zeroinitializer
  %601 = insertelement <3 x float> poison, float %597, i64 0
  %602 = shufflevector <3 x float> %601, <3 x float> poison, <3 x i32> zeroinitializer
  %603 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %600, <3 x float> %594, <3 x float> %602) #10
  br label %604

604:                                              ; preds = %587, %583
  %605 = phi <3 x float> [ %603, %587 ], [ %577, %583 ]
  %606 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 16
  %607 = load <4 x half>, ptr addrspace(2) %606, align 16
  %608 = shufflevector <4 x half> %607, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %609 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %608) #10
  %610 = tail call fast float @air.dot.v3f32(<3 x float> %605, <3 x float> %609) #10
  %611 = insertelement <3 x float> undef, float %610, i64 0
  %612 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 17
  %613 = load <4 x half>, ptr addrspace(2) %612, align 8
  %614 = shufflevector <4 x half> %613, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %615 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %614) #10
  %616 = tail call fast float @air.dot.v3f32(<3 x float> %605, <3 x float> %615) #10
  %617 = insertelement <3 x float> %611, float %616, i64 1
  %618 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 18
  %619 = load <4 x half>, ptr addrspace(2) %618, align 16
  %620 = shufflevector <4 x half> %619, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %621 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %620) #10
  %622 = tail call fast float @air.dot.v3f32(<3 x float> %605, <3 x float> %621) #10
  %623 = insertelement <3 x float> %617, float %622, i64 2
  %624 = extractelement <4 x half> %607, i64 3
  %625 = fpext half %624 to float
  %626 = insertelement <3 x float> undef, float %625, i64 0
  %627 = extractelement <4 x half> %613, i64 3
  %628 = fpext half %627 to float
  %629 = insertelement <3 x float> %626, float %628, i64 1
  %630 = extractelement <4 x half> %619, i64 3
  %631 = fpext half %630 to float
  %632 = insertelement <3 x float> %629, float %631, i64 2
  %633 = fadd fast <3 x float> %623, %632
  %634 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 9
  %635 = load i8, ptr addrspace(2) %634, align 4, !tbaa !72, !range !44
  %636 = icmp eq i8 %635, 0
  br i1 %636, label %645, label %637

637:                                              ; preds = %604
  %638 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 56
  %639 = load float, ptr addrspace(2) %638, align 16, !tbaa !73
  %640 = fcmp fast olt float %639, 0.000000e+00
  br i1 %640, label %641, label %643

641:                                              ; preds = %637
  %642 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %633, <3 x float> %577) #10
  br label %645

643:                                              ; preds = %637
  %644 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %633, <3 x float> %577) #10
  br label %645

645:                                              ; preds = %643, %641, %604
  %646 = phi <3 x float> [ %633, %604 ], [ %642, %641 ], [ %644, %643 ]
  %647 = fmul fast float %581, %105
  %648 = insertelement <3 x float> poison, float %647, i64 0
  %649 = shufflevector <3 x float> %648, <3 x float> poison, <3 x i32> zeroinitializer
  %650 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %577, <3 x float> %646, <3 x float> %649) #10
  br label %651

651:                                              ; preds = %645, %564
  %652 = phi <3 x float> [ %650, %645 ], [ %577, %564 ]
  %653 = fsub fast float 1.000000e+00, %560
  %654 = insertelement <3 x float> poison, float %653, i64 0
  %655 = shufflevector <3 x float> %654, <3 x float> poison, <3 x i32> zeroinitializer
  %656 = fmul fast <3 x float> %652, %655
  %657 = fadd fast <3 x float> %656, %559
  br label %658

658:                                              ; preds = %651, %562
  %659 = phi float [ %563, %562 ], [ %653, %651 ]
  %660 = phi <4 x float> [ zeroinitializer, %562 ], [ %579, %651 ]
  %661 = phi <3 x float> [ %559, %562 ], [ %657, %651 ]
  %662 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 56
  %663 = load float, ptr addrspace(2) %662, align 16, !tbaa !73
  %664 = fmul fast float %663, %105
  %665 = insertelement <3 x float> poison, float %664, i64 0
  %666 = shufflevector <3 x float> %665, <3 x float> poison, <3 x i32> zeroinitializer
  %667 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> splat (float -2.000000e+00), <3 x float> %661, <3 x float> splat (float 3.000000e+00)) #10
  %668 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %666, <3 x float> %667, <3 x float> splat (float 1.000000e+00)) #10
  %669 = fmul fast <3 x float> %668, %661
  %670 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 8
  %671 = load i8, ptr addrspace(2) %670, align 1, !tbaa !74, !range !44
  %672 = zext i8 %671 to i32
  %673 = tail call fast float @air.convert.f.f32.s.i32(i32 %672) #10
  %674 = fmul fast float %659, %105
  %675 = fmul fast float %674, %673
  %676 = fadd fast float %675, %560
  %677 = shufflevector <4 x float> %660, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %678 = fsub fast float 1.000000e+00, %676
  %679 = insertelement <3 x float> poison, float %678, i64 0
  %680 = shufflevector <3 x float> %679, <3 x float> poison, <3 x i32> zeroinitializer
  %681 = fmul fast <3 x float> %680, %677
  %682 = fsub fast <3 x float> %669, %681
  %683 = shufflevector <3 x float> %682, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %684 = insertelement <4 x float> %683, float %676, i64 3
  br label %685

685:                                              ; preds = %658, %546
  %686 = phi <4 x float> [ %684, %658 ], [ %556, %546 ]
  %687 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 43
  %688 = load float, ptr addrspace(2) %687, align 4, !tbaa !75
  %689 = fcmp fast ogt float %688, 0.000000e+00
  br i1 %689, label %690, label %720

690:                                              ; preds = %685
  %691 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 44
  %692 = load float, ptr addrspace(2) %691, align 8, !tbaa !76
  %693 = fsub fast float %3, %692
  %694 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.183, ptr addrspace(2) %9, i64 0, i32 45
  %695 = load float, ptr addrspace(2) %694, align 4, !tbaa !77
  %696 = fmul fast float %693, %695
  %697 = tail call fast float @air.fast_saturate.f32(float %696) #10
  %698 = fsub fast float 1.000000e+00, %697
  %699 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 2
  %700 = load float, ptr addrspace(2) %699, align 4, !tbaa !78
  %701 = extractelement <4 x float> %686, i64 3
  %702 = tail call fast float @air.fast_fmax.f32(float %701, float 0x3EB0C6F7A0000000) #10
  %703 = insertelement <3 x float> poison, float %702, i64 0
  %704 = shufflevector <3 x float> %703, <3 x float> poison, <3 x i32> zeroinitializer
  %705 = shufflevector <4 x float> %686, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %706 = insertelement <3 x float> poison, float %700, i64 0
  %707 = shufflevector <3 x float> %706, <3 x float> poison, <3 x i32> zeroinitializer
  %708 = fmul fast <3 x float> %707, %705
  %709 = tail call fast float @air.fast_saturate.f32(float %701) #10
  %710 = insertelement <3 x float> poison, float %709, i64 0
  %711 = shufflevector <3 x float> %710, <3 x float> poison, <3 x i32> zeroinitializer
  %712 = fmul fast <3 x float> %708, %711
  %713 = fdiv fast <3 x float> %712, %704
  %714 = shufflevector <3 x float> %713, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %715 = insertelement <4 x float> %714, float %709, i64 3
  %716 = fmul fast float %698, %688
  %717 = insertelement <4 x float> poison, float %716, i64 0
  %718 = shufflevector <4 x float> %717, <4 x float> poison, <4 x i32> zeroinitializer
  %719 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %686, <4 x float> %715, <4 x float> %718) #10
  br label %720

720:                                              ; preds = %690, %685
  %721 = phi <4 x float> [ %719, %690 ], [ %686, %685 ]
  %722 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 3
  %723 = load float, ptr addrspace(2) %722, align 4, !tbaa !79
  %724 = fcmp fast ogt float %723, 0.000000e+00
  br i1 %724, label %725, label %772

725:                                              ; preds = %720
  %726 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.184, ptr addrspace(2) %10, i64 0, i32 5
  %727 = load i8, ptr addrspace(2) %726, align 4, !tbaa !80, !range !44
  %728 = icmp eq i8 %727, 0
  br i1 %728, label %758, label %729

729:                                              ; preds = %725
  %730 = shufflevector <4 x float> %721, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %731 = extractelement <4 x float> %721, i64 3
  %732 = tail call fast float @air.fast_fmax.f32(float %731, float 0x3EB0C6F7A0000000) #10
  %733 = insertelement <3 x float> poison, float %732, i64 0
  %734 = shufflevector <3 x float> %733, <3 x float> poison, <3 x i32> zeroinitializer
  %735 = fdiv fast <3 x float> %730, %734
  %736 = shufflevector <3 x float> %735, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %737 = shufflevector <4 x float> %736, <4 x float> %721, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %738 = extractelement <3 x float> %735, i64 0
  %739 = extractelement <3 x float> %735, i64 1
  %740 = tail call fast float @air.fast_fmax.f32(float %738, float %739) #10
  %741 = extractelement <3 x float> %735, i64 2
  %742 = tail call fast float @air.fast_fmax.f32(float %740, float %741) #10
  %743 = fcmp fast ogt float %742, %723
  br i1 %743, label %744, label %751

744:                                              ; preds = %729
  %745 = fdiv fast float %723, %742
  %746 = insertelement <3 x float> poison, float %745, i64 0
  %747 = shufflevector <3 x float> %746, <3 x float> poison, <3 x i32> zeroinitializer
  %748 = fmul fast <3 x float> %747, %735
  %749 = shufflevector <3 x float> %748, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %750 = shufflevector <4 x float> %749, <4 x float> %737, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %751

751:                                              ; preds = %744, %729
  %752 = phi <4 x float> [ %750, %744 ], [ %737, %729 ]
  %753 = shufflevector <4 x float> %721, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %754 = shufflevector <4 x float> %752, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %755 = fmul fast <3 x float> %754, %753
  %756 = shufflevector <3 x float> %755, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %757 = shufflevector <4 x float> %756, <4 x float> %752, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %772

758:                                              ; preds = %725
  %759 = extractelement <4 x float> %721, i64 3
  %760 = tail call fast float @air.fast_fmax.f32(float %759, float 0x3EB0C6F7A0000000) #10
  %761 = insertelement <3 x float> poison, float %760, i64 0
  %762 = shufflevector <3 x float> %761, <3 x float> poison, <3 x i32> zeroinitializer
  %763 = shufflevector <4 x float> %721, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %764 = fdiv fast <3 x float> %763, %762
  %765 = insertelement <3 x float> poison, float %723, i64 0
  %766 = shufflevector <3 x float> %765, <3 x float> poison, <3 x i32> zeroinitializer
  %767 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %764, <3 x float> splat (float -7.500000e-01), <3 x float> %766) #10
  %768 = shufflevector <4 x float> %721, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %769 = fmul fast <3 x float> %767, %768
  %770 = shufflevector <3 x float> %769, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %771 = shufflevector <4 x float> %770, <4 x float> %721, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %772

772:                                              ; preds = %758, %751, %720
  %773 = phi <4 x float> [ %757, %751 ], [ %771, %758 ], [ %721, %720 ]
  %774 = load float, ptr addrspace(2) %11, align 4, !tbaa !81
  %775 = insertelement <3 x float> poison, float %774, i64 0
  %776 = shufflevector <3 x float> %775, <3 x float> poison, <3 x i32> zeroinitializer
  %777 = shufflevector <4 x float> %773, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %778 = fmul fast <3 x float> %776, %777
  %779 = shufflevector <3 x float> %778, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %780 = shufflevector <4 x float> %779, <4 x float> %773, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %780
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
!15 = !{ptr @glass_background_ce_lpf, !16, !18}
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
!49 = !{!35, !36, i64 216}
!50 = !{!35, !36, i64 60}
!51 = !{!35, !36, i64 56}
!52 = !{!35, !36, i64 76}
!53 = !{!35, !36, i64 220}
!54 = !{!35, !36, i64 152}
!55 = !{!35, !36, i64 72}
!56 = !{!35, !36, i64 156}
!57 = !{!35, !36, i64 40}
!58 = !{!35, !36, i64 160}
!59 = !{!42, !43, i64 21}
!60 = !{!35, !36, i64 292}
!61 = !{!35, !36, i64 300}
!62 = !{!35, !36, i64 296}
!63 = !{!35, !36, i64 304}
!64 = !{!35, !36, i64 204}
!65 = !{!42, !36, i64 16}
!66 = !{!35, !36, i64 52}
!67 = !{!35, !36, i64 48}
!68 = !{!35, !36, i64 44}
!69 = !{!35, !36, i64 192}
!70 = !{!35, !36, i64 196}
!71 = !{!35, !36, i64 200}
!72 = !{!42, !43, i64 24}
!73 = !{!35, !36, i64 288}
!74 = !{!42, !43, i64 23}
!75 = !{!35, !36, i64 228}
!76 = !{!35, !36, i64 232}
!77 = !{!35, !36, i64 236}
!78 = !{!42, !36, i64 8}
!79 = !{!42, !36, i64 12}
!80 = !{!42, !43, i64 20}
!81 = !{!36, !36, i64 0}
