source_filename = "frost_fragment"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ForegroundEffectShaderParameters.5 = type { i32, <2 x float>, <2 x float>, <2 x float>, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x half> @frost_fragment(<4 x float> %0, <2 x float> %1, <2 x float> %2, <2 x float> %3, <2 x half> %4, <2 x half> %5, <2 x half> %6, <2 x float> %7, <2 x float> %8, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %9, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(112) "air-buffer-no-alias" %10, ptr addrspace(1) %11, ptr addrspace(1) %12) local_unnamed_addr #0 {
  %14 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 5
  %15 = load <2 x float>, ptr addrspace(2) %14, align 8, !alias.scope !34, !noalias !37
  %16 = extractelement <2 x float> %15, i64 1
  %17 = fmul fast float %16, 0x3F60624DE0000000
  %18 = extractelement <2 x float> %15, i64 0
  %19 = fmul fast float %18, 0x3F60624DE0000000
  %20 = fmul fast <2 x half> %6, splat (half 0xH3C33)
  %21 = fsub fast <2 x half> splat (half 0xH3800), %20
  %22 = fadd fast <2 x half> %5, splat (half 0xHB800)
  %23 = tail call fast <2 x half> @air.fabs.v2f16(<2 x half> %22) #2
  %24 = fcmp fast oge <2 x half> %23, %21
  %25 = tail call fast <2 x half> @air.convert.f.v2f16.u.v2i1(<2 x i1> %24) #2
  %26 = extractelement <2 x half> %25, i64 0
  %27 = extractelement <2 x half> %25, i64 1
  %28 = fadd fast half %26, %27
  %29 = tail call fast half @air.saturate.f16(half %28) #2
  %30 = fpext half %29 to float
  %31 = fcmp fast ogt float %30, 0x3F50624DE0000000
  br i1 %31, label %38, label %32

32:                                               ; preds = %13
  %33 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 0
  %34 = load i32, ptr addrspace(2) %33, align 8, !tbaa !40, !alias.scope !34, !noalias !37
  %35 = extractelement <2 x half> %5, i64 0
  %36 = fpext half %35 to float
  %37 = extractelement <2 x half> %6, i64 0
  br label %94

38:                                               ; preds = %13
  %39 = load float, ptr addrspace(2) %9, align 4, !tbaa !46, !alias.scope !47, !noalias !48
  %40 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 0
  %41 = load i32, ptr addrspace(2) %40, align 8, !tbaa.struct !49, !alias.scope !34, !noalias !37
  %42 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 7
  %43 = load float, ptr addrspace(2) %42, align 4, !tbaa.struct !51, !alias.scope !34, !noalias !37
  %44 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 16
  %45 = load float, ptr addrspace(2) %44, align 8, !tbaa.struct !52, !alias.scope !34, !noalias !37
  %46 = fptrunc float %19 to half
  %47 = fptrunc float %43 to half
  %48 = insertelement <2 x half> <half 0xH3C00, half poison>, half %47, i64 1
  %49 = fmul fast <2 x half> %48, %20
  %50 = fsub fast <2 x half> %4, %49
  %51 = fsub fast <2 x half> %4, %48
  %52 = fadd fast <2 x half> %51, %49
  %53 = fpext half %46 to float
  %54 = fmul fast float %53, 0x3FE6680000000000
  %55 = fmul fast float %54, %45
  %56 = fptrunc float %55 to half
  %57 = extractelement <2 x half> %5, i64 0
  %58 = fpext half %57 to float
  %59 = extractelement <2 x half> %6, i64 0
  %60 = fpext half %59 to float
  %61 = fmul fast float %60, 0x3FF0CCCCC0000000
  %62 = fcmp fast ogt float %61, %58
  br i1 %62, label %70, label %63

63:                                               ; preds = %38
  %64 = extractelement <2 x half> %5, i64 1
  %65 = fpext half %64 to float
  %66 = extractelement <2 x half> %6, i64 1
  %67 = fpext half %66 to float
  %68 = fmul fast float %67, 0x3FF0CCCCC0000000
  %69 = fcmp fast ogt float %68, %65
  br i1 %69, label %70, label %73

70:                                               ; preds = %63, %38
  %71 = tail call fast half @air.convert.f.f16.s.i32(i32 %41) #2
  %72 = tail call fast fastcc <4 x half> @_Z17frost_layer_edgesDv2_DhS_DhfDhN5metal9texture2dIDhLNS0_6accessE0ELNS0_16memory_coherenceE0EvEENS0_7samplerEDhfDhDh(<2 x half> noundef %50, <2 x half> noundef %5, half noundef %56, float noundef 3.000000e+01, half noundef %71, ptr addrspace(1) %12, ptr addrspace(2) @__air_sampler_state, half noundef 0xH0000, float noundef %39, half noundef 0xH0000, half undef) #7
  br label %73

73:                                               ; preds = %70, %63
  %74 = phi <4 x half> [ %72, %70 ], [ zeroinitializer, %63 ]
  %75 = fsub fast float 1.000000e+00, %61
  %76 = fcmp fast olt float %75, %58
  br i1 %76, label %85, label %77

77:                                               ; preds = %73
  %78 = extractelement <2 x half> %5, i64 1
  %79 = fpext half %78 to float
  %80 = extractelement <2 x half> %6, i64 1
  %81 = fpext half %80 to float
  %82 = fmul fast float %81, 0x3FF0CCCCC0000000
  %83 = fsub fast float 1.000000e+00, %82
  %84 = fcmp fast olt float %83, %79
  br i1 %84, label %85, label %94

85:                                               ; preds = %77, %73
  %86 = tail call fast half @air.convert.f.f16.s.i32(i32 %41) #2
  %87 = tail call fast fastcc <4 x half> @_Z17frost_layer_edgesDv2_DhS_DhfDhN5metal9texture2dIDhLNS0_6accessE0ELNS0_16memory_coherenceE0EvEENS0_7samplerEDhfDhDh(<2 x half> noundef %52, <2 x half> noundef %5, half noundef %56, float noundef 3.000000e+01, half noundef %86, ptr addrspace(1) %12, ptr addrspace(2) @__air_sampler_state, half noundef 0xH0000, float noundef %39, half noundef 0xH0000, half undef) #7
  %88 = extractelement <4 x half> %87, i64 3
  %89 = fsub fast half 0xH3C00, %88
  %90 = insertelement <4 x half> poison, half %89, i64 0
  %91 = shufflevector <4 x half> %90, <4 x half> poison, <4 x i32> zeroinitializer
  %92 = fmul fast <4 x half> %91, %74
  %93 = fadd fast <4 x half> %92, %87
  br label %94

94:                                               ; preds = %85, %77, %32
  %95 = phi half [ %37, %32 ], [ %59, %85 ], [ %59, %77 ]
  %96 = phi float [ %36, %32 ], [ %58, %85 ], [ %58, %77 ]
  %97 = phi i32 [ %34, %32 ], [ %41, %85 ], [ %41, %77 ]
  %98 = phi fast <4 x half> [ zeroinitializer, %32 ], [ %93, %85 ], [ %74, %77 ]
  %99 = extractelement <2 x half> %5, i64 1
  %100 = fpext half %99 to float
  %101 = fmul fast float %17, %100
  %102 = fmul fast float %101, 2.200000e+01
  %103 = tail call fast float @air.convert.f.f32.s.i32(i32 %97) #2
  %104 = fmul fast float %103, 0x40046E9780000000
  %105 = fsub fast float %102, %104
  %106 = tail call fast float @air.fast_sin.f32(float %105) #2
  %107 = fdiv fast float 0x407F3FFFE0000000, %18
  %108 = fmul fast float %107, 0x3F99168720000000
  %109 = fmul fast float %108, %106
  %110 = fsub fast float %96, %109
  %111 = fptrunc float %110 to half
  %112 = fmul fast float %19, %96
  %113 = fmul fast float %112, 2.100000e+01
  %114 = fmul fast float %103, 0x40371FBE80000000
  %115 = fsub fast float %113, %114
  %116 = tail call fast float @air.fast_sin.f32(float %115) #2
  %117 = fdiv fast float 0x407F3FFFE0000000, %16
  %118 = fmul fast float %117, 0x3F9A1CAC00000000
  %119 = fmul fast float %118, %116
  %120 = fsub fast float %100, %119
  %121 = fptrunc float %120 to half
  %122 = fmul fast float %101, 1.900000e+01
  %123 = fmul fast float %103, 0x40411DF3C0000000
  %124 = fsub fast float %122, %123
  %125 = tail call fast float @air.fast_sin.f32(float %124) #2
  %126 = fmul fast float %107, 0x3F98E21960000000
  %127 = fmul fast float %126, %125
  %128 = fsub fast float %96, %127
  %129 = fptrunc float %128 to half
  %130 = fmul fast float %112, 2.000000e+01
  %131 = fmul fast float %103, 0x402C3F7CE0000000
  %132 = fsub fast float %130, %131
  %133 = tail call fast float @air.fast_sin.f32(float %132) #2
  %134 = fmul fast float %117, 0x3F99CE0760000000
  %135 = fmul fast float %134, %133
  %136 = fsub fast float %100, %135
  %137 = fptrunc float %136 to half
  %138 = extractelement <2 x half> %6, i64 1
  %139 = fadd fast half %138, 0xHBC00
  %140 = fadd fast half %139, %121
  %141 = fdiv fast half %140, %138
  %142 = tail call fast half @air.clamp.f16(half %141, half 0xH0000, half 0xH3C00) #2
  %143 = fmul fast half %142, %142
  %144 = fmul fast half %142, 0xH4000
  %145 = fsub fast half 0xH4200, %144
  %146 = fmul fast half %143, %145
  %147 = fadd fast half %95, 0xHBC00
  %148 = fadd fast half %147, %111
  %149 = fdiv fast half %148, %95
  %150 = tail call fast half @air.clamp.f16(half %149, half 0xH0000, half 0xH3C00) #2
  %151 = fmul fast half %150, %150
  %152 = fmul fast half %150, 0xH4000
  %153 = fsub fast half 0xH4200, %152
  %154 = fmul fast half %151, %153
  %155 = fdiv fast half %137, %138
  %156 = tail call fast half @air.clamp.f16(half %155, half 0xH0000, half 0xH3C00) #2
  %157 = fmul fast half %156, 0xH4000
  %158 = fsub fast half 0xH4200, %157
  %159 = fmul fast half %156, %156
  %160 = fmul fast half %159, %158
  %161 = fdiv fast half %129, %95
  %162 = tail call fast half @air.clamp.f16(half %161, half 0xH0000, half 0xH3C00) #2
  %163 = fmul fast half %162, 0xH4000
  %164 = fsub fast half 0xH4200, %163
  %165 = fmul fast half %162, %162
  %166 = fmul fast half %165, %164
  %167 = fadd fast half %166, %160
  %168 = fadd fast half %146, 0xH4000
  %169 = fadd fast half %168, %154
  %170 = fsub fast half %169, %167
  %171 = tail call fast half @air.saturate.f16(half %170) #2
  %172 = fpext half %171 to float
  %173 = fcmp fast ogt float %172, 0x3F50624DE0000000
  br i1 %173, label %174, label %180

174:                                              ; preds = %94
  %175 = fptrunc float %19 to half
  %176 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 16
  %177 = load float, ptr addrspace(2) %9, align 4, !tbaa !46, !alias.scope !47, !noalias !48
  %178 = load float, ptr addrspace(2) %176, align 8, !tbaa.struct !52, !alias.scope !34, !noalias !37
  %179 = tail call fast fastcc <4 x half> @_Z15frost_generator14RasterizerDataf32ForegroundEffectShaderParametersN5metal9texture2dIDhLNS1_6accessE0ELNS1_16memory_coherenceE0EvEENS1_7samplerEDhDh(<4 x float> undef, <2 x float> undef, <2 x float> undef, <2 x float> undef, <2 x half> %4, <2 x half> %5, <2 x half> undef, <2 x float> undef, <2 x float> undef, [8 x i8] undef, float noundef %177, i32 %97, <2 x float> undef, <2 x float> undef, <2 x float> undef, float undef, <2 x float> undef, float undef, float undef, float undef, float undef, float undef, float undef, float undef, float undef, float undef, float undef, float %178, float undef, float undef, float undef, float undef, float undef, ptr addrspace(1) %12, ptr addrspace(2) @__air_sampler_state, half noundef %171, half noundef %175) #8
  br label %180

180:                                              ; preds = %174, %94
  %181 = phi fast <4 x half> [ %179, %174 ], [ zeroinitializer, %94 ]
  %182 = extractelement <4 x half> %98, i64 3
  %183 = fsub fast half 0xH3C00, %182
  %184 = insertelement <4 x half> poison, half %183, i64 0
  %185 = shufflevector <4 x half> %184, <4 x half> poison, <4 x i32> zeroinitializer
  %186 = fmul fast <4 x half> %181, %185
  %187 = fadd fast <4 x half> %186, %98
  %188 = extractelement <2 x float> %2, i64 1
  %189 = fsub fast float 1.000000e+00, %188
  %190 = insertelement <2 x float> %2, float %189, i64 1
  %191 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %11, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %190, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %192 = extractvalue { <4 x half>, i8 } %191, 0
  %193 = extractelement <4 x half> %192, i64 0
  %194 = fmul fast half %193, 0xH32CE
  %195 = extractelement <4 x half> %192, i64 1
  %196 = fmul fast half %195, 0xH39B9
  %197 = fadd fast half %194, %196
  %198 = extractelement <4 x half> %192, i64 2
  %199 = fmul fast half %198, 0xH2C9F
  %200 = fadd fast half %197, %199
  %201 = fsub fast half 0xH3C00, %200
  %202 = fmul fast half %201, %201
  %203 = fmul fast half %200, %200
  %204 = fmul fast half %202, 0xH3400
  %205 = fmul fast half %202, 0xH34CC
  %206 = fmul fast half %203, 0xH4000
  %207 = fmul fast half %203, 0xH3548
  %208 = fadd fast half %204, %206
  %209 = fmul fast half %208, %201
  %210 = fadd fast half %205, %207
  %211 = fmul fast half %210, %200
  %212 = fadd fast half %211, %209
  %213 = insertelement <4 x half> undef, half %212, i64 0
  %214 = shufflevector <4 x half> %213, <4 x half> poison, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %215 = shufflevector <4 x half> %214, <4 x half> %192, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %216 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %192, <4 x half> %215, <4 x half> splat (half 0xH3666)) #2
  %217 = shufflevector <4 x half> %216, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %218 = tail call fast half @air.dot.v3f16(<3 x half> %217, <3 x half> <half 0xH34C9, half 0xH38B2, half 0xH2F4C>) #2
  %219 = insertelement <4 x half> <half poison, half poison, half poison, half 0xH3C00>, half %218, i64 0
  %220 = insertelement <4 x half> %219, half %218, i64 1
  %221 = insertelement <4 x half> %220, half %218, i64 2
  %222 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %221, <4 x half> %216, <4 x half> splat (half 0xH4000)) #2
  %223 = tail call fast float @air.dot.v2f32(<2 x float> %1, <2 x float> <float 0x402BD8FC60000000, float 0x40373BA5E0000000>) #2
  %224 = tail call fast float @air.fast_sin.f32(float %223) #2
  %225 = fmul fast float %224, 0x40AB051740000000
  %226 = tail call fast float @air.fast_fract.f32(float %225) #2
  %227 = fptrunc float %226 to half
  %228 = tail call fast half @air.mix.f16(half 0xH9804, half 0xH1804, half %227) #2
  %229 = insertelement <4 x half> poison, half %228, i64 0
  %230 = shufflevector <4 x half> %229, <4 x half> poison, <4 x i32> zeroinitializer
  %231 = fadd fast <4 x half> %230, %222
  %232 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 17
  %233 = load float, ptr addrspace(2) %232, align 4, !tbaa.struct !53, !alias.scope !34, !noalias !37
  %234 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 18
  %235 = load float, ptr addrspace(2) %234, align 8, !tbaa.struct !54, !alias.scope !34, !noalias !37
  %236 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 19
  %237 = load float, ptr addrspace(2) %236, align 4, !tbaa.struct !55, !alias.scope !34, !noalias !37
  %238 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 20
  %239 = load float, ptr addrspace(2) %238, align 8, !tbaa.struct !56, !alias.scope !34, !noalias !37
  %240 = getelementptr inbounds %struct.ForegroundEffectShaderParameters.5, ptr addrspace(2) %10, i64 0, i32 21
  %241 = load float, ptr addrspace(2) %240, align 4, !tbaa.struct !57, !alias.scope !34, !noalias !37
  %242 = extractelement <4 x half> %231, i64 0
  %243 = fcmp fast olt half %242, 0xH3800
  br i1 %243, label %244, label %248

