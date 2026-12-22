source_filename = "glass_background_c_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassBackgroundUniforms.36.179 = type { <4 x float>, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, float, float, float, float, <2 x float>, float, float, float, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, <2 x float> }
%struct.GlassBackgroundUniformsExt.37.180 = type { float, float, float, float, float, i8, i8, i8, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @glass_background_c_lpf(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) "air-buffer-no-alias" %5, ptr addrspace(2) noundef align 4 dereferenceable(28) "air-buffer-no-alias" %6, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %7) local_unnamed_addr #0 {
  %9 = tail call fast fastcc <4 x float> @_Z25glass_background_base_texILb1ELb0ELb0EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %1, <2 x float> noundef %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef align 16 dereferenceable(320) %5, ptr addrspace(2) noundef align 4 dereferenceable(28) %6, ptr addrspace(2) noundef align 4 dereferenceable(4) %7) #7
  ret <4 x float> %9
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x float> @_Z25glass_background_base_texILb1ELb0ELb0EEDv4_fDv2_fS1_N5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEES6_RU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, ptr addrspace(1) %2, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #0 {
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
  %20 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %4, i64 0, i32 13
  %21 = load <2 x float>, ptr addrspace(2) %20, align 16, !tbaa !31
  %22 = fadd fast <2 x float> %21, %1
  %23 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %24 = extractvalue { <4 x float>, i8 } %23, 0
  %25 = shufflevector <4 x float> %24, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %26

26:                                               ; preds = %19, %7
  %27 = phi <2 x float> [ %25, %19 ], [ zeroinitializer, %7 ]
  %28 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %4, i64 0, i32 49
  %29 = load float, ptr addrspace(2) %28, align 16, !tbaa !34
  %30 = fcmp fast ogt float %29, 0.000000e+00
  br i1 %30, label %31, label %44

31:                                               ; preds = %26
  %32 = fcmp fast ogt float %17, 0.000000e+00
  br i1 %32, label %37, label %33

33:                                               ; preds = %31
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %4, i64 0, i32 50
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa !38
  %36 = fcmp fast olt float %35, 1.000000e+00
  br i1 %36, label %37, label %44

37:                                               ; preds = %33, %31
  %38 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %4, i64 0, i32 46
  %39 = load <2 x float>, ptr addrspace(2) %38, align 16, !tbaa !31
  %40 = fadd fast <2 x float> %39, %1
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = shufflevector <4 x float> %42, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  br label %44

44:                                               ; preds = %37, %33, %26
  %45 = phi <2 x float> [ %43, %37 ], [ zeroinitializer, %33 ], [ zeroinitializer, %26 ]
  %46 = shufflevector <4 x float> %9, <4 x float> poison, <2 x i32> <i32 1, i32 2>
  %47 = tail call fast fastcc <4 x float> @_Z21glass_background_baseILb1ELb0ELb0EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %27, <2 x float> noundef %45, float noundef %10, float noundef %12, <2 x float> noundef %46, float noundef %17, float noundef %16, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(320) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) #7
  ret <4 x float> %47
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x float> @_Z21glass_background_baseILb1ELb0ELb0EEDv4_fDv2_fS1_S1_ffS1_ffN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKf(<2 x float> noundef %0, <2 x float> noundef %1, <2 x float> noundef %2, float noundef %3, float noundef %4, <2 x float> noundef %5, float noundef %6, float noundef %7, ptr addrspace(1) %8, ptr addrspace(2) noundef align 16 dereferenceable(320) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %10, ptr addrspace(2) noundef align 4 dereferenceable(4) %11) unnamed_addr #1 {
  %13 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #11
  %14 = tail call fast float @air.convert.f.f32.u.i32(i32 %13) #10
  %15 = insertelement <2 x float> undef, float %14, i64 0
  %16 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #11
  %17 = tail call fast float @air.convert.f.f32.u.i32(i32 %16) #10
  %18 = insertelement <2 x float> %15, float %17, i64 1
  %19 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 52
  %20 = load float, ptr addrspace(2) %19, align 16, !tbaa !39
  %21 = fcmp fast ogt float %20, 0.000000e+00
  br i1 %21, label %22, label %96

22:                                               ; preds = %12
  %23 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 55
  %24 = load float, ptr addrspace(2) %23, align 4, !tbaa !40
  %25 = fadd fast float %24, %3
  %26 = fneg fast float %25
  %27 = fmul fast float %4, 5.000000e-01
  %28 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 7
  %29 = load i8, ptr addrspace(2) %28, align 2, !tbaa !41, !range !44
  %30 = icmp eq i8 %29, 0
  %31 = fcmp fast uge float %6, 1.000000e+00
  %32 = fadd fast float %20, %27
  %33 = fcmp fast ule float %32, %26
  %34 = select i1 %30, i1 %33, i1 %31
  %35 = fcmp fast uge float %25, %27
  %36 = select i1 %35, i1 true, i1 %34
  br i1 %36, label %96, label %37

37:                                               ; preds = %22
  %38 = tail call i1 @air.convert.u.i1.f.f32(float %7) #10
  br i1 %38, label %39, label %96

39:                                               ; preds = %37
  %40 = fdiv fast float 1.000000e+00, %4
  br i1 %30, label %41, label %48

