source_filename = "variable_blur_downsample_compute"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::_imageblock_base.359" = type { ptr addrspace(4) }
%"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms" = type { i16, i16, i16, i16, float, float }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache = internal unnamed_addr addrspace(3) global [720 x <4 x half>] zeroinitializer, align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @variable_blur_downsample_compute(%"struct.metal::_imageblock_base.359" %0, <2 x i16> noundef %1, <2 x i16> noundef %2, <2 x i16> noundef %3, <2 x i16> noundef %4, ptr addrspace(1) %5, ptr addrspace(1) %6, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(16) "air-buffer-no-alias" %7) local_unnamed_addr #0 {
  %9 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 2
  %10 = load i16, ptr addrspace(2) %9, align 4, !tbaa !29, !alias.scope !35, !noalias !38
  %11 = insertelement <2 x i16> undef, i16 %10, i64 0
  %12 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 3
  %13 = load i16, ptr addrspace(2) %12, align 2, !tbaa !40, !alias.scope !35, !noalias !38
  %14 = insertelement <2 x i16> %11, i16 %13, i64 1
  %15 = mul <2 x i16> %4, %3
  %16 = sub <2 x i16> %14, %15
  %17 = tail call <2 x i16> @air.min.u.v2i16(<2 x i16> %3, <2 x i16> %16) #6
  %18 = extractelement <2 x i16> %17, i64 0
  %19 = icmp eq i16 %18, 1
  %20 = extractelement <2 x i16> %17, i64 1
  %21 = icmp eq i16 %20, 1
  %22 = select i1 %19, i1 %21, i1 false
  br i1 %22, label %23, label %116