244:                                              ; preds = %180
  %245 = extractelement <4 x half> %187, i64 0
  %246 = fmul fast half %245, 0xH4000
  %247 = fmul fast half %246, %242
  br label %255

248:                                              ; preds = %180
  %249 = fsub fast half 0xH3C00, %242
  %250 = extractelement <4 x half> %187, i64 0
  %251 = fsub fast half 0xH3C00, %250
  %252 = fmul fast half %251, 0xH4000
  %253 = fmul fast half %252, %249
  %254 = fsub fast half 0xH3C00, %253
  br label %255

255:                                              ; preds = %248, %244
  %256 = phi fast half [ %247, %244 ], [ %254, %248 ]
  %257 = extractelement <4 x half> %231, i64 1
  %258 = fcmp fast olt half %257, 0xH3800
  br i1 %258, label %259, label %263

259:                                              ; preds = %255
  %260 = extractelement <4 x half> %187, i64 1
  %261 = fmul fast half %260, 0xH4000
  %262 = fmul fast half %261, %257
  br label %270

263:                                              ; preds = %255
  %264 = fsub fast half 0xH3C00, %257
  %265 = extractelement <4 x half> %187, i64 1
  %266 = fsub fast half 0xH3C00, %265
  %267 = fmul fast half %266, 0xH4000
  %268 = fmul fast half %267, %264
  %269 = fsub fast half 0xH3C00, %268
  br label %270

