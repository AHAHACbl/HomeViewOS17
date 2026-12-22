source_filename = "siriEffect_fluidDots"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.SiriWaveUniforms.9 = type { %struct.SiriEffectUniforms.6, %struct.WaveUniforms.7, %struct.FluidDotsUniforms.8 }
%struct.SiriEffectUniforms.6 = type { float, float, float, float, float, <2 x float>, <2 x float> }
%struct.WaveUniforms.7 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.FluidDotsUniforms.8 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nounwind memory(argmem: readwrite)
define void @siriEffect_fluidDots(ptr addrspace(1) captures(none) %0, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(272) "air-buffer-no-alias" %1, <2 x i32> noundef %2) local_unnamed_addr #0 {
  %4 = alloca [6 x float], align 4
  %5 = alloca [6 x <2 x float>], align 8
  %6 = alloca [6 x <2 x float>], align 8
  %7 = alloca [6 x float], align 4
  %8 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 0, i32 0
  %9 = load float, ptr addrspace(2) %8, align 8, !tbaa.struct !29, !alias.scope !34, !noalias !37
  %10 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 0, i32 4
  %11 = load float, ptr addrspace(2) %10, align 8, !tbaa.struct !39, !alias.scope !34, !noalias !37
  %12 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 0, i32 5
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa.struct !40, !alias.scope !34, !noalias !37
  %14 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 0, i32 6
  %15 = load <2 x float>, ptr addrspace(2) %14, align 8, !tbaa.struct !41, !alias.scope !34, !noalias !37
  %16 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 0
  %17 = load float, ptr addrspace(2) %16, align 8, !tbaa.struct !42, !alias.scope !34, !noalias !37
  %18 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 1
  %19 = load float, ptr addrspace(2) %18, align 4, !tbaa.struct !43, !alias.scope !34, !noalias !37
  %20 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 2
  %21 = load float, ptr addrspace(2) %20, align 8, !tbaa.struct !44, !alias.scope !34, !noalias !37
  %22 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 3
  %23 = load float, ptr addrspace(2) %22, align 4, !tbaa.struct !45, !alias.scope !34, !noalias !37
  %24 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 4
  %25 = load float, ptr addrspace(2) %24, align 8, !tbaa.struct !46, !alias.scope !34, !noalias !37
  %26 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 5
  %27 = load float, ptr addrspace(2) %26, align 4, !tbaa.struct !47, !alias.scope !34, !noalias !37
  %28 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 6
  %29 = load float, ptr addrspace(2) %28, align 8, !tbaa.struct !48, !alias.scope !34, !noalias !37
  %30 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 7
  %31 = load float, ptr addrspace(2) %30, align 4, !tbaa.struct !49, !alias.scope !34, !noalias !37
  %32 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 8
  %33 = load float, ptr addrspace(2) %32, align 8, !tbaa.struct !50, !alias.scope !34, !noalias !37
  %34 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 9
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa.struct !51, !alias.scope !34, !noalias !37
  %36 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 10
  %37 = load float, ptr addrspace(2) %36, align 8, !tbaa.struct !52, !alias.scope !34, !noalias !37
  %38 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 11
  %39 = load float, ptr addrspace(2) %38, align 4, !tbaa.struct !53, !alias.scope !34, !noalias !37
  %40 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 12
  %41 = load float, ptr addrspace(2) %40, align 8, !tbaa.struct !54, !alias.scope !34, !noalias !37
  %42 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 13
  %43 = load float, ptr addrspace(2) %42, align 4, !tbaa.struct !55, !alias.scope !34, !noalias !37
  %44 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 14
  %45 = load float, ptr addrspace(2) %44, align 8, !tbaa.struct !56, !alias.scope !34, !noalias !37
  %46 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 15
  %47 = load float, ptr addrspace(2) %46, align 4, !tbaa.struct !57, !alias.scope !34, !noalias !37
  %48 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 16
  %49 = load float, ptr addrspace(2) %48, align 8, !tbaa.struct !58, !alias.scope !34, !noalias !37
  %50 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 17
  %51 = load float, ptr addrspace(2) %50, align 4, !tbaa.struct !59, !alias.scope !34, !noalias !37
  %52 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 18
  %53 = load float, ptr addrspace(2) %52, align 8, !tbaa.struct !60, !alias.scope !34, !noalias !37
  %54 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 19
  %55 = load float, ptr addrspace(2) %54, align 4, !tbaa.struct !61, !alias.scope !34, !noalias !37
  %56 = getelementptr inbounds %struct.SiriWaveUniforms.9, ptr addrspace(2) %1, i64 0, i32 2, i32 20
  %57 = load float, ptr addrspace(2) %56, align 8, !tbaa.struct !62, !alias.scope !34, !noalias !37
  %58 = extractelement <2 x i32> %2, i64 0
  %59 = extractelement <2 x float> %13, i64 0
  %60 = tail call i32 @air.convert.u.i32.f.f32(float %59) #4
  %61 = icmp ult i32 %58, %60
  br i1 %61, label %62, label %_Z17siriFluidDotsCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms17FluidDotsUniformsDv2_j.exit