23:                                               ; preds = %8
  %24 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 0
  %25 = load i16, ptr addrspace(2) %24, align 4, !tbaa !41, !alias.scope !35, !noalias !38
  %26 = tail call fast float @air.convert.f.f32.u.i16(i16 %25) #6
  %27 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16> %1) #6
  %28 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 4
  %29 = load float, ptr addrspace(2) %28, align 4, !tbaa !42, !alias.scope !35, !noalias !38
  %30 = insertelement <2 x float> undef, float %29, i64 0
  %31 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 5
  %32 = load float, ptr addrspace(2) %31, align 4, !tbaa !43, !alias.scope !35, !noalias !38
  %33 = insertelement <2 x float> %30, float %32, i64 1
  %34 = fadd fast <2 x float> %27, splat (float 5.000000e-01)
  %35 = fmul fast <2 x float> %33, %34
  %36 = fmul fast float %29, -2.000000e+00
  %37 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %36, i64 0
  %38 = fadd fast <2 x float> %35, %37
  %39 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %38, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %40 = extractvalue { <4 x half>, i8 } %39, 0
  %41 = fneg fast float %29
  %42 = insertelement <2 x float> undef, float %41, i64 0
  %43 = fneg fast float %32
  %44 = insertelement <2 x float> %42, float %43, i64 1
  %45 = fadd fast <2 x float> %35, %44
  %46 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %45, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %47 = extractvalue { <4 x half>, i8 } %46, 0
  %48 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %41, i64 0
  %49 = fadd fast <2 x float> %35, %48
  %50 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %49, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %51 = extractvalue { <4 x half>, i8 } %50, 0
  %52 = insertelement <2 x float> %42, float %32, i64 1
  %53 = fadd fast <2 x float> %35, %52
  %54 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %53, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %55 = extractvalue { <4 x half>, i8 } %54, 0
  %56 = fadd fast <4 x half> %55, %47
  %57 = fmul fast float %32, -2.000000e+00
  %58 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %57, i64 1
  %59 = fadd fast <2 x float> %35, %58
  %60 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %61 = extractvalue { <4 x half>, i8 } %60, 0
  %62 = fadd fast <4 x half> %61, %40
  %63 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %43, i64 1
  %64 = fadd fast <2 x float> %35, %63
  %65 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %64, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %66 = extractvalue { <4 x half>, i8 } %65, 0
  %67 = fadd fast <4 x half> %66, %51
  %68 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %35, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %69 = extractvalue { <4 x half>, i8 } %68, 0
  %70 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %32, i64 1
  %71 = fadd fast <2 x float> %35, %70
  %72 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %71, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %73 = extractvalue { <4 x half>, i8 } %72, 0
  %74 = fadd fast <4 x half> %67, %73
  %75 = fmul fast float %32, 2.000000e+00
  %76 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %75, i64 1
  %77 = fadd fast <2 x float> %35, %76
  %78 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %77, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %79 = extractvalue { <4 x half>, i8 } %78, 0
  %80 = fadd fast <4 x half> %62, %79
  %81 = insertelement <2 x float> %30, float %43, i64 1
  %82 = fadd fast <2 x float> %35, %81
  %83 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %82, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %84 = extractvalue { <4 x half>, i8 } %83, 0
  %85 = fadd fast <4 x half> %56, %84
  %86 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %29, i64 0
  %87 = fadd fast <2 x float> %35, %86
  %88 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %87, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %89 = extractvalue { <4 x half>, i8 } %88, 0
  %90 = fadd fast <4 x half> %74, %89
  %91 = fadd fast <2 x float> %35, %33
  %92 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %91, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %93 = extractvalue { <4 x half>, i8 } %92, 0
  %94 = fadd fast <4 x half> %85, %93
  %95 = fmul fast float %29, 2.000000e+00
  %96 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %95, i64 0
  %97 = fadd fast <2 x float> %35, %96
  %98 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %97, i1 true, <2 x i32> zeroinitializer, i1 true, float %26, float 0.000000e+00, i32 0) #7
  %99 = extractvalue { <4 x half>, i8 } %98, 0
  %100 = fadd fast <4 x half> %80, %99
  %101 = fmul fast <4 x half> %100, splat (half 0xH2B36)
  %102 = fmul fast <4 x half> %94, splat (half 0xH2CEF)
  %103 = fmul fast <4 x half> %90, splat (half 0xH2DC6)
  %104 = fmul fast <4 x half> %69, splat (half 0xH2EC0)
  %105 = fadd fast <4 x half> %103, %104
  %106 = fadd fast <4 x half> %105, %102
  %107 = fadd fast <4 x half> %106, %101
  %108 = shufflevector <4 x half> %107, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %109 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %108) #6
  %110 = fcmp fast olt <3 x half> %109, splat (half 0xH068E)
  %111 = select fast <3 x i1> %110, <3 x half> zeroinitializer, <3 x half> %108
  %112 = shufflevector <3 x half> %111, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %113 = shufflevector <4 x half> %112, <4 x half> %107, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %114 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %2, i32 0, i16 0) #8
  %115 = bitcast ptr addrspace(4) %114 to ptr addrspace(4)
  store <4 x half> %113, ptr addrspace(4) %115, align 8, !tbaa !44
  br label %262

116:                                              ; preds = %8
  %117 = shl <2 x i16> %2, splat (i16 1)
  %118 = add <2 x i16> %17, splat (i16 4)
  %119 = extractelement <2 x i16> %117, i64 0
  %120 = extractelement <2 x i16> %118, i64 0
  %121 = icmp ult i16 %119, %120
  br i1 %121, label %122, label %166

122:                                              ; preds = %116
  %123 = extractelement <2 x i16> %117, i64 1
  %124 = extractelement <2 x i16> %118, i64 1
  %125 = icmp ult i16 %123, %124
  br i1 %125, label %126, label %166