41:                                               ; preds = %39
  %42 = fdiv fast float %26, %20
  %43 = tail call fast float @air.fast_saturate.f32(float %42) #10
  %44 = fsub fast float 1.000000e+00, %43
  %45 = tail call i1 @air.convert.u.i1.f.f32(float %44) #10
  %46 = select fast i1 %45, float 1.000000e+00, float 0.000000e+00
  %47 = tail call fast float @air.mix.f32(float %46, float %44, float 7.500000e-01) #10
  br label %48

48:                                               ; preds = %41, %39
  %49 = phi fast float [ %47, %41 ], [ 1.000000e+00, %39 ]
  br i1 %30, label %52, label %50

50:                                               ; preds = %48
  %51 = fsub fast float 1.000000e+00, %6
  br label %56

52:                                               ; preds = %48
  %53 = fadd fast float %25, %20
  %54 = tail call fast float @air.fma.f32(float %53, float %40, float 5.000000e-01) #10
  %55 = tail call fast float @air.fast_saturate.f32(float %54) #10
  br label %56

56:                                               ; preds = %52, %50
  %57 = phi fast float [ %51, %50 ], [ %55, %52 ]
  %58 = fmul fast float %49, %7
  %59 = tail call fast float @air.fma.f32(float %26, float %40, float 5.000000e-01) #10
  %60 = tail call fast float @air.fast_saturate.f32(float %59) #10
  %61 = fmul fast float %58, %57
  %62 = fmul fast float %61, %60
  %63 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 53
  %64 = load float, ptr addrspace(2) %63, align 4, !tbaa !45
  %65 = fsub fast float 1.000000e+00, %64
  %66 = tail call fast float @air.fast_fmax.f32(float %65, float 0x3EB0C6F7A0000000) #10
  %67 = fdiv fast float 1.000000e+00, %66
  %68 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 51
  %69 = load <2 x float>, ptr addrspace(2) %68, align 8, !tbaa !31
  %70 = tail call fast float @air.dot.v2f32(<2 x float> %69, <2 x float> %5) #10
  %71 = insertelement <2 x float> poison, float %62, i64 0
  %72 = shufflevector <2 x float> %71, <2 x float> poison, <2 x i32> zeroinitializer
  %73 = insertelement <2 x float> undef, float %70, i64 0
  %74 = fneg fast float %70
  %75 = insertelement <2 x float> %73, float %74, i64 1
  %76 = insertelement <2 x float> poison, float %64, i64 0
  %77 = shufflevector <2 x float> %76, <2 x float> poison, <2 x i32> zeroinitializer
  %78 = fsub fast <2 x float> %75, %77
  %79 = insertelement <2 x float> poison, float %67, i64 0
  %80 = shufflevector <2 x float> %79, <2 x float> poison, <2 x i32> zeroinitializer
  %81 = fmul fast <2 x float> %78, %80
  %82 = tail call fast <2 x float> @air.fast_saturate.v2f32(<2 x float> %81) #10
  %83 = fmul fast <2 x float> %82, %72
  %84 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 54
  %85 = load float, ptr addrspace(2) %84, align 8, !tbaa !46
  %86 = insertelement <2 x float> poison, float %85, i64 0
  %87 = shufflevector <2 x float> %86, <2 x float> poison, <2 x i32> zeroinitializer
  %88 = fsub fast <2 x float> splat (float 1.000000e+00), %83
  %89 = fmul fast <2 x float> %87, %88
  %90 = fadd fast <2 x float> %89, splat (float 1.000000e+00)
  %91 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> %90, <2 x float> splat (float 0x3EB0C6F7A0000000)) #10
  %92 = fdiv fast <2 x float> %83, %91
  %93 = extractelement <2 x float> %92, i64 0
  %94 = extractelement <2 x float> %92, i64 1
  %95 = fadd fast float %93, %94
  br label %96

96:                                               ; preds = %56, %37, %22, %12
  %97 = phi float [ 0.000000e+00, %12 ], [ %95, %56 ], [ 0.000000e+00, %37 ], [ 0.000000e+00, %22 ]
  %98 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 49
  %99 = load float, ptr addrspace(2) %98, align 16, !tbaa !34
  %100 = fcmp fast ogt float %99, 0.000000e+00
  br i1 %100, label %101, label %150

101:                                              ; preds = %96
  %102 = fcmp fast ogt float %6, 0.000000e+00
  %103 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 50
  %104 = load float, ptr addrspace(2) %103, align 4, !tbaa !38
  %105 = fcmp fast olt float %104, 1.000000e+00
  %106 = select i1 %102, i1 true, i1 %105
  br i1 %106, label %107, label %150