62:                                               ; preds = %3
  %63 = extractelement <2 x i32> %2, i64 1
  %64 = extractelement <2 x float> %13, i64 1
  %65 = tail call i32 @air.convert.u.i32.f.f32(float %64) #4
  %66 = icmp ult i32 %63, %65
  br i1 %66, label %67, label %_Z17siriFluidDotsCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms17FluidDotsUniformsDv2_j.exit

67:                                               ; preds = %62
  %68 = tail call fast float @air.fast_fmin.f32(float %59, float %64) #4
  %69 = fmul fast float %68, 5.000000e-01
  %70 = insertelement <2 x float> poison, float %69, i64 0
  %71 = fdiv fast float %59, %69
  %72 = fmul fast float %53, %11
  %73 = tail call fast float @air.fast_fmax.f32(float %72, float 0x3F50624DE0000000) #4
  %74 = insertelement <2 x float> poison, float %73, i64 0
  %75 = tail call fast float @air.fast_fmod.f32(float %9, float 0x404F6A7A00000000) #4
  %76 = fmul fast float %75, %17
  %77 = bitcast ptr %4 to ptr
  call void @llvm.lifetime.start.p0(ptr %4)
  %78 = getelementptr inbounds [6 x float], ptr %4, i64 0, i64 0
  store float %29, ptr %78, align 4, !tbaa !30
  %79 = getelementptr inbounds [6 x float], ptr %4, i64 0, i64 1
  store float %31, ptr %79, align 4, !tbaa !30
  %80 = getelementptr inbounds [6 x float], ptr %4, i64 0, i64 2
  store float %33, ptr %80, align 4, !tbaa !30
  %81 = getelementptr inbounds [6 x float], ptr %4, i64 0, i64 3
  store float %35, ptr %81, align 4, !tbaa !30
  %82 = getelementptr inbounds [6 x float], ptr %4, i64 0, i64 4
  store float %37, ptr %82, align 4, !tbaa !30
  %83 = getelementptr inbounds [6 x float], ptr %4, i64 0, i64 5
  store float %39, ptr %83, align 4, !tbaa !30
  %84 = bitcast ptr %5 to ptr
  call void @llvm.lifetime.start.p0(ptr %5)
  %85 = bitcast ptr %6 to ptr
  call void @llvm.lifetime.start.p0(ptr %6)
  %86 = bitcast ptr %7 to ptr
  call void @llvm.lifetime.start.p0(ptr %7)
  %87 = tail call fast float @air.fast_cos.f32(float 0x3FF921FB60000000) #4
  %88 = tail call fast float @air.fast_sin.f32(float 0x3FF921FB60000000) #4
  %89 = tail call fast float @air.fast_fmax.f32(float %41, float 0x3F50624DE0000000) #4
  %90 = insertelement <2 x float> poison, float %19, i64 0
  %91 = insertelement <2 x float> poison, float %55, i64 0
  %92 = fmul fast <2 x float> %91, %90
  %93 = shufflevector <2 x float> %92, <2 x float> poison, <2 x i32> zeroinitializer
  %94 = fmul fast float %55, %23
  %95 = fdiv fast float 1.000000e+00, %89
  br label %115

96:                                               ; preds = %115
  %97 = shufflevector <2 x float> %70, <2 x float> poison, <2 x i32> zeroinitializer
  %98 = insertelement <2 x float> <float poison, float 2.000000e+00>, float %71, i64 0
  %99 = shufflevector <2 x float> %74, <2 x float> poison, <2 x i32> zeroinitializer
  %100 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %2) #4
  %101 = fadd fast <2 x float> %15, splat (float -5.000000e-01)
  %102 = fmul fast <2 x float> %98, %101
  %103 = fmul fast <2 x float> %13, splat (float -5.000000e-01)
  %104 = fadd fast <2 x float> %103, splat (float 5.000000e-01)
  %105 = fadd fast <2 x float> %104, %100
  %106 = fdiv fast <2 x float> %105, %97
  %107 = fsub fast <2 x float> %106, %102
  %108 = fdiv fast <2 x float> %107, %99
  %109 = fcmp fast ugt float %25, 0x3F1A36E2E0000000
  %110 = fcmp fast ugt float %27, 0x3F1A36E2E0000000
  %111 = fmul fast float %25, 2.500000e-01
  %112 = fmul fast float %27, 2.500000e-01
  %113 = fdiv fast float 1.000000e+00, %25
  %114 = fdiv fast float 1.000000e+00, %27
  br label %176

