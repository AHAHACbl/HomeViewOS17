source_filename = "glass_background_sdf_all_lph"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassBackgroundUniformsSdf.695 = type { %struct.SdfFragmentUniforms.15.693, %struct.GlassBackgroundUniforms.694 }
%struct.SdfFragmentUniforms.15.693 = type { <4 x float>, <4 x float>, <4 x float> }
%struct.GlassBackgroundUniforms.694 = type { <4 x float>, float, float, float, float, float, float, float, float, float, float, float, float, <2 x float>, float, float, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, <4 x half>, float, float, half, half, half, half, half, half, half, half, half, half, half, half, <2 x half>, half, half, half, half, half, half, <2 x half>, half, half, half, half, <2 x half>, half, half, half, half, half, half, half, half, half, half, <2 x half> }
%struct.GlassBackgroundUniformsExt.37.696 = type { float, float, float, float, float, i8, i8, i8, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x half> @glass_background_sdf_all_lph(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(288) "air-buffer-no-alias" %4, ptr addrspace(2) noundef align 4 dereferenceable(28) "air-buffer-no-alias" %5, ptr addrspace(2) noundef align 2 dereferenceable(2) "air-buffer-no-alias" %6) local_unnamed_addr #0 {
  %8 = getelementptr inbounds %struct.GlassBackgroundUniformsSdf.695, ptr addrspace(2) %4, i64 0, i32 1
  %9 = getelementptr inbounds %struct.GlassBackgroundUniformsSdf.695, ptr addrspace(2) %4, i64 0, i32 0
  %10 = tail call fast fastcc <4 x half> @_Z25glass_background_base_inlILb1ELb1ELb1EEDv4_DhDv2_fS1_N5metal9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK19SdfFragmentUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKDh(<2 x float> noundef %2, <2 x float> noundef %1, ptr addrspace(1) %3, ptr addrspace(2) noundef align 16 dereferenceable(240) %8, ptr addrspace(2) noundef align 16 dereferenceable(48) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 2 dereferenceable(2) %6) #11
  ret <4 x half> %10
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x half> @_Z25glass_background_base_inlILb1ELb1ELb1EEDv4_DhDv2_fS1_N5metal9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK19SdfFragmentUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKDh(<2 x float> noundef %0, <2 x float> noundef %1, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(240) %3, ptr addrspace(2) noundef align 16 dereferenceable(48) %4, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 2 dereferenceable(2) %6) unnamed_addr #1 {
  %8 = getelementptr inbounds %struct.SdfFragmentUniforms.15.693, ptr addrspace(2) %4, i64 0, i32 0
  %9 = load <4 x float>, ptr addrspace(2) %8, align 16
  %10 = extractelement <4 x float> %9, i64 2
  %11 = tail call i32 @air.convert.s.i32.f.f32(float %10) #12
  %12 = icmp sgt i32 %11, -1
  br i1 %12, label %13, label %28

13:                                               ; preds = %7
  %14 = tail call fast fastcc <4 x half> @_Z21compute_sdf_with_modeDv2_fiRU11MTLconstantK19SdfFragmentUniformsDh(<2 x float> noundef %1, i32 noundef %11, ptr addrspace(2) noundef align 16 dereferenceable(48) %4, half undef) #13
  %15 = extractelement <4 x half> %14, i64 0
  %16 = shufflevector <4 x half> %14, <4 x half> poison, <2 x i32> <i32 1, i32 2>
  %17 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %16) #12
  %18 = tail call fast half @air.fwidth.f16(half %15) #14
  %19 = tail call fast half @air.fmax.f16(half %18, half 0xH068E) #12
  %20 = fneg fast half %15
  %21 = fdiv fast half %20, %19
  %22 = fpext half %21 to float
  %23 = fadd fast float %22, 5.000000e-01
  %24 = tail call fast float @air.fast_saturate.f32(float %23) #12
  %25 = fptrunc float %24 to half
  %26 = extractelement <4 x half> %14, i64 3
  %27 = fmul fast half %26, %25
  br label %28

28:                                               ; preds = %13, %7
  %29 = phi half [ %27, %13 ], [ 0xH0000, %7 ]
  %30 = phi <2 x float> [ %17, %13 ], [ zeroinitializer, %7 ]
  %31 = phi half [ %19, %13 ], [ 0xH068E, %7 ]
  %32 = phi half [ %15, %13 ], [ 0xH0000, %7 ]
  %33 = fcmp fast olt half %29, 0xH3C00
  br i1 %33, label %34, label %42

34:                                               ; preds = %28
  %35 = tail call i32 @air.abs.s.i32(i32 %11) #12
  %36 = or i32 %35, 4
  %37 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %3, i64 0, i32 13
  %38 = load <2 x float>, ptr addrspace(2) %37, align 16, !tbaa !31
  %39 = fadd fast <2 x float> %38, %1
  %40 = tail call fast fastcc <4 x half> @_Z21compute_sdf_with_modeDv2_fiRU11MTLconstantK19SdfFragmentUniformsDh(<2 x float> noundef %39, i32 noundef %36, ptr addrspace(2) noundef align 16 dereferenceable(48) %4, half undef) #13
  %41 = shufflevector <4 x half> %40, <4 x half> poison, <2 x i32> <i32 0, i32 3>
  br label %42

42:                                               ; preds = %34, %28
  %43 = phi <2 x half> [ %41, %34 ], [ zeroinitializer, %28 ]
  %44 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %3, i64 0, i32 49
  %45 = load half, ptr addrspace(2) %44, align 16, !tbaa !34
  %46 = fcmp fast ogt half %45, 0xH0000
  br i1 %46, label %47, label %62

47:                                               ; preds = %42
  %48 = fcmp fast ogt half %29, 0xH0000
  br i1 %48, label %53, label %49

49:                                               ; preds = %47
  %50 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %3, i64 0, i32 50
  %51 = load half, ptr addrspace(2) %50, align 2, !tbaa !38
  %52 = fcmp fast olt half %51, 0xH3C00
  br i1 %52, label %53, label %62

53:                                               ; preds = %49, %47
  %54 = tail call i32 @air.abs.s.i32(i32 %11) #12
  %55 = or i32 %54, 4
  %56 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %3, i64 0, i32 46
  %57 = load <2 x half>, ptr addrspace(2) %56, align 8, !tbaa !31
  %58 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %57) #12
  %59 = fadd fast <2 x float> %58, %1
  %60 = tail call fast fastcc <4 x half> @_Z21compute_sdf_with_modeDv2_fiRU11MTLconstantK19SdfFragmentUniformsDh(<2 x float> noundef %59, i32 noundef %55, ptr addrspace(2) noundef align 16 dereferenceable(48) %4, half undef) #13
  %61 = shufflevector <4 x half> %60, <4 x half> poison, <2 x i32> <i32 0, i32 3>
  br label %62

62:                                               ; preds = %53, %49, %42
  %63 = phi <2 x half> [ %61, %53 ], [ zeroinitializer, %49 ], [ zeroinitializer, %42 ]
  %64 = select fast i1 %12, half 0xH3C00, half 0xH0000
  %65 = tail call fast fastcc <4 x half> @_Z21glass_background_baseILb1ELb1ELb1EEDv4_DhDv2_fDv2_DhS2_DhDhS1_DhDhN5metal9texture2dIDhLNS3_6accessE0ELNS3_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKDh(<2 x float> noundef %0, <2 x half> noundef %43, <2 x half> noundef %63, half noundef %32, half noundef %31, <2 x float> noundef %30, half noundef %29, half noundef %64, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(240) %3, ptr addrspace(2) noundef align 4 dereferenceable(28) %5, ptr addrspace(2) noundef align 2 dereferenceable(2) %6) #11
  ret <4 x half> %65
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x half> @_Z21glass_background_baseILb1ELb1ELb1EEDv4_DhDv2_fDv2_DhS2_DhDhS1_DhDhN5metal9texture2dIDhLNS3_6accessE0ELNS3_16memory_coherenceE0EvEERU11MTLconstantK23GlassBackgroundUniformsRU11MTLconstantK26GlassBackgroundUniformsExtRU11MTLconstantKDh(<2 x float> noundef %0, <2 x half> noundef %1, <2 x half> noundef %2, half noundef %3, half noundef %4, <2 x float> noundef %5, half noundef %6, half noundef %7, ptr addrspace(1) %8, ptr addrspace(2) noundef align 16 dereferenceable(240) %9, ptr addrspace(2) noundef align 4 dereferenceable(28) %10, ptr addrspace(2) noundef align 2 dereferenceable(2) %11) unnamed_addr #2 {
  %13 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 0
  %14 = load <4 x float>, ptr addrspace(2) %13, align 16
  %15 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %16 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %15) #12
  %17 = fptrunc float %16 to half
  %18 = insertelement <2 x half> undef, half %17, i64 0
  %19 = shufflevector <4 x float> %14, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %20 = tail call fast float @air.dot.v2f32(<2 x float> %5, <2 x float> %19) #12
  %21 = fptrunc float %20 to half
  %22 = insertelement <2 x half> %18, half %21, i64 1
  %23 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #15
  %24 = tail call fast half @air.convert.f.f16.u.i32(i32 %23) #12
  %25 = insertelement <2 x half> undef, half %24, i64 0
  %26 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #15
  %27 = tail call fast half @air.convert.f.f16.u.i32(i32 %26) #12
  %28 = insertelement <2 x half> %25, half %27, i64 1
  %29 = fdiv fast <2 x half> splat (half 0xH3400), %28
  %30 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 52
  %31 = load half, ptr addrspace(2) %30, align 8, !tbaa !39
  %32 = fcmp fast ogt half %31, 0xH0000
  br i1 %32, label %33, label %110

33:                                               ; preds = %12
  %34 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 55
  %35 = load half, ptr addrspace(2) %34, align 2, !tbaa !40
  %36 = fadd fast half %35, %3
  %37 = fneg fast half %36
  %38 = fmul fast half %4, 0xH3800
  %39 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 7
  %40 = load i8, ptr addrspace(2) %39, align 2, !tbaa !41, !range !44
  %41 = icmp eq i8 %40, 0
  %42 = fcmp fast uge half %6, 0xH3C00
  %43 = fadd fast half %31, %38
  %44 = fcmp fast ule half %43, %37
  %45 = select i1 %41, i1 %44, i1 %42
  %46 = fcmp fast uge half %36, %38
  %47 = select i1 %46, i1 true, i1 %45
  br i1 %47, label %110, label %48

48:                                               ; preds = %33
  %49 = fpext half %7 to float
  %50 = tail call i1 @air.convert.u.i1.f.f32(float %49) #12
  br i1 %50, label %51, label %110

51:                                               ; preds = %48
  %52 = fdiv fast half 0xH3C00, %4
  br i1 %41, label %53, label %61

53:                                               ; preds = %51
  %54 = fdiv fast half %37, %31
  %55 = tail call fast half @air.saturate.f16(half %54) #12
  %56 = fsub fast half 0xH3C00, %55
  %57 = fpext half %56 to float
  %58 = tail call i1 @air.convert.u.i1.f.f32(float %57) #12
  %59 = select i1 %58, half 0xH3C00, half 0xH0000
  %60 = tail call fast half @air.mix.f16(half %59, half %56, half 0xH3A00) #12
  br label %61

61:                                               ; preds = %53, %51
  %62 = phi fast half [ %60, %53 ], [ 0xH3C00, %51 ]
  br i1 %41, label %65, label %63

63:                                               ; preds = %61
  %64 = fsub fast half 0xH3C00, %6
  br label %69

65:                                               ; preds = %61
  %66 = fadd fast half %36, %31
  %67 = tail call fast half @air.fma.f16(half %66, half %52, half 0xH3800) #12
  %68 = tail call fast half @air.saturate.f16(half %67) #12
  br label %69

69:                                               ; preds = %65, %63
  %70 = phi fast half [ %64, %63 ], [ %68, %65 ]
  %71 = fmul fast half %62, %7
  %72 = tail call fast half @air.fma.f16(half %37, half %52, half 0xH3800) #12
  %73 = tail call fast half @air.saturate.f16(half %72) #12
  %74 = fmul fast half %71, %70
  %75 = fmul fast half %74, %73
  %76 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 53
  %77 = load half, ptr addrspace(2) %76, align 2, !tbaa !45
  %78 = fsub fast half 0xH3C00, %77
  %79 = tail call fast half @air.fmax.f16(half %78, half 0xH068E) #12
  %80 = fdiv fast half 0xH3C00, %79
  %81 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 51
  %82 = load <2 x half>, ptr addrspace(2) %81, align 4, !tbaa !31
  %83 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %5) #12
  %84 = tail call fast half @air.dot.v2f16(<2 x half> %82, <2 x half> %83) #12
  %85 = insertelement <2 x half> poison, half %75, i64 0
  %86 = shufflevector <2 x half> %85, <2 x half> poison, <2 x i32> zeroinitializer
  %87 = insertelement <2 x half> undef, half %84, i64 0
  %88 = fneg fast half %84
  %89 = insertelement <2 x half> %87, half %88, i64 1
  %90 = insertelement <2 x half> poison, half %77, i64 0
  %91 = shufflevector <2 x half> %90, <2 x half> poison, <2 x i32> zeroinitializer
  %92 = fsub fast <2 x half> %89, %91
  %93 = insertelement <2 x half> poison, half %80, i64 0
  %94 = shufflevector <2 x half> %93, <2 x half> poison, <2 x i32> zeroinitializer
  %95 = fmul fast <2 x half> %92, %94
  %96 = tail call fast <2 x half> @air.saturate.v2f16(<2 x half> %95) #12
  %97 = fmul fast <2 x half> %96, %86
  %98 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 54
  %99 = load half, ptr addrspace(2) %98, align 4, !tbaa !46
  %100 = insertelement <2 x half> poison, half %99, i64 0
  %101 = shufflevector <2 x half> %100, <2 x half> poison, <2 x i32> zeroinitializer
  %102 = fsub fast <2 x half> splat (half 0xH3C00), %97
  %103 = fmul fast <2 x half> %101, %102
  %104 = fadd fast <2 x half> %103, splat (half 0xH3C00)
  %105 = tail call fast <2 x half> @air.fmax.v2f16(<2 x half> %104, <2 x half> splat (half 0xH068E)) #12
  %106 = fdiv fast <2 x half> %97, %105
  %107 = extractelement <2 x half> %106, i64 0
  %108 = extractelement <2 x half> %106, i64 1
  %109 = fadd fast half %107, %108
  br label %110

