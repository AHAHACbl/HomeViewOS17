source_filename = "quadHeightfieldFragment"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.LightingInfo = type { <3 x float>, <3 x float>, <2 x float>, <2 x float>, float, float, float, <3 x float>, <2 x float>, <2 x float>, float, float, float, <3 x float>, <2 x float>, <2 x float>, float, float, float, <3 x float>, <3 x float>, float, float, [8 x i8] }
%struct.ParallaxDepthInfo = type { float, float, float, float, float, float, %"struct.metal::matrix.7" }
%"struct.metal::matrix.7" = type { [4 x <4 x float>] }
%struct.Material = type { float, float, <3 x float>, float, float, <3 x float>, float, [12 x i8] }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797600561737, i64 0], align 8

; Function Attrs: convergent nofree nounwind memory(read)
define <{ <4 x half> }> @quadHeightfieldFragment(<4 x float> %0, <3 x float> %1, <3 x half> %2, <2 x float> %3, <3 x float> %4, <4 x float> %5, <3 x half> %6, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %7, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(208) "air-buffer-no-alias" %8, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(96) "air-buffer-no-alias" %9, ptr addrspace(1) %10, ptr addrspace(1) %11, ptr addrspace(1) %12, ptr addrspace(1) %13) local_unnamed_addr #0 {
  %15 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 1
  %16 = load <3 x float>, ptr addrspace(2) %15, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %17 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %16) #3
  %18 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 21
  %19 = load float, ptr addrspace(2) %18, align 16, !tbaa !48, !alias.scope !41, !noalias !44
  %20 = fptrunc float %19 to half
  %21 = insertelement <3 x half> poison, half %20, i64 0
  %22 = shufflevector <3 x half> %21, <3 x half> poison, <3 x i32> zeroinitializer
  %23 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %17, <3 x half> <half 0xH0000, half 0xH0000, half 0xHBC00>, <3 x half> %22) #3
  %24 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %3, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %25 = extractvalue { <4 x half>, i8 } %24, 0
  %26 = extractelement <4 x half> %25, i64 0
  %27 = extractelement <3 x float> %4, i64 1
  %28 = extractelement <3 x float> %4, i64 0
  %29 = tail call fast float @air.fast_atan2.f32(float %27, float %28) #3
  %30 = fadd fast float %29, 0x4012D97C80000000
  %31 = tail call fast float @air.fast_fmod.f32(float %30, float 0x401921FB60000000) #3
  %32 = fmul fast float %31, 0x3FFE8EC880000000
  %33 = fadd fast float %32, 5.000000e-01
  %34 = tail call fast float @air.fast_trunc.f32(float %33) #3
  %35 = fmul fast float %34, 0x3FE0C15240000000
  %36 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 3
  %37 = load float, ptr addrspace(2) %36, align 4, !tbaa !51, !alias.scope !54, !noalias !55
  %38 = fadd fast float %37, 0x401921FB60000000
  %39 = tail call fast float @air.fast_fmod.f32(float %38, float 0x401921FB60000000) #3
  %40 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 4
  %41 = load float, ptr addrspace(2) %40, align 16, !tbaa !56, !alias.scope !54, !noalias !55
  %42 = fsub fast float 1.000000e+00, %41
  %43 = fsub fast float %35, %39
  %44 = tail call fast float @air.fast_fabs.f32(float %43) #3
  %45 = fadd fast float %43, 0x401921FB60000000
  %46 = tail call fast float @air.fast_fabs.f32(float %45) #3
  %47 = tail call fast float @air.fast_fmin.f32(float %44, float %46) #3
  %48 = fadd fast float %35, 0xC01921FB60000000
  %49 = fsub fast float %48, %39
  %50 = tail call fast float @air.fast_fabs.f32(float %49) #3
  %51 = tail call fast float @air.fast_fmin.f32(float %47, float %50) #3
  %52 = fmul fast float %51, %42
  %53 = fsub fast float 1.000000e+00, %52
  %54 = tail call fast float @air.fast_saturate.f32(float %53) #3
  %55 = fmul fast float %54, 2.000000e+00
  %56 = tail call fast float @air.fast_clamp.f32(float %55, float 0.000000e+00, float 1.000000e+00) #3
  %57 = fmul fast float %56, %56
  %58 = fmul fast float %56, 2.000000e+00
  %59 = fsub fast float 3.000000e+00, %58
  %60 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 5
  %61 = load float, ptr addrspace(2) %60, align 4, !tbaa !57, !alias.scope !54, !noalias !55
  %62 = fmul fast float %57, %61
  %63 = fmul fast float %62, %59
  %64 = fptrunc float %63 to half
  %65 = tail call fast half @air.mix.f16(half 0xH3C00, half %26, half %64) #3
  %66 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 1
  %67 = load float, ptr addrspace(2) %66, align 4, !tbaa !58, !alias.scope !54, !noalias !55
  %68 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 0
  %69 = load float, ptr addrspace(2) %68, align 16, !tbaa !59, !alias.scope !54, !noalias !55
  %70 = fdiv fast float 1.000000e+00, %69
  %71 = fmul fast float %67, 0x3FA9980000000000
  %72 = insertelement <3 x float> poison, float %71, i64 0
  %73 = shufflevector <3 x float> %72, <3 x float> poison, <3 x i32> zeroinitializer
  %74 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %6) #3
  %75 = fmul fast <3 x float> %73, %74
  %76 = extractelement <3 x half> %6, i64 2
  %77 = tail call fast half @air.fabs.f16(half %76) #3
  %78 = fpext half %77 to float
  %79 = insertelement <3 x float> poison, float %78, i64 0
  %80 = shufflevector <3 x float> %79, <3 x float> poison, <3 x i32> zeroinitializer
  %81 = fdiv fast <3 x float> %75, %80
  %82 = insertelement <2 x float> poison, float %70, i64 0
  %83 = shufflevector <2 x float> %82, <2 x float> poison, <2 x i32> zeroinitializer
  %84 = fpext half %65 to float
  %85 = fcmp fast olt half %65, 0xH3C00
  br i1 %85, label %91, label %106

86:                                               ; preds = %91
  %87 = fpext half %94 to float
  %88 = fpext half %102 to float
  %89 = fsub fast float 1.000000e+00, %87
  %90 = fcmp fast ogt float %89, %88
  br i1 %90, label %91, label %106, !llvm.loop !60

91:                                               ; preds = %86, %14
  %92 = phi half [ %94, %86 ], [ 0xH0000, %14 ]
  %93 = phi <3 x float> [ %95, %86 ], [ %4, %14 ]
  %94 = fadd fast half %92, 0xH2A66
  %95 = fadd fast <3 x float> %93, %81
  %96 = shufflevector <3 x float> %95, <3 x float> undef, <2 x i32> <i32 0, i32 1>
  %97 = fmul fast <2 x float> %96, %83
  %98 = fadd fast <2 x float> %97, splat (float 5.000000e-01)
  %99 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %98, i1 true, <2 x i32> zeroinitializer, i1 true, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %100 = extractvalue { <4 x half>, i8 } %99, 0
  %101 = extractelement <4 x half> %100, i64 0
  %102 = tail call fast half @air.mix.f16(half 0xH3C00, half %101, half %64) #3
  %103 = fcmp fast ugt half %94, 0xH3C00
  br i1 %103, label %104, label %86, !llvm.loop !60

104:                                              ; preds = %91
  %105 = fpext half %102 to float
  br label %106

106:                                              ; preds = %104, %86, %14
  %107 = phi float [ %105, %104 ], [ %84, %14 ], [ %88, %86 ]
  %108 = phi <3 x float> [ %95, %104 ], [ %4, %14 ], [ %95, %86 ]
  %109 = phi half [ %102, %104 ], [ %65, %14 ], [ %102, %86 ]
  %110 = phi <2 x float> [ %98, %104 ], [ %3, %14 ], [ %98, %86 ]
  %111 = fsub fast float 1.000000e+00, %107
  %112 = fmul fast float %111, %67
  %113 = fptrunc float %112 to half
  %114 = insertelement <3 x half> poison, half %113, i64 0
  %115 = shufflevector <3 x half> %114, <3 x half> poison, <3 x i32> zeroinitializer
  %116 = fmul fast <3 x half> %115, %23
  %117 = extractelement <3 x half> %23, i64 2
  %118 = shufflevector <3 x half> %23, <3 x half> undef, <3 x i32> <i32 2, i32 2, i32 2>
  %119 = fdiv fast <3 x half> %116, %118
  %120 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %119) #3
  %121 = fadd fast <3 x float> %120, %108
  %122 = fcmp fast olt half %109, 0xH3C00
  br i1 %122, label %123, label %169

123:                                              ; preds = %106
  %124 = shufflevector <3 x float> %121, <3 x float> undef, <2 x i32> <i32 0, i32 1>
  %125 = fmul fast <2 x float> %124, %83
  %126 = fadd fast <2 x float> %125, splat (float 5.000000e-01)
  %127 = extractelement <3 x half> %23, i64 1
  %128 = fneg fast half %127
  %129 = fpext half %128 to float
  %130 = insertelement <2 x float> undef, float %129, i64 0
  %131 = extractelement <3 x half> %23, i64 0
  %132 = fpext half %131 to float
  %133 = insertelement <2 x float> %130, float %132, i64 1
  %134 = tail call fast float @air.dot.v2f32(<2 x float> %133, <2 x float> %133) #3
  %135 = tail call fast float @air.fast_rsqrt.f32(float %134) #3
  %136 = insertelement <2 x float> poison, float %135, i64 0
  %137 = shufflevector <2 x float> %136, <2 x float> poison, <2 x i32> zeroinitializer
  %138 = fmul fast <2 x float> %137, %133
  %139 = fadd fast half %109, 0xH2A66
  br label %140