107:                                              ; preds = %101
  %108 = extractelement <2 x float> %2, i64 0
  %109 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 48
  %110 = load float, ptr addrspace(2) %109, align 4, !tbaa !47
  %111 = tail call fast float @air.fast_fmax.f32(float %110, float 0x3EB0C6F7A0000000) #10
  %112 = fdiv fast float 1.000000e+00, %111
  %113 = fmul fast float %112, %108
  %114 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 47
  %115 = load float, ptr addrspace(2) %114, align 8, !tbaa !48
  %116 = fmul fast float %115, %112
  %117 = fadd fast float %113, %116
  %118 = fmul fast float %113, 0x3FE6A09020000000
  %119 = fptrunc float %118 to half
  %120 = fmul fast half %119, 0xH3400
  %121 = fadd fast half %120, 0xH3800
  %122 = tail call fast half @air.saturate.f16(half %121) #10
  %123 = fmul fast half %122, 0xH4400
  %124 = fadd fast half %123, 0xHC000
  %125 = fmul fast half %124, %124
  %126 = tail call fast half @air.fma.f16(half 0xH1A0D, half %125, half 0xHA869) #10
  %127 = tail call fast half @air.fma.f16(half %126, half %125, half 0xH3162) #10
  %128 = tail call fast half @air.fma.f16(half %127, half %125, half 0xHB87C) #10
  %129 = tail call fast half @air.fma.f16(half %128, half %124, half 0xH3800) #10
  %130 = fmul fast float %117, 0x3FE6A09020000000
  %131 = fptrunc float %130 to half
  %132 = fmul fast half %131, 0xH3400
  %133 = fadd fast half %132, 0xH3800
  %134 = tail call fast half @air.saturate.f16(half %133) #10
  %135 = fmul fast half %134, 0xH4400
  %136 = fadd fast half %135, 0xHC000
  %137 = fmul fast half %136, %136
  %138 = tail call fast half @air.fma.f16(half 0xH1A0D, half %137, half 0xHA869) #10
  %139 = tail call fast half @air.fma.f16(half %138, half %137, half 0xH3162) #10
  %140 = tail call fast half @air.fma.f16(half %139, half %137, half 0xHB87C) #10
  %141 = tail call fast half @air.fma.f16(half %140, half %136, half 0xH3800) #10
  %142 = fsub fast half %129, %141
  %143 = tail call fast half @air.saturate.f16(half %142) #10
  %144 = fpext half %143 to float
  %145 = tail call fast float @air.mix.f32(float 1.000000e+00, float %6, float %104) #10
  %146 = extractelement <2 x float> %2, i64 1
  %147 = fmul fast float %99, %146
  %148 = fmul fast float %147, %144
  %149 = fmul fast float %148, %145
  br label %150

150:                                              ; preds = %107, %101, %96
  %151 = phi float [ %149, %107 ], [ 0.000000e+00, %96 ], [ 0.000000e+00, %101 ]
  %152 = fcmp fast olt float %6, 1.000000e+00
  br i1 %152, label %153, label %205

153:                                              ; preds = %150
  %154 = extractelement <2 x float> %1, i64 0
  %155 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 15
  %156 = load float, ptr addrspace(2) %155, align 4, !tbaa !49
  %157 = fmul fast float %156, %154
  %158 = fptrunc float %157 to half
  %159 = fmul fast half %158, 0xH3400
  %160 = fadd fast half %159, 0xH3800
  %161 = tail call fast half @air.saturate.f16(half %160) #10
  %162 = fmul fast half %161, 0xH4400
  %163 = fadd fast half %162, 0xHC000
  %164 = fmul fast half %163, %163
  %165 = tail call fast half @air.fma.f16(half 0xH1A0D, half %164, half 0xHA869) #10
  %166 = tail call fast half @air.fma.f16(half %165, half %164, half 0xH3162) #10
  %167 = tail call fast half @air.fma.f16(half %166, half %164, half 0xHB87C) #10
  %168 = tail call fast half @air.fma.f16(half %167, half %163, half 0xH3800) #10
  %169 = fpext half %168 to float
  %170 = extractelement <2 x float> %1, i64 1
  %171 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 41
  %172 = load float, ptr addrspace(2) %171, align 4, !tbaa !50
  %173 = fmul fast float %172, %170
  %174 = fmul fast float %173, %169
  %175 = fcmp fast oeq float %6, 0.000000e+00
  %176 = fcmp fast olt float %174, 0x3EB0C6F7A0000000
  %177 = select i1 %175, i1 %176, i1 false
  %178 = fcmp fast olt float %97, 0x3EB0C6F7A0000000
  %179 = select i1 %177, i1 %178, i1 false
  %180 = fcmp fast olt float %151, 0x3EB0C6F7A0000000
  %181 = select i1 %179, i1 %180, i1 false
  br i1 %181, label %182, label %183

182:                                              ; preds = %153
  tail call void @air.discard_fragment() #12
  br label %183

183:                                              ; preds = %182, %153
  %184 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 22
  %185 = load <4 x half>, ptr addrspace(2) %184, align 16
  %186 = extractelement <4 x half> %185, i64 3
  %187 = fpext half %186 to float
  %188 = insertelement <4 x float> undef, float %187, i64 0
  %189 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 23
  %190 = load <4 x half>, ptr addrspace(2) %189, align 8
  %191 = extractelement <4 x half> %190, i64 3
  %192 = fpext half %191 to float
  %193 = insertelement <4 x float> %188, float %192, i64 1
  %194 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 24
  %195 = load <4 x half>, ptr addrspace(2) %194, align 16
  %196 = extractelement <4 x half> %195, i64 3
  %197 = fpext half %196 to float
  %198 = insertelement <4 x float> %193, float %197, i64 2
  %199 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 26
  %200 = load float, ptr addrspace(2) %199, align 4, !tbaa !51
  %201 = insertelement <4 x float> %198, float %200, i64 3
  %202 = insertelement <4 x float> poison, float %174, i64 0
  %203 = shufflevector <4 x float> %202, <4 x float> poison, <4 x i32> zeroinitializer
  %204 = fmul fast <4 x float> %201, %203
  br label %205