126:                                              ; preds = %122
  %127 = mul i16 %120, %123
  %128 = add i16 %127, %119
  %129 = or i16 %128, 1
  %130 = add i16 %128, %120
  %131 = add i16 %130, 1
  %132 = add <2 x i16> %15, %117
  %133 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16> %132) #6
  %134 = fadd fast <2 x float> %133, splat (float -1.500000e+00)
  %135 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 4
  %136 = load float, ptr addrspace(2) %135, align 4, !tbaa !42, !alias.scope !35, !noalias !38
  %137 = insertelement <2 x float> undef, float %136, i64 0
  %138 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 5
  %139 = load float, ptr addrspace(2) %138, align 4, !tbaa !43, !alias.scope !35, !noalias !38
  %140 = insertelement <2 x float> %137, float %139, i64 1
  %141 = fmul fast <2 x float> %140, %134
  %142 = insertelement <2 x float> %137, float 0.000000e+00, i64 1
  %143 = fadd fast <2 x float> %141, %142
  %144 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %139, i64 1
  %145 = fadd fast <2 x float> %141, %144
  %146 = fadd fast <2 x float> %143, %144
  %147 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 0
  %148 = load i16, ptr addrspace(2) %147, align 4, !tbaa !41, !alias.scope !35, !noalias !38
  %149 = tail call fast float @air.convert.f.f32.u.i16(i16 %148) #6
  %150 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %141, i1 true, <2 x i32> zeroinitializer, i1 true, float %149, float 0.000000e+00, i32 0) #7
  %151 = extractvalue { <4 x half>, i8 } %150, 0
  %152 = zext i16 %128 to i64
  %153 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %152
  store <4 x half> %151, ptr addrspace(3) %153, align 8, !tbaa !45
  %154 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %143, i1 true, <2 x i32> zeroinitializer, i1 true, float %149, float 0.000000e+00, i32 0) #7
  %155 = extractvalue { <4 x half>, i8 } %154, 0
  %156 = zext i16 %129 to i64
  %157 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %156
  store <4 x half> %155, ptr addrspace(3) %157, align 8, !tbaa !45
  %158 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %145, i1 true, <2 x i32> zeroinitializer, i1 true, float %149, float 0.000000e+00, i32 0) #7
  %159 = extractvalue { <4 x half>, i8 } %158, 0
  %160 = zext i16 %130 to i64
  %161 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %160
  store <4 x half> %159, ptr addrspace(3) %161, align 8, !tbaa !45
  %162 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %146, i1 true, <2 x i32> zeroinitializer, i1 true, float %149, float 0.000000e+00, i32 0) #7
  %163 = extractvalue { <4 x half>, i8 } %162, 0
  %164 = zext i16 %131 to i64
  %165 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %164
  store <4 x half> %163, ptr addrspace(3) %165, align 8, !tbaa !45
  br label %166

166:                                              ; preds = %126, %122, %116
  tail call void @air.wg.barrier(i32 2, i32 5, i32 1) #9
  %167 = extractelement <2 x i16> %1, i64 0
  %168 = icmp ult i16 %167, %10
  %169 = extractelement <2 x i16> %1, i64 1
  %170 = icmp ult i16 %169, %13
  %171 = select i1 %168, i1 %170, i1 false
  br i1 %171, label %172, label %261