140:                                              ; preds = %148, %123
  %141 = phi half [ 0xH3C00, %123 ], [ %166, %148 ]
  %142 = phi i32 [ 0, %123 ], [ %149, %148 ]
  %143 = tail call fast half @air.convert.f.f16.s.i32(i32 %142) #3
  %144 = fmul fast half %143, 0xH2E66
  %145 = fpext half %144 to float
  %146 = insertelement <2 x float> poison, float %145, i64 0
  %147 = shufflevector <2 x float> %146, <2 x float> poison, <2 x i32> zeroinitializer
  br label %151

148:                                              ; preds = %151
  %149 = add nuw nsw i32 %142, 1
  %150 = icmp eq i32 %149, 10
  br i1 %150, label %169, label %140, !llvm.loop !62

151:                                              ; preds = %151, %140
  %152 = phi half [ %141, %140 ], [ %166, %151 ]
  %153 = phi i32 [ -1, %140 ], [ %167, %151 ]
  %154 = tail call fast float @air.convert.f.f32.s.i32(i32 %153) #3
  %155 = fmul fast float %154, 0x3F60624DE0000000
  %156 = insertelement <2 x float> poison, float %155, i64 0
  %157 = shufflevector <2 x float> %156, <2 x float> poison, <2 x i32> zeroinitializer
  %158 = fmul fast <2 x float> %138, %157
  %159 = fadd fast <2 x float> %126, %158
  %160 = tail call fast <2 x float> @air.mix.v2f32(<2 x float> %110, <2 x float> %159, <2 x float> %147) #3
  %161 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %160, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %162 = extractvalue { <4 x half>, i8 } %161, 0
  %163 = extractelement <4 x half> %162, i64 0
  %164 = fcmp fast ogt half %163, %139
  %165 = fadd fast half %152, 0xHA844
  %166 = select i1 %164, half %165, half %152
  %167 = add nsw i32 %153, 1
  %168 = icmp eq i32 %167, 2
  br i1 %168, label %148, label %151, !llvm.loop !63

169:                                              ; preds = %148, %106
  %170 = phi half [ 0xH3C00, %106 ], [ %166, %148 ]
  %171 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 6, i32 0, i64 0
  %172 = load <4 x float>, ptr addrspace(2) %171, align 16, !tbaa !64, !alias.scope !54, !noalias !55
  %173 = shufflevector <3 x float> %121, <3 x float> undef, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %174 = fmul fast <4 x float> %172, %173
  %175 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 6, i32 0, i64 1
  %176 = load <4 x float>, ptr addrspace(2) %175, align 16, !tbaa !64, !alias.scope !54, !noalias !55
  %177 = shufflevector <3 x float> %121, <3 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 poison>
  %178 = fmul fast <4 x float> %176, %177
  %179 = fadd fast <4 x float> %178, %174
  %180 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 6, i32 0, i64 2
  %181 = load <4 x float>, ptr addrspace(2) %180, align 16, !tbaa !64, !alias.scope !54, !noalias !55
  %182 = shufflevector <3 x float> %121, <3 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 poison>
  %183 = fmul fast <4 x float> %181, %182
  %184 = fadd fast <4 x float> %179, %183
  %185 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 6, i32 0, i64 3
  %186 = load <4 x float>, ptr addrspace(2) %185, align 16, !tbaa !64, !alias.scope !54, !noalias !55
  %187 = fadd fast <4 x float> %184, %186
  %188 = fadd fast <2 x float> %110, splat (float 0xBF40624DE0000000)
  %189 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %188, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %190 = extractvalue { <4 x half>, i8 } %189, 0
  %191 = extractelement <4 x half> %190, i64 0
  %192 = tail call fast half @air.mix.f16(half 0xH3C00, half %191, half %64) #3
  %193 = fadd fast <2 x float> %110, <float 0.000000e+00, float 0x3F40624DE0000000>
  %194 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %193, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %195 = extractvalue { <4 x half>, i8 } %194, 0
  %196 = extractelement <4 x half> %195, i64 0
  %197 = tail call fast half @air.mix.f16(half 0xH3C00, half %196, half %64) #3
  %198 = fadd fast <2 x float> %110, <float 0x3F40624DE0000000, float 0.000000e+00>
  %199 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %198, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %200 = extractvalue { <4 x half>, i8 } %199, 0
  %201 = extractelement <4 x half> %200, i64 0
  %202 = tail call fast half @air.mix.f16(half 0xH3C00, half %201, half %64) #3
  %203 = fmul fast float %67, 1.000000e+03
  %204 = fdiv fast float %203, %69
  %205 = fptrunc float %204 to half
  %206 = fneg fast half %205
  %207 = fsub fast half %202, %192
  %208 = fmul fast half %207, %206
  %209 = insertelement <3 x half> <half 0xH3C00, half 0xH0000, half poison>, half %208, i64 2
  %210 = tail call fast half @air.dot.v3f16(<3 x half> %209, <3 x half> %209) #3
  %211 = tail call fast half @air.rsqrt.f16(half %210) #3
  %212 = insertelement <3 x half> poison, half %211, i64 0
  %213 = shufflevector <3 x half> %212, <3 x half> poison, <3 x i32> zeroinitializer
  %214 = fmul fast <3 x half> %213, %209
  %215 = fsub fast half %197, %192
  %216 = fmul fast half %215, %205
  %217 = insertelement <3 x half> <half 0xH0000, half 0xH3C00, half poison>, half %216, i64 2
  %218 = tail call fast half @air.dot.v3f16(<3 x half> %217, <3 x half> %217) #3
  %219 = tail call fast half @air.rsqrt.f16(half %218) #3
  %220 = insertelement <3 x half> poison, half %219, i64 0
  %221 = shufflevector <3 x half> %220, <3 x half> poison, <3 x i32> zeroinitializer
  %222 = fmul fast <3 x half> %221, %217
  %223 = extractelement <3 x half> %214, i64 1
  %224 = extractelement <3 x half> %222, i64 2
  %225 = fmul fast half %224, %223
  %226 = extractelement <3 x half> %222, i64 1
  %227 = extractelement <3 x half> %214, i64 2
  %228 = fmul fast half %226, %227
  %229 = fsub fast half %225, %228
  %230 = extractelement <3 x half> %222, i64 0
  %231 = fmul fast half %230, %227
  %232 = extractelement <3 x half> %214, i64 0
  %233 = fmul fast half %224, %232
  %234 = fmul fast half %226, %232
  %235 = fmul fast half %230, %223
  %236 = insertelement <3 x half> undef, half %229, i64 0
  %237 = fsub fast half %233, %231
  %238 = insertelement <3 x half> %236, half %237, i64 1
  %239 = fsub fast half %235, %234
  %240 = fpext half %239 to float
  %241 = getelementptr inbounds %struct.ParallaxDepthInfo, ptr addrspace(2) %9, i64 0, i32 2
  %242 = load float, ptr addrspace(2) %241, align 8, !tbaa !65, !alias.scope !54, !noalias !55
  %243 = fmul fast float %242, %240
  %244 = fptrunc float %243 to half
  %245 = insertelement <3 x half> %238, half %244, i64 2
  %246 = tail call fast half @air.dot.v3f16(<3 x half> %245, <3 x half> %245) #3
  %247 = tail call fast half @air.rsqrt.f16(half %246) #3
  %248 = insertelement <3 x half> poison, half %247, i64 0
  %249 = shufflevector <3 x half> %248, <3 x half> poison, <3 x i32> zeroinitializer
  %250 = fmul fast <3 x half> %245, %249
  %251 = insertelement <3 x half> poison, half %64, i64 0
  %252 = shufflevector <3 x half> %251, <3 x half> poison, <3 x i32> zeroinitializer
  %253 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> <half 0xH0000, half 0xH0000, half 0xHBC00>, <3 x half> %250, <3 x half> %252) #3
  %254 = tail call fast half @air.dot.v3f16(<3 x half> %253, <3 x half> %253) #3
  %255 = tail call fast half @air.rsqrt.f16(half %254) #3
  %256 = insertelement <3 x half> poison, half %255, i64 0
  %257 = shufflevector <3 x half> %256, <3 x half> poison, <3 x i32> zeroinitializer
  %258 = fmul fast <3 x half> %257, %253
  %259 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %13, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %110, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %260 = extractvalue { <4 x half>, i8 } %259, 0
  %261 = shufflevector <4 x half> %260, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %262 = fmul fast <3 x half> %261, splat (half 0xH4000)
  %263 = fadd fast <3 x half> %262, splat (half 0xHBC00)
  %264 = extractelement <3 x half> %263, i64 1
  %265 = fneg fast half %264
  %266 = insertelement <3 x half> %263, half %265, i64 1
  %267 = extractelement <3 x half> %263, i64 2
  %268 = fneg fast half %267
  %269 = insertelement <3 x half> %266, half %268, i64 2
  %270 = tail call fast half @air.dot.v3f16(<3 x half> %269, <3 x half> %269) #3
  %271 = tail call fast half @air.rsqrt.f16(half %270) #3
  %272 = insertelement <3 x half> poison, half %271, i64 0
  %273 = shufflevector <3 x half> %272, <3 x half> poison, <3 x i32> <i32 0, i32 0, i32 poison>
  %274 = fmul fast <3 x half> %269, %273
  %275 = shufflevector <3 x half> %274, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %276 = extractelement <3 x half> %258, i64 2
  %277 = tail call fast half @air.fabs.f16(half %276) #3
  %278 = insertelement <2 x half> poison, half %277, i64 0
  %279 = fsub fast float 1.000000e+00, %19
  %280 = tail call fast float @air.fast_fmax.f32(float %279, float 0x3FC99999A0000000) #3
  %281 = fptrunc float %280 to half
  %282 = insertelement <2 x half> poison, half %281, i64 0
  %283 = fmul fast <2 x half> %282, %278
  %284 = shufflevector <2 x half> %283, <2 x half> poison, <2 x i32> zeroinitializer
  %285 = fmul fast <2 x half> %284, %275
  %286 = shufflevector <3 x half> %258, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %287 = fadd fast <2 x half> %285, %286
  %288 = shufflevector <2 x half> %287, <2 x half> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %289 = shufflevector <3 x half> %288, <3 x half> %258, <3 x i32> <i32 0, i32 1, i32 5>
  %290 = tail call fast half @air.mix.f16(half 0xH3C00, half %170, half %64) #3
  %291 = extractelement <4 x float> %187, i64 0
  %292 = insertelement <2 x float> undef, float %291, i64 0
  %293 = extractelement <4 x float> %187, i64 1
  %294 = fneg fast float %293
  %295 = insertelement <2 x float> %292, float %294, i64 1
  %296 = fmul fast <2 x float> %295, splat (float 5.000000e-01)
  %297 = fadd fast <2 x float> %296, splat (float 5.000000e-01)
  %298 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %11, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %297, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %299 = extractvalue { <4 x float>, i8 } %298, 0
  %300 = extractelement <4 x float> %299, i64 0
  %301 = extractelement <4 x float> %187, i64 2
  %302 = fcmp fast olt float %300, %301
  %303 = select fast i1 %302, float 0.000000e+00, float 1.000000e+00
  %304 = extractelement <4 x float> %299, i64 1
  %305 = fmul fast float %300, %300
  %306 = fsub fast float %304, %305
  %307 = tail call fast float @air.fast_fmax.f32(float 0x3E8AD7F2A0000000, float %306) #3
  %308 = fsub fast float %301, %300
  %309 = fmul fast float %308, %308
  %310 = fadd fast float %309, %307
  %311 = fdiv fast float %307, %310
  %312 = tail call fast float @air.fast_fmax.f32(float %303, float %311) #3
  %313 = tail call fast float @air.fast_saturate.f32(float %312) #3
  %314 = fptrunc float %313 to half
  %315 = tail call fast half @air.mix.f16(half %314, half 0xH3C00, half 0xH3266) #3
  %316 = tail call fast half @air.fmin.f16(half %290, half %315) #3
  %317 = extractelement <3 x float> %108, i64 2
  %318 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 4
  %319 = load float, ptr addrspace(2) %318, align 16, !tbaa !66, !alias.scope !41, !noalias !44
  %320 = fneg fast float %319
  %321 = fcmp fast ogt float %317, %320
  br i1 %321, label %322, label %365