115:                                              ; preds = %115, %67
  %116 = phi i32 [ 0, %67 ], [ %160, %115 ]
  %117 = tail call fast float @air.convert.f.f32.s.i32(i32 %116) #4
  %118 = fmul fast float %117, 0x3FF0C15240000000
  %119 = fadd fast float %118, %76
  %120 = tail call fast float @air.fast_cos.f32(float %119) #4
  %121 = insertelement <2 x float> undef, float %120, i64 0
  %122 = tail call fast float @air.fast_sin.f32(float %119) #4
  %123 = insertelement <2 x float> %121, float %122, i64 1
  %124 = fmul fast float %120, %87
  %125 = fmul fast float %122, %88
  %126 = fsub fast float %124, %125
  %127 = insertelement <2 x float> undef, float %126, i64 0
  %128 = fmul fast float %120, %88
  %129 = fmul fast float %122, %87
  %130 = fadd fast float %129, %128
  %131 = insertelement <2 x float> %127, float %130, i64 1
  %132 = fmul fast float %117, %43
  %133 = fadd fast float %132, %9
  %134 = fmul fast float %133, %95
  %135 = tail call fast float @air.fast_fract.f32(float %134) #4
  %136 = fmul fast float %135, 0x401921FB60000000
  %137 = tail call fast float @air.fast_cos.f32(float %136) #4
  %138 = fmul fast float %137, 5.000000e-01
  %139 = fsub fast float 5.000000e-01, %138
  %140 = tail call fast float @air.mix.f32(float %45, float %47, float %139) #4
  %141 = zext i32 %116 to i64
  %142 = getelementptr inbounds [6 x float], ptr %4, i64 0, i64 %141
  %143 = load float, ptr %142, align 4, !tbaa !30
  %144 = fmul fast float %143, 2.000000e+00
  %145 = fsub fast float 1.000000e+00, %144
  %146 = insertelement <2 x float> poison, float %145, i64 0
  %147 = shufflevector <2 x float> %146, <2 x float> poison, <2 x i32> zeroinitializer
  %148 = fmul fast <2 x float> %123, %93
  %149 = fmul fast <2 x float> %148, %147
  %150 = fmul fast float %94, %140
  %151 = insertelement <2 x float> poison, float %150, i64 0
  %152 = shufflevector <2 x float> %151, <2 x float> poison, <2 x i32> zeroinitializer
  %153 = fmul fast <2 x float> %152, %131
  %154 = fsub fast <2 x float> %149, %153
  %155 = getelementptr inbounds [6 x <2 x float>], ptr %5, i64 0, i64 %141
  store <2 x float> %154, ptr %155, align 8, !tbaa !30
  %156 = fadd fast <2 x float> %149, %153
  %157 = getelementptr inbounds [6 x <2 x float>], ptr %6, i64 0, i64 %141
  store <2 x float> %156, ptr %157, align 8, !tbaa !30
  %158 = fmul fast float %140, %21
  %159 = getelementptr inbounds [6 x float], ptr %7, i64 0, i64 %141
  store float %158, ptr %159, align 4, !tbaa !30
  %160 = add nuw nsw i32 %116, 1
  %161 = icmp eq i32 %160, 6
  br i1 %161, label %96, label %115, !llvm.loop !63

162:                                              ; preds = %221
  %163 = fmul fast float %73, %68
  %164 = fdiv fast float 2.000000e+00, %163
  %165 = fadd fast float %222, %164
  %166 = fmul fast float %164, 2.000000e+00
  %167 = fdiv fast float %165, %166
  %168 = tail call fast float @air.fast_clamp.f32(float %167, float 0.000000e+00, float 1.000000e+00) #4
  %169 = fmul fast float %168, %168
  %170 = fmul fast float %168, 2.000000e+00
  %171 = fsub fast float 3.000000e+00, %170
  %172 = fmul fast float %169, %171
  %173 = fsub fast float 1.000000e+00, %172
  %174 = tail call fast float @air.fast_saturate.f32(float %173) #4
  %175 = fcmp fast ogt float %57, 5.000000e-01
  br i1 %175, label %249, label %252