205:                                              ; preds = %183, %150
  %206 = phi <4 x float> [ %204, %183 ], [ zeroinitializer, %150 ]
  %207 = fcmp fast ogt float %6, 0.000000e+00
  br i1 %207, label %208, label %360

208:                                              ; preds = %205
  %209 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 7
  %210 = load float, ptr addrspace(2) %209, align 8, !tbaa !52
  %211 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 27
  %212 = load float, ptr addrspace(2) %211, align 16, !tbaa !53
  %213 = fmul fast float %212, %210
  %214 = fcmp fast olt float %213, 2.000000e+00
  %215 = fmul fast float %213, 5.000000e-01
  %216 = fadd fast float %215, 1.000000e+00
  %217 = select i1 %214, float %216, float %213
  %218 = tail call fast float @air.fast_log2.f32(float %217) #10
  %219 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %218) #10
  %220 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 true, float %219, float 0.000000e+00, i32 0) #8
  %221 = extractvalue { <4 x float>, i8 } %220, 0
  %222 = shufflevector <4 x float> %221, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %223 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %222) #10
  %224 = fcmp fast olt <3 x float> %223, splat (float 0x3EB0C6F7A0000000)
  %225 = select reassoc nsz arcp contract afn <3 x i1> %224, <3 x float> zeroinitializer, <3 x float> %222
  %226 = extractelement <4 x float> %221, i64 3
  %227 = tail call fast float @air.fast_fmax.f32(float %226, float 0x3EB0C6F7A0000000) #10
  %228 = insertelement <3 x float> poison, float %227, i64 0
  %229 = shufflevector <3 x float> %228, <3 x float> poison, <3 x i32> zeroinitializer
  %230 = fdiv fast <3 x float> %225, %229
  %231 = shufflevector <3 x float> %230, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %232 = insertelement <4 x float> %231, float 1.000000e+00, i64 3
  %233 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 6
  %234 = load i8, ptr addrspace(2) %233, align 1, !tbaa !54, !range !44
  %235 = icmp eq i8 %234, 0
  br i1 %235, label %298, label %236

236:                                              ; preds = %208
  %237 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 57
  %238 = load float, ptr addrspace(2) %237, align 4, !tbaa !55
  %239 = fcmp fast olt float %238, 2.000000e+00
  %240 = fmul fast float %238, 5.000000e-01
  %241 = fadd fast float %240, 1.000000e+00
  %242 = select i1 %239, float %241, float %238
  %243 = tail call fast float @air.fast_log2.f32(float %242) #10
  %244 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %243) #10
  %245 = insertelement <2 x float> poison, float %244, i64 0
  %246 = fmul fast <2 x float> %245, <float 2.500000e-01, float poison>
  %247 = shufflevector <2 x float> %246, <2 x float> poison, <2 x i32> zeroinitializer
  %248 = fdiv fast <2 x float> %247, %18
  %249 = extractelement <2 x float> %248, i64 0
  %250 = extractelement <2 x float> %248, i64 1
  %251 = fadd fast <2 x float> %248, %0
  %252 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %251, i1 true, <2 x i32> zeroinitializer, i1 true, float %244, float 0.000000e+00, i32 0) #8
  %253 = extractvalue { <4 x float>, i8 } %252, 0
  %254 = fneg fast float %249
  %255 = insertelement <2 x float> undef, float %254, i64 0
  %256 = fneg fast float %250
  %257 = insertelement <2 x float> %255, float %256, i64 1
  %258 = fadd fast <2 x float> %257, %0
  %259 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %258, i1 true, <2 x i32> zeroinitializer, i1 true, float %244, float 0.000000e+00, i32 0) #8
  %260 = extractvalue { <4 x float>, i8 } %259, 0
  %261 = fadd fast <4 x float> %260, %253
  %262 = fmul fast <4 x float> %261, splat (float 5.000000e-01)
  %263 = extractelement <4 x float> %262, i64 3
  %264 = tail call fast float @air.fast_fmax.f32(float %263, float 0x3EB0C6F7A0000000) #10
  %265 = insertelement <3 x float> poison, float %264, i64 0
  %266 = shufflevector <3 x float> %265, <3 x float> poison, <3 x i32> zeroinitializer
  %267 = shufflevector <4 x float> %262, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %268 = fdiv fast <3 x float> %267, %266
  %269 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %268) #10
  %270 = fcmp fast olt <3 x float> %269, splat (float 0x3EB0C6F7A0000000)
  %271 = select reassoc nsz arcp contract afn <3 x i1> %270, <3 x float> zeroinitializer, <3 x float> %268
  %272 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %230, <3 x float> %271) #10
  %273 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %230, <3 x float> %271) #10
  %274 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 59
  %275 = load float, ptr addrspace(2) %274, align 4, !tbaa !56
  %276 = insertelement <3 x float> poison, float %275, i64 0
  %277 = shufflevector <3 x float> %276, <3 x float> poison, <3 x i32> zeroinitializer
  %278 = fmul fast <3 x float> %277, %272
  %279 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 58
  %280 = load float, ptr addrspace(2) %279, align 8, !tbaa !57
  %281 = insertelement <3 x float> poison, float %280, i64 0
  %282 = shufflevector <3 x float> %281, <3 x float> poison, <3 x i32> zeroinitializer
  %283 = fmul fast <3 x float> %282, %273
  %284 = fadd fast <3 x float> %283, %278
  %285 = fadd fast float %275, %280
  %286 = fsub fast float 1.000000e+00, %285
  %287 = insertelement <3 x float> poison, float %286, i64 0
  %288 = shufflevector <3 x float> %287, <3 x float> poison, <3 x i32> zeroinitializer
  %289 = fmul fast <3 x float> %288, %230
  %290 = fadd fast <3 x float> %284, %289
  %291 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 60
  %292 = load float, ptr addrspace(2) %291, align 16, !tbaa !58
  %293 = insertelement <3 x float> poison, float %292, i64 0
  %294 = shufflevector <3 x float> %293, <3 x float> poison, <3 x i32> zeroinitializer
  %295 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %290, <3 x float> %271, <3 x float> %294) #10
  %296 = shufflevector <3 x float> %295, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %297 = insertelement <4 x float> %296, float 1.000000e+00, i64 3
  br label %298