322:                                              ; preds = %169
  %323 = shufflevector <3 x float> %108, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %324 = shufflevector <3 x half> %23, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %325 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %324) #3
  %326 = fadd fast float %319, %317
  %327 = insertelement <2 x float> poison, float %326, i64 0
  %328 = shufflevector <2 x float> %327, <2 x float> poison, <2 x i32> zeroinitializer
  %329 = fmul fast <2 x float> %325, %328
  %330 = tail call fast half @air.fabs.f16(half %117) #3
  %331 = fpext half %330 to float
  %332 = insertelement <2 x float> poison, float %331, i64 0
  %333 = shufflevector <2 x float> %332, <2 x float> poison, <2 x i32> zeroinitializer
  %334 = fdiv fast <2 x float> %329, %333
  %335 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 2
  %336 = load <2 x float>, ptr addrspace(2) %335, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %337 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 3
  %338 = load <2 x float>, ptr addrspace(2) %337, align 8, !tbaa !38, !alias.scope !41, !noalias !44
  %339 = fsub fast <2 x float> %338, %336
  %340 = fsub fast <2 x float> %323, %336
  %341 = fadd fast <2 x float> %340, %334
  %342 = tail call fast float @air.dot.v2f32(<2 x float> %341, <2 x float> %339) #3
  %343 = tail call fast float @air.dot.v2f32(<2 x float> %339, <2 x float> %339) #3
  %344 = fdiv fast float %342, %343
  %345 = tail call fast float @air.fast_clamp.f32(float %344, float 0.000000e+00, float 1.000000e+00) #3
  %346 = insertelement <2 x float> poison, float %345, i64 0
  %347 = shufflevector <2 x float> %346, <2 x float> poison, <2 x i32> zeroinitializer
  %348 = fmul fast <2 x float> %347, %339
  %349 = fsub fast <2 x float> %341, %348
  %350 = tail call fast float @air.dot.v2f32(<2 x float> %349, <2 x float> %349) #3
  %351 = tail call fast float @air.fast_sqrt.f32(float %350) #3
  %352 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 5
  %353 = load float, ptr addrspace(2) %352, align 4, !tbaa !67, !alias.scope !41, !noalias !44
  %354 = fmul fast float %353, 1.100000e+01
  %355 = fadd fast float %354, %351
  %356 = fmul fast float %353, 1.800000e+01
  %357 = fdiv fast float %355, %356
  %358 = tail call fast float @air.fast_clamp.f32(float %357, float 0.000000e+00, float 1.000000e+00) #3
  %359 = fmul fast float %358, %358
  %360 = fmul fast float %358, 2.000000e+00
  %361 = fsub fast float 3.000000e+00, %360
  %362 = fmul fast float %359, %361
  %363 = fptrunc float %362 to half
  %364 = fmul fast half %316, %363
  br label %365

365:                                              ; preds = %322, %169
  %366 = phi half [ %364, %322 ], [ %316, %169 ]
  %367 = shufflevector <3 x float> %108, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  br i1 %321, label %368, label %392

368:                                              ; preds = %365
  %369 = shufflevector <3 x half> %23, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %370 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %369) #3
  %371 = fadd fast float %319, %317
  %372 = insertelement <2 x float> poison, float %371, i64 0
  %373 = shufflevector <2 x float> %372, <2 x float> poison, <2 x i32> zeroinitializer
  %374 = fmul fast <2 x float> %370, %373
  %375 = tail call fast half @air.fabs.f16(half %117) #3
  %376 = fpext half %375 to float
  %377 = insertelement <2 x float> poison, float %376, i64 0
  %378 = shufflevector <2 x float> %377, <2 x float> poison, <2 x i32> zeroinitializer
  %379 = fdiv fast <2 x float> %374, %378
  %380 = fadd fast <2 x float> %379, %367
  %381 = tail call fast float @air.dot.v2f32(<2 x float> %380, <2 x float> %380) #3
  %382 = tail call fast float @air.fast_sqrt.f32(float %381) #3
  %383 = fadd fast float %382, 1.000000e+00
  %384 = fmul fast float %383, 0x3FD24924A0000000
  %385 = tail call fast float @air.fast_clamp.f32(float %384, float 0.000000e+00, float 1.000000e+00) #3
  %386 = fmul fast float %385, %385
  %387 = fmul fast float %385, 2.000000e+00
  %388 = fsub fast float 3.000000e+00, %387
  %389 = fmul fast float %386, %388
  %390 = fptrunc float %389 to half
  %391 = fmul fast half %366, %390
  br label %392

392:                                              ; preds = %368, %365
  %393 = phi half [ %391, %368 ], [ %366, %365 ]
  %394 = fcmp fast ogt float %19, 0.000000e+00
  br i1 %394, label %395, label %512