110:                                              ; preds = %69, %48, %33, %12
  %111 = phi half [ 0xH0000, %12 ], [ %109, %69 ], [ 0xH0000, %48 ], [ 0xH0000, %33 ]
  %112 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 49
  %113 = load half, ptr addrspace(2) %112, align 16, !tbaa !34
  %114 = fcmp fast ogt half %113, 0xH0000
  br i1 %114, label %115, label %159

115:                                              ; preds = %110
  %116 = fcmp fast ogt half %6, 0xH0000
  %117 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 50
  %118 = load half, ptr addrspace(2) %117, align 2, !tbaa !38
  %119 = fcmp fast olt half %118, 0xH3C00
  %120 = select i1 %116, i1 true, i1 %119
  br i1 %120, label %121, label %159

121:                                              ; preds = %115
  %122 = extractelement <2 x half> %2, i64 0
  %123 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 48
  %124 = load half, ptr addrspace(2) %123, align 2, !tbaa !47
  %125 = tail call fast half @air.fmax.f16(half %124, half 0xH068E) #12
  %126 = fdiv fast half 0xH3C00, %125
  %127 = fmul fast half %126, %122
  %128 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 47
  %129 = load half, ptr addrspace(2) %128, align 4, !tbaa !48
  %130 = fmul fast half %129, %126
  %131 = fadd fast half %127, %130
  %132 = fmul fast half %127, 0xH31A8
  %133 = fadd fast half %132, 0xH3800
  %134 = tail call fast half @air.saturate.f16(half %133) #12
  %135 = fmul fast half %134, 0xH4400
  %136 = fadd fast half %135, 0xHC000
  %137 = fmul fast half %136, %136
  %138 = tail call fast half @air.fma.f16(half 0xH1A0D, half %137, half 0xHA869) #12
  %139 = tail call fast half @air.fma.f16(half %138, half %137, half 0xH3162) #12
  %140 = tail call fast half @air.fma.f16(half %139, half %137, half 0xHB87C) #12
  %141 = tail call fast half @air.fma.f16(half %140, half %136, half 0xH3800) #12
  %142 = fmul fast half %131, 0xH31A8
  %143 = fadd fast half %142, 0xH3800
  %144 = tail call fast half @air.saturate.f16(half %143) #12
  %145 = fmul fast half %144, 0xH4400
  %146 = fadd fast half %145, 0xHC000
  %147 = fmul fast half %146, %146
  %148 = tail call fast half @air.fma.f16(half 0xH1A0D, half %147, half 0xHA869) #12
  %149 = tail call fast half @air.fma.f16(half %148, half %147, half 0xH3162) #12
  %150 = tail call fast half @air.fma.f16(half %149, half %147, half 0xHB87C) #12
  %151 = tail call fast half @air.fma.f16(half %150, half %146, half 0xH3800) #12
  %152 = fsub fast half %141, %151
  %153 = tail call fast half @air.saturate.f16(half %152) #12
  %154 = tail call fast half @air.mix.f16(half 0xH3C00, half %6, half %118) #12
  %155 = extractelement <2 x half> %2, i64 1
  %156 = fmul fast half %113, %155
  %157 = fmul fast half %156, %153
  %158 = fmul fast half %157, %154
  br label %159

159:                                              ; preds = %121, %115, %110
  %160 = phi half [ %158, %121 ], [ 0xH0000, %110 ], [ 0xH0000, %115 ]
  %161 = fcmp fast olt half %6, 0xH3C00
  br i1 %161, label %162, label %298

162:                                              ; preds = %159
  %163 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 40
  %164 = load half, ptr addrspace(2) %163, align 4, !tbaa !49
  %165 = fadd fast half %164, %3
  %166 = fneg fast half %165
  %167 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 12
  %168 = load float, ptr addrspace(2) %167, align 4, !tbaa !50
  %169 = fptrunc float %168 to half
  %170 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 11
  %171 = load float, ptr addrspace(2) %170, align 8, !tbaa !51
  %172 = fptrunc float %171 to half
  %173 = fmul fast half %166, %169
  %174 = tail call fast half @air.saturate.f16(half %173) #12
  %175 = fsub fast half 0xH4000, %174
  %176 = fmul fast half %175, %174
  %177 = tail call fast half @air.sqrt.f16(half %176) #12
  %178 = tail call fast half @air.saturate.f16(half %177) #12
  %179 = fmul fast half %178, %172
  %180 = fsub fast half %172, %179
  %181 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %0) #12
  %182 = insertelement <2 x half> poison, half %180, i64 0
  %183 = shufflevector <2 x half> %182, <2 x half> poison, <2 x i32> zeroinitializer
  %184 = fmul fast <2 x half> %183, %22
  %185 = fadd fast <2 x half> %184, %181
  %186 = extractelement <2 x half> %1, i64 0
  %187 = fpext half %186 to float
  %188 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 15
  %189 = load float, ptr addrspace(2) %188, align 4, !tbaa !52
  %190 = fmul fast float %189, %187
  %191 = fptrunc float %190 to half
  %192 = fmul fast half %191, 0xH3400
  %193 = fadd fast half %192, 0xH3800
  %194 = tail call fast half @air.saturate.f16(half %193) #12
  %195 = fmul fast half %194, 0xH4400
  %196 = fadd fast half %195, 0xHC000
  %197 = fmul fast half %196, %196
  %198 = tail call fast half @air.fma.f16(half 0xH1A0D, half %197, half 0xHA869) #12
  %199 = tail call fast half @air.fma.f16(half %198, half %197, half 0xH3162) #12
  %200 = tail call fast half @air.fma.f16(half %199, half %197, half 0xHB87C) #12
  %201 = tail call fast half @air.fma.f16(half %200, half %196, half 0xH3800) #12
  %202 = extractelement <2 x half> %1, i64 1
  %203 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 41
  %204 = load half, ptr addrspace(2) %203, align 2, !tbaa !53
  %205 = fmul fast half %201, %202
  %206 = fmul fast half %205, %204
  %207 = fcmp fast oeq half %6, 0xH0000
  %208 = fcmp fast olt half %206, 0xH068E
  %209 = select i1 %207, i1 %208, i1 false
  %210 = fcmp fast olt half %111, 0xH068E
  %211 = select i1 %209, i1 %210, i1 false
  %212 = fcmp fast olt half %160, 0xH068E
  %213 = select i1 %211, i1 %212, i1 false
  br i1 %213, label %214, label %215

214:                                              ; preds = %162
  tail call void @air.discard_fragment() #16
  br label %215

215:                                              ; preds = %214, %162
  %216 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 25
  %217 = load float, ptr addrspace(2) %216, align 8, !tbaa !54
  %218 = fcmp fast ogt float %217, 0x3F1A380000000000
  br i1 %218, label %219, label %276

219:                                              ; preds = %215
  %220 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %185) #12
  %221 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 14
  %222 = load float, ptr addrspace(2) %221, align 8, !tbaa !55
  %223 = fptrunc float %222 to half
  %224 = fcmp fast olt half %223, 0xH4000
  %225 = fpext half %223 to float
  %226 = fmul fast float %225, 5.000000e-01
  %227 = fadd fast float %226, 1.000000e+00
  %228 = fptrunc float %227 to half
  %229 = select i1 %224, half %228, half %223
  %230 = tail call fast half @air.log2.f16(half %229) #12
  %231 = tail call fast half @air.fmax.f16(half 0xH0000, half %230) #12
  %232 = fpext half %231 to float
  %233 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %220, i1 true, <2 x i32> zeroinitializer, i1 true, float %232, float 0.000000e+00, i32 0) #17
  %234 = extractvalue { <4 x half>, i8 } %233, 0
  %235 = extractelement <4 x half> %234, i64 3
  %236 = tail call fast half @air.fmax.f16(half %235, half 0xH068E) #12
  %237 = insertelement <3 x half> poison, half %236, i64 0
  %238 = shufflevector <3 x half> %237, <3 x half> poison, <3 x i32> zeroinitializer
  %239 = shufflevector <4 x half> %234, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %240 = fdiv fast <3 x half> %239, %238
  %241 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %240) #12
  %242 = fcmp fast olt <3 x half> %241, splat (half 0xH068E)
  %243 = select fast <3 x i1> %242, <3 x half> zeroinitializer, <3 x half> %240
  %244 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 22
  %245 = load <4 x half>, ptr addrspace(2) %244, align 16
  %246 = shufflevector <4 x half> %245, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %247 = tail call fast half @air.dot.v3f16(<3 x half> %243, <3 x half> %246) #12
  %248 = insertelement <3 x half> undef, half %247, i64 0
  %249 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 23
  %250 = load <4 x half>, ptr addrspace(2) %249, align 8
  %251 = shufflevector <4 x half> %250, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %252 = tail call fast half @air.dot.v3f16(<3 x half> %243, <3 x half> %251) #12
  %253 = insertelement <3 x half> %248, half %252, i64 1
  %254 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 24
  %255 = load <4 x half>, ptr addrspace(2) %254, align 16
  %256 = shufflevector <4 x half> %255, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %257 = tail call fast half @air.dot.v3f16(<3 x half> %243, <3 x half> %256) #12
  %258 = insertelement <3 x half> %253, half %257, i64 2
  %259 = fptrunc float %217 to half
  %260 = insertelement <3 x half> poison, half %259, i64 0
  %261 = shufflevector <3 x half> %260, <3 x half> poison, <3 x i32> zeroinitializer
  %262 = fmul fast <3 x half> %258, %261
  %263 = extractelement <4 x half> %245, i64 3
  %264 = insertelement <3 x half> undef, half %263, i64 0
  %265 = extractelement <4 x half> %250, i64 3
  %266 = insertelement <3 x half> %264, half %265, i64 1
  %267 = extractelement <4 x half> %255, i64 3
  %268 = insertelement <3 x half> %266, half %267, i64 2
  %269 = fadd fast <3 x half> %262, %268
  %270 = shufflevector <3 x half> %269, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %271 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 26
  %272 = load float, ptr addrspace(2) %271, align 4, !tbaa !56
  %273 = fptrunc float %272 to half
  %274 = tail call fast half @air.mix.f16(half %273, half 0xH3C00, half %259) #12
  %275 = insertelement <4 x half> %270, half %274, i64 3
  br label %293

276:                                              ; preds = %215
  %277 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 22
  %278 = load <4 x half>, ptr addrspace(2) %277, align 16
  %279 = extractelement <4 x half> %278, i64 3
  %280 = insertelement <4 x half> undef, half %279, i64 0
  %281 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 23
  %282 = load <4 x half>, ptr addrspace(2) %281, align 8
  %283 = extractelement <4 x half> %282, i64 3
  %284 = insertelement <4 x half> %280, half %283, i64 1
  %285 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 24
  %286 = load <4 x half>, ptr addrspace(2) %285, align 16
  %287 = extractelement <4 x half> %286, i64 3
  %288 = insertelement <4 x half> %284, half %287, i64 2
  %289 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 26
  %290 = load float, ptr addrspace(2) %289, align 4, !tbaa !56
  %291 = fptrunc float %290 to half
  %292 = insertelement <4 x half> %288, half %291, i64 3
  br label %293

293:                                              ; preds = %276, %219
  %294 = phi <4 x half> [ %275, %219 ], [ %292, %276 ]
  %295 = insertelement <4 x half> poison, half %206, i64 0
  %296 = shufflevector <4 x half> %295, <4 x half> poison, <4 x i32> zeroinitializer
  %297 = fmul fast <4 x half> %294, %296
  br label %298

298:                                              ; preds = %293, %159
  %299 = phi <4 x half> [ %297, %293 ], [ zeroinitializer, %159 ]
  %300 = fcmp fast ogt half %6, 0xH0000
  br i1 %300, label %301, label %759

301:                                              ; preds = %298
  %302 = fneg fast half %3
  %303 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 2
  %304 = load float, ptr addrspace(2) %303, align 4, !tbaa !57
  %305 = fptrunc float %304 to half
  %306 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 1
  %307 = load float, ptr addrspace(2) %306, align 16, !tbaa !58
  %308 = fptrunc float %307 to half
  %309 = fmul fast half %305, %302
  %310 = tail call fast half @air.saturate.f16(half %309) #12
  %311 = fsub fast half 0xH4000, %310
  %312 = fmul fast half %311, %310
  %313 = tail call fast half @air.sqrt.f16(half %312) #12
  %314 = tail call fast half @air.saturate.f16(half %313) #12
  %315 = fmul fast half %314, %308
  %316 = fsub fast half %308, %315
  %317 = fadd fast half %316, %3
  %318 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 31
  %319 = load half, ptr addrspace(2) %318, align 8, !tbaa !59
  %320 = fpext half %319 to float
  %321 = insertelement <3 x float> undef, float %320, i64 0
  %322 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 32
  %323 = load half, ptr addrspace(2) %322, align 2, !tbaa !60
  %324 = fpext half %323 to float
  %325 = insertelement <3 x float> %321, float %324, i64 1
  %326 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 33
  %327 = load half, ptr addrspace(2) %326, align 4, !tbaa !61
  %328 = fpext half %327 to float
  %329 = insertelement <3 x float> %325, float %328, i64 2
  %330 = insertelement <3 x float> undef, float %324, i64 0
  %331 = insertelement <3 x float> %330, float %328, i64 1
  %332 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 34
  %333 = load half, ptr addrspace(2) %332, align 2, !tbaa !62
  %334 = fpext half %333 to float
  %335 = insertelement <3 x float> %331, float %334, i64 2
  %336 = fpext half %317 to float
  %337 = insertelement <3 x float> poison, float %336, i64 0
  %338 = shufflevector <3 x float> %337, <3 x float> poison, <3 x i32> zeroinitializer
  %339 = fsub fast <3 x float> %335, %329
  %340 = fdiv fast <3 x float> splat (float 1.000000e+00), %339
  %341 = fneg fast <3 x float> %329
  %342 = fdiv fast <3 x float> %341, %339
  %343 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %338, <3 x float> %340, <3 x float> %342) #12
  %344 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %343) #12
  %345 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %344) #12
  %346 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 28
  %347 = load half, ptr addrspace(2) %346, align 2, !tbaa !63
  %348 = insertelement <3 x half> undef, half %347, i64 0
  %349 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 29
  %350 = load half, ptr addrspace(2) %349, align 4, !tbaa !64
  %351 = insertelement <3 x half> %348, half %350, i64 1
  %352 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 30
  %353 = load half, ptr addrspace(2) %352, align 2, !tbaa !65
  %354 = insertelement <3 x half> %351, half %353, i64 2
  %355 = fmul fast <3 x half> %354, %345
  %356 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 27
  %357 = load half, ptr addrspace(2) %356, align 16, !tbaa !66
  %358 = extractelement <3 x half> %355, i64 0
  %359 = extractelement <3 x half> %355, i64 1
  %360 = extractelement <3 x half> %355, i64 2
  %361 = fadd fast half %358, %359
  %362 = fadd fast half %361, %360
  %363 = fsub fast half %357, %362
  %364 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 7
  %365 = load float, ptr addrspace(2) %364, align 8, !tbaa !67
  %366 = fpext half %363 to float
  %367 = fmul fast float %365, %366
  %368 = fptrunc float %367 to half
  %369 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %0) #12
  %370 = insertelement <2 x half> poison, half %316, i64 0
  %371 = shufflevector <2 x half> %370, <2 x half> poison, <2 x i32> zeroinitializer
  %372 = fmul fast <2 x half> %371, %22
  %373 = fadd fast <2 x half> %369, %372
  %374 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 61
  %375 = load half, ptr addrspace(2) %374, align 2, !tbaa !68
  %376 = tail call i1 @air.convert.u.i1.f.f16(half %375) #12
  br i1 %376, label %396, label %377