298:                                              ; preds = %236, %208
  %299 = phi <4 x float> [ %297, %236 ], [ %232, %208 ]
  %300 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 38
  %301 = load float, ptr addrspace(2) %300, align 4, !tbaa !59
  %302 = fcmp fast ogt float %301, 0.000000e+00
  br i1 %302, label %303, label %360

303:                                              ; preds = %298
  %304 = shufflevector <4 x float> %299, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %305 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 4
  %306 = load float, ptr addrspace(2) %305, align 4, !tbaa !60
  %307 = fcmp fast ogt float %306, 0.000000e+00
  br i1 %307, label %308, label %325

308:                                              ; preds = %303
  %309 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %304) #10
  %310 = fmul fast float %309, %306
  %311 = fsub fast float 1.000000e+00, %310
  %312 = tail call fast float @air.fast_saturate.f32(float %311) #10
  %313 = insertelement <3 x float> poison, float %312, i64 0
  %314 = shufflevector <3 x float> %313, <3 x float> poison, <3 x i32> zeroinitializer
  %315 = fmul fast <3 x float> %314, %304
  %316 = fsub fast float 1.000000e+00, %312
  %317 = fmul fast float %316, 0x3FD3333340000000
  %318 = fadd fast float %317, 1.000000e+00
  %319 = fmul fast float %312, %309
  %320 = insertelement <3 x float> poison, float %319, i64 0
  %321 = shufflevector <3 x float> %320, <3 x float> poison, <3 x i32> zeroinitializer
  %322 = insertelement <3 x float> poison, float %318, i64 0
  %323 = shufflevector <3 x float> %322, <3 x float> poison, <3 x i32> zeroinitializer
  %324 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %321, <3 x float> %315, <3 x float> %323) #10
  br label %325

325:                                              ; preds = %308, %303
  %326 = phi <3 x float> [ %324, %308 ], [ %304, %303 ]
  %327 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 16
  %328 = load <4 x half>, ptr addrspace(2) %327, align 16
  %329 = shufflevector <4 x half> %328, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %330 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %329) #10
  %331 = tail call fast float @air.dot.v3f32(<3 x float> %326, <3 x float> %330) #10
  %332 = insertelement <3 x float> undef, float %331, i64 0
  %333 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 17
  %334 = load <4 x half>, ptr addrspace(2) %333, align 8
  %335 = shufflevector <4 x half> %334, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %336 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %335) #10
  %337 = tail call fast float @air.dot.v3f32(<3 x float> %326, <3 x float> %336) #10
  %338 = insertelement <3 x float> %332, float %337, i64 1
  %339 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 18
  %340 = load <4 x half>, ptr addrspace(2) %339, align 16
  %341 = shufflevector <4 x half> %340, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %342 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %341) #10
  %343 = tail call fast float @air.dot.v3f32(<3 x float> %326, <3 x float> %342) #10
  %344 = insertelement <3 x float> %338, float %343, i64 2
  %345 = extractelement <4 x half> %328, i64 3
  %346 = fpext half %345 to float
  %347 = insertelement <3 x float> undef, float %346, i64 0
  %348 = extractelement <4 x half> %334, i64 3
  %349 = fpext half %348 to float
  %350 = insertelement <3 x float> %347, float %349, i64 1
  %351 = extractelement <4 x half> %340, i64 3
  %352 = fpext half %351 to float
  %353 = insertelement <3 x float> %350, float %352, i64 2
  %354 = fadd fast <3 x float> %344, %353
  %355 = insertelement <3 x float> poison, float %301, i64 0
  %356 = shufflevector <3 x float> %355, <3 x float> poison, <3 x i32> zeroinitializer
  %357 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %304, <3 x float> %354, <3 x float> %356) #10
  %358 = shufflevector <3 x float> %357, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %359 = shufflevector <4 x float> %358, <4 x float> %299, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %360

360:                                              ; preds = %325, %298, %205
  %361 = phi <4 x float> [ %359, %325 ], [ %299, %298 ], [ zeroinitializer, %205 ]
  %362 = insertelement <4 x float> poison, float %6, i64 0
  %363 = shufflevector <4 x float> %362, <4 x float> poison, <4 x i32> zeroinitializer
  %364 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %206, <4 x float> %361, <4 x float> %363) #10
  %365 = insertelement <4 x float> <float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float poison>, float %151, i64 3
  %366 = fsub fast float 1.000000e+00, %151
  %367 = insertelement <4 x float> poison, float %366, i64 0
  %368 = shufflevector <4 x float> %367, <4 x float> poison, <4 x i32> zeroinitializer
  %369 = fmul fast <4 x float> %364, %368
  %370 = fadd fast <4 x float> %369, %365
  %371 = fcmp fast ogt float %97, 0x3EB0C6F7A0000000
  br i1 %371, label %372, label %499