395:                                              ; preds = %392
  %396 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 8
  %397 = load <2 x float>, ptr addrspace(2) %396, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %398 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 9
  %399 = load <2 x float>, ptr addrspace(2) %398, align 8, !tbaa !38, !alias.scope !41, !noalias !44
  %400 = fsub fast <2 x float> %399, %397
  %401 = fsub fast <2 x float> %367, %397
  %402 = tail call fast float @air.dot.v2f32(<2 x float> %401, <2 x float> %400) #3
  %403 = tail call fast float @air.dot.v2f32(<2 x float> %400, <2 x float> %400) #3
  %404 = fdiv fast float %402, %403
  %405 = tail call fast float @air.fast_clamp.f32(float %404, float 0.000000e+00, float 1.000000e+00) #3
  %406 = insertelement <2 x float> poison, float %405, i64 0
  %407 = shufflevector <2 x float> %406, <2 x float> poison, <2 x i32> zeroinitializer
  %408 = fmul fast <2 x float> %407, %400
  %409 = fsub fast <2 x float> %401, %408
  %410 = tail call fast float @air.dot.v2f32(<2 x float> %409, <2 x float> %409) #3
  %411 = tail call fast float @air.fast_sqrt.f32(float %410) #3
  %412 = tail call fast float @air.fast_fmax.f32(float 5.000000e-01, float %411) #3
  %413 = extractelement <2 x float> %409, i64 0
  %414 = insertelement <3 x float> undef, float %413, i64 0
  %415 = extractelement <2 x float> %409, i64 1
  %416 = insertelement <3 x float> %414, float %415, i64 1
  %417 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 10
  %418 = load float, ptr addrspace(2) %417, align 16, !tbaa !68, !alias.scope !41, !noalias !44
  %419 = fadd fast float %418, %317
  %420 = insertelement <3 x float> %416, float %419, i64 2
  %421 = tail call fast float @air.dot.v3f32(<3 x float> %420, <3 x float> %420) #3
  %422 = tail call fast float @air.fast_rsqrt.f32(float %421) #3
  %423 = insertelement <3 x float> poison, float %422, i64 0
  %424 = shufflevector <3 x float> %423, <3 x float> poison, <3 x i32> zeroinitializer
  %425 = fneg fast <3 x float> %420
  %426 = fmul fast <3 x float> %424, %425
  %427 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %426) #3
  %428 = tail call fast half @air.dot.v3f16(<3 x half> %289, <3 x half> %427) #3
  %429 = tail call fast half @air.saturate.f16(half %428) #3
  %430 = fpext half %429 to float
  %431 = fsub fast float 6.000000e+01, %412
  %432 = fmul fast float %431, 0x3F91111120000000
  %433 = tail call fast float @air.fast_saturate.f32(float %432) #3
  %434 = fmul fast float %433, %430
  %435 = fptrunc float %434 to half
  %436 = fpext half %435 to float
  %437 = tail call fast float @air.fast_rsqrt.f32(float %410) #3
  %438 = insertelement <2 x float> poison, float %437, i64 0
  %439 = shufflevector <2 x float> %438, <2 x float> poison, <2 x i32> zeroinitializer
  %440 = fmul fast <2 x float> %439, %409
  %441 = fsub fast <2 x float> %397, %399
  %442 = tail call fast float @air.dot.v2f32(<2 x float> %441, <2 x float> %441) #3
  %443 = tail call fast float @air.fast_rsqrt.f32(float %442) #3
  %444 = insertelement <2 x float> poison, float %443, i64 0
  %445 = shufflevector <2 x float> %444, <2 x float> poison, <2 x i32> zeroinitializer
  %446 = fmul fast <2 x float> %445, %441
  %447 = tail call fast float @air.dot.v2f32(<2 x float> %440, <2 x float> %446) #3
  %448 = tail call fast float @air.fast_fabs.f32(float %447) #3
  %449 = fmul fast float %448, 0x3FC99999A0000000
  %450 = fsub fast float 1.000000e+00, %449
  %451 = fmul fast float %450, %436
  %452 = fptrunc float %451 to half
  %453 = fpext half %452 to float
  %454 = fpext half %276 to float
  %455 = fmul fast float %454, 0x3FD99999A0000000
  %456 = fadd fast float %455, 0x3FF3333340000000
  %457 = fmul fast float %456, %453
  %458 = fptrunc float %457 to half
  br i1 %122, label %459, label %509

459:                                              ; preds = %395
  %460 = insertelement <3 x float> poison, float %112, i64 0
  %461 = shufflevector <3 x float> %460, <3 x float> poison, <3 x i32> <i32 0, i32 0, i32 poison>
  %462 = fmul fast <3 x float> %426, %461
  %463 = shufflevector <3 x float> %426, <3 x float> undef, <3 x i32> <i32 2, i32 2, i32 poison>
  %464 = fdiv fast <3 x float> %462, %463
  %465 = fadd fast <3 x float> %464, %108
  %466 = shufflevector <3 x float> %465, <3 x float> undef, <2 x i32> <i32 0, i32 1>
  %467 = fmul fast <2 x float> %466, %83
  %468 = fadd fast <2 x float> %467, splat (float 5.000000e-01)
  %469 = extractelement <3 x float> %426, i64 1
  %470 = fneg fast float %469
  %471 = insertelement <2 x float> undef, float %470, i64 0
  %472 = extractelement <3 x float> %426, i64 0
  %473 = insertelement <2 x float> %471, float %472, i64 1
  %474 = tail call fast float @air.dot.v2f32(<2 x float> %473, <2 x float> %473) #3
  %475 = tail call fast float @air.fast_rsqrt.f32(float %474) #3
  %476 = insertelement <2 x float> poison, float %475, i64 0
  %477 = shufflevector <2 x float> %476, <2 x float> poison, <2 x i32> zeroinitializer
  %478 = fmul fast <2 x float> %477, %473
  %479 = fadd fast half %109, 0xH2A66
  br label %480

480:                                              ; preds = %488, %459
  %481 = phi half [ 0xH3C00, %459 ], [ %506, %488 ]
  %482 = phi i32 [ 0, %459 ], [ %489, %488 ]
  %483 = tail call fast half @air.convert.f.f16.s.i32(i32 %482) #3
  %484 = fmul fast half %483, 0xH2E66
  %485 = fpext half %484 to float
  %486 = insertelement <2 x float> poison, float %485, i64 0
  %487 = shufflevector <2 x float> %486, <2 x float> poison, <2 x i32> zeroinitializer
  br label %491

488:                                              ; preds = %491
  %489 = add nuw nsw i32 %482, 1
  %490 = icmp eq i32 %489, 10
  br i1 %490, label %509, label %480, !llvm.loop !69

491:                                              ; preds = %491, %480
  %492 = phi half [ %481, %480 ], [ %506, %491 ]
  %493 = phi i32 [ -1, %480 ], [ %507, %491 ]
  %494 = tail call fast float @air.convert.f.f32.s.i32(i32 %493) #3
  %495 = fmul fast float %494, 0x3F60624DE0000000
  %496 = insertelement <2 x float> poison, float %495, i64 0
  %497 = shufflevector <2 x float> %496, <2 x float> poison, <2 x i32> zeroinitializer
  %498 = fmul fast <2 x float> %478, %497
  %499 = fadd fast <2 x float> %468, %498
  %500 = tail call fast <2 x float> @air.mix.v2f32(<2 x float> %110, <2 x float> %499, <2 x float> %487) #3
  %501 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %500, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %502 = extractvalue { <4 x half>, i8 } %501, 0
  %503 = extractelement <4 x half> %502, i64 0
  %504 = fcmp fast ogt half %503, %479
  %505 = fadd fast half %492, 0xHA844
  %506 = select i1 %504, half %505, half %492
  %507 = add nsw i32 %493, 1
  %508 = icmp eq i32 %507, 2
  br i1 %508, label %488, label %491, !llvm.loop !70

509:                                              ; preds = %488, %395
  %510 = phi half [ 0xH3C00, %395 ], [ %506, %488 ]
  %511 = fmul fast half %510, %458
  br label %512

512:                                              ; preds = %509, %392
  %513 = phi half [ %511, %509 ], [ 0xH0000, %392 ]
  %514 = fcmp fast olt float %19, 1.000000e+00
  br i1 %514, label %515, label %556

515:                                              ; preds = %512
  %516 = shufflevector <3 x half> %23, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %517 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %516) #3
  %518 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 10
  %519 = load float, ptr addrspace(2) %518, align 16, !tbaa !68, !alias.scope !41, !noalias !44
  %520 = fadd fast float %519, %317
  %521 = insertelement <2 x float> poison, float %520, i64 0
  %522 = shufflevector <2 x float> %521, <2 x float> poison, <2 x i32> zeroinitializer
  %523 = fmul fast <2 x float> %517, %522
  %524 = tail call fast half @air.fabs.f16(half %117) #3
  %525 = fpext half %524 to float
  %526 = insertelement <2 x float> poison, float %525, i64 0
  %527 = shufflevector <2 x float> %526, <2 x float> poison, <2 x i32> zeroinitializer
  %528 = fdiv fast <2 x float> %523, %527
  %529 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 8
  %530 = load <2 x float>, ptr addrspace(2) %529, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %531 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 9
  %532 = load <2 x float>, ptr addrspace(2) %531, align 8, !tbaa !38, !alias.scope !41, !noalias !44
  %533 = fsub fast <2 x float> %532, %530
  %534 = fadd fast <2 x float> %528, %530
  %535 = fsub fast <2 x float> %367, %534
  %536 = tail call fast float @air.dot.v2f32(<2 x float> %535, <2 x float> %533) #3
  %537 = tail call fast float @air.dot.v2f32(<2 x float> %533, <2 x float> %533) #3
  %538 = fdiv fast float %536, %537
  %539 = tail call fast float @air.fast_clamp.f32(float %538, float 0.000000e+00, float 1.000000e+00) #3
  %540 = insertelement <2 x float> poison, float %539, i64 0
  %541 = shufflevector <2 x float> %540, <2 x float> poison, <2 x i32> zeroinitializer
  %542 = fmul fast <2 x float> %541, %533
  %543 = fsub fast <2 x float> %535, %542
  %544 = tail call fast float @air.dot.v2f32(<2 x float> %543, <2 x float> %543) #3
  %545 = tail call fast float @air.fast_sqrt.f32(float %544) #3
  %546 = fmul fast float %545, 1.250000e-01
  %547 = fsub fast float 1.000000e+00, %546
  %548 = tail call fast float @air.fast_saturate.f32(float %547) #3
  %549 = fptrunc float %548 to half
  %550 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 12
  %551 = load float, ptr addrspace(2) %550, align 8, !tbaa !71, !alias.scope !41, !noalias !44
  %552 = fptrunc float %551 to half
  %553 = fmul fast half %549, %549
  %554 = fmul fast half %553, %549
  %555 = fmul fast half %554, %552
  br label %556

556:                                              ; preds = %515, %512
  %557 = phi half [ %555, %515 ], [ 0xH0000, %512 ]
  br i1 %394, label %558, label %675