377:                                              ; preds = %301
  %378 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %373) #12
  %379 = fcmp fast olt half %368, 0xH4000
  %380 = fpext half %368 to float
  %381 = fmul fast float %380, 5.000000e-01
  %382 = fadd fast float %381, 1.000000e+00
  %383 = fptrunc float %382 to half
  %384 = select i1 %379, half %383, half %368
  %385 = tail call fast half @air.log2.f16(half %384) #12
  %386 = tail call fast half @air.fmax.f16(half 0xH0000, half %385) #12
  %387 = fpext half %386 to float
  %388 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %378, i1 true, <2 x i32> zeroinitializer, i1 true, float %387, float 0.000000e+00, i32 0) #17
  %389 = extractvalue { <4 x half>, i8 } %388, 0
  %390 = shufflevector <4 x half> %389, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %391 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %390) #12
  %392 = fcmp fast olt <3 x half> %391, splat (half 0xH068E)
  %393 = select fast <3 x i1> %392, <3 x half> zeroinitializer, <3 x half> %390
  %394 = shufflevector <3 x half> %393, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %395 = shufflevector <4 x half> %394, <4 x half> %389, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %444

396:                                              ; preds = %301
  %397 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 62
  %398 = load <2 x half>, ptr addrspace(2) %397, align 4, !tbaa !31
  %399 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %398) #12
  %400 = tail call fast float @air.dot.v2f32(<2 x float> %15, <2 x float> %399) #12
  %401 = insertelement <2 x float> undef, float %400, i64 0
  %402 = extractelement <4 x float> %14, i64 1
  %403 = extractelement <2 x float> %399, i64 0
  %404 = fmul fast float %403, %402
  %405 = extractelement <4 x float> %14, i64 0
  %406 = extractelement <2 x float> %399, i64 1
  %407 = fmul fast float %406, %405
  %408 = fsub fast float %404, %407
  %409 = insertelement <2 x float> %401, float %408, i64 1
  %410 = tail call fast float @air.dot.v2f32(<2 x float> %19, <2 x float> %399) #12
  %411 = insertelement <2 x float> undef, float %410, i64 0
  %412 = extractelement <4 x float> %14, i64 3
  %413 = fmul fast float %403, %412
  %414 = extractelement <4 x float> %14, i64 2
  %415 = fmul fast float %406, %414
  %416 = fsub fast float %413, %415
  %417 = insertelement <2 x float> %411, float %416, i64 1
  %418 = tail call fast float @air.dot.v2f32(<2 x float> %409, <2 x float> %5) #12
  %419 = insertelement <2 x float> undef, float %418, i64 1
  %420 = tail call fast float @air.dot.v2f32(<2 x float> %417, <2 x float> %5) #12
  %421 = insertelement <2 x float> %419, float %420, i64 0
  %422 = fpext half %302 to float
  %423 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 1
  %424 = load float, ptr addrspace(2) %423, align 4, !tbaa !69
  %425 = fsub fast float %422, %424
  %426 = fptrunc float %425 to half
  %427 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 0
  %428 = load float, ptr addrspace(2) %427, align 4, !tbaa !70
  %429 = fptrunc float %428 to half
  %430 = fmul fast half %429, %426
  %431 = tail call fast half @air.saturate.f16(half %430) #12
  %432 = fsub fast half 0xH4000, %431
  %433 = fmul fast half %432, %431
  %434 = tail call fast half @air.sqrt.f16(half %433) #12
  %435 = tail call fast half @air.saturate.f16(half %434) #12
  %436 = fmul fast half %435, %375
  %437 = fsub fast half %375, %436
  %438 = fpext half %437 to float
  %439 = insertelement <2 x float> poison, float %438, i64 0
  %440 = shufflevector <2 x float> %439, <2 x float> poison, <2 x i32> zeroinitializer
  %441 = fmul fast <2 x float> %440, %421
  %442 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %373) #12
  %443 = tail call fast fastcc <4 x half> @_Z16aberrate_textureN5metal9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_bbDhDv2_Dh(ptr addrspace(1) %8, <2 x float> noundef %442, <2 x float> noundef %441, i1 noundef zeroext true, i1 noundef zeroext true, half noundef %368, <2 x half> noundef %29) #11
  br label %444

444:                                              ; preds = %396, %377
  %445 = phi <4 x half> [ %443, %396 ], [ %395, %377 ]
  %446 = extractelement <4 x half> %445, i64 3
  %447 = tail call fast half @air.fmax.f16(half %446, half 0xH068E) #12
  %448 = insertelement <3 x half> poison, half %447, i64 0
  %449 = shufflevector <3 x half> %448, <3 x half> poison, <3 x i32> zeroinitializer
  %450 = shufflevector <4 x half> %445, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %451 = fdiv fast <3 x half> %450, %449
  %452 = shufflevector <3 x half> %451, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %453 = insertelement <4 x half> %452, half 0xH3C00, i64 3
  %454 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 6
  %455 = load i8, ptr addrspace(2) %454, align 1, !tbaa !71, !range !44
  %456 = icmp eq i8 %455, 0
  br i1 %456, label %527, label %457

457:                                              ; preds = %444
  %458 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 57
  %459 = load half, ptr addrspace(2) %458, align 2, !tbaa !72
  %460 = fcmp fast olt half %459, 0xH4000
  %461 = fpext half %459 to float
  %462 = fmul fast float %461, 5.000000e-01
  %463 = fadd fast float %462, 1.000000e+00
  %464 = fptrunc float %463 to half
  %465 = select i1 %460, half %464, half %459
  %466 = tail call fast half @air.log2.f16(half %465) #12
  %467 = tail call fast half @air.fmax.f16(half 0xH0000, half %466) #12
  %468 = fpext half %467 to float
  %469 = insertelement <2 x half> poison, half %467, i64 0
  %470 = shufflevector <2 x half> %469, <2 x half> poison, <2 x i32> zeroinitializer
  %471 = fmul fast <2 x half> %470, %29
  %472 = extractelement <2 x half> %471, i64 0
  %473 = fpext half %472 to float
  %474 = insertelement <2 x float> undef, float %473, i64 0
  %475 = extractelement <2 x half> %471, i64 1
  %476 = fpext half %475 to float
  %477 = insertelement <2 x float> %474, float %476, i64 1
  %478 = fadd fast <2 x float> %477, %0
  %479 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %478, i1 true, <2 x i32> zeroinitializer, i1 true, float %468, float 0.000000e+00, i32 0) #17
  %480 = extractvalue { <4 x half>, i8 } %479, 0
  %481 = fneg fast half %472
  %482 = fpext half %481 to float
  %483 = insertelement <2 x float> undef, float %482, i64 0
  %484 = fneg fast half %475
  %485 = fpext half %484 to float
  %486 = insertelement <2 x float> %483, float %485, i64 1
  %487 = fadd fast <2 x float> %486, %0
  %488 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %487, i1 true, <2 x i32> zeroinitializer, i1 true, float %468, float 0.000000e+00, i32 0) #17
  %489 = extractvalue { <4 x half>, i8 } %488, 0
  %490 = fadd fast <4 x half> %489, %480
  %491 = fmul fast <4 x half> %490, splat (half 0xH3800)
  %492 = extractelement <4 x half> %491, i64 3
  %493 = tail call fast half @air.fmax.f16(half %492, half 0xH068E) #12
  %494 = insertelement <3 x half> poison, half %493, i64 0
  %495 = shufflevector <3 x half> %494, <3 x half> poison, <3 x i32> zeroinitializer
  %496 = shufflevector <4 x half> %491, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %497 = fdiv fast <3 x half> %496, %495
  %498 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %497) #12
  %499 = fcmp fast olt <3 x half> %498, splat (half 0xH068E)
  %500 = select fast <3 x i1> %499, <3 x half> zeroinitializer, <3 x half> %497
  %501 = tail call fast <3 x half> @air.fmin.v3f16(<3 x half> %451, <3 x half> %500) #12
  %502 = tail call fast <3 x half> @air.fmax.v3f16(<3 x half> %451, <3 x half> %500) #12
  %503 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 59
  %504 = load half, ptr addrspace(2) %503, align 2, !tbaa !73
  %505 = insertelement <3 x half> poison, half %504, i64 0
  %506 = shufflevector <3 x half> %505, <3 x half> poison, <3 x i32> zeroinitializer
  %507 = fmul fast <3 x half> %506, %501
  %508 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 58
  %509 = load half, ptr addrspace(2) %508, align 4, !tbaa !74
  %510 = insertelement <3 x half> poison, half %509, i64 0
  %511 = shufflevector <3 x half> %510, <3 x half> poison, <3 x i32> zeroinitializer
  %512 = fmul fast <3 x half> %511, %502
  %513 = fadd fast <3 x half> %512, %507
  %514 = fadd fast half %504, %509
  %515 = fsub fast half 0xH3C00, %514
  %516 = insertelement <3 x half> poison, half %515, i64 0
  %517 = shufflevector <3 x half> %516, <3 x half> poison, <3 x i32> zeroinitializer
  %518 = fmul fast <3 x half> %517, %451
  %519 = fadd fast <3 x half> %513, %518
  %520 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 60
  %521 = load half, ptr addrspace(2) %520, align 8, !tbaa !75
  %522 = insertelement <3 x half> poison, half %521, i64 0
  %523 = shufflevector <3 x half> %522, <3 x half> poison, <3 x i32> zeroinitializer
  %524 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %519, <3 x half> %500, <3 x half> %523) #12
  %525 = shufflevector <3 x half> %524, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %526 = insertelement <4 x half> %525, half 0xH3C00, i64 3
  br label %527

527:                                              ; preds = %457, %444
  %528 = phi <4 x half> [ %526, %457 ], [ %453, %444 ]
  %529 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 42
  %530 = load half, ptr addrspace(2) %529, align 16, !tbaa !76
  %531 = fcmp fast ogt half %530, 0xH0000
  br i1 %531, label %532, label %602

532:                                              ; preds = %527
  %533 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 4
  %534 = load float, ptr addrspace(2) %533, align 4, !tbaa !77
  %535 = fptrunc float %534 to half
  %536 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 3
  %537 = load float, ptr addrspace(2) %536, align 8, !tbaa !78
  %538 = fptrunc float %537 to half
  %539 = fmul fast half %535, %302
  %540 = tail call fast half @air.saturate.f16(half %539) #12
  %541 = fsub fast half 0xH4000, %540
  %542 = fmul fast half %541, %540
  %543 = tail call fast half @air.sqrt.f16(half %542) #12
  %544 = tail call fast half @air.saturate.f16(half %543) #12
  %545 = fmul fast half %544, %538
  %546 = fsub fast half %538, %545
  %547 = fadd fast half %546, %3
  %548 = fpext half %547 to float
  %549 = insertelement <3 x float> poison, float %548, i64 0
  %550 = shufflevector <3 x float> %549, <3 x float> poison, <3 x i32> zeroinitializer
  %551 = tail call fast <3 x float> @air.fma.v3f32(<3 x float> %550, <3 x float> %340, <3 x float> %342) #12
  %552 = tail call fast <3 x float> @air.fast_saturate.v3f32(<3 x float> %551) #12
  %553 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %552) #12
  %554 = fmul fast <3 x half> %553, %354
  %555 = extractelement <3 x half> %554, i64 0
  %556 = extractelement <3 x half> %554, i64 1
  %557 = extractelement <3 x half> %554, i64 2
  %558 = fadd fast half %555, %556
  %559 = fadd fast half %558, %557
  %560 = fsub fast half %357, %559
  %561 = fpext half %560 to float
  %562 = fmul fast float %365, %561
  %563 = fptrunc float %562 to half
  %564 = insertelement <2 x half> poison, half %546, i64 0
  %565 = shufflevector <2 x half> %564, <2 x half> poison, <2 x i32> zeroinitializer
  %566 = fmul fast <2 x half> %565, %22
  %567 = fadd fast <2 x half> %566, %369
  %568 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %567) #12
  %569 = fcmp fast olt half %563, 0xH4000
  %570 = fpext half %563 to float
  %571 = fmul fast float %570, 5.000000e-01
  %572 = fadd fast float %571, 1.000000e+00
  %573 = fptrunc float %572 to half
  %574 = select i1 %569, half %573, half %563
  %575 = tail call fast half @air.log2.f16(half %574) #12
  %576 = tail call fast half @air.fmax.f16(half 0xH0000, half %575) #12
  %577 = fpext half %576 to float
  %578 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %568, i1 true, <2 x i32> zeroinitializer, i1 true, float %577, float 0.000000e+00, i32 0) #17
  %579 = extractvalue { <4 x half>, i8 } %578, 0
  %580 = shufflevector <4 x half> %579, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %581 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %580) #12
  %582 = fcmp fast olt <3 x half> %581, splat (half 0xH068E)
  %583 = select fast <3 x i1> %582, <3 x half> zeroinitializer, <3 x half> %580
  %584 = shufflevector <3 x half> %583, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %585 = shufflevector <4 x half> %584, <4 x half> %579, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %586 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 5
  %587 = load float, ptr addrspace(2) %586, align 16, !tbaa !79
  %588 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 6
  %589 = load float, ptr addrspace(2) %588, align 4, !tbaa !80
  %590 = fpext half %3 to float
  %591 = fsub fast float %589, %587
  %592 = fdiv fast float 1.000000e+00, %591
  %593 = fneg fast float %587
  %594 = fdiv fast float %593, %591
  %595 = tail call fast float @air.fma.f32(float %590, float %592, float %594) #12
  %596 = tail call fast float @air.fast_saturate.f32(float %595) #12
  %597 = fptrunc float %596 to half
  %598 = fmul fast half %530, %597
  %599 = insertelement <4 x half> poison, half %598, i64 0
  %600 = shufflevector <4 x half> %599, <4 x half> poison, <4 x i32> zeroinitializer
  %601 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %528, <4 x half> %585, <4 x half> %600) #12
  br label %602