270:                                              ; preds = %263, %259
  %271 = phi fast half [ %262, %259 ], [ %269, %263 ]
  %272 = extractelement <4 x half> %231, i64 2
  %273 = fcmp fast olt half %272, 0xH3800
  br i1 %273, label %274, label %278

274:                                              ; preds = %270
  %275 = extractelement <4 x half> %187, i64 2
  %276 = fmul fast half %275, 0xH4000
  %277 = fmul fast half %276, %272
  br label %285

278:                                              ; preds = %270
  %279 = fsub fast half 0xH3C00, %272
  %280 = extractelement <4 x half> %187, i64 2
  %281 = fsub fast half 0xH3C00, %280
  %282 = fmul fast half %281, 0xH4000
  %283 = fmul fast half %282, %279
  %284 = fsub fast half 0xH3C00, %283
  br label %285

285:                                              ; preds = %278, %274
  %286 = phi fast half [ %277, %274 ], [ %284, %278 ]
  %287 = fptrunc float %233 to half
  %288 = insertelement <4 x half> poison, half %256, i64 0
  %289 = insertelement <4 x half> %288, half %271, i64 1
  %290 = insertelement <4 x half> %289, half %286, i64 2
  %291 = shufflevector <4 x half> %290, <4 x half> %187, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %292 = shufflevector <4 x half> %187, <4 x half> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %293 = insertelement <4 x half> poison, half %287, i64 0
  %294 = shufflevector <4 x half> %293, <4 x half> poison, <4 x i32> zeroinitializer
  %295 = fmul fast <4 x half> %294, %292
  %296 = fmul fast <4 x half> %295, %291
  %297 = extractelement <4 x half> %296, i64 3
  %298 = fsub fast half 0xH3C00, %297
  %299 = insertelement <4 x half> poison, half %298, i64 0
  %300 = shufflevector <4 x half> %299, <4 x half> poison, <4 x i32> zeroinitializer
  %301 = fmul fast <4 x half> %300, %231
  %302 = fadd fast <4 x half> %301, %296
  %303 = fptrunc float %241 to half
  %304 = fptrunc float %237 to half
  %305 = fptrunc float %239 to half
  %306 = fsub fast half %99, %305
  %307 = fsub fast half %304, %305
  %308 = fdiv fast half %306, %307
  %309 = tail call fast half @air.clamp.f16(half %308, half 0xH0000, half 0xH3C00) #2
  %310 = fmul fast half %309, 0xH4000
  %311 = fsub fast half 0xH4200, %310
  %312 = fmul fast half %309, %309
  %313 = fmul fast half %312, %303
  %314 = fmul fast half %313, %311
  %315 = fsub fast half 0xH3C00, %303
  %316 = fadd fast half %315, %314
  %317 = fptrunc float %235 to half
  %318 = insertelement <4 x half> poison, half %317, i64 0
  %319 = shufflevector <4 x half> %318, <4 x half> poison, <4 x i32> zeroinitializer
  %320 = fmul fast <4 x half> %319, %187
  %321 = insertelement <4 x half> poison, half %316, i64 0
  %322 = shufflevector <4 x half> %321, <4 x half> poison, <4 x i32> zeroinitializer
  %323 = fmul fast <4 x half> %320, %322
  %324 = fadd fast <4 x half> %302, %323
  ret <4 x half> %324
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #1