558:                                              ; preds = %556
  %559 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 14
  %560 = load <2 x float>, ptr addrspace(2) %559, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %561 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 15
  %562 = load <2 x float>, ptr addrspace(2) %561, align 8, !tbaa !38, !alias.scope !41, !noalias !44
  %563 = fsub fast <2 x float> %562, %560
  %564 = fsub fast <2 x float> %367, %560
  %565 = tail call fast float @air.dot.v2f32(<2 x float> %564, <2 x float> %563) #3
  %566 = tail call fast float @air.dot.v2f32(<2 x float> %563, <2 x float> %563) #3
  %567 = fdiv fast float %565, %566
  %568 = tail call fast float @air.fast_clamp.f32(float %567, float 0.000000e+00, float 1.000000e+00) #3
  %569 = insertelement <2 x float> poison, float %568, i64 0
  %570 = shufflevector <2 x float> %569, <2 x float> poison, <2 x i32> zeroinitializer
  %571 = fmul fast <2 x float> %570, %563
  %572 = fsub fast <2 x float> %564, %571
  %573 = tail call fast float @air.dot.v2f32(<2 x float> %572, <2 x float> %572) #3
  %574 = tail call fast float @air.fast_sqrt.f32(float %573) #3
  %575 = tail call fast float @air.fast_fmax.f32(float 5.000000e-01, float %574) #3
  %576 = extractelement <2 x float> %572, i64 0
  %577 = insertelement <3 x float> undef, float %576, i64 0
  %578 = extractelement <2 x float> %572, i64 1
  %579 = insertelement <3 x float> %577, float %578, i64 1
  %580 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 16
  %581 = load float, ptr addrspace(2) %580, align 16, !tbaa !72, !alias.scope !41, !noalias !44
  %582 = fadd fast float %581, %317
  %583 = insertelement <3 x float> %579, float %582, i64 2
  %584 = tail call fast float @air.dot.v3f32(<3 x float> %583, <3 x float> %583) #3
  %585 = tail call fast float @air.fast_rsqrt.f32(float %584) #3
  %586 = insertelement <3 x float> poison, float %585, i64 0
  %587 = shufflevector <3 x float> %586, <3 x float> poison, <3 x i32> zeroinitializer
  %588 = fneg fast <3 x float> %583
  %589 = fmul fast <3 x float> %587, %588
  %590 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %589) #3
  %591 = tail call fast half @air.dot.v3f16(<3 x half> %289, <3 x half> %590) #3
  %592 = tail call fast half @air.saturate.f16(half %591) #3
  %593 = fpext half %592 to float
  %594 = fsub fast float 5.000000e+01, %575
  %595 = fmul fast float %594, 0x3F947AE140000000
  %596 = tail call fast float @air.fast_saturate.f32(float %595) #3
  %597 = fmul fast float %596, %593
  %598 = fptrunc float %597 to half
  %599 = fpext half %598 to float
  %600 = tail call fast float @air.fast_rsqrt.f32(float %573) #3
  %601 = insertelement <2 x float> poison, float %600, i64 0
  %602 = shufflevector <2 x float> %601, <2 x float> poison, <2 x i32> zeroinitializer
  %603 = fmul fast <2 x float> %602, %572
  %604 = fsub fast <2 x float> %560, %562
  %605 = tail call fast float @air.dot.v2f32(<2 x float> %604, <2 x float> %604) #3
  %606 = tail call fast float @air.fast_rsqrt.f32(float %605) #3
  %607 = insertelement <2 x float> poison, float %606, i64 0
  %608 = shufflevector <2 x float> %607, <2 x float> poison, <2 x i32> zeroinitializer
  %609 = fmul fast <2 x float> %608, %604
  %610 = tail call fast float @air.dot.v2f32(<2 x float> %603, <2 x float> %609) #3
  %611 = tail call fast float @air.fast_fabs.f32(float %610) #3
  %612 = fmul fast float %611, 0x3FC99999A0000000
  %613 = fsub fast float 1.000000e+00, %612
  %614 = fmul fast float %613, %599
  %615 = fptrunc float %614 to half
  %616 = fpext half %615 to float
  %617 = fpext half %276 to float
  %618 = fmul fast float %617, 0x3FD99999A0000000
  %619 = fadd fast float %618, 0x3FF3333340000000
  %620 = fmul fast float %619, %616
  %621 = fptrunc float %620 to half
  br i1 %122, label %622, label %672

622:                                              ; preds = %558
  %623 = insertelement <3 x float> poison, float %112, i64 0
  %624 = shufflevector <3 x float> %623, <3 x float> poison, <3 x i32> <i32 0, i32 0, i32 poison>
  %625 = fmul fast <3 x float> %589, %624
  %626 = shufflevector <3 x float> %589, <3 x float> undef, <3 x i32> <i32 2, i32 2, i32 poison>
  %627 = fdiv fast <3 x float> %625, %626
  %628 = fadd fast <3 x float> %627, %108
  %629 = shufflevector <3 x float> %628, <3 x float> undef, <2 x i32> <i32 0, i32 1>
  %630 = fmul fast <2 x float> %629, %83
  %631 = fadd fast <2 x float> %630, splat (float 5.000000e-01)
  %632 = extractelement <3 x float> %589, i64 1
  %633 = fneg fast float %632
  %634 = insertelement <2 x float> undef, float %633, i64 0
  %635 = extractelement <3 x float> %589, i64 0
  %636 = insertelement <2 x float> %634, float %635, i64 1
  %637 = tail call fast float @air.dot.v2f32(<2 x float> %636, <2 x float> %636) #3
  %638 = tail call fast float @air.fast_rsqrt.f32(float %637) #3
  %639 = insertelement <2 x float> poison, float %638, i64 0
  %640 = shufflevector <2 x float> %639, <2 x float> poison, <2 x i32> zeroinitializer
  %641 = fmul fast <2 x float> %640, %636
  %642 = fadd fast half %109, 0xH2A66
  br label %643

643:                                              ; preds = %651, %622
  %644 = phi half [ 0xH3C00, %622 ], [ %669, %651 ]
  %645 = phi i32 [ 0, %622 ], [ %652, %651 ]
  %646 = tail call fast half @air.convert.f.f16.s.i32(i32 %645) #3
  %647 = fmul fast half %646, 0xH2E66
  %648 = fpext half %647 to float
  %649 = insertelement <2 x float> poison, float %648, i64 0
  %650 = shufflevector <2 x float> %649, <2 x float> poison, <2 x i32> zeroinitializer
  br label %654

651:                                              ; preds = %654
  %652 = add nuw nsw i32 %645, 1
  %653 = icmp eq i32 %652, 10
  br i1 %653, label %672, label %643, !llvm.loop !73

654:                                              ; preds = %654, %643
  %655 = phi half [ %644, %643 ], [ %669, %654 ]
  %656 = phi i32 [ -1, %643 ], [ %670, %654 ]
  %657 = tail call fast float @air.convert.f.f32.s.i32(i32 %656) #3
  %658 = fmul fast float %657, 0x3F60624DE0000000
  %659 = insertelement <2 x float> poison, float %658, i64 0
  %660 = shufflevector <2 x float> %659, <2 x float> poison, <2 x i32> zeroinitializer
  %661 = fmul fast <2 x float> %641, %660
  %662 = fadd fast <2 x float> %631, %661
  %663 = tail call fast <2 x float> @air.mix.v2f32(<2 x float> %110, <2 x float> %662, <2 x float> %650) #3
  %664 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %663, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %665 = extractvalue { <4 x half>, i8 } %664, 0
  %666 = extractelement <4 x half> %665, i64 0
  %667 = fcmp fast ogt half %666, %642
  %668 = fadd fast half %655, 0xHA844
  %669 = select i1 %667, half %668, half %655
  %670 = add nsw i32 %656, 1
  %671 = icmp eq i32 %670, 2
  br i1 %671, label %651, label %654, !llvm.loop !74

672:                                              ; preds = %651, %558
  %673 = phi half [ 0xH3C00, %558 ], [ %669, %651 ]
  %674 = fmul fast half %673, %621
  br label %675

675:                                              ; preds = %672, %556
  %676 = phi half [ %674, %672 ], [ 0xH0000, %556 ]
  br i1 %514, label %677, label %718

677:                                              ; preds = %675
  %678 = shufflevector <3 x half> %23, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %679 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %678) #3
  %680 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 16
  %681 = load float, ptr addrspace(2) %680, align 16, !tbaa !72, !alias.scope !41, !noalias !44
  %682 = fadd fast float %681, %317
  %683 = insertelement <2 x float> poison, float %682, i64 0
  %684 = shufflevector <2 x float> %683, <2 x float> poison, <2 x i32> zeroinitializer
  %685 = fmul fast <2 x float> %679, %684
  %686 = tail call fast half @air.fabs.f16(half %117) #3
  %687 = fpext half %686 to float
  %688 = insertelement <2 x float> poison, float %687, i64 0
  %689 = shufflevector <2 x float> %688, <2 x float> poison, <2 x i32> zeroinitializer
  %690 = fdiv fast <2 x float> %685, %689
  %691 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 14
  %692 = load <2 x float>, ptr addrspace(2) %691, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %693 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 15
  %694 = load <2 x float>, ptr addrspace(2) %693, align 8, !tbaa !38, !alias.scope !41, !noalias !44
  %695 = fsub fast <2 x float> %694, %692
  %696 = fadd fast <2 x float> %690, %692
  %697 = fsub fast <2 x float> %367, %696
  %698 = tail call fast float @air.dot.v2f32(<2 x float> %697, <2 x float> %695) #3
  %699 = tail call fast float @air.dot.v2f32(<2 x float> %695, <2 x float> %695) #3
  %700 = fdiv fast float %698, %699
  %701 = tail call fast float @air.fast_clamp.f32(float %700, float 0.000000e+00, float 1.000000e+00) #3
  %702 = insertelement <2 x float> poison, float %701, i64 0
  %703 = shufflevector <2 x float> %702, <2 x float> poison, <2 x i32> zeroinitializer
  %704 = fmul fast <2 x float> %703, %695
  %705 = fsub fast <2 x float> %697, %704
  %706 = tail call fast float @air.dot.v2f32(<2 x float> %705, <2 x float> %705) #3
  %707 = tail call fast float @air.fast_sqrt.f32(float %706) #3
  %708 = fmul fast float %707, 1.250000e-01
  %709 = fsub fast float 1.000000e+00, %708
  %710 = tail call fast float @air.fast_saturate.f32(float %709) #3
  %711 = fptrunc float %710 to half
  %712 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 18
  %713 = load float, ptr addrspace(2) %712, align 8, !tbaa !75, !alias.scope !41, !noalias !44
  %714 = fptrunc float %713 to half
  %715 = fmul fast half %711, %711
  %716 = fmul fast half %715, %711
  %717 = fmul fast half %716, %714
  br label %718