602:                                              ; preds = %532, %527
  %603 = phi <4 x half> [ %601, %532 ], [ %528, %527 ]
  %604 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 38
  %605 = load half, ptr addrspace(2) %604, align 2, !tbaa !81
  %606 = fcmp fast ogt half %605, 0xH0000
  br i1 %606, label %607, label %659

607:                                              ; preds = %602
  %608 = shufflevector <4 x half> %603, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %609 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 4
  %610 = load float, ptr addrspace(2) %609, align 4, !tbaa !82
  %611 = fcmp fast ogt float %610, 0.000000e+00
  br i1 %611, label %612, label %630

612:                                              ; preds = %607
  %613 = tail call fast half @air.dot.v3f16(<3 x half> <half 0xH32CE, half 0xH39B9, half 0xH2C9F>, <3 x half> %608) #12
  %614 = fptrunc float %610 to half
  %615 = fmul fast half %613, %614
  %616 = fsub fast half 0xH3C00, %615
  %617 = tail call fast half @air.saturate.f16(half %616) #12
  %618 = insertelement <3 x half> poison, half %617, i64 0
  %619 = shufflevector <3 x half> %618, <3 x half> poison, <3 x i32> zeroinitializer
  %620 = fmul fast <3 x half> %619, %608
  %621 = fsub fast half 0xH3C00, %617
  %622 = fmul fast half %621, 0xH34CD
  %623 = fadd fast half %622, 0xH3C00
  %624 = fmul fast half %617, %613
  %625 = insertelement <3 x half> poison, half %624, i64 0
  %626 = shufflevector <3 x half> %625, <3 x half> poison, <3 x i32> zeroinitializer
  %627 = insertelement <3 x half> poison, half %623, i64 0
  %628 = shufflevector <3 x half> %627, <3 x half> poison, <3 x i32> zeroinitializer
  %629 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %626, <3 x half> %620, <3 x half> %628) #12
  br label %630

630:                                              ; preds = %612, %607
  %631 = phi <3 x half> [ %629, %612 ], [ %608, %607 ]
  %632 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 16
  %633 = load <4 x half>, ptr addrspace(2) %632, align 16
  %634 = shufflevector <4 x half> %633, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %635 = tail call fast half @air.dot.v3f16(<3 x half> %631, <3 x half> %634) #12
  %636 = insertelement <3 x half> undef, half %635, i64 0
  %637 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 17
  %638 = load <4 x half>, ptr addrspace(2) %637, align 8
  %639 = shufflevector <4 x half> %638, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %640 = tail call fast half @air.dot.v3f16(<3 x half> %631, <3 x half> %639) #12
  %641 = insertelement <3 x half> %636, half %640, i64 1
  %642 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 18
  %643 = load <4 x half>, ptr addrspace(2) %642, align 16
  %644 = shufflevector <4 x half> %643, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %645 = tail call fast half @air.dot.v3f16(<3 x half> %631, <3 x half> %644) #12
  %646 = insertelement <3 x half> %641, half %645, i64 2
  %647 = extractelement <4 x half> %633, i64 3
  %648 = insertelement <3 x half> undef, half %647, i64 0
  %649 = extractelement <4 x half> %638, i64 3
  %650 = insertelement <3 x half> %648, half %649, i64 1
  %651 = extractelement <4 x half> %643, i64 3
  %652 = insertelement <3 x half> %650, half %651, i64 2
  %653 = fadd fast <3 x half> %646, %652
  %654 = insertelement <3 x half> poison, half %605, i64 0
  %655 = shufflevector <3 x half> %654, <3 x half> poison, <3 x i32> zeroinitializer
  %656 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %608, <3 x half> %653, <3 x half> %655) #12
  %657 = shufflevector <3 x half> %656, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %658 = shufflevector <4 x half> %657, <4 x half> %603, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %659

659:                                              ; preds = %630, %602
  %660 = phi <4 x half> [ %658, %630 ], [ %603, %602 ]
  %661 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 10
  %662 = load float, ptr addrspace(2) %661, align 4, !tbaa !83
  %663 = fptrunc float %662 to half
  %664 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 9
  %665 = load float, ptr addrspace(2) %664, align 16, !tbaa !84
  %666 = fptrunc float %665 to half
  %667 = fmul fast half %663, %302
  %668 = tail call fast half @air.saturate.f16(half %667) #12
  %669 = fsub fast half 0xH4000, %668
  %670 = fmul fast half %669, %668
  %671 = tail call fast half @air.sqrt.f16(half %670) #12
  %672 = tail call fast half @air.saturate.f16(half %671) #12
  %673 = fmul fast half %672, %666
  %674 = fsub fast half %666, %673
  %675 = insertelement <2 x half> poison, half %674, i64 0
  %676 = shufflevector <2 x half> %675, <2 x half> poison, <2 x i32> zeroinitializer
  %677 = fmul fast <2 x half> %676, %22
  %678 = fadd fast <2 x half> %677, %369
  %679 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %678) #12
  %680 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 8
  %681 = load float, ptr addrspace(2) %680, align 4, !tbaa !85
  %682 = fptrunc float %681 to half
  %683 = fcmp fast olt half %682, 0xH4000
  %684 = fpext half %682 to float
  %685 = fmul fast float %684, 5.000000e-01
  %686 = fadd fast float %685, 1.000000e+00
  %687 = fptrunc float %686 to half
  %688 = select i1 %683, half %687, half %682
  %689 = tail call fast half @air.log2.f16(half %688) #12
  %690 = tail call fast half @air.fmax.f16(half 0xH0000, half %689) #12
  %691 = fpext half %690 to float
  %692 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %679, i1 true, <2 x i32> zeroinitializer, i1 true, float %691, float 0.000000e+00, i32 0) #17
  %693 = extractvalue { <4 x half>, i8 } %692, 0
  %694 = extractelement <4 x half> %693, i64 3
  %695 = tail call fast half @air.fmax.f16(half %694, half 0xH068E) #12
  %696 = insertelement <3 x half> poison, half %695, i64 0
  %697 = shufflevector <3 x half> %696, <3 x half> poison, <3 x i32> zeroinitializer
  %698 = shufflevector <4 x half> %693, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %699 = fdiv fast <3 x half> %698, %697
  %700 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %699) #12
  %701 = fcmp fast olt <3 x half> %700, splat (half 0xH068E)
  %702 = select fast <3 x i1> %701, <3 x half> zeroinitializer, <3 x half> %699
  %703 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 19
  %704 = load <4 x half>, ptr addrspace(2) %703, align 8
  %705 = shufflevector <4 x half> %704, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %706 = tail call fast half @air.dot.v3f16(<3 x half> %702, <3 x half> %705) #12
  %707 = insertelement <3 x half> undef, half %706, i64 0
  %708 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 20
  %709 = load <4 x half>, ptr addrspace(2) %708, align 16
  %710 = shufflevector <4 x half> %709, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %711 = tail call fast half @air.dot.v3f16(<3 x half> %702, <3 x half> %710) #12
  %712 = insertelement <3 x half> %707, half %711, i64 1
  %713 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 21
  %714 = load <4 x half>, ptr addrspace(2) %713, align 8
  %715 = shufflevector <4 x half> %714, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %716 = tail call fast half @air.dot.v3f16(<3 x half> %702, <3 x half> %715) #12
  %717 = insertelement <3 x half> %712, half %716, i64 2
  %718 = extractelement <4 x half> %704, i64 3
  %719 = insertelement <3 x half> undef, half %718, i64 0
  %720 = extractelement <4 x half> %709, i64 3
  %721 = insertelement <3 x half> %719, half %720, i64 1
  %722 = extractelement <4 x half> %714, i64 3
  %723 = insertelement <3 x half> %721, half %722, i64 2
  %724 = fadd fast <3 x half> %717, %723
  %725 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 35
  %726 = load half, ptr addrspace(2) %725, align 16, !tbaa !86
  %727 = fpext half %726 to float
  %728 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 36
  %729 = load half, ptr addrspace(2) %728, align 2, !tbaa !87
  %730 = fpext half %729 to float
  %731 = fpext half %3 to float
  %732 = fsub fast float %730, %727
  %733 = fdiv fast float 1.000000e+00, %732
  %734 = fneg fast float %727
  %735 = fdiv fast float %734, %732
  %736 = tail call fast float @air.fma.f32(float %731, float %733, float %735) #12
  %737 = tail call fast float @air.fast_saturate.f32(float %736) #12
  %738 = fptrunc float %737 to half
  %739 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 37
  %740 = load half, ptr addrspace(2) %739, align 4, !tbaa !88
  %741 = shufflevector <4 x half> %660, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %742 = tail call fast half @air.dot.v3f16(<3 x half> %741, <3 x half> <half 0xH32CD, half 0xH39B9, half 0xH2C9D>) #12
  %743 = tail call fast half @air.saturate.f16(half %742) #12
  %744 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 39
  %745 = load <2 x half>, ptr addrspace(2) %744, align 8
  %746 = extractelement <2 x half> %745, i64 0
  %747 = fmul fast half %746, %743
  %748 = extractelement <2 x half> %745, i64 1
  %749 = fadd fast half %747, %748
  %750 = fmul fast half %749, %749
  %751 = fmul fast half %750, %738
  %752 = fmul fast half %751, %751
  %753 = fmul fast half %752, %740
  %754 = insertelement <3 x half> poison, half %753, i64 0
  %755 = shufflevector <3 x half> %754, <3 x half> poison, <3 x i32> zeroinitializer
  %756 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %741, <3 x half> %724, <3 x half> %755) #12
  %757 = shufflevector <3 x half> %756, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %758 = shufflevector <4 x half> %757, <4 x half> %660, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %759

759:                                              ; preds = %659, %298
  %760 = phi <4 x half> [ %758, %659 ], [ zeroinitializer, %298 ]
  %761 = insertelement <4 x half> poison, half %6, i64 0
  %762 = shufflevector <4 x half> %761, <4 x half> poison, <4 x i32> zeroinitializer
  %763 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %299, <4 x half> %760, <4 x half> %762) #12
  %764 = insertelement <4 x half> <half 0xH0000, half 0xH0000, half 0xH0000, half poison>, half %160, i64 3
  %765 = fsub fast half 0xH3C00, %160
  %766 = insertelement <4 x half> poison, half %765, i64 0
  %767 = shufflevector <4 x half> %766, <4 x half> poison, <4 x i32> zeroinitializer
  %768 = fmul fast <4 x half> %763, %767
  %769 = fadd fast <4 x half> %768, %764
  %770 = fcmp fast ogt half %111, 0xH068E
  br i1 %770, label %771, label %895

771:                                              ; preds = %759
  %772 = shufflevector <4 x half> %769, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %773 = extractelement <4 x half> %769, i64 3
  %774 = fpext half %773 to float
  %775 = fcmp fast olt half %773, 0xH3C00
  br i1 %775, label %776, label %866

776:                                              ; preds = %771
  %777 = tail call fast half @air.log2.f16(half 0xH3C00) #12
  %778 = tail call fast half @air.fmax.f16(half 0xH0000, half %777) #12
  %779 = fpext half %778 to float
  %780 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 true, float %779, float 0.000000e+00, i32 0) #17
  %781 = extractvalue { <4 x half>, i8 } %780, 0
  %782 = extractelement <4 x half> %781, i64 3
  %783 = tail call fast half @air.fmax.f16(half %782, half 0xH068E) #12
  %784 = insertelement <3 x half> poison, half %783, i64 0
  %785 = shufflevector <3 x half> %784, <3 x half> poison, <3 x i32> zeroinitializer
  %786 = shufflevector <4 x half> %781, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %787 = fdiv fast <3 x half> %786, %785
  %788 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %787) #12
  %789 = fcmp fast olt <3 x half> %788, splat (half 0xH068E)
  %790 = select fast <3 x i1> %789, <3 x half> zeroinitializer, <3 x half> %787
  %791 = shufflevector <3 x half> %790, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %792 = insertelement <4 x half> %791, half 0xH3C00, i64 3
  %793 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 38
  %794 = load half, ptr addrspace(2) %793, align 2, !tbaa !81
  %795 = fcmp fast ogt half %794, 0xH0000
  br i1 %795, label %796, label %859

796:                                              ; preds = %776
  %797 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 4
  %798 = load float, ptr addrspace(2) %797, align 4, !tbaa !82
  %799 = fcmp fast ogt float %798, 0.000000e+00
  br i1 %799, label %800, label %818