372:                                              ; preds = %360
  %373 = shufflevector <4 x float> %370, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %374 = extractelement <4 x float> %370, i64 3
  %375 = fcmp fast olt float %374, 1.000000e+00
  br i1 %375, label %378, label %376

376:                                              ; preds = %372
  %377 = fsub fast float 1.000000e+00, %374
  br label %472

378:                                              ; preds = %372
  %379 = tail call fast float @air.fast_log2.f32(float 1.000000e+00) #10
  %380 = tail call fast float @air.fast_fmax.f32(float 0.000000e+00, float %379) #10
  %381 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 true, float %380, float 0.000000e+00, i32 0) #8
  %382 = extractvalue { <4 x float>, i8 } %381, 0
  %383 = extractelement <4 x float> %382, i64 3
  %384 = tail call fast float @air.fast_fmax.f32(float %383, float 0x3EB0C6F7A0000000) #10
  %385 = insertelement <3 x float> poison, float %384, i64 0
  %386 = shufflevector <3 x float> %385, <3 x float> poison, <3 x i32> zeroinitializer
  %387 = shufflevector <4 x float> %382, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %388 = fdiv fast <3 x float> %387, %386
  %389 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %388) #10
  %390 = fcmp fast olt <3 x float> %389, splat (float 0x3EB0C6F7A0000000)
  %391 = select reassoc nsz arcp contract afn <3 x i1> %390, <3 x float> zeroinitializer, <3 x float> %388
  %392 = shufflevector <3 x float> %391, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %393 = insertelement <4 x float> %392, float 1.000000e+00, i64 3
  %394 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 38
  %395 = load float, ptr addrspace(2) %394, align 4, !tbaa !59
  %396 = fcmp fast ogt float %395, 0.000000e+00
  br i1 %396, label %397, label %465

397:                                              ; preds = %378
  %398 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 4
  %399 = load float, ptr addrspace(2) %398, align 4, !tbaa !60
  %400 = fcmp fast ogt float %399, 0.000000e+00
  br i1 %400, label %401, label %418

401:                                              ; preds = %397
  %402 = tail call fast float @air.dot.v3f32(<3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>, <3 x float> %391) #10
  %403 = fmul fast float %402, %399
  %404 = fsub fast float 1.000000e+00, %403
  %405 = tail call fast float @air.fast_saturate.f32(float %404) #10
  %406 = insertelement <3 x float> poison, float %405, i64 0
  %407 = shufflevector <3 x float> %406, <3 x float> poison, <3 x i32> zeroinitializer
  %408 = fmul fast <3 x float> %407, %391
  %409 = fsub fast float 1.000000e+00, %405
  %410 = fmul fast float %409, 0x3FD3333340000000
  %411 = fadd fast float %410, 1.000000e+00
  %412 = fmul fast float %405, %402
  %413 = insertelement <3 x float> poison, float %412, i64 0
  %414 = shufflevector <3 x float> %413, <3 x float> poison, <3 x i32> zeroinitializer
  %415 = insertelement <3 x float> poison, float %411, i64 0
  %416 = shufflevector <3 x float> %415, <3 x float> poison, <3 x i32> zeroinitializer
  %417 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %414, <3 x float> %408, <3 x float> %416) #10
  br label %418

418:                                              ; preds = %401, %397
  %419 = phi <3 x float> [ %417, %401 ], [ %391, %397 ]
  %420 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 16
  %421 = load <4 x half>, ptr addrspace(2) %420, align 16
  %422 = shufflevector <4 x half> %421, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %423 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %422) #10
  %424 = tail call fast float @air.dot.v3f32(<3 x float> %419, <3 x float> %423) #10
  %425 = insertelement <3 x float> undef, float %424, i64 0
  %426 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 17
  %427 = load <4 x half>, ptr addrspace(2) %426, align 8
  %428 = shufflevector <4 x half> %427, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %429 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %428) #10
  %430 = tail call fast float @air.dot.v3f32(<3 x float> %419, <3 x float> %429) #10
  %431 = insertelement <3 x float> %425, float %430, i64 1
  %432 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 18
  %433 = load <4 x half>, ptr addrspace(2) %432, align 16
  %434 = shufflevector <4 x half> %433, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %435 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %434) #10
  %436 = tail call fast float @air.dot.v3f32(<3 x float> %419, <3 x float> %435) #10
  %437 = insertelement <3 x float> %431, float %436, i64 2
  %438 = extractelement <4 x half> %421, i64 3
  %439 = fpext half %438 to float
  %440 = insertelement <3 x float> undef, float %439, i64 0
  %441 = extractelement <4 x half> %427, i64 3
  %442 = fpext half %441 to float
  %443 = insertelement <3 x float> %440, float %442, i64 1
  %444 = extractelement <4 x half> %433, i64 3
  %445 = fpext half %444 to float
  %446 = insertelement <3 x float> %443, float %445, i64 2
  %447 = fadd fast <3 x float> %437, %446
  %448 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 9
  %449 = load i8, ptr addrspace(2) %448, align 4, !tbaa !61, !range !44
  %450 = icmp eq i8 %449, 0
  br i1 %450, label %459, label %451