; Function Attrs: nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.mix.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x half> @_Z15frost_generator14RasterizerDataf32ForegroundEffectShaderParametersN5metal9texture2dIDhLNS1_6accessE0ELNS1_16memory_coherenceE0EvEENS1_7samplerEDhDh(<4 x float> %0, <2 x float> %1, <2 x float> %2, <2 x float> %3, <2 x half> %4, <2 x half> %5, <2 x half> %6, <2 x float> %7, <2 x float> %8, [8 x i8] %9, float noundef %10, i32 %11, <2 x float> %12, <2 x float> %13, <2 x float> %14, float %15, <2 x float> %16, float %17, float %18, float %19, float %20, float %21, float %22, float %23, float %24, float %25, float %26, float %27, float %28, float %29, float %30, float %31, float %32, ptr addrspace(1) %33, ptr addrspace(2) readonly captures(none) %34, half noundef %35, half noundef %36) unnamed_addr #0 {
  %38 = fmul fast float %27, 0x3F9EB80000000000
  %39 = fmul fast float %27, 0x3FA47C0000000000
  %40 = fmul fast float %27, 2.000000e+00
  %41 = fmul fast float %27, 1.250000e+00
  %42 = fmul fast float %27, 7.500000e-01
  %43 = insertelement <4 x half> poison, half %35, i64 0
  %44 = shufflevector <4 x half> %43, <4 x half> poison, <4 x i32> zeroinitializer
  br label %46

45:                                               ; preds = %46
  ret <4 x half> %99