800:                                              ; preds = %796
  %801 = tail call fast half @air.dot.v3f16(<3 x half> <half 0xH32CE, half 0xH39B9, half 0xH2C9F>, <3 x half> %790) #12
  %802 = fptrunc float %798 to half
  %803 = fmul fast half %801, %802
  %804 = fsub fast half 0xH3C00, %803
  %805 = tail call fast half @air.saturate.f16(half %804) #12
  %806 = insertelement <3 x half> poison, half %805, i64 0
  %807 = shufflevector <3 x half> %806, <3 x half> poison, <3 x i32> zeroinitializer
  %808 = fmul fast <3 x half> %807, %790
  %809 = fsub fast half 0xH3C00, %805
  %810 = fmul fast half %809, 0xH34CD
  %811 = fadd fast half %810, 0xH3C00
  %812 = fmul fast half %805, %801
  %813 = insertelement <3 x half> poison, half %812, i64 0
  %814 = shufflevector <3 x half> %813, <3 x half> poison, <3 x i32> zeroinitializer
  %815 = insertelement <3 x half> poison, half %811, i64 0
  %816 = shufflevector <3 x half> %815, <3 x half> poison, <3 x i32> zeroinitializer
  %817 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %814, <3 x half> %808, <3 x half> %816) #12
  br label %818

818:                                              ; preds = %800, %796
  %819 = phi <3 x half> [ %817, %800 ], [ %790, %796 ]
  %820 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 16
  %821 = load <4 x half>, ptr addrspace(2) %820, align 16
  %822 = shufflevector <4 x half> %821, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %823 = tail call fast half @air.dot.v3f16(<3 x half> %819, <3 x half> %822) #12
  %824 = insertelement <3 x half> undef, half %823, i64 0
  %825 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 17
  %826 = load <4 x half>, ptr addrspace(2) %825, align 8
  %827 = shufflevector <4 x half> %826, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %828 = tail call fast half @air.dot.v3f16(<3 x half> %819, <3 x half> %827) #12
  %829 = insertelement <3 x half> %824, half %828, i64 1
  %830 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 18
  %831 = load <4 x half>, ptr addrspace(2) %830, align 16
  %832 = shufflevector <4 x half> %831, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %833 = tail call fast half @air.dot.v3f16(<3 x half> %819, <3 x half> %832) #12
  %834 = insertelement <3 x half> %829, half %833, i64 2
  %835 = extractelement <4 x half> %821, i64 3
  %836 = insertelement <3 x half> undef, half %835, i64 0
  %837 = extractelement <4 x half> %826, i64 3
  %838 = insertelement <3 x half> %836, half %837, i64 1
  %839 = extractelement <4 x half> %831, i64 3
  %840 = insertelement <3 x half> %838, half %839, i64 2
  %841 = fadd fast <3 x half> %834, %840
  %842 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 9
  %843 = load i8, ptr addrspace(2) %842, align 4, !tbaa !89, !range !44
  %844 = icmp eq i8 %843, 0
  br i1 %844, label %853, label %845

845:                                              ; preds = %818
  %846 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 56
  %847 = load half, ptr addrspace(2) %846, align 16, !tbaa !90
  %848 = fcmp fast olt half %847, 0xH0000
  br i1 %848, label %849, label %851

849:                                              ; preds = %845
  %850 = tail call fast <3 x half> @air.fmin.v3f16(<3 x half> %841, <3 x half> %790) #12
  br label %853

851:                                              ; preds = %845
  %852 = tail call fast <3 x half> @air.fmax.v3f16(<3 x half> %841, <3 x half> %790) #12
  br label %853

853:                                              ; preds = %851, %849, %818
  %854 = phi <3 x half> [ %841, %818 ], [ %850, %849 ], [ %852, %851 ]
  %855 = fmul fast half %794, %111
  %856 = insertelement <3 x half> poison, half %855, i64 0
  %857 = shufflevector <3 x half> %856, <3 x half> poison, <3 x i32> zeroinitializer
  %858 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %790, <3 x half> %854, <3 x half> %857) #12
  br label %859

859:                                              ; preds = %853, %776
  %860 = phi <3 x half> [ %858, %853 ], [ %790, %776 ]
  %861 = fsub fast half 0xH3C00, %773
  %862 = insertelement <3 x half> poison, half %861, i64 0
  %863 = shufflevector <3 x half> %862, <3 x half> poison, <3 x i32> zeroinitializer
  %864 = fmul fast <3 x half> %860, %863
  %865 = fadd fast <3 x half> %864, %772
  br label %866

866:                                              ; preds = %859, %771
  %867 = phi <4 x half> [ %792, %859 ], [ zeroinitializer, %771 ]
  %868 = phi <3 x half> [ %865, %859 ], [ %772, %771 ]
  %869 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 56
  %870 = load half, ptr addrspace(2) %869, align 16, !tbaa !90
  %871 = fmul fast half %870, %111
  %872 = insertelement <3 x half> poison, half %871, i64 0
  %873 = shufflevector <3 x half> %872, <3 x half> poison, <3 x i32> zeroinitializer
  %874 = tail call fast <3 x half> @air.fma.v3f16(<3 x half> splat (half 0xHC000), <3 x half> %868, <3 x half> splat (half 0xH4200)) #12
  %875 = tail call fast <3 x half> @air.fma.v3f16(<3 x half> %873, <3 x half> %874, <3 x half> splat (half 0xH3C00)) #12
  %876 = fmul fast <3 x half> %875, %868
  %877 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 8
  %878 = load i8, ptr addrspace(2) %877, align 1, !tbaa !91, !range !44
  %879 = zext i8 %878 to i32
  %880 = tail call fast half @air.convert.f.f16.s.i32(i32 %879) #12
  %881 = fmul fast half %880, %111
  %882 = fpext half %881 to float
  %883 = fsub fast float 1.000000e+00, %774
  %884 = fmul fast float %883, %882
  %885 = fadd fast float %884, %774
  %886 = fptrunc float %885 to half
  %887 = shufflevector <4 x half> %867, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %888 = fsub fast half 0xH3C00, %886
  %889 = insertelement <3 x half> poison, half %888, i64 0
  %890 = shufflevector <3 x half> %889, <3 x half> poison, <3 x i32> zeroinitializer
  %891 = fmul fast <3 x half> %890, %887
  %892 = fsub fast <3 x half> %876, %891
  %893 = shufflevector <3 x half> %892, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %894 = insertelement <4 x half> %893, half %886, i64 3
  br label %895

895:                                              ; preds = %866, %759
  %896 = phi <4 x half> [ %894, %866 ], [ %769, %759 ]
  %897 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 43
  %898 = load half, ptr addrspace(2) %897, align 2, !tbaa !92
  %899 = fcmp fast ogt half %898, 0xH0000
  br i1 %899, label %900, label %931

900:                                              ; preds = %895
  %901 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 44
  %902 = load half, ptr addrspace(2) %901, align 4, !tbaa !93
  %903 = fsub fast half %3, %902
  %904 = getelementptr inbounds %struct.GlassBackgroundUniforms.694, ptr addrspace(2) %9, i64 0, i32 45
  %905 = load half, ptr addrspace(2) %904, align 2, !tbaa !94
  %906 = fmul fast half %903, %905
  %907 = tail call fast half @air.saturate.f16(half %906) #12
  %908 = fsub fast half 0xH3C00, %907
  %909 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 2
  %910 = load float, ptr addrspace(2) %909, align 4, !tbaa !95
  %911 = fptrunc float %910 to half
  %912 = extractelement <4 x half> %896, i64 3
  %913 = tail call fast half @air.fmax.f16(half %912, half 0xH068E) #12
  %914 = insertelement <3 x half> poison, half %913, i64 0
  %915 = shufflevector <3 x half> %914, <3 x half> poison, <3 x i32> zeroinitializer
  %916 = shufflevector <4 x half> %896, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %917 = insertelement <3 x half> poison, half %911, i64 0
  %918 = shufflevector <3 x half> %917, <3 x half> poison, <3 x i32> zeroinitializer
  %919 = fmul fast <3 x half> %918, %916
  %920 = tail call fast half @air.saturate.f16(half %912) #12
  %921 = insertelement <3 x half> poison, half %920, i64 0
  %922 = shufflevector <3 x half> %921, <3 x half> poison, <3 x i32> zeroinitializer
  %923 = fmul fast <3 x half> %919, %922
  %924 = fdiv fast <3 x half> %923, %915
  %925 = shufflevector <3 x half> %924, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %926 = insertelement <4 x half> %925, half %920, i64 3
  %927 = fmul fast half %908, %898
  %928 = insertelement <4 x half> poison, half %927, i64 0
  %929 = shufflevector <4 x half> %928, <4 x half> poison, <4 x i32> zeroinitializer
  %930 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %896, <4 x half> %926, <4 x half> %929) #12
  br label %931

931:                                              ; preds = %900, %895
  %932 = phi <4 x half> [ %930, %900 ], [ %896, %895 ]
  %933 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 3
  %934 = load float, ptr addrspace(2) %933, align 4, !tbaa !96
  %935 = fcmp fast ogt float %934, 0.000000e+00
  br i1 %935, label %936, label %985

936:                                              ; preds = %931
  %937 = getelementptr inbounds %struct.GlassBackgroundUniformsExt.37.696, ptr addrspace(2) %10, i64 0, i32 5
  %938 = load i8, ptr addrspace(2) %937, align 4, !tbaa !97, !range !44
  %939 = icmp eq i8 %938, 0
  br i1 %939, label %970, label %940

940:                                              ; preds = %936
  %941 = fptrunc float %934 to half
  %942 = shufflevector <4 x half> %932, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %943 = extractelement <4 x half> %932, i64 3
  %944 = tail call fast half @air.fmax.f16(half %943, half 0xH068E) #12
  %945 = insertelement <3 x half> poison, half %944, i64 0
  %946 = shufflevector <3 x half> %945, <3 x half> poison, <3 x i32> zeroinitializer
  %947 = fdiv fast <3 x half> %942, %946
  %948 = shufflevector <3 x half> %947, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %949 = shufflevector <4 x half> %948, <4 x half> %932, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %950 = extractelement <3 x half> %947, i64 0
  %951 = extractelement <3 x half> %947, i64 1
  %952 = tail call fast half @air.fmax.f16(half %950, half %951) #12
  %953 = extractelement <3 x half> %947, i64 2
  %954 = tail call fast half @air.fmax.f16(half %952, half %953) #12
  %955 = fcmp fast ogt half %954, %941
  br i1 %955, label %956, label %963

956:                                              ; preds = %940
  %957 = fdiv fast half %941, %954
  %958 = insertelement <3 x half> poison, half %957, i64 0
  %959 = shufflevector <3 x half> %958, <3 x half> poison, <3 x i32> zeroinitializer
  %960 = fmul fast <3 x half> %959, %947
  %961 = shufflevector <3 x half> %960, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %962 = shufflevector <4 x half> %961, <4 x half> %949, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %963

963:                                              ; preds = %956, %940
  %964 = phi <4 x half> [ %962, %956 ], [ %949, %940 ]
  %965 = shufflevector <4 x half> %932, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %966 = shufflevector <4 x half> %964, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %967 = fmul fast <3 x half> %966, %965
  %968 = shufflevector <3 x half> %967, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %969 = shufflevector <4 x half> %968, <4 x half> %964, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %985

970:                                              ; preds = %936
  %971 = extractelement <4 x half> %932, i64 3
  %972 = tail call fast half @air.fmax.f16(half %971, half 0xH068E) #12
  %973 = insertelement <3 x half> poison, half %972, i64 0
  %974 = shufflevector <3 x half> %973, <3 x half> poison, <3 x i32> zeroinitializer
  %975 = shufflevector <4 x half> %932, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %976 = fdiv fast <3 x half> %975, %974
  %977 = fptrunc float %934 to half
  %978 = insertelement <3 x half> poison, half %977, i64 0
  %979 = shufflevector <3 x half> %978, <3 x half> poison, <3 x i32> zeroinitializer
  %980 = tail call fast <3 x half> @air.clamp.v3f16(<3 x half> %976, <3 x half> splat (half 0xHBA00), <3 x half> %979) #12
  %981 = shufflevector <4 x half> %932, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %982 = fmul fast <3 x half> %980, %981
  %983 = shufflevector <3 x half> %982, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %984 = shufflevector <4 x half> %983, <4 x half> %932, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %985