451:                                              ; preds = %418
  %452 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 56
  %453 = load float, ptr addrspace(2) %452, align 16, !tbaa !62
  %454 = fcmp fast olt float %453, 0.000000e+00
  br i1 %454, label %455, label %457

455:                                              ; preds = %451
  %456 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %447, <3 x float> %391) #10
  br label %459

457:                                              ; preds = %451
  %458 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %447, <3 x float> %391) #10
  br label %459

459:                                              ; preds = %457, %455, %418
  %460 = phi <3 x float> [ %447, %418 ], [ %456, %455 ], [ %458, %457 ]
  %461 = fmul fast float %395, %97
  %462 = insertelement <3 x float> poison, float %461, i64 0
  %463 = shufflevector <3 x float> %462, <3 x float> poison, <3 x i32> zeroinitializer
  %464 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %391, <3 x float> %460, <3 x float> %463) #10
  br label %465

465:                                              ; preds = %459, %378
  %466 = phi <3 x float> [ %464, %459 ], [ %391, %378 ]
  %467 = fsub fast float 1.000000e+00, %374
  %468 = insertelement <3 x float> poison, float %467, i64 0
  %469 = shufflevector <3 x float> %468, <3 x float> poison, <3 x i32> zeroinitializer
  %470 = fmul fast <3 x float> %466, %469
  %471 = fadd fast <3 x float> %470, %373
  br label %472

472:                                              ; preds = %465, %376
  %473 = phi float [ %377, %376 ], [ %467, %465 ]
  %474 = phi <4 x float> [ zeroinitializer, %376 ], [ %393, %465 ]
  %475 = phi <3 x float> [ %373, %376 ], [ %471, %465 ]
  %476 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 56
  %477 = load float, ptr addrspace(2) %476, align 16, !tbaa !62
  %478 = fmul fast float %477, %97
  %479 = insertelement <3 x float> poison, float %478, i64 0
  %480 = shufflevector <3 x float> %479, <3 x float> poison, <3 x i32> zeroinitializer
  %481 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> splat (float -2.000000e+00), <3 x float> %475, <3 x float> splat (float 3.000000e+00)) #10
  %482 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %480, <3 x float> %481, <3 x float> splat (float 1.000000e+00)) #10
  %483 = fmul fast <3 x float> %482, %475
  %484 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 8
  %485 = load i8, ptr addrspace(2) %484, align 1, !tbaa !63, !range !44
  %486 = zext i8 %485 to i32
  %487 = tail call fast float @air.convert.f.f32.s.i32(i32 %486) #10
  %488 = fmul fast float %473, %97
  %489 = fmul fast float %488, %487
  %490 = fadd fast float %489, %374
  %491 = shufflevector <4 x float> %474, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %492 = fsub fast float 1.000000e+00, %490
  %493 = insertelement <3 x float> poison, float %492, i64 0
  %494 = shufflevector <3 x float> %493, <3 x float> poison, <3 x i32> zeroinitializer
  %495 = fmul fast <3 x float> %494, %491
  %496 = fsub fast <3 x float> %483, %495
  %497 = shufflevector <3 x float> %496, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %498 = insertelement <4 x float> %497, float %490, i64 3
  br label %499

499:                                              ; preds = %472, %360
  %500 = phi <4 x float> [ %498, %472 ], [ %370, %360 ]
  %501 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 43
  %502 = load float, ptr addrspace(2) %501, align 4, !tbaa !64
  %503 = fcmp fast ogt float %502, 0.000000e+00
  br i1 %503, label %504, label %534

504:                                              ; preds = %499
  %505 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 44
  %506 = load float, ptr addrspace(2) %505, align 8, !tbaa !65
  %507 = fsub fast float %3, %506
  %508 = getelementptr inbounds %struct.GlassBackgroundUniforms.36.179, ptr addrspace(2) %9, i64 0, i32 45
  %509 = load float, ptr addrspace(2) %508, align 4, !tbaa !66
  %510 = fmul fast float %507, %509
  %511 = tail call fast float @air.fast_saturate.f32(float %510) #10
  %512 = fsub fast float 1.000000e+00, %511
  %513 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 2
  %514 = load float, ptr addrspace(2) %513, align 4, !tbaa !67
  %515 = extractelement <4 x float> %500, i64 3
  %516 = tail call fast float @air.fast_fmax.f32(float %515, float 0x3EB0C6F7A0000000) #10
  %517 = insertelement <3 x float> poison, float %516, i64 0
  %518 = shufflevector <3 x float> %517, <3 x float> poison, <3 x i32> zeroinitializer
  %519 = shufflevector <4 x float> %500, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %520 = insertelement <3 x float> poison, float %514, i64 0
  %521 = shufflevector <3 x float> %520, <3 x float> poison, <3 x i32> zeroinitializer
  %522 = fmul fast <3 x float> %521, %519
  %523 = tail call fast float @air.fast_saturate.f32(float %515) #10
  %524 = insertelement <3 x float> poison, float %523, i64 0
  %525 = shufflevector <3 x float> %524, <3 x float> poison, <3 x i32> zeroinitializer
  %526 = fmul fast <3 x float> %522, %525
  %527 = fdiv fast <3 x float> %526, %518
  %528 = shufflevector <3 x float> %527, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %529 = insertelement <4 x float> %528, float %523, i64 3
  %530 = fmul fast float %512, %502
  %531 = insertelement <4 x float> poison, float %530, i64 0
  %532 = shufflevector <4 x float> %531, <4 x float> poison, <4 x i32> zeroinitializer
  %533 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %500, <4 x float> %529, <4 x float> %532) #10
  br label %534