176:                                              ; preds = %221, %96
  %177 = phi float [ 1.000000e+09, %96 ], [ %222, %221 ]
  %178 = phi float [ 0.000000e+00, %96 ], [ %246, %221 ]
  %179 = phi i32 [ 0, %96 ], [ %247, %221 ]
  %180 = zext i32 %179 to i64
  %181 = getelementptr inbounds [6 x <2 x float>], ptr %5, i64 0, i64 %180
  %182 = load <2 x float>, ptr %181, align 8, !tbaa !30
  %183 = fsub fast <2 x float> %108, %182
  %184 = tail call fast float @air.dot.v2f32(<2 x float> %183, <2 x float> %183) #4
  %185 = tail call fast float @air.fast_sqrt.f32(float %184) #4
  %186 = getelementptr inbounds [6 x float], ptr %7, i64 0, i64 %180
  %187 = load float, ptr %186, align 4, !tbaa !30
  %188 = fsub fast float %185, %187
  %189 = getelementptr inbounds [6 x <2 x float>], ptr %6, i64 0, i64 %180
  %190 = load <2 x float>, ptr %189, align 8, !tbaa !30
  %191 = fsub fast <2 x float> %108, %190
  %192 = tail call fast float @air.dot.v2f32(<2 x float> %191, <2 x float> %191) #4
  %193 = tail call fast float @air.fast_sqrt.f32(float %192) #4
  %194 = fsub fast float %193, %187
  br i1 %109, label %197, label %195

195:                                              ; preds = %176
  %196 = tail call fast float @air.fast_fmin.f32(float %188, float %194) #4
  br label %207

197:                                              ; preds = %176
  %198 = fsub fast float %185, %193
  %199 = tail call fast float @air.fast_fabs.f32(float %198) #4
  %200 = fsub fast float %25, %199
  %201 = tail call fast float @air.fast_fmax.f32(float %200, float 0.000000e+00) #4
  %202 = fmul fast float %201, %113
  %203 = tail call fast float @air.fast_fmin.f32(float %188, float %194) #4
  %204 = fmul fast float %202, %202
  %205 = fmul fast float %204, %111
  %206 = fsub fast float %203, %205
  br label %207

207:                                              ; preds = %197, %195
  %208 = phi float [ %196, %195 ], [ %206, %197 ]
  br i1 %110, label %211, label %209

209:                                              ; preds = %207
  %210 = tail call fast float @air.fast_fmin.f32(float %177, float %208) #4
  br label %221

211:                                              ; preds = %207
  %212 = fsub fast float %177, %208
  %213 = tail call fast float @air.fast_fabs.f32(float %212) #4
  %214 = fsub fast float %27, %213
  %215 = tail call fast float @air.fast_fmax.f32(float %214, float 0.000000e+00) #4
  %216 = fmul fast float %215, %114
  %217 = tail call fast float @air.fast_fmin.f32(float %177, float %208) #4
  %218 = fmul fast float %216, %216
  %219 = fmul fast float %218, %112
  %220 = fsub fast float %217, %219
  br label %221

221:                                              ; preds = %211, %209
  %222 = phi float [ %210, %209 ], [ %220, %211 ]
  %223 = tail call fast float @air.fast_fmax.f32(float %188, float 0.000000e+00) #4
  %224 = fmul fast float %187, %49
  %225 = tail call fast float @air.fast_fmax.f32(float %224, float 0x3F1A36E2E0000000) #4
  %226 = fdiv fast float %223, %225
  %227 = fadd fast float %226, 1.000000e+00
  %228 = fmul fast float %226, 0x3FC5555560000000
  %229 = tail call fast float @air.fast_saturate.f32(float %228) #4
  %230 = fmul fast float %229, %229
  %231 = fmul fast float %230, %230
  %232 = fsub fast float 1.000000e+00, %231
  %233 = fdiv fast float %232, %227
  %234 = fmul fast float %233, %233
  %235 = fadd fast float %234, %178
  %236 = tail call fast float @air.fast_fmax.f32(float %194, float 0.000000e+00) #4
  %237 = fdiv fast float %236, %225
  %238 = fadd fast float %237, 1.000000e+00
  %239 = fmul fast float %237, 0x3FC5555560000000
  %240 = tail call fast float @air.fast_saturate.f32(float %239) #4
  %241 = fmul fast float %240, %240
  %242 = fmul fast float %241, %241
  %243 = fsub fast float 1.000000e+00, %242
  %244 = fdiv fast float %243, %238
  %245 = fmul fast float %244, %244
  %246 = fadd fast float %235, %245
  %247 = add nuw nsw i32 %179, 1
  %248 = icmp eq i32 %247, 6
  br i1 %248, label %162, label %176, !llvm.loop !65