718:                                              ; preds = %677, %675
  %719 = phi half [ %717, %677 ], [ 0xH0000, %675 ]
  %720 = insertelement <3 x half> poison, half %557, i64 0
  %721 = shufflevector <3 x half> %720, <3 x half> poison, <3 x i32> zeroinitializer
  %722 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 13
  %723 = load <3 x float>, ptr addrspace(2) %722, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %724 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %723) #3
  %725 = fmul fast <3 x half> %724, %721
  %726 = insertelement <3 x half> poison, half %719, i64 0
  %727 = shufflevector <3 x half> %726, <3 x half> poison, <3 x i32> zeroinitializer
  %728 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 19
  %729 = load <3 x float>, ptr addrspace(2) %728, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %730 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %729) #3
  %731 = fmul fast <3 x half> %730, %727
  %732 = fadd fast <3 x half> %731, %725
  %733 = insertelement <3 x half> poison, half %513, i64 0
  %734 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 20
  %735 = load <3 x float>, ptr addrspace(2) %734, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %736 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %735) #3
  %737 = insertelement <3 x half> poison, half %676, i64 0
  %738 = fadd fast <3 x half> %737, %733
  %739 = shufflevector <3 x half> %738, <3 x half> poison, <3 x i32> zeroinitializer
  %740 = fmul fast <3 x half> %736, %739
  br i1 %394, label %741, label %860

741:                                              ; preds = %718
  %742 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 2
  %743 = load <2 x float>, ptr addrspace(2) %742, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %744 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 3
  %745 = load <2 x float>, ptr addrspace(2) %744, align 8, !tbaa !38, !alias.scope !41, !noalias !44
  %746 = fsub fast <2 x float> %745, %743
  %747 = fsub fast <2 x float> %367, %743
  %748 = tail call fast float @air.dot.v2f32(<2 x float> %747, <2 x float> %746) #3
  %749 = tail call fast float @air.dot.v2f32(<2 x float> %746, <2 x float> %746) #3
  %750 = fdiv fast float %748, %749
  %751 = tail call fast float @air.fast_clamp.f32(float %750, float 0.000000e+00, float 1.000000e+00) #3
  %752 = insertelement <2 x float> poison, float %751, i64 0
  %753 = shufflevector <2 x float> %752, <2 x float> poison, <2 x i32> zeroinitializer
  %754 = fmul fast <2 x float> %753, %746
  %755 = fsub fast <2 x float> %747, %754
  %756 = tail call fast float @air.dot.v2f32(<2 x float> %755, <2 x float> %755) #3
  %757 = tail call fast float @air.fast_sqrt.f32(float %756) #3
  %758 = tail call fast float @air.fast_fmax.f32(float 5.000000e-01, float %757) #3
  %759 = extractelement <2 x float> %755, i64 0
  %760 = insertelement <3 x float> undef, float %759, i64 0
  %761 = extractelement <2 x float> %755, i64 1
  %762 = insertelement <3 x float> %760, float %761, i64 1
  %763 = fadd fast float %319, %317
  %764 = insertelement <3 x float> %762, float %763, i64 2
  %765 = tail call fast float @air.dot.v3f32(<3 x float> %764, <3 x float> %764) #3
  %766 = tail call fast float @air.fast_rsqrt.f32(float %765) #3
  %767 = insertelement <3 x float> poison, float %766, i64 0
  %768 = fmul fast <3 x float> %767, <float -1.000000e+00, float poison, float poison>
  %769 = shufflevector <3 x float> %768, <3 x float> poison, <3 x i32> zeroinitializer
  %770 = fmul fast <3 x float> %769, %764
  %771 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %770) #3
  %772 = tail call fast half @air.dot.v3f16(<3 x half> %289, <3 x half> %771) #3
  %773 = tail call fast half @air.saturate.f16(half %772) #3
  %774 = fpext half %773 to float
  %775 = fsub fast float 6.000000e+01, %758
  %776 = fmul fast float %775, 0x3F91111120000000
  %777 = tail call fast float @air.fast_saturate.f32(float %776) #3
  %778 = fmul fast float %777, %774
  %779 = fptrunc float %778 to half
  %780 = fpext half %779 to float
  %781 = tail call fast float @air.fast_rsqrt.f32(float %756) #3
  %782 = insertelement <2 x float> poison, float %781, i64 0
  %783 = shufflevector <2 x float> %782, <2 x float> poison, <2 x i32> zeroinitializer
  %784 = fmul fast <2 x float> %783, %755
  %785 = fsub fast <2 x float> %743, %745
  %786 = tail call fast float @air.dot.v2f32(<2 x float> %785, <2 x float> %785) #3
  %787 = tail call fast float @air.fast_rsqrt.f32(float %786) #3
  %788 = insertelement <2 x float> poison, float %787, i64 0
  %789 = shufflevector <2 x float> %788, <2 x float> poison, <2 x i32> zeroinitializer
  %790 = fmul fast <2 x float> %789, %785
  %791 = tail call fast float @air.dot.v2f32(<2 x float> %784, <2 x float> %790) #3
  %792 = tail call fast float @air.fast_fabs.f32(float %791) #3
  %793 = fmul fast float %792, 2.500000e-01
  %794 = fsub fast float 1.000000e+00, %793
  %795 = fmul fast float %794, %780
  %796 = fptrunc float %795 to half
  %797 = fpext half %796 to float
  %798 = fpext half %276 to float
  %799 = fmul fast float %798, 0x3FD99999A0000000
  %800 = fadd fast float %799, 0x3FF3333340000000
  %801 = fmul fast float %800, %797
  %802 = fptrunc float %801 to half
  br i1 %122, label %803, label %853

803:                                              ; preds = %741
  %804 = insertelement <3 x float> poison, float %112, i64 0
  %805 = shufflevector <3 x float> %804, <3 x float> poison, <3 x i32> <i32 0, i32 0, i32 poison>
  %806 = fmul fast <3 x float> %770, %805
  %807 = shufflevector <3 x float> %770, <3 x float> undef, <3 x i32> <i32 2, i32 2, i32 poison>
  %808 = fdiv fast <3 x float> %806, %807
  %809 = fadd fast <3 x float> %808, %108
  %810 = shufflevector <3 x float> %809, <3 x float> undef, <2 x i32> <i32 0, i32 1>
  %811 = fmul fast <2 x float> %810, %83
  %812 = fadd fast <2 x float> %811, splat (float 5.000000e-01)
  %813 = extractelement <3 x float> %770, i64 1
  %814 = fneg fast float %813
  %815 = insertelement <2 x float> undef, float %814, i64 0
  %816 = extractelement <3 x float> %770, i64 0
  %817 = insertelement <2 x float> %815, float %816, i64 1
  %818 = tail call fast float @air.dot.v2f32(<2 x float> %817, <2 x float> %817) #3
  %819 = tail call fast float @air.fast_rsqrt.f32(float %818) #3
  %820 = insertelement <2 x float> poison, float %819, i64 0
  %821 = shufflevector <2 x float> %820, <2 x float> poison, <2 x i32> zeroinitializer
  %822 = fmul fast <2 x float> %821, %817
  %823 = fadd fast half %109, 0xH2A66
  br label %824

824:                                              ; preds = %832, %803
  %825 = phi i32 [ 0, %803 ], [ %833, %832 ]
  %826 = phi half [ 0xH3C00, %803 ], [ %850, %832 ]
  %827 = tail call fast half @air.convert.f.f16.s.i32(i32 %825) #3
  %828 = fmul fast half %827, 0xH2E66
  %829 = fpext half %828 to float
  %830 = insertelement <2 x float> poison, float %829, i64 0
  %831 = shufflevector <2 x float> %830, <2 x float> poison, <2 x i32> zeroinitializer
  br label %835

832:                                              ; preds = %835
  %833 = add nuw nsw i32 %825, 1
  %834 = icmp eq i32 %833, 10
  br i1 %834, label %853, label %824, !llvm.loop !76

835:                                              ; preds = %835, %824
  %836 = phi i32 [ -1, %824 ], [ %851, %835 ]
  %837 = phi half [ %826, %824 ], [ %850, %835 ]
  %838 = tail call fast float @air.convert.f.f32.s.i32(i32 %836) #3
  %839 = fmul fast float %838, 0x3F60624DE0000000
  %840 = insertelement <2 x float> poison, float %839, i64 0
  %841 = shufflevector <2 x float> %840, <2 x float> poison, <2 x i32> zeroinitializer
  %842 = fmul fast <2 x float> %822, %841
  %843 = fadd fast <2 x float> %812, %842
  %844 = tail call fast <2 x float> @air.mix.v2f32(<2 x float> %110, <2 x float> %843, <2 x float> %831) #3
  %845 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %844, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %846 = extractvalue { <4 x half>, i8 } %845, 0
  %847 = extractelement <4 x half> %846, i64 0
  %848 = fcmp fast ogt half %847, %823
  %849 = fadd fast half %837, 0xHA844
  %850 = select i1 %848, half %849, half %837
  %851 = add nsw i32 %836, 1
  %852 = icmp eq i32 %851, 2
  br i1 %852, label %832, label %835, !llvm.loop !77