534:                                              ; preds = %504, %499
  %535 = phi <4 x float> [ %533, %504 ], [ %500, %499 ]
  %536 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 3
  %537 = load float, ptr addrspace(2) %536, align 4, !tbaa !68
  %538 = fcmp fast ogt float %537, 0.000000e+00
  br i1 %538, label %539, label %586

539:                                              ; preds = %534
  %540 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.180, ptr addrspace(2) %10, i64 0, i32 5
  %541 = load i8, ptr addrspace(2) %540, align 4, !tbaa !69, !range !44
  %542 = icmp eq i8 %541, 0
  br i1 %542, label %572, label %543

543:                                              ; preds = %539
  %544 = shufflevector <4 x float> %535, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %545 = extractelement <4 x float> %535, i64 3
  %546 = tail call fast float @air.fast_fmax.f32(float %545, float 0x3EB0C6F7A0000000) #10
  %547 = insertelement <3 x float> poison, float %546, i64 0
  %548 = shufflevector <3 x float> %547, <3 x float> poison, <3 x i32> zeroinitializer
  %549 = fdiv fast <3 x float> %544, %548
  %550 = shufflevector <3 x float> %549, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %551 = shufflevector <4 x float> %550, <4 x float> %535, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %552 = extractelement <3 x float> %549, i64 0
  %553 = extractelement <3 x float> %549, i64 1
  %554 = tail call fast float @air.fast_fmax.f32(float %552, float %553) #10
  %555 = extractelement <3 x float> %549, i64 2
  %556 = tail call fast float @air.fast_fmax.f32(float %554, float %555) #10
  %557 = fcmp fast ogt float %556, %537
  br i1 %557, label %558, label %565

558:                                              ; preds = %543
  %559 = fdiv fast float %537, %556
  %560 = insertelement <3 x float> poison, float %559, i64 0
  %561 = shufflevector <3 x float> %560, <3 x float> poison, <3 x i32> zeroinitializer
  %562 = fmul fast <3 x float> %561, %549
  %563 = shufflevector <3 x float> %562, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %564 = shufflevector <4 x float> %563, <4 x float> %551, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %565

565:                                              ; preds = %558, %543
  %566 = phi <4 x float> [ %564, %558 ], [ %551, %543 ]
  %567 = shufflevector <4 x float> %535, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %568 = shufflevector <4 x float> %566, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %569 = fmul fast <3 x float> %568, %567
  %570 = shufflevector <3 x float> %569, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %571 = shufflevector <4 x float> %570, <4 x float> %566, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %586

572:                                              ; preds = %539
  %573 = extractelement <4 x float> %535, i64 3
  %574 = tail call fast float @air.fast_fmax.f32(float %573, float 0x3EB0C6F7A0000000) #10
  %575 = insertelement <3 x float> poison, float %574, i64 0
  %576 = shufflevector <3 x float> %575, <3 x float> poison, <3 x i32> zeroinitializer
  %577 = shufflevector <4 x float> %535, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %578 = fdiv fast <3 x float> %577, %576
  %579 = insertelement <3 x float> poison, float %537, i64 0
  %580 = shufflevector <3 x float> %579, <3 x float> poison, <3 x i32> zeroinitializer
  %581 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %578, <3 x float> splat (float -7.500000e-01), <3 x float> %580) #10
  %582 = shufflevector <4 x float> %535, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %583 = fmul fast <3 x float> %581, %582
  %584 = shufflevector <3 x float> %583, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %585 = shufflevector <4 x float> %584, <4 x float> %535, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %586

586:                                              ; preds = %572, %565, %534
  %587 = phi <4 x float> [ %571, %565 ], [ %585, %572 ], [ %535, %534 ]
  %588 = load float, ptr addrspace(2) %11, align 4, !tbaa !70
  %589 = insertelement <3 x float> poison, float %588, i64 0
  %590 = shufflevector <3 x float> %589, <3 x float> poison, <3 x i32> zeroinitializer
  %591 = shufflevector <4 x float> %587, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %592 = fmul fast <3 x float> %590, %591
  %593 = shufflevector <3 x float> %592, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %594 = shufflevector <4 x float> %593, <4 x float> %587, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %594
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
declare float @air.fma.f32(float, float, float) local_unnamed_addr #2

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
!15 = !{ptr @glass_background_c_lpf, !16, !18}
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
!52 = !{!35, !36, i64 40}
!53 = !{!35, !36, i64 160}
!54 = !{!42, !43, i64 21}
!55 = !{!35, !36, i64 292}
!56 = !{!35, !36, i64 300}
!57 = !{!35, !36, i64 296}
!58 = !{!35, !36, i64 304}
!59 = !{!35, !36, i64 204}
!60 = !{!42, !36, i64 16}
!61 = !{!42, !43, i64 24}
!62 = !{!35, !36, i64 288}
!63 = !{!42, !43, i64 23}
!64 = !{!35, !36, i64 228}
!65 = !{!35, !36, i64 232}
!66 = !{!35, !36, i64 236}
!67 = !{!42, !36, i64 8}
!68 = !{!42, !36, i64 12}
!69 = !{!42, !43, i64 20}
!70 = !{!36, !36, i64 0}