249:                                              ; preds = %162
  %250 = fptrunc float %174 to half
  %251 = insertelement <4 x half> <half 0xH0000, half 0xH0000, half 0xH0000, half poison>, half %250, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %2, <4 x half> %251, i32 0, i32 2) #5, !alias.scope !37, !noalias !34
  br label %263

252:                                              ; preds = %162
  %253 = fmul fast float %174, 4.000000e+00
  %254 = fmul fast float %246, %51
  %255 = fadd fast float %253, %254
  %256 = fneg fast float %255
  %257 = tail call fast float @air.fast_exp.f32(float %256) #4
  %258 = fsub fast float 1.000000e+00, %257
  %259 = fptrunc float %258 to half
  %260 = insertelement <3 x half> poison, half %259, i64 0
  %261 = shufflevector <3 x half> %260, <3 x half> poison, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %262 = insertelement <4 x half> %261, half %259, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %2, <4 x half> %262, i32 0, i32 2) #5, !alias.scope !37, !noalias !34
  br label %263

263:                                              ; preds = %252, %249
  call void @llvm.lifetime.end.p0(ptr %7)
  call void @llvm.lifetime.end.p0(ptr %6)
  call void @llvm.lifetime.end.p0(ptr %5)
  call void @llvm.lifetime.end.p0(ptr %4)
  br label %_Z17siriFluidDotsCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms17FluidDotsUniformsDv2_j.exit

_Z17siriFluidDotsCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms17FluidDotsUniformsDv2_j.exit: ; preds = %263, %62, %3
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_exp.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_cos.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmod.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.convert.u.i32.f.f32(float) local_unnamed_addr #2

declare void @llvm.lifetime.end.i64(i64)

declare void @llvm.lifetime.start.i64(i64)

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