172:                                              ; preds = %166
  %173 = extractelement <2 x i16> %2, i64 1
  %174 = mul i16 %120, %173
  %175 = extractelement <2 x i16> %2, i64 0
  %176 = add i16 %174, %175
  %177 = zext i16 %176 to i32
  %178 = add nuw nsw i32 %177, 2
  %179 = zext i32 %178 to i64
  %180 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %179
  %181 = load <4 x half>, ptr addrspace(3) %180, align 8, !tbaa !45
  %182 = add i16 %176, %120
  %183 = zext i16 %182 to i32
  %184 = add nuw nsw i32 %183, 1
  %185 = zext i32 %184 to i64
  %186 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %185
  %187 = load <4 x half>, ptr addrspace(3) %186, align 8, !tbaa !45
  %188 = add nuw nsw i32 %183, 3
  %189 = zext i32 %188 to i64
  %190 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %189
  %191 = load <4 x half>, ptr addrspace(3) %190, align 8, !tbaa !45
  %192 = add nuw nsw i32 %183, 2
  %193 = zext i32 %192 to i64
  %194 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %193
  %195 = load <4 x half>, ptr addrspace(3) %194, align 8, !tbaa !45
  %196 = add i16 %182, %120
  %197 = zext i16 %196 to i32
  %198 = zext i16 %196 to i64
  %199 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %198
  %200 = load <4 x half>, ptr addrspace(3) %199, align 8, !tbaa !45
  %201 = add nuw nsw i32 %197, 4
  %202 = zext i32 %201 to i64
  %203 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %202
  %204 = load <4 x half>, ptr addrspace(3) %203, align 8, !tbaa !45
  %205 = add nuw nsw i32 %197, 1
  %206 = zext i32 %205 to i64
  %207 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %206
  %208 = load <4 x half>, ptr addrspace(3) %207, align 8, !tbaa !45
  %209 = add nuw nsw i32 %197, 3
  %210 = zext i32 %209 to i64
  %211 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %210
  %212 = load <4 x half>, ptr addrspace(3) %211, align 8, !tbaa !45
  %213 = add nuw nsw i32 %197, 2
  %214 = zext i32 %213 to i64
  %215 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %214
  %216 = load <4 x half>, ptr addrspace(3) %215, align 8, !tbaa !45
  %217 = add i16 %196, %120
  %218 = zext i16 %217 to i32
  %219 = add nuw nsw i32 %218, 1
  %220 = zext i32 %219 to i64
  %221 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %220
  %222 = load <4 x half>, ptr addrspace(3) %221, align 8, !tbaa !45
  %223 = add nuw nsw i32 %218, 3
  %224 = zext i32 %223 to i64
  %225 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %224
  %226 = load <4 x half>, ptr addrspace(3) %225, align 8, !tbaa !45
  %227 = fadd fast <4 x half> %191, %187
  %228 = fadd fast <4 x half> %227, %222
  %229 = fadd fast <4 x half> %228, %226
  %230 = add nuw nsw i32 %218, 2
  %231 = zext i32 %230 to i64
  %232 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %231
  %233 = load <4 x half>, ptr addrspace(3) %232, align 8, !tbaa !45
  %234 = fadd fast <4 x half> %208, %195
  %235 = fadd fast <4 x half> %234, %212
  %236 = fadd fast <4 x half> %235, %233
  %237 = add i16 %217, %120
  %238 = zext i16 %237 to i32
  %239 = add nuw nsw i32 %238, 2
  %240 = zext i32 %239 to i64
  %241 = getelementptr inbounds [720 x <4 x half>], ptr addrspace(3) @_ZZ32variable_blur_downsample_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_S4_S4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsEE12sample_cache, i64 0, i64 %240
  %242 = load <4 x half>, ptr addrspace(3) %241, align 8, !tbaa !45
  %243 = fadd fast <4 x half> %200, %181
  %244 = fadd fast <4 x half> %243, %204
  %245 = fadd fast <4 x half> %244, %242
  %246 = fmul fast <4 x half> %245, splat (half 0xH2B36)
  %247 = fmul fast <4 x half> %229, splat (half 0xH2CEF)
  %248 = fmul fast <4 x half> %236, splat (half 0xH2DC6)
  %249 = fmul fast <4 x half> %216, splat (half 0xH2EC0)
  %250 = fadd fast <4 x half> %247, %249
  %251 = fadd fast <4 x half> %250, %248
  %252 = fadd fast <4 x half> %251, %246
  %253 = shufflevector <4 x half> %252, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %254 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %253) #6
  %255 = fcmp fast olt <3 x half> %254, splat (half 0xH068E)
  %256 = select fast <3 x i1> %255, <3 x half> zeroinitializer, <3 x half> %253
  %257 = shufflevector <3 x half> %256, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %258 = shufflevector <4 x half> %257, <4 x half> %252, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %259 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %2, i32 0, i16 0) #8
  %260 = bitcast ptr addrspace(4) %259 to ptr addrspace(4)
  store <4 x half> %258, ptr addrspace(4) %260, align 8, !tbaa !44
  br label %261

261:                                              ; preds = %172, %166
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #9
  br label %262