985:                                              ; preds = %970, %963, %931
  %986 = phi <4 x half> [ %969, %963 ], [ %984, %970 ], [ %932, %931 ]
  %987 = load half, ptr addrspace(2) %11, align 2, !tbaa !98
  %988 = insertelement <3 x half> poison, half %987, i64 0
  %989 = shufflevector <3 x half> %988, <3 x half> poison, <3 x i32> zeroinitializer
  %990 = shufflevector <4 x half> %986, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %991 = fmul fast <3 x half> %989, %990
  %992 = shufflevector <3 x half> %991, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %993 = shufflevector <4 x half> %992, <4 x half> %986, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x half> %993
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.clamp.v3f16(<3 x half>, <3 x half>, <3 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.mix.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.convert.f.f16.s.i32(i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fma.v3f16(<3 x half>, <3 x half>, <3 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.mix.v3f16(<3 x half>, <3 x half>, <3 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fmax.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fmin.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fabs.v3f16(<3 x half>) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.log2.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fma.f32(float, float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sqrt.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_saturate.v3f32(<3 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fma.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #3

; Function Attrs: convergent nofree nounwind memory(read)
define internal fastcc <4 x half> @_Z16aberrate_textureN5metal9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEDv2_fS4_bbDhDv2_Dh(ptr addrspace(1) %0, <2 x float> noundef %1, <2 x float> noundef %2, i1 noundef zeroext %3, i1 noundef zeroext %4, half noundef %5, <2 x half> noundef %6) unnamed_addr #5 {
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
  %23 = tail call fast half @air.log2.f16(half %13) #12
  %24 = tail call fast half @air.fmax.f16(half 0xH0000, half %23) #12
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
  %36 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %35, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #17
  %37 = extractvalue { <4 x half>, i8 } %36, 0
  %38 = fneg fast half %32
  %39 = fpext half %38 to float
  %40 = insertelement <2 x float> %31, float %39, i64 1
  %41 = fadd fast <2 x float> %40, %21
  %42 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #17
  %43 = extractvalue { <4 x half>, i8 } %42, 0
  %44 = fadd fast <4 x half> %43, %37
  %45 = fneg fast half %29
  %46 = fpext half %45 to float
  %47 = insertelement <2 x float> undef, float %46, i64 0
  %48 = insertelement <2 x float> %47, float %33, i64 1
  %49 = fadd fast <2 x float> %48, %21
  %50 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %49, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #17
  %51 = extractvalue { <4 x half>, i8 } %50, 0
  %52 = fadd fast <4 x half> %44, %51
  %53 = insertelement <2 x float> %47, float %39, i64 1
  %54 = fadd fast <2 x float> %53, %21
  %55 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %54, i1 true, <2 x i32> zeroinitializer, i1 true, float %25, float 0.000000e+00, i32 0) #17
  %56 = extractvalue { <4 x half>, i8 } %55, 0
  %57 = fadd fast <4 x half> %52, %56
  %58 = fmul fast <4 x half> %57, splat (half 0xH3400)
  %59 = shufflevector <4 x half> %58, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %60 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %59) #12
  %61 = fcmp fast olt <3 x half> %60, splat (half 0xH068E)
  %62 = select fast <3 x i1> %61, <3 x half> <half 0xH0000, half 0xH0000, half poison>, <3 x half> %59
  %63 = shufflevector <3 x half> %62, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %64 = shufflevector <4 x half> %63, <4 x half> %58, <4 x i32> <i32 0, i32 1, i32 poison, i32 7>
  %65 = shufflevector <4 x half> %64, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 3>
  br label %70

66:                                               ; preds = %14
  %67 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %21, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #17
  %68 = extractvalue { <4 x half>, i8 } %67, 0
  %69 = shufflevector <4 x half> %68, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 3>
  br label %70

70:                                               ; preds = %66, %22
  %71 = phi <3 x half> [ %65, %22 ], [ %69, %66 ]
  %72 = extractelement <3 x half> %71, i64 2
  %73 = tail call fast half @air.fmax.f16(half %72, half 0xH068E) #12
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
  br i1 %100, label %116, label %14, !llvm.loop !99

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
  %125 = tail call fast half @air.log2.f16(half %13) #12
  %126 = tail call fast half @air.fmax.f16(half 0xH0000, half %125) #12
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
  %138 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %137, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #17
  %139 = extractvalue { <4 x half>, i8 } %138, 0
  %140 = fneg fast half %134
  %141 = fpext half %140 to float
  %142 = insertelement <2 x float> %133, float %141, i64 1
  %143 = fadd fast <2 x float> %142, %123
  %144 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %143, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #17
  %145 = extractvalue { <4 x half>, i8 } %144, 0
  %146 = fadd fast <4 x half> %145, %139
  %147 = fneg fast half %131
  %148 = fpext half %147 to float
  %149 = insertelement <2 x float> undef, float %148, i64 0
  %150 = insertelement <2 x float> %149, float %135, i64 1
  %151 = fadd fast <2 x float> %150, %123
  %152 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %151, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #17
  %153 = extractvalue { <4 x half>, i8 } %152, 0
  %154 = fadd fast <4 x half> %146, %153
  %155 = insertelement <2 x float> %149, float %141, i64 1
  %156 = fadd fast <2 x float> %155, %123
  %157 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %156, i1 true, <2 x i32> zeroinitializer, i1 true, float %127, float 0.000000e+00, i32 0) #17
  %158 = extractvalue { <4 x half>, i8 } %157, 0
  %159 = fadd fast <4 x half> %154, %158
  %160 = fmul fast <4 x half> %159, splat (half 0xH3400)
  %161 = shufflevector <4 x half> %160, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %162 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %161) #12
  %163 = fcmp fast olt <3 x half> %162, splat (half 0xH068E)
  %164 = select fast <3 x i1> %163, <3 x half> <half poison, half 0xH0000, half 0xH0000>, <3 x half> %161
  %165 = shufflevector <3 x half> %164, <3 x half> poison, <4 x i32> <i32 poison, i32 1, i32 2, i32 poison>
  %166 = shufflevector <4 x half> %165, <4 x half> %160, <4 x i32> <i32 poison, i32 1, i32 2, i32 7>
  %167 = shufflevector <4 x half> %166, <4 x half> poison, <3 x i32> <i32 1, i32 2, i32 3>
  br label %172

168:                                              ; preds = %116
  %169 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %123, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #17
  %170 = extractvalue { <4 x half>, i8 } %169, 0
  %171 = shufflevector <4 x half> %170, <4 x half> poison, <3 x i32> <i32 1, i32 2, i32 3>
  br label %172

172:                                              ; preds = %168, %124
  %173 = phi <3 x half> [ %167, %124 ], [ %171, %168 ]
  %174 = extractelement <3 x half> %173, i64 2
  %175 = tail call fast half @air.fmax.f16(half %174, half 0xH068E) #12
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
  br i1 %202, label %101, label %116, !llvm.loop !101
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.convert.u.i1.f.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nounwind willreturn
declare void @air.discard_fragment() local_unnamed_addr #6

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fma.f16(half, half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.fmax.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.saturate.v2f16(<2 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.convert.u.i1.f.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.convert.f.f16.u.i32(i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind
define internal fastcc <4 x half> @_Z21compute_sdf_with_modeDv2_fiRU11MTLconstantK19SdfFragmentUniformsDh(<2 x float> noundef %0, i32 noundef %1, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(48) %2, half %3) unnamed_addr #8 {
  %5 = icmp slt i32 %1, 4
  br i1 %5, label %6, label %77

6:                                                ; preds = %4
  %7 = getelementptr inbounds %struct.SdfFragmentUniforms.15.693, ptr addrspace(2) %2, i64 0, i32 0
  %8 = load <4 x float>, ptr addrspace(2) %7, align 16, !tbaa !31
  %9 = getelementptr inbounds %struct.SdfFragmentUniforms.15.693, ptr addrspace(2) %2, i64 0, i32 1
  %10 = load <4 x float>, ptr addrspace(2) %9, align 16, !tbaa !31
  %11 = shufflevector <4 x float> %8, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %12 = tail call fast <2 x float> @air.fast_fabs.v2f32(<2 x float> %0) #12
  %13 = fsub fast <2 x float> %12, %11
  %14 = extractelement <2 x float> %13, i64 0
  %15 = fptrunc float %14 to half
  %16 = extractelement <2 x float> %13, i64 1
  %17 = fptrunc float %16 to half
  %18 = extractelement <2 x float> %0, i64 0
  %19 = fcmp fast oge float %18, 0.000000e+00
  %20 = select fast i1 %19, float 1.000000e+00, float -1.000000e+00
  %21 = fptrunc float %20 to half
  %22 = extractelement <2 x float> %0, i64 1
  %23 = fcmp fast oge float %22, 0.000000e+00
  %24 = select fast i1 %23, float 1.000000e+00, float -1.000000e+00
  %25 = fptrunc float %24 to half
  %26 = insertelement <2 x half> undef, half %21, i64 0
  %27 = insertelement <2 x half> %26, half %25, i64 1
  %28 = fcmp fast ogt half %15, %17
  %29 = select fast i1 %28, <2 x half> <half 0xH3C00, half 0xH0000>, <2 x half> <half 0xH0000, half 0xH3C00>
  %30 = tail call fast half @air.fmax.f16(half %15, half %17) #12
  %31 = extractelement <4 x float> %8, i64 3
  %32 = fptrunc float %31 to half
  %33 = fmul fast <2 x half> %29, %27
  %34 = extractelement <4 x float> %8, i64 0
  %35 = extractelement <4 x float> %8, i64 1
  %36 = fmul fast float %34, %22
  %37 = fdiv fast float %36, %35
  %38 = insertelement <2 x float> %0, float %37, i64 1
  %39 = tail call fast float @air.dot.v2f32(<2 x float> %38, <2 x float> %38) #12
  %40 = tail call fast float @air.fast_rsqrt.f32(float %39) #12
  %41 = insertelement <2 x float> poison, float %40, i64 0
  %42 = shufflevector <2 x float> %41, <2 x float> poison, <2 x i32> zeroinitializer
  %43 = fmul fast <2 x float> %42, %38
  %44 = extractelement <2 x float> %43, i64 0
  %45 = fptrunc float %44 to half
  %46 = insertelement <2 x half> undef, half %45, i64 0
  %47 = extractelement <2 x float> %43, i64 1
  %48 = fptrunc float %47 to half
  %49 = insertelement <2 x half> %46, half %48, i64 1
  %50 = insertelement <2 x half> poison, half %32, i64 0
  %51 = shufflevector <2 x half> %50, <2 x half> poison, <2 x i32> zeroinitializer
  %52 = tail call fast <2 x half> @air.mix.v2f16(<2 x half> %33, <2 x half> %49, <2 x half> %51) #12
  %53 = tail call fast half @air.dot.v2f16(<2 x half> %52, <2 x half> %52) #12
  %54 = tail call fast half @air.rsqrt.f16(half %53) #12
  %55 = insertelement <2 x half> poison, half %54, i64 0
  %56 = shufflevector <2 x half> %55, <2 x half> poison, <2 x i32> zeroinitializer
  %57 = fmul fast <2 x half> %56, %52
  %58 = extractelement <2 x half> %57, i64 0
  %59 = fpext half %58 to float
  %60 = extractelement <4 x float> %10, i64 0
  %61 = fmul fast float %60, %59
  %62 = extractelement <2 x half> %57, i64 1
  %63 = fpext half %62 to float
  %64 = extractelement <4 x float> %10, i64 1
  %65 = fmul fast float %64, %63
  %66 = fadd fast float %61, %65
  %67 = fptrunc float %66 to half
  %68 = extractelement <4 x float> %10, i64 2
  %69 = fmul fast float %68, %59
  %70 = extractelement <4 x float> %10, i64 3
  %71 = fmul fast float %70, %63
  %72 = fadd fast float %69, %71
  %73 = fptrunc float %72 to half
  %74 = insertelement <4 x half> <half poison, half poison, half poison, half 0xH3C00>, half %30, i64 0
  %75 = insertelement <4 x half> %74, half %67, i64 1
  %76 = insertelement <4 x half> %75, half %73, i64 2
  br label %251

77:                                               ; preds = %4
  %78 = icmp eq i32 %1, 4
  %79 = getelementptr inbounds %struct.SdfFragmentUniforms.15.693, ptr addrspace(2) %2, i64 0, i32 0
  %80 = load <4 x float>, ptr addrspace(2) %79, align 16, !tbaa !31
  %81 = getelementptr inbounds %struct.SdfFragmentUniforms.15.693, ptr addrspace(2) %2, i64 0, i32 1
  %82 = load <4 x float>, ptr addrspace(2) %81, align 16, !tbaa !31
  %83 = getelementptr inbounds %struct.SdfFragmentUniforms.15.693, ptr addrspace(2) %2, i64 0, i32 2
  %84 = load <4 x float>, ptr addrspace(2) %83, align 16, !tbaa !31
  %85 = shufflevector <4 x float> %80, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  br i1 %78, label %86, label %149

86:                                               ; preds = %77
  %87 = extractelement <4 x float> %80, i64 3
  %88 = tail call fast <2 x float> @air.fast_fabs.v2f32(<2 x float> %0) #12
  %89 = extractelement <4 x float> %84, i64 2
  %90 = shufflevector <4 x float> %84, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %91 = tail call fast fastcc <3 x half> @_ZN2CA3OGL5Metal12ShaderUtils_IDhE15supercircle_sdfEDv2_fS4_fS4_(<2 x float> noundef %88, <2 x float> noundef %85, float noundef %89, <2 x float> noundef %90) #18
  %92 = extractelement <2 x float> %0, i64 0
  %93 = fcmp fast oge float %92, 0.000000e+00
  %94 = select fast i1 %93, float 1.000000e+00, float -1.000000e+00
  %95 = fptrunc float %94 to half
  %96 = extractelement <2 x float> %0, i64 1
  %97 = fcmp fast oge float %96, 0.000000e+00
  %98 = select fast i1 %97, float 1.000000e+00, float -1.000000e+00
  %99 = fptrunc float %98 to half
  %100 = insertelement <2 x half> undef, half %95, i64 0
  %101 = insertelement <2 x half> %100, half %99, i64 1
  %102 = shufflevector <3 x half> %91, <3 x half> poison, <2 x i32> <i32 1, i32 2>
  %103 = fmul fast <2 x half> %102, %101
  %104 = extractelement <3 x half> %91, i64 0
  %105 = extractelement <4 x float> %80, i64 0
  %106 = extractelement <4 x float> %80, i64 1
  %107 = fmul fast float %105, %96
  %108 = fdiv fast float %107, %106
  %109 = insertelement <2 x float> %0, float %108, i64 1
  %110 = tail call fast float @air.dot.v2f32(<2 x float> %109, <2 x float> %109) #12
  %111 = tail call fast float @air.fast_rsqrt.f32(float %110) #12
  %112 = insertelement <2 x float> poison, float %111, i64 0
  %113 = shufflevector <2 x float> %112, <2 x float> poison, <2 x i32> zeroinitializer
  %114 = fmul fast <2 x float> %113, %109
  %115 = extractelement <2 x float> %114, i64 0
  %116 = fptrunc float %115 to half
  %117 = insertelement <2 x half> undef, half %116, i64 0
  %118 = extractelement <2 x float> %114, i64 1
  %119 = fptrunc float %118 to half
  %120 = insertelement <2 x half> %117, half %119, i64 1
  %121 = fptrunc float %87 to half
  %122 = insertelement <2 x half> poison, half %121, i64 0
  %123 = shufflevector <2 x half> %122, <2 x half> poison, <2 x i32> zeroinitializer
  %124 = tail call fast <2 x half> @air.mix.v2f16(<2 x half> %103, <2 x half> %120, <2 x half> %123) #12
  %125 = tail call fast half @air.dot.v2f16(<2 x half> %124, <2 x half> %124) #12
  %126 = tail call fast half @air.rsqrt.f16(half %125) #12
  %127 = insertelement <2 x half> poison, half %126, i64 0
  %128 = shufflevector <2 x half> %127, <2 x half> poison, <2 x i32> zeroinitializer
  %129 = fmul fast <2 x half> %128, %124
  %130 = extractelement <2 x half> %129, i64 0
  %131 = fpext half %130 to float
  %132 = extractelement <4 x float> %82, i64 0
  %133 = fmul fast float %132, %131
  %134 = extractelement <2 x half> %129, i64 1
  %135 = fpext half %134 to float
  %136 = extractelement <4 x float> %82, i64 1
  %137 = fmul fast float %136, %135
  %138 = fadd fast float %133, %137
  %139 = fptrunc float %138 to half
  %140 = extractelement <4 x float> %82, i64 2
  %141 = fmul fast float %140, %131
  %142 = extractelement <4 x float> %82, i64 3
  %143 = fmul fast float %142, %135
  %144 = fadd fast float %141, %143
  %145 = fptrunc float %144 to half
  %146 = insertelement <4 x half> <half poison, half poison, half poison, half 0xH3C00>, half %104, i64 0
  %147 = insertelement <4 x half> %146, half %139, i64 1
  %148 = insertelement <4 x half> %147, half %145, i64 2
  br label %251

149:                                              ; preds = %77
  %150 = extractelement <4 x float> %84, i64 0
  %151 = extractelement <4 x float> %84, i64 3
  %152 = extractelement <4 x float> %84, i64 1
  %153 = shufflevector <4 x float> %84, <4 x float> undef, <4 x i32> <i32 0, i32 0, i32 3, i32 1>
  %154 = extractelement <4 x float> %84, i64 2
  %155 = shufflevector <4 x float> %84, <4 x float> undef, <4 x i32> <i32 1, i32 3, i32 2, i32 2>
  %156 = shufflevector <4 x float> %80, <4 x float> poison, <4 x i32> <i32 0, i32 1, i32 0, i32 1>
  %157 = fadd fast <4 x float> %153, %155
  %158 = fmul fast <4 x float> %157, splat (float 5.000000e-01)
  %159 = fdiv fast <4 x float> %156, %158
  %160 = fsub fast <4 x float> splat (float 0xBFF8756960000000), %159
  %161 = fmul fast <4 x float> %160, splat (float 0xBFFE43D180000000)
  %162 = tail call fast <4 x float> @air.fast_saturate.v4f32(<4 x float> %161) #12
  %163 = fcmp fast olt <4 x float> %158, zeroinitializer
  %164 = select reassoc nsz arcp contract afn <4 x i1> %163, <4 x float> %162, <4 x float> splat (float 1.000000e+00)
  %165 = extractelement <2 x float> %0, i64 0
  %166 = extractelement <2 x float> %0, i64 1
  %167 = shufflevector <2 x float> %0, <2 x float> undef, <2 x i32> <i32 0, i32 poison>
  %168 = shufflevector <4 x float> %164, <4 x float> poison, <2 x i32> <i32 0, i32 3>
  %169 = tail call fast fastcc <3 x half> @_ZN2CA3OGL5Metal12ShaderUtils_IDhE15supercircle_sdfEDv2_fS4_fS4_(<2 x float> noundef %0, <2 x float> noundef %85, float noundef %152, <2 x float> noundef %168) #18
  %170 = fneg fast float %165
  %171 = insertelement <2 x float> undef, float %170, i64 0
  %172 = insertelement <2 x float> %0, float %170, i64 0
  %173 = shufflevector <4 x float> %164, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %174 = tail call fast fastcc <3 x half> @_ZN2CA3OGL5Metal12ShaderUtils_IDhE15supercircle_sdfEDv2_fS4_fS4_(<2 x float> noundef %172, <2 x float> noundef %85, float noundef %150, <2 x float> noundef %173) #18
  %175 = extractelement <3 x half> %174, i64 0
  %176 = extractelement <3 x half> %169, i64 0
  %177 = fcmp fast ogt half %175, %176
  %178 = extractelement <3 x half> %174, i64 1
  %179 = fneg fast half %178
  %180 = insertelement <3 x half> %174, half %179, i64 1
  %181 = select i1 %177, <3 x half> %180, <3 x half> %169
  %182 = fneg fast float %166
  %183 = insertelement <2 x float> %167, float %182, i64 1
  %184 = shufflevector <4 x float> %164, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %185 = tail call fast fastcc <3 x half> @_ZN2CA3OGL5Metal12ShaderUtils_IDhE15supercircle_sdfEDv2_fS4_fS4_(<2 x float> noundef %183, <2 x float> noundef %85, float noundef %154, <2 x float> noundef %184) #18
  %186 = extractelement <3 x half> %185, i64 0
  %187 = extractelement <3 x half> %181, i64 0
  %188 = fcmp fast ogt half %186, %187
  %189 = extractelement <3 x half> %185, i64 2
  %190 = fneg fast half %189
  %191 = insertelement <3 x half> %185, half %190, i64 2
  %192 = select i1 %188, <3 x half> %191, <3 x half> %181
  %193 = insertelement <2 x float> %171, float %182, i64 1
  %194 = shufflevector <4 x float> %164, <4 x float> poison, <2 x i32> <i32 2, i32 1>
  %195 = tail call fast fastcc <3 x half> @_ZN2CA3OGL5Metal12ShaderUtils_IDhE15supercircle_sdfEDv2_fS4_fS4_(<2 x float> noundef %193, <2 x float> noundef %85, float noundef %151, <2 x float> noundef %194) #18
  %196 = extractelement <3 x half> %195, i64 0
  %197 = extractelement <3 x half> %192, i64 0
  %198 = fcmp fast ogt half %196, %197
  %199 = shufflevector <3 x half> %195, <3 x half> poison, <2 x i32> <i32 1, i32 2>
  %200 = fneg fast <2 x half> %199
  %201 = shufflevector <2 x half> %200, <2 x half> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %202 = shufflevector <3 x half> %195, <3 x half> %201, <3 x i32> <i32 0, i32 3, i32 4>
  %203 = select i1 %198, <3 x half> %202, <3 x half> %192
  %204 = extractelement <4 x float> %80, i64 3
  %205 = extractelement <3 x half> %203, i64 0
  %206 = shufflevector <3 x half> %203, <3 x half> poison, <2 x i32> <i32 1, i32 2>
  %207 = extractelement <4 x float> %80, i64 0
  %208 = extractelement <4 x float> %80, i64 1
  %209 = fmul fast float %207, %166
  %210 = fdiv fast float %209, %208
  %211 = insertelement <2 x float> %167, float %210, i64 1
  %212 = tail call fast float @air.dot.v2f32(<2 x float> %211, <2 x float> %211) #12
  %213 = tail call fast float @air.fast_rsqrt.f32(float %212) #12
  %214 = insertelement <2 x float> poison, float %213, i64 0
  %215 = shufflevector <2 x float> %214, <2 x float> poison, <2 x i32> zeroinitializer
  %216 = fmul fast <2 x float> %215, %211
  %217 = extractelement <2 x float> %216, i64 0
  %218 = fptrunc float %217 to half
  %219 = insertelement <2 x half> undef, half %218, i64 0
  %220 = extractelement <2 x float> %216, i64 1
  %221 = fptrunc float %220 to half
  %222 = insertelement <2 x half> %219, half %221, i64 1
  %223 = fptrunc float %204 to half
  %224 = insertelement <2 x half> poison, half %223, i64 0
  %225 = shufflevector <2 x half> %224, <2 x half> poison, <2 x i32> zeroinitializer
  %226 = tail call fast <2 x half> @air.mix.v2f16(<2 x half> %206, <2 x half> %222, <2 x half> %225) #12
  %227 = tail call fast half @air.dot.v2f16(<2 x half> %226, <2 x half> %226) #12
  %228 = tail call fast half @air.rsqrt.f16(half %227) #12
  %229 = insertelement <2 x half> poison, half %228, i64 0
  %230 = shufflevector <2 x half> %229, <2 x half> poison, <2 x i32> zeroinitializer
  %231 = fmul fast <2 x half> %230, %226
  %232 = extractelement <2 x half> %231, i64 0
  %233 = fpext half %232 to float
  %234 = extractelement <4 x float> %82, i64 0
  %235 = fmul fast float %234, %233
  %236 = extractelement <2 x half> %231, i64 1
  %237 = fpext half %236 to float
  %238 = extractelement <4 x float> %82, i64 1
  %239 = fmul fast float %238, %237
  %240 = fadd fast float %235, %239
  %241 = fptrunc float %240 to half
  %242 = extractelement <4 x float> %82, i64 2
  %243 = fmul fast float %242, %233
  %244 = extractelement <4 x float> %82, i64 3
  %245 = fmul fast float %244, %237
  %246 = fadd fast float %243, %245
  %247 = fptrunc float %246 to half
  %248 = insertelement <4 x half> <half poison, half poison, half poison, half 0xH3C00>, half %205, i64 0
  %249 = insertelement <4 x half> %248, half %241, i64 1
  %250 = insertelement <4 x half> %249, half %247, i64 2
  br label %251

251:                                              ; preds = %149, %86, %6
  %252 = phi <4 x half> [ %76, %6 ], [ %148, %86 ], [ %250, %149 ]
  ret <4 x half> %252
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.rsqrt.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.mix.v2f16(<2 x half>, <2 x half>, <2 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_rsqrt.f32(float) local_unnamed_addr #3

; Function Attrs: inlinehint mustprogress nounwind
define internal fastcc <3 x half> @_ZN2CA3OGL5Metal12ShaderUtils_IDhE15supercircle_sdfEDv2_fS4_fS4_(<2 x float> noundef %0, <2 x float> noundef %1, float noundef %2, <2 x float> noundef %3) unnamed_addr #9 align 2 {
  %5 = tail call fast float @air.fast_fabs.f32(float %2) #12
  %6 = fmul fast float %5, 0x3FF8756960000000
  %7 = extractelement <2 x float> %3, i64 0
  %8 = extractelement <2 x float> %3, i64 1
  %9 = tail call fast float @air.fast_fmax.f32(float %7, float %8) #12
  %10 = tail call fast float @air.mix.f32(float %6, float %5, float %9) #12
  %11 = fsub fast <2 x float> %0, %1
  %12 = insertelement <2 x float> poison, float %10, i64 0
  %13 = shufflevector <2 x float> %12, <2 x float> poison, <2 x i32> zeroinitializer
  %14 = fadd fast <2 x float> %13, %11
  %15 = extractelement <2 x float> %14, i64 0
  %16 = extractelement <2 x float> %14, i64 1
  %17 = insertelement <2 x float> poison, float %6, i64 0
  %18 = shufflevector <2 x float> %17, <2 x float> poison, <2 x i32> zeroinitializer
  %19 = fsub fast <2 x float> %0, %1
  %20 = fadd fast <2 x float> %19, %18
  %21 = fdiv fast <2 x float> %20, %18
  %22 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> zeroinitializer, <2 x float> %21) #12
  %23 = tail call fast <2 x float> @air.fast_fabs.v2f32(<2 x float> %22) #12
  %24 = tail call fast float @air.dot.v2f32(<2 x float> %23, <2 x float> %23) #12
  %25 = tail call fast float @air.fast_sqrt.f32(float %24) #12
  %26 = extractelement <2 x float> %23, i64 0
  %27 = extractelement <2 x float> %23, i64 1
  %28 = tail call fast float @air.fast_fmax.f32(float %26, float %27) #12
  %29 = tail call fast float @air.fast_fmin.f32(float %26, float %27) #12
  %30 = fdiv fast float %29, %28
  %31 = tail call fast float @air.fast_saturate.f32(float %30) #12
  %32 = fcmp fast oeq float %28, 0.000000e+00
  %33 = select fast i1 %32, float 0.000000e+00, float %31
  %34 = fmul fast float %33, 0x3FEDA23C00000000
  %35 = fsub fast float 0x40093F8220000000, %34
  %36 = fmul fast float %35, %33
  %37 = fadd fast float %36, 0xC00D213800000000
  %38 = fmul fast float %37, %33
  %39 = fadd fast float %38, 0x3FF449D9E0000000
  %40 = fmul fast float %39, %33
  %41 = fadd fast float %40, 0x3FD12F9CA0000000
  %42 = fmul fast float %33, %33
  %43 = tail call fast float @air.fast_saturate.f32(float %25) #12
  %44 = fadd fast float %25, 1.000000e+00
  %45 = fmul fast float %42, %43
  %46 = fmul fast float %45, %41
  %47 = fsub fast float 1.000000e+00, %46
  %48 = fdiv fast float -1.000000e+00, %47
  %49 = fadd fast float %44, %48
  %50 = fmul fast <2 x float> %23, splat (float 0x3FF8756960000000)
  %51 = fadd fast <2 x float> %50, splat (float 0xBFE0EAD2E0000000)
  %52 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> zeroinitializer, <2 x float> %51) #12
  %53 = tail call fast float @air.dot.v2f32(<2 x float> %52, <2 x float> %52) #12
  %54 = tail call fast float @air.fast_sqrt.f32(float %53) #12
  %55 = fmul fast float %54, 0x3FE4EEECA0000000
  %56 = fadd fast float %55, 0x3FD62226C0000000
  %57 = tail call fast float @air.mix.f32(float %49, float %56, float %7) #12
  %58 = tail call fast float @air.mix.f32(float %49, float %56, float %8) #12
  %59 = fcmp fast ogt float %27, %26
  %60 = select i1 %59, i32 1, i32 -1
  %61 = tail call fast float @air.convert.f.f32.s.i32(i32 %60) #12
  %62 = fmul fast float %61, %33
  %63 = fsub fast float 5.000000e-01, %61
  %64 = fadd fast float %63, %62
  %65 = tail call fast float @air.fast_saturate.f32(float %64) #12
  %66 = tail call fast float @air.mix.f32(float %57, float %58, float %65) #12
  %67 = fadd fast float %66, -1.000000e+00
  %68 = fptrunc float %67 to half
  %69 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> zeroinitializer, <2 x float> %14) #12
  %70 = tail call fast float @air.dot.v2f32(<2 x float> %69, <2 x float> %69) #12
  %71 = tail call fast float @air.fast_rsqrt.f32(float %70) #12
  %72 = insertelement <2 x float> poison, float %71, i64 0
  %73 = shufflevector <2 x float> %72, <2 x float> poison, <2 x i32> zeroinitializer
  %74 = fmul fast <2 x float> %73, %69
  %75 = extractelement <2 x float> %74, i64 0
  %76 = fptrunc float %75 to half
  %77 = insertelement <2 x half> undef, half %76, i64 0
  %78 = extractelement <2 x float> %74, i64 1
  %79 = fptrunc float %78 to half
  %80 = insertelement <2 x half> %77, half %79, i64 1
  %81 = fcmp fast ogt float %15, %16
  %82 = select fast i1 %81, <2 x half> <half 0xH3C00, half 0xH0000>, <2 x half> <half 0xH0000, half 0xH3C00>
  %83 = fpext half %68 to float
  %84 = fmul fast float %6, %83
  %85 = fptrunc float %84 to half
  %86 = fptrunc float %15 to half
  %87 = fptrunc float %16 to half
  %88 = tail call fast half @air.fmax.f16(half %86, half %87) #12
  %89 = tail call fast half @air.fmin.f16(half %88, half 0xH0000) #12
  %90 = fadd fast half %76, %79
  %91 = fcmp fast ogt half %90, 0xH0000
  %92 = select fast i1 %91, <2 x half> %80, <2 x half> %82
  %93 = fadd fast half %89, %85
  %94 = insertelement <3 x half> undef, half %93, i64 0
  %95 = shufflevector <2 x half> %92, <2 x half> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %96 = shufflevector <3 x half> %94, <3 x half> %95, <3 x i32> <i32 0, i32 3, i32 4>
  ret <3 x half> %96
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmin.f16(half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fmax.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fabs.v2f32(<2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.fast_saturate.v4f32(<4 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.abs.s.i32(i32) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nounwind willreturn
declare half @air.fwidth.f16(half) local_unnamed_addr #10

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.convert.s.i32.f.f32(float) local_unnamed_addr #3

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { convergent nofree nounwind memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #6 = { mustprogress nounwind willreturn }
attributes #7 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #8 = { mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #9 = { inlinehint mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #10 = { convergent mustprogress nounwind willreturn }
attributes #11 = { convergent nobuiltin "no-builtins" }
attributes #12 = { nounwind willreturn memory(none) }
attributes #13 = { nobuiltin "no-builtins" }
attributes #14 = { convergent nounwind willreturn }
attributes #15 = { nounwind willreturn memory(argmem: read) }
attributes #16 = { nounwind willreturn }
attributes #17 = { convergent nounwind willreturn memory(argmem: read) }
attributes #18 = { nobuiltin nounwind "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!30}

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
!15 = !{ptr @glass_background_sdf_all_lph, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !27, !29}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(6sdf_uvDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"sdf_uv"}
!21 = !{i32 2, !"air.fragment_input", !"generated(6src_uvDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"src_uv"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"source_texture"}
!23 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 288, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !24, !"air.arg_type_size", i32 288, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"GlassBackgroundUniformsSdf", !"air.arg_name", !"u"}
!24 = !{!"air.struct_type_info", !25, i32 0, i32 48, i32 0, !"SdfFragmentUniforms", !"sdf", !"air.struct_type_info", !26, i32 48, i32 240, i32 0, !"GlassBackgroundUniforms", !"glass"}
!25 = !{i32 0, i32 16, i32 0, !"float4", !"arg", i32 16, i32 16, i32 0, !"float4", !"tr", i32 32, i32 16, i32 0, !"float4", !"arg2"}
!26 = !{i32 0, i32 16, i32 0, !"float4", !"displacement_mat", i32 16, i32 4, i32 0, !"float", !"inner_refraction_amount", i32 20, i32 4, i32 0, !"float", !"inner_refraction_inv_height", i32 24, i32 4, i32 0, !"float", !"outer_refraction_amount", i32 28, i32 4, i32 0, !"float", !"outer_refraction_inv_height", i32 32, i32 4, i32 0, !"float", !"refraction_threshold0", i32 36, i32 4, i32 0, !"float", !"refraction_threshold1", i32 40, i32 4, i32 0, !"float", !"blur_radius", i32 44, i32 4, i32 0, !"float", !"edge_bleed_blur_radius", i32 48, i32 4, i32 0, !"float", !"edge_bleed_amount", i32 52, i32 4, i32 0, !"float", !"edge_bleed_inv_height", i32 56, i32 4, i32 0, !"float", !"shadow_amount", i32 60, i32 4, i32 0, !"float", !"shadow_inv_height", i32 64, i32 8, i32 0, !"float2", !"shadow_offset", i32 72, i32 4, i32 0, !"float", !"shadow_blur_radius", i32 76, i32 4, i32 0, !"float", !"shadow_inv_radius", i32 80, i32 8, i32 0, !"half4", !"face_cm0", i32 88, i32 8, i32 0, !"half4", !"face_cm1", i32 96, i32 8, i32 0, !"half4", !"face_cm2", i32 104, i32 8, i32 0, !"half4", !"bleed_cm0", i32 112, i32 8, i32 0, !"half4", !"bleed_cm1", i32 120, i32 8, i32 0, !"half4", !"bleed_cm2", i32 128, i32 8, i32 0, !"half4", !"shadow_cm0", i32 136, i32 8, i32 0, !"half4", !"shadow_cm1", i32 144, i32 8, i32 0, !"half4", !"shadow_cm2", i32 152, i32 4, i32 0, !"float", !"shadow_contribution", i32 156, i32 4, i32 0, !"float", !"shadow_face_opacity", i32 160, i32 2, i32 0, !"half", !"blur_alpha0", i32 162, i32 2, i32 0, !"half", !"blur_alpha1", i32 164, i32 2, i32 0, !"half", !"blur_alpha2", i32 166, i32 2, i32 0, !"half", !"blur_alpha3", i32 168, i32 2, i32 0, !"half", !"blur_dist0", i32 170, i32 2, i32 0, !"half", !"blur_dist1", i32 172, i32 2, i32 0, !"half", !"blur_dist2", i32 174, i32 2, i32 0, !"half", !"blur_dist3", i32 176, i32 2, i32 0, !"half", !"edge_bleed_dist0", i32 178, i32 2, i32 0, !"half", !"edge_bleed_dist1", i32 180, i32 2, i32 0, !"half", !"edge_bleed_opacity", i32 182, i32 2, i32 0, !"half", !"face_opacity", i32 184, i32 4, i32 0, !"half2", !"bleed_darken", i32 188, i32 2, i32 0, !"half", !"shadow_dist_offset", i32 190, i32 2, i32 0, !"half", !"shadow_opacity", i32 192, i32 2, i32 0, !"half", !"refraction_opacity", i32 194, i32 2, i32 0, !"half", !"holding_tone_opacity", i32 196, i32 2, i32 0, !"half", !"sdr_shadow_dist0", i32 198, i32 2, i32 0, !"half", !"sdr_shadow_inv", i32 200, i32 4, i32 0, !"half2", !"ring_shadow_offset", i32 204, i32 2, i32 0, !"half", !"ring_shadow_stroke_width", i32 206, i32 2, i32 0, !"half", !"ring_shadow_radius", i32 208, i32 2, i32 0, !"half", !"ring_shadow_opacity", i32 210, i32 2, i32 0, !"half", !"ring_shadow_mask", i32 212, i32 4, i32 0, !"half2", !"key_fill_highlight_dir", i32 216, i32 2, i32 0, !"half", !"key_fill_highlight_height", i32 218, i32 2, i32 0, !"half", !"key_fill_highlight_spread", i32 220, i32 2, i32 0, !"half", !"key_fill_highlight_amount", i32 222, i32 2, i32 0, !"half", !"key_fill_highlight_effect_offset", i32 224, i32 2, i32 0, !"half", !"key_fill_highlight_color_bias", i32 226, i32 2, i32 0, !"half", !"blur_fill_blur_radius", i32 228, i32 2, i32 0, !"half", !"blur_fill_lighten_opacity", i32 230, i32 2, i32 0, !"half", !"blur_fill_darken_opacity", i32 232, i32 2, i32 0, !"half", !"blur_fill_normal_opacity", i32 234, i32 2, i32 0, !"half", !"aberration_amount", i32 236, i32 4, i32 0, !"half2", !"aberration_dir"}
!27 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 28, !"air.location_index", i32 9, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !28, !"air.arg_type_size", i32 28, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"GlassBackgroundUniformsExt", !"air.arg_name", !"u_ext"}
!28 = !{i32 0, i32 4, i32 0, !"float", !"inv_aberration_height", i32 4, i32 4, i32 0, !"float", !"aberration_offset", i32 8, i32 4, i32 0, !"float", !"sdr_white_value", i32 12, i32 4, i32 0, !"float", !"clamp_limit", i32 16, i32 4, i32 0, !"float", !"face_color_matrix_max_luma_complement", i32 20, i32 1, i32 0, !"bool", !"preserve_hue", i32 21, i32 1, i32 0, !"bool", !"blur_fill_enabled", i32 22, i32 1, i32 0, !"bool", !"stroke_mode", i32 23, i32 1, i32 0, !"bool", !"highlight_extension", i32 24, i32 1, i32 0, !"bool", !"wants_highlight_bias_correction"}
!29 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 2, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"half", !"air.arg_name", !"edr_scale"}
!30 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.4}
!31 = !{!32, !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !{!35, !37, i64 208}
!35 = !{!"_ZTS23GlassBackgroundUniforms", !36, i64 0, !36, i64 16, !36, i64 20, !36, i64 24, !36, i64 28, !36, i64 32, !36, i64 36, !36, i64 40, !36, i64 44, !36, i64 48, !36, i64 52, !36, i64 56, !36, i64 60, !36, i64 64, !36, i64 72, !36, i64 76, !37, i64 80, !37, i64 88, !37, i64 96, !37, i64 104, !37, i64 112, !37, i64 120, !37, i64 128, !37, i64 136, !37, i64 144, !36, i64 152, !36, i64 156, !37, i64 160, !37, i64 162, !37, i64 164, !37, i64 166, !37, i64 168, !37, i64 170, !37, i64 172, !37, i64 174, !37, i64 176, !37, i64 178, !37, i64 180, !37, i64 182, !37, i64 184, !37, i64 188, !37, i64 190, !37, i64 192, !37, i64 194, !37, i64 196, !37, i64 198, !37, i64 200, !37, i64 204, !37, i64 206, !37, i64 208, !37, i64 210, !37, i64 212, !37, i64 216, !37, i64 218, !37, i64 220, !37, i64 222, !37, i64 224, !37, i64 226, !37, i64 228, !37, i64 230, !37, i64 232, !37, i64 234, !37, i64 236}
!36 = !{!"float", !32, i64 0}
!37 = !{!"half", !32, i64 0}
!38 = !{!35, !37, i64 210}
!39 = !{!35, !37, i64 216}
!40 = !{!35, !37, i64 222}
!41 = !{!42, !43, i64 22}
!42 = !{!"_ZTS26GlassBackgroundUniformsExt", !36, i64 0, !36, i64 4, !36, i64 8, !36, i64 12, !36, i64 16, !43, i64 20, !43, i64 21, !43, i64 22, !43, i64 23, !43, i64 24}
!43 = !{!"bool", !32, i64 0}
!44 = !{i8 0, i8 2}
!45 = !{!35, !37, i64 218}
!46 = !{!35, !37, i64 220}
!47 = !{!35, !37, i64 206}
!48 = !{!35, !37, i64 204}
!49 = !{!35, !37, i64 188}
!50 = !{!35, !36, i64 60}
!51 = !{!35, !36, i64 56}
!52 = !{!35, !36, i64 76}
!53 = !{!35, !37, i64 190}
!54 = !{!35, !36, i64 152}
!55 = !{!35, !36, i64 72}
!56 = !{!35, !36, i64 156}
!57 = !{!35, !36, i64 20}
!58 = !{!35, !36, i64 16}
!59 = !{!35, !37, i64 168}
!60 = !{!35, !37, i64 170}
!61 = !{!35, !37, i64 172}
!62 = !{!35, !37, i64 174}
!63 = !{!35, !37, i64 162}
!64 = !{!35, !37, i64 164}
!65 = !{!35, !37, i64 166}
!66 = !{!35, !37, i64 160}
!67 = !{!35, !36, i64 40}
!68 = !{!35, !37, i64 234}
!69 = !{!42, !36, i64 4}
!70 = !{!42, !36, i64 0}
!71 = !{!42, !43, i64 21}
!72 = !{!35, !37, i64 226}
!73 = !{!35, !37, i64 230}
!74 = !{!35, !37, i64 228}
!75 = !{!35, !37, i64 232}
!76 = !{!35, !37, i64 192}
!77 = !{!35, !36, i64 28}
!78 = !{!35, !36, i64 24}
!79 = !{!35, !36, i64 32}
!80 = !{!35, !36, i64 36}
!81 = !{!35, !37, i64 182}
!82 = !{!42, !36, i64 16}
!83 = !{!35, !36, i64 52}
!84 = !{!35, !36, i64 48}
!85 = !{!35, !36, i64 44}
!86 = !{!35, !37, i64 176}
!87 = !{!35, !37, i64 178}
!88 = !{!35, !37, i64 180}
!89 = !{!42, !43, i64 24}
!90 = !{!35, !37, i64 224}
!91 = !{!42, !43, i64 23}
!92 = !{!35, !37, i64 194}
!93 = !{!35, !37, i64 196}
!94 = !{!35, !37, i64 198}
!95 = !{!42, !36, i64 8}
!96 = !{!42, !36, i64 12}
!97 = !{!42, !43, i64 20}
!98 = !{!37, !37, i64 0}
!99 = distinct !{!99, !100}
!100 = !{!"llvm.loop.mustprogress"}
!101 = distinct !{!101, !100}