853:                                              ; preds = %832, %741
  %854 = phi half [ 0xH3C00, %741 ], [ %850, %832 ]
  %855 = fmul fast half %854, %802
  %856 = insertelement <3 x half> poison, half %855, i64 0
  %857 = shufflevector <3 x half> %856, <3 x half> poison, <3 x i32> zeroinitializer
  %858 = fmul fast <3 x half> %857, %736
  %859 = fadd fast <3 x half> %858, %740
  br label %860

860:                                              ; preds = %853, %718
  %861 = phi <3 x half> [ %859, %853 ], [ %740, %718 ]
  %862 = shufflevector <3 x half> %23, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  br i1 %514, label %863, label %908

863:                                              ; preds = %860
  %864 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %862) #3
  %865 = fadd fast float %319, %317
  %866 = insertelement <2 x float> poison, float %865, i64 0
  %867 = shufflevector <2 x float> %866, <2 x float> poison, <2 x i32> zeroinitializer
  %868 = fmul fast <2 x float> %867, %864
  %869 = tail call fast half @air.fabs.f16(half %117) #3
  %870 = fpext half %869 to float
  %871 = insertelement <2 x float> poison, float %870, i64 0
  %872 = shufflevector <2 x float> %871, <2 x float> poison, <2 x i32> zeroinitializer
  %873 = fdiv fast <2 x float> %868, %872
  %874 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 2
  %875 = load <2 x float>, ptr addrspace(2) %874, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %876 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 3
  %877 = load <2 x float>, ptr addrspace(2) %876, align 8, !tbaa !38, !alias.scope !41, !noalias !44
  %878 = fsub fast <2 x float> %877, %875
  %879 = fadd fast <2 x float> %873, %875
  %880 = fsub fast <2 x float> %367, %879
  %881 = tail call fast float @air.dot.v2f32(<2 x float> %880, <2 x float> %878) #3
  %882 = tail call fast float @air.dot.v2f32(<2 x float> %878, <2 x float> %878) #3
  %883 = fdiv fast float %881, %882
  %884 = tail call fast float @air.fast_clamp.f32(float %883, float 0.000000e+00, float 1.000000e+00) #3
  %885 = insertelement <2 x float> poison, float %884, i64 0
  %886 = shufflevector <2 x float> %885, <2 x float> poison, <2 x i32> zeroinitializer
  %887 = fmul fast <2 x float> %886, %878
  %888 = fsub fast <2 x float> %880, %887
  %889 = tail call fast float @air.dot.v2f32(<2 x float> %888, <2 x float> %888) #3
  %890 = tail call fast float @air.fast_sqrt.f32(float %889) #3
  %891 = fmul fast float %890, 0x3FB5555560000000
  %892 = fsub fast float 1.000000e+00, %891
  %893 = tail call fast float @air.fast_saturate.f32(float %892) #3
  %894 = fptrunc float %893 to half
  %895 = fmul fast half %894, %894
  %896 = fmul fast half %895, %894
  %897 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 6
  %898 = load float, ptr addrspace(2) %897, align 8, !tbaa !78, !alias.scope !41, !noalias !44
  %899 = fptrunc float %898 to half
  %900 = fmul fast half %896, %899
  %901 = insertelement <3 x half> poison, half %900, i64 0
  %902 = shufflevector <3 x half> %901, <3 x half> poison, <3 x i32> zeroinitializer
  %903 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 7
  %904 = load <3 x float>, ptr addrspace(2) %903, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %905 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %904) #3
  %906 = fmul fast <3 x half> %902, %905
  %907 = fadd fast <3 x half> %906, %732
  br label %908

908:                                              ; preds = %863, %860
  %909 = phi <3 x half> [ %907, %863 ], [ %732, %860 ]
  %910 = tail call fast half @air.dot.v3f16(<3 x half> %289, <3 x half> %17) #3
  %911 = tail call fast half @air.saturate.f16(half %910) #3
  %912 = fpext half %911 to float
  %913 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 22
  %914 = load float, ptr addrspace(2) %913, align 4, !tbaa !79, !alias.scope !41, !noalias !44
  %915 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %110) #3
  %916 = fadd fast <2 x half> %915, splat (half 0xHB800)
  %917 = tail call fast half @air.dot.v2f16(<2 x half> %862, <2 x half> %916) #3
  %918 = fpext half %917 to float
  %919 = fmul fast float %914, %918
  %920 = fadd fast float %919, %912
  %921 = fptrunc float %920 to half
  %922 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %289) #3
  %923 = tail call { <4 x half>, i8 } @air.sample_texture_cube.v4f16(ptr addrspace(1) readonly captures(none) %12, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <3 x float> %922, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %924 = extractvalue { <4 x half>, i8 } %923, 0
  %925 = extractelement <4 x half> %924, i64 0
  %926 = fpext half %925 to float
  %927 = fmul fast float %926, 0x3FD3333340000000
  %928 = fptrunc float %927 to half
  %929 = insertelement <3 x half> poison, half %928, i64 0
  %930 = fmul fast half %109, 0xH4900
  %931 = tail call fast half @air.clamp.f16(half %930, half 0xH0000, half 0xH3C00) #3
  %932 = fmul fast half %931, %931
  %933 = fmul fast half %931, 0xH4000
  %934 = fsub fast half 0xH4200, %933
  %935 = fmul fast half %932, %934
  %936 = fpext half %935 to float
  %937 = fmul fast float %936, 5.000000e-01
  %938 = fadd fast float %937, 5.000000e-01
  %939 = fptrunc float %938 to half
  %940 = insertelement <3 x half> poison, half %939, i64 0
  %941 = fmul fast <3 x half> %940, %929
  %942 = getelementptr inbounds %struct.Material, ptr addrspace(2) %7, i64 0, i32 2
  %943 = load <3 x float>, ptr addrspace(2) %942, align 16, !tbaa !38, !alias.scope !80, !noalias !81
  %944 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %943) #3
  %945 = extractelement <3 x half> %944, i64 0
  %946 = extractelement <3 x half> %944, i64 1
  %947 = tail call fast half @air.fmin.f16(half %945, half %946) #3
  %948 = extractelement <3 x half> %944, i64 2
  %949 = tail call fast half @air.fmin.f16(half %947, half %948) #3
  %950 = insertelement <3 x half> poison, half %949, i64 0
  %951 = shufflevector <3 x half> %950, <3 x half> poison, <3 x i32> zeroinitializer
  %952 = fsub fast <3 x half> %944, %951
  %953 = tail call fast half @air.dot.v3f16(<3 x half> <half 0xH34CD, half 0xH38B8, half 0xH2F0A>, <3 x half> %952) #3
  %954 = fpext half %953 to float
  %955 = fsub fast float 1.000000e+00, %954
  %956 = fsub fast half 0xH3C00, %393
  %957 = fpext half %956 to float
  %958 = fmul fast float %955, %957
  %959 = fptrunc float %958 to half
  %960 = insertelement <3 x half> poison, half %959, i64 0
  %961 = shufflevector <3 x half> %960, <3 x half> poison, <3 x i32> zeroinitializer
  %962 = fmul fast <3 x half> %952, %952
  %963 = fmul fast <3 x half> %962, %961
  br i1 %394, label %964, label %995

964:                                              ; preds = %908
  %965 = shufflevector <3 x half> %941, <3 x half> poison, <3 x i32> zeroinitializer
  %966 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %963, <3 x half> zeroinitializer, <3 x half> %22) #3
  %967 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %965, <3 x half> zeroinitializer, <3 x half> %22) #3
  %968 = tail call fast half @air.mix.f16(half %921, half 0xH0000, half %20) #3
  %969 = tail call fast half @air.mix.f16(half 0xH0000, half 0xH4200, half %20) #3
  %970 = tail call fast half @air.mix.f16(half 0xH3C00, half 0xH0000, half %20) #3
  %971 = getelementptr inbounds %struct.Material, ptr addrspace(2) %7, i64 0, i32 4
  %972 = load float, ptr addrspace(2) %971, align 4, !tbaa !82, !alias.scope !80, !noalias !81
  %973 = fptrunc float %972 to half
  %974 = fmul fast half %968, %393
  %975 = fmul fast half %974, %973
  %976 = insertelement <3 x half> poison, half %975, i64 0
  %977 = shufflevector <3 x half> %976, <3 x half> poison, <3 x i32> zeroinitializer
  %978 = fadd fast <3 x half> %977, %967
  %979 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 0
  %980 = load <3 x float>, ptr addrspace(2) %979, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %981 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %980) #3
  %982 = fmul fast <3 x half> %978, %981
  %983 = insertelement <3 x half> poison, half %969, i64 0
  %984 = shufflevector <3 x half> %983, <3 x half> poison, <3 x i32> zeroinitializer
  %985 = fmul fast <3 x half> %984, %861
  %986 = insertelement <3 x half> poison, half %970, i64 0
  %987 = shufflevector <3 x half> %986, <3 x half> poison, <3 x i32> zeroinitializer
  %988 = fmul fast <3 x half> %987, %909
  %989 = fadd fast <3 x half> %988, %985
  %990 = fadd fast <3 x half> %989, %982
  %991 = fmul fast <3 x half> %990, %944
  %992 = fadd fast <3 x half> %991, %966
  %993 = shufflevector <3 x half> %992, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %994 = insertelement <4 x half> %993, half 0xH3C00, i64 3
  br label %1013