262:                                              ; preds = %261, %23
  %263 = extractelement <2 x i16> %2, i64 0
  %264 = extractelement <2 x i16> %2, i64 1
  %265 = or i16 %263, %264
  %266 = icmp eq i16 %265, 0
  br i1 %266, label %267, label %271

267:                                              ; preds = %262
  %268 = getelementptr inbounds %"struct.CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", ptr addrspace(2) %7, i64 0, i32 1
  %269 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #8
  %270 = load i16, ptr addrspace(2) %268, align 2, !tbaa !47, !alias.scope !35, !noalias !38
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %6, ptr addrspace(4) captures(none) %269, i1 true, <2 x i16> zeroinitializer, <2 x i16> %3, <2 x i16> %1, i16 %270, i1 false, i32 2) #10
  br label %271

271:                                              ; preds = %267, %262
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none), ptr addrspace(4) captures(none), i1, <2 x i16>, <2 x i16>, <2 x i16>, i16, i1, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare ptr addrspace(4) @air.imageblock_data(<2 x i16>, i32, i16) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.wg.barrier(i32, i32, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fabs.v3f16(<3 x half>) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i16(i16) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x i16> @air.min.u.v2i16(<2 x i16>, <2 x i16>) local_unnamed_addr #4

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(read) }
attributes #3 = { convergent mustprogress nounwind willreturn }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { nounwind willreturn memory(read) }
attributes #9 = { convergent nounwind willreturn }
attributes #10 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.sampler_states = !{!28}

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
!15 = !{ptr @variable_blur_downsample_compute, !16, !17}
!16 = !{}
!17 = !{!18, !20, !21, !22, !23, !24, !25, !26}
!18 = !{i32 0, !"air.imageblock", !"explicit", !"air.imageblock_data_size", i32 8, !"air.struct_type_info", !19, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"imageblock<VarBlurTextureData, layout_explicit>", !"air.arg_name", !"block"}
!19 = !{i32 0, i32 8, i32 0, !"half4", !"data"}
!20 = !{i32 1, !"air.thread_position_in_grid", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"gid"}
!21 = !{i32 2, !"air.thread_position_in_threadgroup", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tid"}
!22 = !{i32 3, !"air.threads_per_threadgroup", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tgSize"}
!23 = !{i32 4, !"air.threadgroup_position_in_grid", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tgPos"}
!24 = !{i32 5, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"textureIn"}
!25 = !{i32 6, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"textureOut"}
!26 = !{i32 7, !"air.buffer", !"air.buffer_size", i32 16, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !27, !"air.arg_type_size", i32 16, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"CA::OGL::Metal::VariableBlurDownsampleComputeUniforms", !"air.arg_name", !"u"}
!27 = !{i32 0, i32 2, i32 0, !"ushort", !"src_level", i32 2, i32 2, i32 0, !"ushort", !"dst_level", i32 4, i32 2, i32 0, !"ushort", !"dst_w", i32 6, i32 2, i32 0, !"ushort", !"dst_h", i32 8, i32 4, i32 0, !"float", !"dst_dx", i32 12, i32 4, i32 0, !"float", !"dst_dy"}
!28 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!29 = !{!30, !31, i64 4}
!30 = !{!"_ZTSN2CA3OGL5Metal37VariableBlurDownsampleComputeUniformsE", !31, i64 0, !31, i64 2, !31, i64 4, !31, i64 6, !34, i64 8, !34, i64 12}
!31 = !{!"short", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !{!"float", !32, i64 0}
!35 = !{!36}
!36 = distinct !{!36, !37, !"air-alias-scope-arg(7)"}
!37 = distinct !{!37, !"air-alias-scopes(variable_blur_downsample_compute)"}
!38 = !{!39}
!39 = distinct !{!39, !37, !"air-alias-scope-textures"}
!40 = !{!30, !31, i64 6}
!41 = !{!30, !31, i64 0}
!42 = !{!30, !34, i64 8}
!43 = !{!30, !34, i64 12}
!44 = !{!32, !32, i64 0}
!45 = !{!46, !46, i64 0}
!46 = !{!"half", !32, i64 0}
!47 = !{!30, !31, i64 2}