46:                                               ; preds = %46, %37
  %47 = phi i32 [ 0, %37 ], [ %100, %46 ]
  %48 = phi <4 x half> [ zeroinitializer, %37 ], [ %99, %46 ]
  %49 = lshr exact i32 %47, 16
  %50 = icmp eq i32 %47, 0
  %51 = icmp eq i32 %47, 65536
  %52 = select i1 %50, float 0.000000e+00, float 0x3F847C0000000000
  %53 = select fast i1 %51, float %38, float %52
  %54 = icmp eq i32 %47, 131072
  %55 = select i1 %54, float %39, float %53
  %56 = fptrunc float %55 to half
  %57 = select fast i1 %50, float %40, float %27
  %58 = select i1 %51, float %41, float %57
  %59 = select i1 %54, float %42, float %58
  %60 = fptrunc float %59 to half
  %61 = add nsw i32 %49, %11
  %62 = tail call fast half @air.convert.f.f16.s.i32(i32 %61) #2
  %63 = fpext half %62 to float
  %64 = fmul fast float %63, 0x40290C0000000000
  %65 = tail call fast float @air.fast_fract.f32(float %64) #2
  %66 = insertelement <2 x float> undef, float %65, i64 0
  %67 = fmul fast float %63, 3.518750e+01
  %68 = tail call fast float @air.fast_fract.f32(float %67) #2
  %69 = insertelement <2 x float> %66, float %68, i64 1
  %70 = fadd fast <2 x float> %69, splat (float 0x4039880000000000)
  %71 = tail call fast float @air.dot.v2f32(<2 x float> %69, <2 x float> %70) #2
  %72 = insertelement <2 x float> poison, float %71, i64 0
  %73 = shufflevector <2 x float> %72, <2 x float> poison, <2 x i32> zeroinitializer
  %74 = fadd fast <2 x float> %73, %69
  %75 = extractelement <2 x float> %74, i64 0
  %76 = extractelement <2 x float> %74, i64 1
  %77 = fmul fast float %75, %76
  %78 = tail call fast float @air.fast_fract.f32(float %77) #2
  %79 = fptrunc float %78 to half
  %80 = fmul fast half %60, %36
  %81 = fpext half %79 to float
  %82 = fmul fast float %81, 0x4040374BC0000000
  %83 = tail call fast fastcc <4 x half> @_Z11frost_layerDv2_DhS_DhfDhN5metal9texture2dIDhLNS0_6accessE0ELNS0_16memory_coherenceE0EvEENS0_7samplerEDhfDhDh(<2 x half> noundef %4, <2 x half> noundef %5, half noundef %80, float noundef %82, half noundef %62, ptr addrspace(1) %33, ptr addrspace(2) %34, half noundef 0xH0000, float noundef %10, half noundef %56, half noundef 0xH3A66) #8
  %84 = fmul fast <4 x half> %83, %44
  %85 = extractelement <4 x half> %84, i64 3
  %86 = fsub fast half 0xH3C00, %85
  %87 = insertelement <4 x half> poison, half %86, i64 0
  %88 = shufflevector <4 x half> %87, <4 x half> poison, <4 x i32> zeroinitializer
  %89 = fmul fast <4 x half> %88, %48
  %90 = fadd fast <4 x half> %89, %84
  %91 = fmul fast float %81, 0x4035C2D0E0000000
  %92 = tail call fast fastcc <4 x half> @_Z11frost_layerDv2_DhS_DhfDhN5metal9texture2dIDhLNS0_6accessE0ELNS0_16memory_coherenceE0EvEENS0_7samplerEDhfDhDh(<2 x half> noundef %4, <2 x half> noundef %5, half noundef %80, float noundef %91, half noundef %62, ptr addrspace(1) %33, ptr addrspace(2) %34, half noundef 0xH3800, float noundef %10, half noundef %56, half noundef 0xH3AB8) #8
  %93 = fmul fast <4 x half> %92, %44
  %94 = extractelement <4 x half> %93, i64 3
  %95 = fsub fast half 0xH3C00, %94
  %96 = insertelement <4 x half> poison, half %95, i64 0
  %97 = shufflevector <4 x half> %96, <4 x half> poison, <4 x i32> zeroinitializer
  %98 = fmul fast <4 x half> %90, %97
  %99 = fadd fast <4 x half> %98, %93
  %100 = add nuw nsw i32 %47, 65536
  %101 = icmp ult i32 %47, 196608
  br i1 %101, label %46, label %45, !llvm.loop !58
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x half> @_Z11frost_layerDv2_DhS_DhfDhN5metal9texture2dIDhLNS0_6accessE0ELNS0_16memory_coherenceE0EvEENS0_7samplerEDhfDhDh(<2 x half> noundef %0, <2 x half> noundef %1, half noundef %2, float noundef %3, half noundef %4, ptr addrspace(1) %5, ptr addrspace(2) readonly captures(none) %6, half noundef %7, float noundef %8, half noundef %9, half noundef %10) unnamed_addr #4 {
  %12 = insertelement <2 x half> poison, half %2, i64 0
  %13 = shufflevector <2 x half> %12, <2 x half> poison, <2 x i32> zeroinitializer
  %14 = fmul fast <2 x half> %13, %0
  %15 = insertelement <2 x half> poison, half %7, i64 0
  %16 = shufflevector <2 x half> %15, <2 x half> poison, <2 x i32> zeroinitializer
  %17 = fadd fast <2 x half> %16, %14
  %18 = tail call fast fastcc <2 x half> @___metal_fract_v2half(<2 x half> %17, i32 0) #10
  %19 = tail call fast <2 x half> @air.floor.v2f16(<2 x half> %17) #2
  %20 = fpext half %4 to float
  %21 = fadd fast float %20, %3
  %22 = fmul fast float %21, 0x40290C0000000000
  %23 = tail call fast float @air.fast_fract.f32(float %22) #2
  %24 = insertelement <2 x float> undef, float %23, i64 0
  %25 = fmul fast float %21, 3.518750e+01
  %26 = tail call fast float @air.fast_fract.f32(float %25) #2
  %27 = insertelement <2 x float> %24, float %26, i64 1
  %28 = fadd fast <2 x float> %27, splat (float 0x4039880000000000)
  %29 = tail call fast float @air.dot.v2f32(<2 x float> %27, <2 x float> %28) #2
  %30 = insertelement <2 x float> poison, float %29, i64 0
  %31 = shufflevector <2 x float> %30, <2 x float> poison, <2 x i32> zeroinitializer
  %32 = fadd fast <2 x float> %31, %27
  %33 = extractelement <2 x float> %32, i64 0
  %34 = extractelement <2 x float> %32, i64 1
  %35 = fmul fast float %33, %34
  %36 = tail call fast float @air.fast_fract.f32(float %35) #2
  %37 = fptrunc float %36 to half
  %38 = insertelement <2 x half> undef, half %37, i64 0
  %39 = tail call fast float @air.fast_fract.f32(float %3) #2
  %40 = fptrunc float %39 to half
  %41 = insertelement <2 x half> %38, half %40, i64 1
  %42 = fadd fast <2 x half> %41, %19
  %43 = fmul fast <2 x half> %42, <half 0xH42B8, half 0xH4115>
  %44 = tail call fast fastcc <2 x half> @___metal_fract_v2half(<2 x half> %43, i32 0) #10
  %45 = fadd fast <2 x half> %44, splat (half 0xH41B5)
  %46 = tail call fast half @air.dot.v2f16(<2 x half> %44, <2 x half> %45) #2
  %47 = insertelement <2 x half> poison, half %46, i64 0
  %48 = shufflevector <2 x half> %47, <2 x half> poison, <2 x i32> zeroinitializer
  %49 = fadd fast <2 x half> %48, %44
  %50 = extractelement <2 x half> %49, i64 0
  %51 = extractelement <2 x half> %49, i64 1
  %52 = fmul fast half %50, %51
  %53 = tail call fast half @air.fract.f16(half %52) #2
  %54 = fadd fast <2 x half> %18, splat (half 0xHB800)
  %55 = fmul fast half %53, 0xH487C
  %56 = tail call fast half @air.fract.f16(half %55) #2
  %57 = fmul fast half %56, 0xH4648
  %58 = tail call fast half @air.sin.f16(half %57) #2
  %59 = tail call fast half @air.cos.f16(half %57) #2
  %60 = fneg fast half %58
  %61 = insertelement <2 x half> undef, half %59, i64 0
  %62 = insertelement <2 x half> %61, half %60, i64 1
  %63 = insertelement <2 x half> undef, half %58, i64 0
  %64 = insertelement <2 x half> %63, half %59, i64 1
  %65 = tail call fast half @air.dot.v2f16(<2 x half> %54, <2 x half> %62) #2
  %66 = insertelement <2 x half> undef, half %65, i64 0
  %67 = tail call fast half @air.dot.v2f16(<2 x half> %54, <2 x half> %64) #2
  %68 = insertelement <2 x half> %66, half %67, i64 1
  %69 = fmul fast half %53, 0xH47F6
  %70 = tail call fast half @air.fract.f16(half %69) #2
  %71 = fsub fast half 0xH3C00, %10
  %72 = fmul fast half %71, 0xH3266
  %73 = fsub fast half 0xH3C00, %72
  %74 = tail call fast half @air.mix.f16(half %10, half %73, half %70) #2
  %75 = insertelement <2 x half> poison, half %74, i64 0
  %76 = shufflevector <2 x half> %75, <2 x half> poison, <2 x i32> zeroinitializer
  %77 = fmul fast <2 x half> %76, %68
  %78 = extractelement <2 x half> %1, i64 0
  %79 = fadd fast half %78, 0xHB800
  %80 = tail call fast half @air.fabs.f16(half %79) #2
  %81 = extractelement <2 x half> %1, i64 1
  %82 = fadd fast half %81, 0xHB800
  %83 = tail call fast half @air.fabs.f16(half %82) #2
  %84 = fsub fast half 0xH3800, %83
  %85 = fadd fast half %80, 0xH3800
  %86 = fmul fast half %84, %85
  %87 = fmul fast half %53, 0xH41D2
  %88 = tail call fast half @air.fract.f16(half %87) #2
  %89 = fmul fast half %88, 0xH38CD
  %90 = fadd fast half %9, 0xH3800
  %91 = fsub fast half %90, %80
  %92 = fadd fast half %91, %86
  %93 = fadd fast half %92, %89
  %94 = fmul fast float %8, 0x3FC99999A0000000
  %95 = fpext half %93 to float
  %96 = fadd fast float %94, -2.500000e-01
  %97 = fsub fast float %96, %95
  %98 = tail call fast float @air.fast_fmin.f32(float %97, float 1.000000e+00) #2
  %99 = fptrunc float %98 to half
  %100 = tail call fast half @air.dot.v2f16(<2 x half> %77, <2 x half> %77) #2
  %101 = tail call fast half @air.sqrt.f16(half %100) #2
  %102 = fsub fast half 0xHB400, %99
  %103 = fadd fast half %102, %101
  %104 = fmul fast half %103, 0xHC400
  %105 = tail call fast half @air.clamp.f16(half %104, half 0xH0000, half 0xH3C00) #2
  %106 = fmul fast half %105, %105
  %107 = fmul fast half %105, 0xH4000
  %108 = fsub fast half 0xH4200, %107
  %109 = fmul fast half %106, %108
  %110 = fmul fast <2 x half> %77, splat (half 0xH3800)
  %111 = fmul fast half %53, 0xH43BF
  %112 = tail call fast half @air.fract.f16(half %111) #2
  %113 = fcmp fast ogt half %112, 0xH3800
  %114 = select fast i1 %113, half 0xH3400, half 0xHB400
  %115 = fmul fast half %53, 0xHC55F
  %116 = tail call fast half @air.fract.f16(half %115) #2
  %117 = fcmp fast ogt half %116, 0xH3800
  %118 = select fast i1 %117, half 0xH3400, half 0xHB400
  %119 = insertelement <2 x half> undef, half %114, i64 0
  %120 = insertelement <2 x half> %119, half %118, i64 1
  %121 = fadd fast <2 x half> %110, splat (half 0xH3800)
  %122 = fadd fast <2 x half> %121, %120
  %123 = select fast i1 %113, <2 x half> <half 0xH3800, half 0xH3C00>, <2 x half> <half 0xH0000, half 0xH3800>
  %124 = select fast i1 %117, <2 x half> <half 0xH3800, half 0xH3C00>, <2 x half> <half 0xH0000, half 0xH3800>
  %125 = shufflevector <2 x half> %123, <2 x half> %124, <2 x i32> <i32 0, i32 2>
  %126 = shufflevector <2 x half> %123, <2 x half> %124, <2 x i32> <i32 1, i32 3>
  %127 = tail call fast <2 x half> @air.clamp.v2f16(<2 x half> %122, <2 x half> %125, <2 x half> %126) #2
  %128 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %127) #2
  %129 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) %6, <2 x float> %128, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %130 = extractvalue { <4 x half>, i8 } %129, 0
  %131 = fmul fast half %70, 0xH3800
  %132 = fadd fast half %131, 0xH3800
  %133 = insertelement <4 x half> poison, half %132, i64 0
  %134 = shufflevector <4 x half> %133, <4 x half> poison, <4 x i32> zeroinitializer
  %135 = fmul fast <4 x half> %130, %134
  %136 = shufflevector <4 x half> %135, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %137 = shufflevector <4 x half> %135, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %138 = fmul fast <3 x half> %137, %136
  %139 = shufflevector <3 x half> %138, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %140 = shufflevector <4 x half> %139, <4 x half> %135, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %141 = insertelement <4 x half> poison, half %109, i64 0
  %142 = fmul fast half %99, 0xH3800
  %143 = fadd fast half %142, 0xH3800
  %144 = insertelement <4 x half> poison, half %143, i64 0
  %145 = fmul fast <4 x half> %141, %144
  %146 = shufflevector <4 x half> %145, <4 x half> poison, <4 x i32> zeroinitializer
  %147 = fmul fast <4 x half> %146, %140
  %148 = tail call fast <4 x half> @air.saturate.v4f16(<4 x half> %147) #2
  ret <4 x half> %148
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.saturate.v4f16(<4 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.clamp.v2f16(<2 x half>, <2 x half>, <2 x half>) local_unnamed_addr #1

; Function Attrs: nounwind willreturn memory(none)
declare half @air.fract.f16(half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sqrt.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fabs.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.cos.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sin.f16(half) local_unnamed_addr #1

define internal fastcc <2 x half> @___metal_fract_v2half(<2 x half> %0, i32 %1) unnamed_addr #5 {
  %3 = extractelement <2 x half> %0, i64 0
  %4 = tail call fastcc half @_Z13_target_fractDh(half %3)
  %5 = insertelement <2 x half> undef, half %4, i64 0
  %6 = extractelement <2 x half> %0, i64 1
  %7 = tail call fastcc half @_Z13_target_fractDh(half %6)
  %8 = insertelement <2 x half> %5, half %7, i64 1
  ret <2 x half> %8
}

; Function Attrs: nounwind memory(none)
define internal fastcc half @_Z13_target_fractDh(half %0) unnamed_addr #6 {
  %2 = tail call half @air.fract.f16(half %0) #11
  ret half %2
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.floor.v2f16(<2 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.convert.f.f16.s.i32(i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x half> @_Z17frost_layer_edgesDv2_DhS_DhfDhN5metal9texture2dIDhLNS0_6accessE0ELNS0_16memory_coherenceE0EvEENS0_7samplerEDhfDhDh(<2 x half> noundef %0, <2 x half> noundef %1, half noundef %2, float noundef %3, half noundef %4, ptr addrspace(1) %5, ptr addrspace(2) readonly captures(none) %6, half noundef %7, float noundef %8, half noundef %9, half %10) unnamed_addr #4 {
  %12 = insertelement <2 x half> poison, half %2, i64 0
  %13 = shufflevector <2 x half> %12, <2 x half> poison, <2 x i32> zeroinitializer
  %14 = fmul fast <2 x half> %13, %0
  %15 = insertelement <2 x half> poison, half %7, i64 0
  %16 = shufflevector <2 x half> %15, <2 x half> poison, <2 x i32> zeroinitializer
  %17 = fadd fast <2 x half> %16, %14
  %18 = tail call fast fastcc <2 x half> @___metal_fract_v2half(<2 x half> %17, i32 0) #10
  %19 = tail call fast <2 x half> @air.floor.v2f16(<2 x half> %17) #2
  %20 = fpext half %4 to float
  %21 = fadd fast float %20, %3
  %22 = fmul fast float %21, 0x40290C0000000000
  %23 = tail call fast float @air.fast_fract.f32(float %22) #2
  %24 = insertelement <2 x float> undef, float %23, i64 0
  %25 = fmul fast float %21, 3.518750e+01
  %26 = tail call fast float @air.fast_fract.f32(float %25) #2
  %27 = insertelement <2 x float> %24, float %26, i64 1
  %28 = fadd fast <2 x float> %27, splat (float 0x4039880000000000)
  %29 = tail call fast float @air.dot.v2f32(<2 x float> %27, <2 x float> %28) #2
  %30 = insertelement <2 x float> poison, float %29, i64 0
  %31 = shufflevector <2 x float> %30, <2 x float> poison, <2 x i32> zeroinitializer
  %32 = fadd fast <2 x float> %31, %27
  %33 = extractelement <2 x float> %32, i64 0
  %34 = extractelement <2 x float> %32, i64 1
  %35 = fmul fast float %33, %34
  %36 = tail call fast float @air.fast_fract.f32(float %35) #2
  %37 = fptrunc float %36 to half
  %38 = insertelement <2 x half> undef, half %37, i64 0
  %39 = tail call fast float @air.fast_fract.f32(float %3) #2
  %40 = fptrunc float %39 to half
  %41 = insertelement <2 x half> %38, half %40, i64 1
  %42 = fadd fast <2 x half> %41, %19
  %43 = fmul fast <2 x half> %42, <half 0xH42B8, half 0xH4115>
  %44 = tail call fast fastcc <2 x half> @___metal_fract_v2half(<2 x half> %43, i32 0) #10
  %45 = fadd fast <2 x half> %44, splat (half 0xH41B5)
  %46 = tail call fast half @air.dot.v2f16(<2 x half> %44, <2 x half> %45) #2
  %47 = insertelement <2 x half> poison, half %46, i64 0
  %48 = shufflevector <2 x half> %47, <2 x half> poison, <2 x i32> zeroinitializer
  %49 = fadd fast <2 x half> %48, %44
  %50 = extractelement <2 x half> %49, i64 0
  %51 = extractelement <2 x half> %49, i64 1
  %52 = fmul fast half %50, %51
  %53 = tail call fast half @air.fract.f16(half %52) #2
  %54 = fadd fast <2 x half> %18, splat (half 0xHB800)
  %55 = fmul fast half %53, 0xH487C
  %56 = tail call fast half @air.fract.f16(half %55) #2
  %57 = fmul fast half %56, 0xH4648
  %58 = tail call fast half @air.sin.f16(half %57) #2
  %59 = tail call fast half @air.cos.f16(half %57) #2
  %60 = fneg fast half %58
  %61 = insertelement <2 x half> undef, half %59, i64 0
  %62 = insertelement <2 x half> %61, half %60, i64 1
  %63 = insertelement <2 x half> undef, half %58, i64 0
  %64 = insertelement <2 x half> %63, half %59, i64 1
  %65 = tail call fast half @air.dot.v2f16(<2 x half> %54, <2 x half> %62) #2
  %66 = insertelement <2 x half> undef, half %65, i64 0
  %67 = tail call fast half @air.dot.v2f16(<2 x half> %54, <2 x half> %64) #2
  %68 = insertelement <2 x half> %66, half %67, i64 1
  %69 = fmul fast half %53, 0xH43F0
  %70 = tail call fast half @air.fract.f16(half %69) #2
  %71 = fmul fast half %70, 0xH34CD
  %72 = fadd fast half %71, 0xH3CCD
  %73 = insertelement <2 x half> poison, half %72, i64 0
  %74 = shufflevector <2 x half> %73, <2 x half> poison, <2 x i32> zeroinitializer
  %75 = fmul fast <2 x half> %74, %68
  %76 = extractelement <2 x half> %1, i64 0
  %77 = fadd fast half %76, 0xHB800
  %78 = tail call fast half @air.fabs.f16(half %77) #2
  %79 = extractelement <2 x half> %1, i64 1
  %80 = fadd fast half %79, 0xHB800
  %81 = tail call fast half @air.fabs.f16(half %80) #2
  %82 = fsub fast half 0xH3800, %81
  %83 = fadd fast half %78, 0xH3800
  %84 = fmul fast half %82, %83
  %85 = fmul fast half %53, 0xH41D2
  %86 = tail call fast half @air.fract.f16(half %85) #2
  %87 = fmul fast half %86, 0xH38CD
  %88 = fadd fast half %9, 0xH3800
  %89 = fsub fast half %88, %78
  %90 = fadd fast half %89, %84
  %91 = fadd fast half %90, %87
  %92 = fmul fast float %8, 0x3FC99999A0000000
  %93 = fpext half %91 to float
  %94 = fadd fast float %92, -2.500000e-01
  %95 = fsub fast float %94, %93
  %96 = tail call fast float @air.fast_fmin.f32(float %95, float 1.000000e+00) #2
  %97 = fptrunc float %96 to half
  %98 = tail call fast half @air.dot.v2f16(<2 x half> %75, <2 x half> %75) #2
  %99 = tail call fast half @air.sqrt.f16(half %98) #2
  %100 = fsub fast half 0xHB400, %97
  %101 = fadd fast half %100, %99
  %102 = fmul fast half %101, 0xHC400
  %103 = tail call fast half @air.clamp.f16(half %102, half 0xH0000, half 0xH3C00) #2
  %104 = fmul fast half %103, %103
  %105 = fmul fast half %103, 0xH4000
  %106 = fsub fast half 0xH4200, %105
  %107 = fmul fast half %104, %106
  %108 = fmul fast half %53, 0xH4843
  %109 = tail call fast half @air.fract.f16(half %108) #2
  %110 = fpext half %109 to float
  %111 = fmul fast float %110, 0x3FC99999A0000000
  %112 = fptrunc float %111 to half
  %113 = insertelement <2 x half> undef, half %112, i64 0
  %114 = fmul fast half %53, 0xH476F
  %115 = tail call fast half @air.fract.f16(half %114) #2
  %116 = fpext half %115 to float
  %117 = fmul fast float %116, 0x3FC99999A0000000
  %118 = fptrunc float %117 to half
  %119 = insertelement <2 x half> %113, half %118, i64 1
  %120 = fadd fast <2 x half> %75, %119
  %121 = fmul fast <2 x half> %120, splat (half 0xH3800)
  %122 = fmul fast half %53, 0xH43BF
  %123 = tail call fast half @air.fract.f16(half %122) #2
  %124 = fcmp fast ogt half %123, 0xH3800
  %125 = select fast i1 %124, half 0xH3400, half 0xHB400
  %126 = fmul fast half %53, 0xHC55F
  %127 = tail call fast half @air.fract.f16(half %126) #2
  %128 = fcmp fast ogt half %127, 0xH3800
  %129 = select fast i1 %128, half 0xH3400, half 0xHB400
  %130 = insertelement <2 x half> undef, half %125, i64 0
  %131 = insertelement <2 x half> %130, half %129, i64 1
  %132 = fadd fast <2 x half> %131, splat (half 0xH3800)
  %133 = fadd fast <2 x half> %132, %121
  %134 = select fast i1 %124, <2 x half> <half 0xH3800, half 0xH3C00>, <2 x half> <half 0xH0000, half 0xH3800>
  %135 = select fast i1 %128, <2 x half> <half 0xH3800, half 0xH3C00>, <2 x half> <half 0xH0000, half 0xH3800>
  %136 = shufflevector <2 x half> %134, <2 x half> %135, <2 x i32> <i32 0, i32 2>
  %137 = shufflevector <2 x half> %134, <2 x half> %135, <2 x i32> <i32 1, i32 3>
  %138 = tail call fast <2 x half> @air.clamp.v2f16(<2 x half> %133, <2 x half> %136, <2 x half> %137) #2
  %139 = extractelement <2 x half> %138, i64 1
  %140 = fsub fast half 0xH3C00, %139
  %141 = insertelement <2 x half> %138, half %140, i64 1
  %142 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %141) #2
  %143 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) %6, <2 x float> %142, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #9
  %144 = extractvalue { <4 x half>, i8 } %143, 0
  %145 = fmul fast half %53, 0xH47F6
  %146 = tail call fast half @air.fract.f16(half %145) #2
  %147 = fmul fast half %146, 0xH3266
  %148 = fadd fast half %147, 0xH399A
  %149 = insertelement <4 x half> poison, half %148, i64 0
  %150 = shufflevector <4 x half> %149, <4 x half> poison, <4 x i32> zeroinitializer
  %151 = fmul fast <4 x half> %150, %144
  %152 = shufflevector <4 x half> %151, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %153 = shufflevector <4 x half> %151, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %154 = fmul fast <3 x half> %153, %152
  %155 = shufflevector <3 x half> %154, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %156 = shufflevector <4 x half> %155, <4 x half> %151, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %157 = insertelement <4 x half> poison, half %107, i64 0
  %158 = fmul fast half %97, 0xH3800
  %159 = fadd fast half %158, 0xH3800
  %160 = insertelement <4 x half> poison, half %159, i64 0
  %161 = fmul fast <4 x half> %157, %160
  %162 = shufflevector <4 x half> %161, <4 x half> poison, <4 x i32> zeroinitializer
  %163 = fmul fast <4 x half> %162, %156
  %164 = tail call fast <4 x half> @air.saturate.v4f16(<4 x half> %163) #2
  ret <4 x half> %164
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.u.v2i1(<2 x i1>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.fabs.v2f16(<2 x half>) local_unnamed_addr #1

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #5 = { "frame-pointer"="all" "min-legal-vector-width"="32" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind memory(none) "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { convergent nobuiltin nounwind "no-builtins" }
attributes #8 = { convergent nobuiltin "no-builtins" }
attributes #9 = { convergent nounwind willreturn memory(argmem: read) }
attributes #10 = { nounwind }
attributes #11 = { nounwind memory(none) }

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
!15 = !{ptr @frost_fragment, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !31, !32}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(2uvDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"uv"}
!21 = !{i32 2, !"air.fragment_input", !"generated(12backgroundUVDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"backgroundUV"}
!22 = !{i32 3, !"air.fragment_input", !"generated(8aspectUVDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"aspectUV", !"air.arg_unused"}
!23 = !{i32 4, !"air.fragment_input", !"generated(14initalAspactUVDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"initalAspactUV"}
!24 = !{i32 5, !"air.fragment_input", !"generated(9croppedUVDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"croppedUV"}
!25 = !{i32 6, !"air.fragment_input", !"generated(6borderDv2_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half2", !"air.arg_name", !"border"}
!26 = !{i32 7, !"air.fragment_input", !"generated(15dropletUVScaledDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaled", !"air.arg_unused"}
!27 = !{i32 8, !"air.fragment_input", !"generated(17dropletUVScaledUpDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaledUp", !"air.arg_unused"}
!28 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"myTime"}
!29 = !{i32 10, !"air.buffer", !"air.buffer_size", i32 112, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !30, !"air.arg_type_size", i32 112, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"ForegroundEffectShaderParameters", !"air.arg_name", !"fc"}
!30 = !{i32 0, i32 4, i32 0, !"int", !"randomSeed", i32 8, i32 8, i32 0, !"float2", !"drawableSizeRatioWithBackground", i32 16, i32 8, i32 0, !"float2", !"drawableSize", i32 24, i32 8, i32 0, !"float2", !"normalizedPositionInBackground", i32 32, i32 4, i32 0, !"float", !"drawableAspectRatio", i32 40, i32 8, i32 0, !"float2", !"initalDrawableSize", i32 48, i32 4, i32 0, !"float", !"initalAspectRatio", i32 52, i32 4, i32 0, !"float", !"invertedInitalAspectRatio", i32 56, i32 4, i32 0, !"float", !"horizontalScaleFactor", i32 60, i32 4, i32 0, !"float", !"dropletsScale", i32 64, i32 4, i32 0, !"float", !"dropletsRefractionStrength", i32 68, i32 4, i32 0, !"float", !"dropletsHighlightStrength", i32 72, i32 4, i32 0, !"float", !"dropletsLayer1Opacity", i32 76, i32 4, i32 0, !"float", !"dropletsStillDensity", i32 80, i32 4, i32 0, !"float", !"dropletsMovingDensity", i32 84, i32 4, i32 0, !"float", !"dropletsNotMovingTimeMultiplyer", i32 88, i32 4, i32 0, !"float", !"frostScale", i32 92, i32 4, i32 0, !"float", !"frostLayer1OverlayOpacity", i32 96, i32 4, i32 0, !"float", !"frostLayer2AdditivetOpacity", i32 100, i32 4, i32 0, !"float", !"frostAdditiveMaskTop", i32 104, i32 4, i32 0, !"float", !"frostAdditiveMaskBottom", i32 108, i32 4, i32 0, !"float", !"frostAdditiveMaskAmount"}
!31 = !{i32 11, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"backgroundBlurTexture"}
!32 = !{i32 12, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"frostSpriteTexture"}
!33 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!34 = !{!35}
!35 = distinct !{!35, !36, !"air-alias-scope-arg(10)"}
!36 = distinct !{!36, !"air-alias-scopes(frost_fragment)"}
!37 = !{!38, !39}
!38 = distinct !{!38, !36, !"air-alias-scope-arg(9)"}
!39 = distinct !{!39, !36, !"air-alias-scope-textures"}
!40 = !{!41, !42, i64 0}
!41 = !{!"_ZTS32ForegroundEffectShaderParameters", !42, i64 0, !45, i64 8, !45, i64 16, !45, i64 24, !45, i64 32, !45, i64 40, !45, i64 48, !45, i64 52, !45, i64 56, !45, i64 60, !45, i64 64, !45, i64 68, !45, i64 72, !45, i64 76, !45, i64 80, !45, i64 84, !45, i64 88, !45, i64 92, !45, i64 96, !45, i64 100, !45, i64 104, !45, i64 108}
!42 = !{!"int", !43, i64 0}
!43 = !{!"omnipotent char", !44, i64 0}
!44 = !{!"Simple C++ TBAA"}
!45 = !{!"float", !43, i64 0}
!46 = !{!45, !45, i64 0}
!47 = !{!38}
!48 = !{!35, !39}
!49 = !{i64 0, i64 4, !50, i64 8, i64 8, !46, i64 16, i64 8, !46, i64 24, i64 8, !46, i64 32, i64 4, !46, i64 40, i64 8, !46, i64 48, i64 4, !46, i64 52, i64 4, !46, i64 56, i64 4, !46, i64 60, i64 4, !46, i64 64, i64 4, !46, i64 68, i64 4, !46, i64 72, i64 4, !46, i64 76, i64 4, !46, i64 80, i64 4, !46, i64 84, i64 4, !46, i64 88, i64 4, !46, i64 92, i64 4, !46, i64 96, i64 4, !46, i64 100, i64 4, !46, i64 104, i64 4, !46, i64 108, i64 4, !46}
!50 = !{!42, !42, i64 0}
!51 = !{i64 0, i64 4, !46, i64 4, i64 4, !46, i64 8, i64 4, !46, i64 12, i64 4, !46, i64 16, i64 4, !46, i64 20, i64 4, !46, i64 24, i64 4, !46, i64 28, i64 4, !46, i64 32, i64 4, !46, i64 36, i64 4, !46, i64 40, i64 4, !46, i64 44, i64 4, !46, i64 48, i64 4, !46, i64 52, i64 4, !46, i64 56, i64 4, !46}
!52 = !{i64 0, i64 4, !46, i64 4, i64 4, !46, i64 8, i64 4, !46, i64 12, i64 4, !46, i64 16, i64 4, !46, i64 20, i64 4, !46}
!53 = !{i64 0, i64 4, !46, i64 4, i64 4, !46, i64 8, i64 4, !46, i64 12, i64 4, !46, i64 16, i64 4, !46}
!54 = !{i64 0, i64 4, !46, i64 4, i64 4, !46, i64 8, i64 4, !46, i64 12, i64 4, !46}
!55 = !{i64 0, i64 4, !46, i64 4, i64 4, !46, i64 8, i64 4, !46}
!56 = !{i64 0, i64 4, !46, i64 4, i64 4, !46}
!57 = !{i64 0, i64 4, !46}
!58 = distinct !{!58, !59}
!59 = !{!"llvm.loop.mustprogress"}