995:                                              ; preds = %908
  %996 = getelementptr inbounds %struct.Material, ptr addrspace(2) %7, i64 0, i32 4
  %997 = load float, ptr addrspace(2) %996, align 4, !tbaa !82, !alias.scope !80, !noalias !81
  %998 = fptrunc float %997 to half
  %999 = fmul fast half %393, %921
  %1000 = fmul fast half %999, %998
  %1001 = insertelement <3 x half> poison, half %1000, i64 0
  %1002 = fadd fast <3 x half> %1001, %941
  %1003 = shufflevector <3 x half> %1002, <3 x half> poison, <3 x i32> zeroinitializer
  %1004 = getelementptr inbounds %struct.LightingInfo, ptr addrspace(2) %8, i64 0, i32 0
  %1005 = load <3 x float>, ptr addrspace(2) %1004, align 16, !tbaa !38, !alias.scope !41, !noalias !44
  %1006 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %1005) #3
  %1007 = fmul fast <3 x half> %1003, %1006
  %1008 = fadd fast <3 x half> %1007, %909
  %1009 = fmul fast <3 x half> %1008, %944
  %1010 = fadd fast <3 x half> %1009, %963
  %1011 = shufflevector <3 x half> %1010, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %1012 = insertelement <4 x half> %1011, half 0xH3C00, i64 3
  br label %1013

1013:                                             ; preds = %995, %964
  %1014 = phi <4 x half> [ %994, %964 ], [ %1012, %995 ]
  %1015 = insertvalue <{ <4 x half> }> undef, <4 x half> %1014, 0
  ret <{ <4 x half> }> %1015
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.mix.v3f16(<3 x half>, <3 x half>, <3 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmin.f16(half, half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_cube.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <3 x float>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fabs.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.mix.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.convert.f.f16.s.i32(i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_rsqrt.f32(float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.rsqrt.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmod.f32(float, float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_trunc.f32(float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_atan2.f32(float, float) local_unnamed_addr #1

attributes #0 = { convergent nofree nounwind memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { nounwind willreturn memory(none) }
attributes #4 = { convergent nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!36, !37}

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
!15 = !{ptr @quadHeightfieldFragment, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !28, !30, !32, !33, !34, !35}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(13normalizedPosDv3_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"normalizedPos", !"air.arg_unused"}
!21 = !{i32 2, !"air.fragment_input", !"generated(6normalDv3_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half3", !"air.arg_name", !"normal", !"air.arg_unused"}
!22 = !{i32 3, !"air.fragment_input", !"generated(2uvDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"uv"}
!23 = !{i32 4, !"air.fragment_input", !"generated(13worldPositionDv3_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"worldPosition"}
!24 = !{i32 5, !"air.fragment_input", !"generated(19shadowSpacePositionDv4_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"shadowSpacePosition", !"air.arg_unused"}
!25 = !{i32 6, !"air.fragment_input", !"generated(7viewDirDv3_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half3", !"air.arg_name", !"viewDir"}
!26 = !{i32 7, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 12, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !27, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"Material", !"air.arg_name", !"material"}
!27 = !{i32 0, i32 4, i32 0, !"float", !"roughness", i32 4, i32 4, i32 0, !"float", !"subsurfaceStrength", i32 16, i32 16, i32 0, !"float3", !"albedo", i32 32, i32 4, i32 0, !"float", !"transmissionFactor", i32 36, i32 4, i32 0, !"float", !"diffuseFactor", i32 48, i32 16, i32 0, !"float3", !"emissive", i32 64, i32 4, i32 0, !"float", !"emissiveFactor"}
!28 = !{i32 8, !"air.buffer", !"air.buffer_size", i32 208, !"air.location_index", i32 13, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !29, !"air.arg_type_size", i32 208, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"LightingInfo", !"air.arg_name", !"lightingInfo"}
!29 = !{i32 0, i32 16, i32 0, !"float3", !"lightColor", i32 16, i32 16, i32 0, !"float3", !"lightDirection", i32 32, i32 8, i32 0, !"float2", !"handShadowStart1", i32 40, i32 8, i32 0, !"float2", !"handShadowEnd1", i32 48, i32 4, i32 0, !"float", !"handShadowHeight1", i32 52, i32 4, i32 0, !"float", !"handShadowRadius1", i32 56, i32 4, i32 0, !"float", !"handGlowStrength1", i32 64, i32 16, i32 0, !"float3", !"handGlowColor1", i32 80, i32 8, i32 0, !"float2", !"handShadowStart2", i32 88, i32 8, i32 0, !"float2", !"handShadowEnd2", i32 96, i32 4, i32 0, !"float", !"handShadowHeight2", i32 100, i32 4, i32 0, !"float", !"handShadowRadius2", i32 104, i32 4, i32 0, !"float", !"handGlowStrength2", i32 112, i32 16, i32 0, !"float3", !"handGlowColor2", i32 128, i32 8, i32 0, !"float2", !"handShadowStart3", i32 136, i32 8, i32 0, !"float2", !"handShadowEnd3", i32 144, i32 4, i32 0, !"float", !"handShadowHeight3", i32 148, i32 4, i32 0, !"float", !"handShadowRadius3", i32 152, i32 4, i32 0, !"float", !"handGlowStrength3", i32 160, i32 16, i32 0, !"float3", !"handGlowColor3", i32 176, i32 16, i32 0, !"float3", !"handsEmissiveGlowColor", i32 192, i32 4, i32 0, !"float", !"nightMode", i32 196, i32 4, i32 0, !"float", !"diagonalGradientStrength"}
!30 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 96, !"air.location_index", i32 16, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !31, !"air.arg_type_size", i32 96, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ParallaxDepthInfo", !"air.arg_name", !"parallaxInfo"}
!31 = !{i32 0, i32 4, i32 0, !"float", !"fullWidth", i32 4, i32 4, i32 0, !"float", !"maxDepth", i32 8, i32 4, i32 0, !"float", !"normalScale", i32 12, i32 4, i32 0, !"float", !"debossHandAngle", i32 16, i32 4, i32 0, !"float", !"debossExtent", i32 20, i32 4, i32 0, !"float", !"debossStrength", i32 32, i32 64, i32 0, !"float4x4", !"shadowPVMatrix"}
!32 = !{i32 10, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"heightMap"}
!33 = !{i32 11, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"varianceShadowMap"}
!34 = !{i32 12, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texturecube<half, sample>", !"air.arg_name", !"ambientIBLCube"}
!35 = !{i32 13, !"air.texture", !"air.location_index", i32 5, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"grainNormalMap"}
!36 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!37 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!38 = !{!39, !39, i64 0}
!39 = !{!"omnipotent char", !40, i64 0}
!40 = !{!"Simple C++ TBAA"}
!41 = !{!42}
!42 = distinct !{!42, !43, !"air-alias-scope-arg(8)"}
!43 = distinct !{!43, !"air-alias-scopes(quadHeightfieldFragment)"}
!44 = !{!45, !46, !47}
!45 = distinct !{!45, !43, !"air-alias-scope-arg(7)"}
!46 = distinct !{!46, !43, !"air-alias-scope-arg(9)"}
!47 = distinct !{!47, !43, !"air-alias-scope-textures"}
!48 = !{!49, !50, i64 192}
!49 = !{!"_ZTS12LightingInfo", !50, i64 0, !50, i64 16, !50, i64 32, !50, i64 40, !50, i64 48, !50, i64 52, !50, i64 56, !50, i64 64, !50, i64 80, !50, i64 88, !50, i64 96, !50, i64 100, !50, i64 104, !50, i64 112, !50, i64 128, !50, i64 136, !50, i64 144, !50, i64 148, !50, i64 152, !50, i64 160, !50, i64 176, !50, i64 192, !50, i64 196}
!50 = !{!"float", !39, i64 0}
!51 = !{!52, !50, i64 12}
!52 = !{!"_ZTS17ParallaxDepthInfo", !50, i64 0, !50, i64 4, !50, i64 8, !50, i64 12, !50, i64 16, !50, i64 20, !53, i64 32}
!53 = !{!"_ZTSN5metal6matrixIfLi4ELi4EvEE", !39, i64 0}
!54 = !{!46}
!55 = !{!45, !42, !47}
!56 = !{!52, !50, i64 16}
!57 = !{!52, !50, i64 20}
!58 = !{!52, !50, i64 4}
!59 = !{!52, !50, i64 0}
!60 = distinct !{!60, !61}
!61 = !{!"llvm.loop.mustprogress"}
!62 = distinct !{!62, !61}
!63 = distinct !{!63, !61}
!64 = !{!50, !50, i64 0}
!65 = !{!52, !50, i64 8}
!66 = !{!49, !50, i64 48}
!67 = !{!49, !50, i64 52}
!68 = !{!49, !50, i64 96}
!69 = distinct !{!69, !61}
!70 = distinct !{!70, !61}
!71 = !{!49, !50, i64 104}
!72 = !{!49, !50, i64 144}
!73 = distinct !{!73, !61}
!74 = distinct !{!74, !61}
!75 = !{!49, !50, i64 152}
!76 = distinct !{!76, !61}
!77 = distinct !{!77, !61}
!78 = !{!49, !50, i64 56}
!79 = !{!49, !50, i64 196}
!80 = !{!45}
!81 = !{!42, !46, !47}
!82 = !{!83, !50, i64 36}
!83 = !{!"_ZTS8Material", !50, i64 0, !50, i64 4, !50, i64 16, !50, i64 32, !50, i64 36, !50, i64 48, !50, i64 64}