attributes #0 = { mustprogress nounwind memory(argmem: readwrite) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind willreturn memory(none) }
attributes #5 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.signature = !{!25}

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
!15 = !{ptr @siriEffect_fluidDots, !16, !17}
!16 = !{}
!17 = !{!18, !19, !24}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"out"}
!19 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 272, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !20, !"air.arg_type_size", i32 272, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"SiriWaveUniforms", !"air.arg_name", !"u"}
!20 = !{!"air.struct_type_info", !21, i32 0, i32 40, i32 0, !"SiriEffectUniforms", !"effect", !"air.struct_type_info", !22, i32 40, i32 144, i32 0, !"WaveUniforms", !"wave", !"air.struct_type_info", !23, i32 184, i32 84, i32 0, !"FluidDotsUniforms", !"fluidDots"}
!21 = !{i32 0, i32 4, i32 0, !"float", !"time", i32 4, i32 4, i32 0, !"float", !"resolved", i32 8, i32 4, i32 0, !"float", !"unresolvedScale", i32 12, i32 4, i32 0, !"float", !"power", i32 16, i32 4, i32 0, !"float", !"scale", i32 24, i32 8, i32 0, !"float2", !"size", i32 32, i32 8, i32 0, !"float2", !"anchor"}
!22 = !{i32 0, i32 4, i32 0, !"float", !"amplitude", i32 4, i32 4, i32 0, !"float", !"freq", i32 8, i32 4, i32 0, !"float", !"aberrationFreq", i32 12, i32 4, i32 0, !"float", !"speed", i32 16, i32 4, i32 0, !"float", !"phase", i32 20, i32 4, i32 0, !"float", !"scale", i32 24, i32 4, i32 0, !"float", !"aberration", i32 28, i32 4, i32 0, !"float", !"centerThickness", i32 32, i32 4, i32 0, !"float", !"aberrationThickness", i32 36, i32 4, i32 0, !"float", !"intensity", i32 40, i32 4, i32 0, !"float", !"falloff", i32 44, i32 4, i32 0, !"float", !"edgeMask", i32 48, i32 4, i32 0, !"float", !"edgeMaskInset", i32 52, i32 4, i32 0, !"float", !"bandFill", i32 56, i32 4, i32 0, !"float", !"bandFillThickness", i32 60, i32 4, i32 0, !"float", !"bloom", i32 64, i32 4, i32 0, !"float", !"bloomThickness", i32 68, i32 4, i32 0, !"float", !"redChannelShift", i32 72, i32 4, i32 0, !"float", !"greenChannelShift", i32 76, i32 4, i32 0, !"float", !"chromaBoost", i32 80, i32 4, i32 0, !"float", !"waveSaturation", i32 84, i32 4, i32 0, !"float", !"amplitudeTaper", i32 88, i32 4, i32 0, !"float", !"aberrationAmplitudeTaper", i32 92, i32 4, i32 0, !"float", !"aberrationTaper", i32 96, i32 4, i32 0, !"float", !"freqTaper", i32 100, i32 4, i32 0, !"float", !"low", i32 104, i32 4, i32 0, !"float", !"mid", i32 108, i32 4, i32 0, !"float", !"high", i32 112, i32 4, i32 0, !"float", !"lowAmplitude", i32 116, i32 4, i32 0, !"float", !"lowIntensity", i32 120, i32 4, i32 0, !"float", !"lowAberration", i32 124, i32 4, i32 0, !"float", !"lowAberrationThickness", i32 128, i32 4, i32 0, !"float", !"lowAberrationIntensity", i32 132, i32 4, i32 0, !"float", !"midAberration", i32 136, i32 4, i32 0, !"float", !"midBandFill", i32 140, i32 4, i32 0, !"float", !"highAberration"}
!23 = !{i32 0, i32 4, i32 0, !"float", !"rotation", i32 4, i32 4, i32 0, !"float", !"ringRadius", i32 8, i32 4, i32 0, !"float", !"dotRadius", i32 12, i32 4, i32 0, !"float", !"pairOffset", i32 16, i32 4, i32 0, !"float", !"pairSmoothness", i32 20, i32 4, i32 0, !"float", !"smoothness", i32 24, i32 4, i32 0, !"float", !"progress0", i32 28, i32 4, i32 0, !"float", !"progress1", i32 32, i32 4, i32 0, !"float", !"progress2", i32 36, i32 4, i32 0, !"float", !"progress3", i32 40, i32 4, i32 0, !"float", !"progress4", i32 44, i32 4, i32 0, !"float", !"progress5", i32 48, i32 4, i32 0, !"float", !"scaleDuration", i32 52, i32 4, i32 0, !"float", !"scaleStagger", i32 56, i32 4, i32 0, !"float", !"scaleMin", i32 60, i32 4, i32 0, !"float", !"scaleMax", i32 64, i32 4, i32 0, !"float", !"glowRadius", i32 68, i32 4, i32 0, !"float", !"glowStrength", i32 72, i32 4, i32 0, !"float", !"scale", i32 76, i32 4, i32 0, !"float", !"appear", i32 80, i32 4, i32 0, !"float", !"useBlack"}
!24 = !{i32 2, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!25 = !{!"air.rename_qualified_function_signature", !26, !"siriEffect_fluidDots"}
!26 = !{!"air.linked_constants_signature", !27, !28}
!27 = !{!"air.module_signature", !"716779987B0F4E10CD37C578D418FE2B30492AB313758DEB9FE2150C95C8E8BA"}
!28 = !{i32 1, !"int", i32 0}
!29 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 24, i64 8, !30, i64 32, i64 8, !30}
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !{!35}
!35 = distinct !{!35, !36, !"air-alias-scope-arg(1)"}
!36 = distinct !{!36, !"air-alias-scopes(siriEffect)"}
!37 = !{!38}
!38 = distinct !{!38, !36, !"air-alias-scope-textures"}
!39 = !{i64 0, i64 4, !30, i64 8, i64 8, !30, i64 16, i64 8, !30}
!40 = !{i64 0, i64 8, !30, i64 8, i64 8, !30}
!41 = !{i64 0, i64 8, !30}
!42 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30}
!43 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30}
!44 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30}
!45 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30}
!46 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30}
!47 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30}
!48 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30}
!49 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30}
!50 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30}
!51 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30}
!52 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30}
!53 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30}
!54 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30}
!55 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30}
!56 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30}
!57 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30}
!58 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30}
!59 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30}
!60 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30}
!61 = !{i64 0, i64 4, !30, i64 4, i64 4, !30}
!62 = !{i64 0, i64 4, !30}
!63 = distinct !{!63, !64}
!64 = !{!"llvm.loop.mustprogress"}
!65 = distinct !{!65, !64}
