source_filename = "meshFragment"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.LightingInfo.9 = type { <3 x float>, <3 x float>, <2 x float>, <2 x float>, float, float, float, <3 x float>, <2 x float>, <2 x float>, float, float, float, <3 x float>, <2 x float>, <2 x float>, float, float, float, <3 x float>, <3 x float>, float, float, [8 x i8] }
%struct.Material.8 = type { float, float, <3 x float>, float, float, <3 x float>, float, [12 x i8] }
%struct.HandGeometryInfo = type { <2 x float>, <2 x float>, float, float, float }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797600561737, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define <{ <4 x half> }> @meshFragment(<4 x float> %0, <2 x float> %1, <4 x float> %2, <3 x half> %3, <3 x half> %4, <3 x half> %5, <3 x float> %6, <3 x half> %7, half %8, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %9, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(208) "air-buffer-no-alias" %10, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(32) "air-buffer-no-alias" %11, ptr addrspace(1) %12, ptr addrspace(1) %13, ptr addrspace(1) %14) local_unnamed_addr #0 {
  %16 = tail call fast half @air.dot.v3f16(<3 x half> %3, <3 x half> %3) #4
  %17 = tail call fast half @air.rsqrt.f16(half %16) #4
  %18 = insertelement <3 x half> poison, half %17, i64 0
  %19 = shufflevector <3 x half> %18, <3 x half> poison, <3 x i32> zeroinitializer
  %20 = fmul fast <3 x half> %19, %3
  %21 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 1
  %22 = load <3 x float>, ptr addrspace(2) %21, align 16, !tbaa !39, !alias.scope !42, !noalias !45
  %23 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %22) #4
  %24 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 21
  %25 = load float, ptr addrspace(2) %24, align 16, !tbaa !49, !alias.scope !42, !noalias !45
  %26 = fptrunc float %25 to half
  %27 = insertelement <3 x half> poison, half %26, i64 0
  %28 = shufflevector <3 x half> %27, <3 x half> poison, <3 x i32> zeroinitializer
  %29 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %23, <3 x half> <half 0xH0000, half 0xH0000, half 0xHBC00>, <3 x half> %28) #4
  %30 = tail call fast half @air.dot.v3f16(<3 x half> %20, <3 x half> %29) #4
  %31 = fmul fast half %30, 0xH3800
  %32 = fadd fast half %31, 0xH3800
  %33 = fmul fast half %32, %32
  %34 = extractelement <4 x float> %2, i64 0
  %35 = insertelement <2 x float> undef, float %34, i64 0
  %36 = extractelement <4 x float> %2, i64 1
  %37 = fneg fast float %36
  %38 = insertelement <2 x float> %35, float %37, i64 1
  %39 = fmul fast <2 x float> %38, splat (float 5.000000e-01)
  %40 = fadd fast <2 x float> %39, splat (float 5.000000e-01)
  %41 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %12, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %40, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %42 = extractvalue { <4 x float>, i8 } %41, 0
  %43 = extractelement <4 x float> %42, i64 0
  %44 = extractelement <4 x float> %2, i64 2
  %45 = fcmp fast olt float %43, %44
  %46 = select fast i1 %45, float 0.000000e+00, float 1.000000e+00
  %47 = extractelement <4 x float> %42, i64 1
  %48 = fmul fast float %43, %43
  %49 = fsub fast float %47, %48
  %50 = tail call fast float @air.fast_fmax.f32(float 0x3E8AD7F2A0000000, float %49) #4
  %51 = fsub fast float %44, %43
  %52 = fmul fast float %51, %51
  %53 = fadd fast float %52, %50
  %54 = fdiv fast float %50, %53
  %55 = tail call fast float @air.fast_fmax.f32(float %46, float %54) #4
  %56 = tail call fast float @air.fast_saturate.f32(float %55) #4
  %57 = tail call fast float @air.mix.f32(float %56, float 1.000000e+00, float 0x3FC99999A0000000) #4
  %58 = fptrunc float %57 to half
  %59 = extractelement <3 x float> %6, i64 2
  %60 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 4
  %61 = load float, ptr addrspace(2) %60, align 16, !tbaa !52, !alias.scope !42, !noalias !45
  %62 = fneg fast float %61
  %63 = fcmp fast ogt float %59, %62
  br i1 %63, label %64, label %108

64:                                               ; preds = %15
  %65 = shufflevector <3 x float> %6, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %66 = shufflevector <3 x half> %29, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %67 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %66) #4
  %68 = fadd fast float %61, %59
  %69 = insertelement <2 x float> poison, float %68, i64 0
  %70 = shufflevector <2 x float> %69, <2 x float> poison, <2 x i32> zeroinitializer
  %71 = fmul fast <2 x float> %67, %70
  %72 = extractelement <3 x half> %29, i64 2
  %73 = tail call fast half @air.fabs.f16(half %72) #4
  %74 = fpext half %73 to float
  %75 = insertelement <2 x float> poison, float %74, i64 0
  %76 = shufflevector <2 x float> %75, <2 x float> poison, <2 x i32> zeroinitializer
  %77 = fdiv fast <2 x float> %71, %76
  %78 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 2
  %79 = load <2 x float>, ptr addrspace(2) %78, align 16, !tbaa !39, !alias.scope !42, !noalias !45
  %80 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 3
  %81 = load <2 x float>, ptr addrspace(2) %80, align 8, !tbaa !39, !alias.scope !42, !noalias !45
  %82 = fsub fast <2 x float> %81, %79
  %83 = fsub fast <2 x float> %65, %79
  %84 = fadd fast <2 x float> %83, %77
  %85 = tail call fast float @air.dot.v2f32(<2 x float> %84, <2 x float> %82) #4
  %86 = tail call fast float @air.dot.v2f32(<2 x float> %82, <2 x float> %82) #4
  %87 = fdiv fast float %85, %86
  %88 = tail call fast float @air.fast_clamp.f32(float %87, float 0.000000e+00, float 1.000000e+00) #4
  %89 = insertelement <2 x float> poison, float %88, i64 0
  %90 = shufflevector <2 x float> %89, <2 x float> poison, <2 x i32> zeroinitializer
  %91 = fmul fast <2 x float> %90, %82
  %92 = fsub fast <2 x float> %84, %91
  %93 = tail call fast float @air.dot.v2f32(<2 x float> %92, <2 x float> %92) #4
  %94 = tail call fast float @air.fast_sqrt.f32(float %93) #4
  %95 = fpext half %58 to float
  %96 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 5
  %97 = load float, ptr addrspace(2) %96, align 4, !tbaa !53, !alias.scope !42, !noalias !45
  %98 = fadd fast float %97, %94
  %99 = fmul fast float %97, 3.500000e+00
  %100 = fdiv fast float %98, %99
  %101 = tail call fast float @air.fast_clamp.f32(float %100, float 0.000000e+00, float 1.000000e+00) #4
  %102 = fmul fast float %101, 2.000000e+00
  %103 = fsub fast float 3.000000e+00, %102
  %104 = fmul fast float %101, %101
  %105 = fmul fast float %104, %95
  %106 = fmul fast float %105, %103
  %107 = fptrunc float %106 to half
  br label %108

108:                                              ; preds = %64, %15
  %109 = phi half [ %107, %64 ], [ %58, %15 ]
  %110 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 1
  %111 = load float, ptr addrspace(2) %110, align 4, !tbaa !54, !alias.scope !56, !noalias !57
  %112 = fcmp fast ogt float %111, 0.000000e+00
  %113 = shufflevector <3 x float> %6, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  br i1 %112, label %114, label %201

114:                                              ; preds = %108
  %115 = getelementptr inbounds %struct.HandGeometryInfo, ptr addrspace(2) %11, i64 0, i32 0
  %116 = load <2 x float>, ptr addrspace(2) %115, align 8, !tbaa !39, !alias.scope !58, !noalias !59
  %117 = getelementptr inbounds %struct.HandGeometryInfo, ptr addrspace(2) %11, i64 0, i32 1
  %118 = load <2 x float>, ptr addrspace(2) %117, align 8, !tbaa !39, !alias.scope !58, !noalias !59
  %119 = fsub fast <2 x float> %118, %116
  %120 = fsub fast <2 x float> %113, %116
  %121 = tail call fast float @air.dot.v2f32(<2 x float> %120, <2 x float> %119) #4
  %122 = tail call fast float @air.dot.v2f32(<2 x float> %119, <2 x float> %119) #4
  %123 = fdiv fast float %121, %122
  %124 = tail call fast float @air.fast_clamp.f32(float %123, float 0.000000e+00, float 1.000000e+00) #4
  %125 = insertelement <2 x float> poison, float %124, i64 0
  %126 = shufflevector <2 x float> %125, <2 x float> poison, <2 x i32> zeroinitializer
  %127 = fmul fast <2 x float> %126, %119
  %128 = fsub fast <2 x float> %120, %127
  %129 = tail call fast float @air.dot.v2f32(<2 x float> %128, <2 x float> %128) #4
  %130 = tail call fast float @air.fast_sqrt.f32(float %129) #4
  %131 = tail call fast float @air.dot.v2f32(<2 x float> %113, <2 x float> %116) #4
  %132 = tail call fast float @air.dot.v2f32(<2 x float> %116, <2 x float> %116) #4
  %133 = fdiv fast float %131, %132
  %134 = tail call fast float @air.fast_clamp.f32(float %133, float 0.000000e+00, float 1.000000e+00) #4
  %135 = insertelement <2 x float> poison, float %134, i64 0
  %136 = shufflevector <2 x float> %135, <2 x float> poison, <2 x i32> zeroinitializer
  %137 = fmul fast <2 x float> %136, %116
  %138 = fsub fast <2 x float> %113, %137
  %139 = tail call fast float @air.dot.v2f32(<2 x float> %138, <2 x float> %138) #4
  %140 = tail call fast float @air.fast_sqrt.f32(float %139) #4
  %141 = tail call fast float @air.dot.v2f32(<2 x float> %113, <2 x float> %113) #4
  %142 = tail call fast float @air.fast_sqrt.f32(float %141) #4
  %143 = tail call fast float @air.fast_fmin.f32(float %130, float %140) #4
  %144 = tail call fast float @air.fast_fmin.f32(float %143, float %142) #4
  %145 = tail call fast float @air.dfdx.f32(float %144) #6
  %146 = insertelement <2 x float> undef, float %145, i64 0
  %147 = tail call fast float @air.dfdy.f32(float %144) #6
  %148 = insertelement <2 x float> %146, float %147, i64 1
  %149 = tail call fast float @air.dot.v2f32(<2 x float> %148, <2 x float> %148) #4
  %150 = tail call fast float @air.fast_rsqrt.f32(float %149) #4
  %151 = insertelement <2 x float> poison, float %150, i64 0
  %152 = shufflevector <2 x float> %151, <2 x float> poison, <2 x i32> zeroinitializer
  %153 = fmul fast <2 x float> %152, %148
  %154 = fpext half %109 to float
  %155 = getelementptr inbounds %struct.HandGeometryInfo, ptr addrspace(2) %11, i64 0, i32 2
  %156 = load float, ptr addrspace(2) %155, align 8, !tbaa !60, !alias.scope !58, !noalias !59
  %157 = fmul fast float %156, 2.500000e-01
  %158 = fsub fast float %144, %157
  %159 = fmul fast float %156, 7.500000e-01
  %160 = fdiv fast float %158, %159
  %161 = tail call fast float @air.fast_clamp.f32(float %160, float 0.000000e+00, float 1.000000e+00) #4
  %162 = fmul fast float %161, 2.000000e+00
  %163 = fsub fast float 3.000000e+00, %162
  %164 = extractelement <3 x half> %29, i64 0
  %165 = fpext half %164 to float
  %166 = insertelement <2 x float> undef, float %165, i64 0
  %167 = extractelement <3 x half> %29, i64 1
  %168 = fneg fast half %167
  %169 = fpext half %168 to float
  %170 = insertelement <2 x float> %166, float %169, i64 1
  %171 = tail call fast float @air.dot.v2f32(<2 x float> %153, <2 x float> %170) #4
  %172 = tail call fast float @air.fast_saturate.f32(float %171) #4
  %173 = fmul fast float %162, %154
  %174 = fmul fast float %173, %161
  %175 = fmul fast float %174, %163
  %176 = fmul fast float %175, %172
  %177 = fptrunc float %176 to half
  %178 = shufflevector <3 x half> <half poison, half poison, half 0xH0000>, <3 x half> %29, <3 x i32> <i32 5, i32 5, i32 2>
  %179 = tail call fast half @air.dot.v3f16(<3 x half> %20, <3 x half> %178) #4
  %180 = tail call fast half @air.saturate.f16(half %179) #4
  %181 = fpext half %180 to float
  %182 = fmul fast float %181, 0x3FD99999A0000000
  %183 = fptrunc float %182 to half
  %184 = fadd fast half %183, %177
  %185 = fmul fast half %184, 0xH3800
  %186 = shufflevector <3 x float> %6, <3 x float> undef, <2 x i32> <i32 0, i32 1>
  %187 = shufflevector <3 x float> %6, <3 x float> undef, <2 x i32> <i32 2, i32 2>
  %188 = shufflevector <3 x half> %4, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %189 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %188) #4
  %190 = fmul fast <2 x float> %189, %187
  %191 = fadd fast <2 x float> %190, %186
  %192 = extractelement <2 x float> %191, i64 1
  %193 = fneg fast float %192
  %194 = insertelement <2 x float> %191, float %193, i64 1
  %195 = fmul fast <2 x float> %194, splat (float 0x3F8C71C720000000)
  %196 = fadd fast <2 x float> %195, splat (float 5.000000e-01)
  %197 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %14, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %196, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %198 = extractvalue { <4 x half>, i8 } %197, 0
  %199 = shufflevector <4 x half> %198, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %200 = tail call fast half @air.dot.v3f16(<3 x half> <half 0xH34CD, half 0xH38B8, half 0xH2F0A>, <3 x half> %199) #4
  br label %201

201:                                              ; preds = %114, %108
  %202 = phi half [ %200, %114 ], [ 0xH0000, %108 ]
  %203 = phi half [ %185, %114 ], [ 0xH0000, %108 ]
  %204 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %20) #4
  %205 = tail call { <4 x half>, i8 } @air.sample_texture_cube.v4f16(ptr addrspace(1) readonly captures(none) %13, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <3 x float> %204, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %206 = extractvalue { <4 x half>, i8 } %205, 0
  %207 = extractelement <4 x half> %206, i64 0
  %208 = fpext half %207 to float
  %209 = fmul fast float %208, 0x3FD3333340000000
  %210 = fptrunc float %209 to half
  %211 = insertelement <3 x half> poison, half %210, i64 0
  %212 = shufflevector <3 x half> %211, <3 x half> poison, <3 x i32> zeroinitializer
  %213 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 2
  %214 = load <3 x float>, ptr addrspace(2) %213, align 16, !tbaa !39, !alias.scope !56, !noalias !57
  %215 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %214) #4
  %216 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 3
  %217 = load float, ptr addrspace(2) %216, align 16, !tbaa !62, !alias.scope !56, !noalias !57
  %218 = fptrunc float %217 to half
  %219 = fmul fast half %202, %218
  %220 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 4
  %221 = load float, ptr addrspace(2) %220, align 4, !tbaa !63, !alias.scope !56, !noalias !57
  %222 = fptrunc float %221 to half
  %223 = fsub fast half 0xH3C9A, %222
  %224 = tail call fast half @air.fmin.f16(half %219, half %223) #4
  %225 = shufflevector <3 x half> %29, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %226 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %225) #4
  %227 = fadd fast float %61, %59
  %228 = insertelement <2 x float> poison, float %227, i64 0
  %229 = shufflevector <2 x float> %228, <2 x float> poison, <2 x i32> zeroinitializer
  %230 = extractelement <3 x half> %29, i64 2
  %231 = tail call fast half @air.fabs.f16(half %230) #4
  %232 = fpext half %231 to float
  %233 = insertelement <2 x float> poison, float %232, i64 0
  %234 = shufflevector <2 x float> %233, <2 x float> poison, <2 x i32> zeroinitializer
  %235 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 2
  %236 = load <2 x float>, ptr addrspace(2) %235, align 16, !tbaa !39, !alias.scope !42, !noalias !45
  %237 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 3
  %238 = load <2 x float>, ptr addrspace(2) %237, align 8, !tbaa !39, !alias.scope !42, !noalias !45
  %239 = fsub fast <2 x float> %238, %236
  %240 = fneg fast <2 x float> %226
  %241 = fmul fast <2 x float> %229, %240
  %242 = fdiv fast <2 x float> %241, %234
  %243 = fsub fast <2 x float> %113, %236
  %244 = fadd fast <2 x float> %243, %242
  %245 = tail call fast float @air.dot.v2f32(<2 x float> %244, <2 x float> %239) #4
  %246 = tail call fast float @air.dot.v2f32(<2 x float> %239, <2 x float> %239) #4
  %247 = fdiv fast float %245, %246
  %248 = tail call fast float @air.fast_clamp.f32(float %247, float 0.000000e+00, float 1.000000e+00) #4
  %249 = insertelement <2 x float> poison, float %248, i64 0
  %250 = shufflevector <2 x float> %249, <2 x float> poison, <2 x i32> zeroinitializer
  %251 = fmul fast <2 x float> %250, %239
  %252 = fsub fast <2 x float> %244, %251
  %253 = tail call fast float @air.dot.v2f32(<2 x float> %252, <2 x float> %252) #4
  %254 = tail call fast float @air.fast_sqrt.f32(float %253) #4
  %255 = fmul fast float %254, 0x3FD5555560000000
  %256 = fsub fast float 1.000000e+00, %255
  %257 = tail call fast float @air.fast_saturate.f32(float %256) #4
  %258 = fptrunc float %257 to half
  %259 = fmul fast half %258, %258
  %260 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 6
  %261 = load float, ptr addrspace(2) %260, align 8, !tbaa !64, !alias.scope !42, !noalias !45
  %262 = fptrunc float %261 to half
  %263 = fmul fast half %259, %262
  %264 = insertelement <3 x half> poison, half %263, i64 0
  %265 = shufflevector <3 x half> %264, <3 x half> poison, <3 x i32> zeroinitializer
  %266 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 7
  %267 = load <3 x float>, ptr addrspace(2) %266, align 16, !tbaa !39, !alias.scope !42, !noalias !45
  %268 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %267) #4
  %269 = fdiv fast half 0xH3E00, %8
  %270 = tail call fast half @air.saturate.f16(half %269) #4
  %271 = fcmp fast ogt half %8, 0xH0000
  br i1 %271, label %272, label %305

272:                                              ; preds = %201
  %273 = getelementptr inbounds %struct.HandGeometryInfo, ptr addrspace(2) %11, i64 0, i32 4
  %274 = load float, ptr addrspace(2) %273, align 8, !tbaa !65, !alias.scope !58, !noalias !59
  %275 = fptrunc float %274 to half
  %276 = getelementptr inbounds %struct.HandGeometryInfo, ptr addrspace(2) %11, i64 0, i32 2
  %277 = load float, ptr addrspace(2) %276, align 8, !tbaa !60, !alias.scope !58, !noalias !59
  %278 = fptrunc float %277 to half
  %279 = fmul fast half %278, %8
  %280 = fsub fast half %279, %278
  %281 = fmul fast half %280, 0xH4000
  %282 = tail call fast half @air.fmin.f16(half %281, half %278) #4
  %283 = extractelement <3 x half> %7, i64 0
  %284 = tail call fast half @air.fabs.f16(half %283) #4
  %285 = fsub fast half %282, %279
  %286 = fadd fast half %285, %284
  %287 = fdiv fast half %286, %282
  %288 = tail call fast half @air.clamp.f16(half %287, half 0xH0000, half 0xH3C00) #4
  %289 = fmul fast half %288, %288
  %290 = fmul fast half %288, 0xH4000
  %291 = fsub fast half 0xH4200, %290
  %292 = fmul fast half %289, %291
  %293 = fsub fast half 0xH3C00, %292
  %294 = shufflevector <3 x half> %7, <3 x half> poison, <2 x i32> <i32 0, i32 1>
  %295 = tail call fast half @air.dot.v2f16(<2 x half> %294, <2 x half> %294) #4
  %296 = tail call fast half @air.sqrt.f16(half %295) #4
  %297 = fsub fast half %296, %275
  %298 = fmul fast half %297, 0xH4500
  %299 = tail call fast half @air.clamp.f16(half %298, half 0xH0000, half 0xH3C00) #4
  %300 = fmul fast half %299, %299
  %301 = fmul fast half %299, 0xH4000
  %302 = fsub fast half 0xH4200, %301
  %303 = fmul fast half %300, %302
  %304 = tail call fast half @air.mix.f16(half 0xH3C00, half %293, half %303) #4
  br label %305

305:                                              ; preds = %272, %201
  %306 = phi half [ %304, %272 ], [ 0xH3C00, %201 ]
  %307 = fmul fast half %306, %270
  %308 = fcmp fast ogt float %25, 0.000000e+00
  br i1 %112, label %309, label %352

309:                                              ; preds = %305
  br i1 %308, label %310, label %315

310:                                              ; preds = %309
  %311 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %212, <3 x half> zeroinitializer, <3 x half> %28) #4
  %312 = tail call fast half @air.mix.f16(half %33, half 0xH0000, half %26) #4
  %313 = tail call fast half @air.mix.f16(half %224, half 0xH0000, half %26) #4
  %314 = tail call fast half @air.mix.f16(half %203, half 0xH0000, half %26) #4
  br label %315

315:                                              ; preds = %310, %309
  %316 = phi <3 x half> [ %311, %310 ], [ %212, %309 ]
  %317 = phi half [ %313, %310 ], [ %224, %309 ]
  %318 = phi half [ %314, %310 ], [ %203, %309 ]
  %319 = phi half [ %312, %310 ], [ %33, %309 ]
  %320 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 6
  %321 = load float, ptr addrspace(2) %320, align 16, !tbaa !66, !alias.scope !56, !noalias !57
  %322 = fptrunc float %321 to half
  %323 = insertelement <3 x half> poison, half %322, i64 0
  %324 = shufflevector <3 x half> %323, <3 x half> poison, <3 x i32> zeroinitializer
  %325 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 5
  %326 = load <3 x float>, ptr addrspace(2) %325, align 16, !tbaa !39, !alias.scope !56, !noalias !57
  %327 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %326) #4
  %328 = fmul fast <3 x half> %324, %327
  %329 = fmul fast half %109, %222
  %330 = fmul fast half %329, %319
  %331 = insertelement <3 x half> poison, half %330, i64 0
  %332 = fpext half %318 to float
  %333 = fmul fast float %111, %332
  %334 = fptrunc float %333 to half
  %335 = insertelement <3 x half> poison, half %334, i64 0
  %336 = fadd fast <3 x half> %331, %335
  %337 = shufflevector <3 x half> %336, <3 x half> poison, <3 x i32> zeroinitializer
  %338 = fadd fast <3 x half> %337, %316
  %339 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 0
  %340 = load <3 x float>, ptr addrspace(2) %339, align 16, !tbaa !39, !alias.scope !42, !noalias !45
  %341 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %340) #4
  %342 = fmul fast <3 x half> %338, %341
  %343 = insertelement <3 x half> poison, half %317, i64 0
  %344 = shufflevector <3 x half> %343, <3 x half> poison, <3 x i32> zeroinitializer
  %345 = fmul fast <3 x half> %265, %268
  %346 = fadd fast <3 x half> %344, %345
  %347 = fadd fast <3 x half> %346, %342
  %348 = fmul fast <3 x half> %347, %215
  %349 = fadd fast <3 x half> %348, %328
  %350 = shufflevector <3 x half> %349, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %351 = insertelement <4 x half> %350, half %307, i64 3
  br label %394

352:                                              ; preds = %305
  br i1 %308, label %353, label %356

353:                                              ; preds = %352
  %354 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> %212, <3 x half> zeroinitializer, <3 x half> %28) #4
  %355 = tail call fast half @air.mix.f16(half %33, half 0xH0000, half %26) #4
  br label %356

356:                                              ; preds = %353, %352
  %357 = phi <3 x half> [ %354, %353 ], [ %212, %352 ]
  %358 = phi half [ %355, %353 ], [ %33, %352 ]
  %359 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 6
  %360 = load float, ptr addrspace(2) %359, align 16, !tbaa !66, !alias.scope !56, !noalias !57
  %361 = fcmp fast ogt float %360, 0.000000e+00
  br i1 %361, label %362, label %373

362:                                              ; preds = %356
  %363 = fptrunc float %360 to half
  %364 = fpext half %363 to float
  %365 = fmul fast float %221, %364
  %366 = fptrunc float %365 to half
  %367 = insertelement <3 x half> poison, half %366, i64 0
  %368 = shufflevector <3 x half> %367, <3 x half> poison, <3 x i32> zeroinitializer
  %369 = getelementptr inbounds %struct.Material.8, ptr addrspace(2) %9, i64 0, i32 5
  %370 = load <3 x float>, ptr addrspace(2) %369, align 16, !tbaa !39, !alias.scope !56, !noalias !57
  %371 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %370) #4
  %372 = fmul fast <3 x half> %371, %368
  br label %379

373:                                              ; preds = %356
  %374 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 20
  %375 = load <3 x float>, ptr addrspace(2) %374, align 16, !tbaa !39, !alias.scope !42, !noalias !45
  %376 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %375) #4
  %377 = fmul fast <3 x half> %376, %215
  %378 = tail call fast <3 x half> @air.mix.v3f16(<3 x half> zeroinitializer, <3 x half> %377, <3 x half> %28) #4
  br label %379

379:                                              ; preds = %373, %362
  %380 = phi <3 x half> [ %372, %362 ], [ %378, %373 ]
  %381 = fmul fast half %109, %222
  %382 = fmul fast half %381, %358
  %383 = insertelement <3 x half> poison, half %382, i64 0
  %384 = shufflevector <3 x half> %383, <3 x half> poison, <3 x i32> zeroinitializer
  %385 = fadd fast <3 x half> %384, %357
  %386 = fmul fast <3 x half> %385, %215
  %387 = getelementptr inbounds %struct.LightingInfo.9, ptr addrspace(2) %10, i64 0, i32 0
  %388 = load <3 x float>, ptr addrspace(2) %387, align 16, !tbaa !39, !alias.scope !42, !noalias !45
  %389 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %388) #4
  %390 = fmul fast <3 x half> %386, %389
  %391 = fadd fast <3 x half> %390, %380
  %392 = shufflevector <3 x half> %391, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %393 = insertelement <4 x half> %392, half %307, i64 3
  br label %394

394:                                              ; preds = %379, %315
  %395 = phi <4 x half> [ %351, %315 ], [ %393, %379 ]
  %396 = insertvalue <{ <4 x half> }> undef, <4 x half> %395, 0
  ret <{ <4 x half> }> %396
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.mix.v3f16(<3 x half>, <3 x half>, <3 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sqrt.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fabs.f16(half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmin.f16(half, half) local_unnamed_addr #1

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
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_cube.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <3 x float>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_rsqrt.f32(float) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nounwind willreturn
declare float @air.dfdy.f32(float) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nounwind willreturn
declare float @air.dfdx.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.rsqrt.f16(half) local_unnamed_addr #1

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { convergent mustprogress nounwind willreturn }
attributes #4 = { nounwind willreturn memory(none) }
attributes #5 = { convergent nounwind willreturn memory(argmem: read) }
attributes #6 = { convergent nounwind willreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!37, !38}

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
!15 = !{ptr @meshFragment, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !30, !32, !34, !35, !36}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(8texcoordDv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord", !"air.arg_unused"}
!21 = !{i32 2, !"air.fragment_input", !"generated(19shadowSpacePositionDv4_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"shadowSpacePosition"}
!22 = !{i32 3, !"air.fragment_input", !"generated(6normalDv3_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half3", !"air.arg_name", !"normal"}
!23 = !{i32 4, !"air.fragment_input", !"generated(7viewDirDv3_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half3", !"air.arg_name", !"viewDir"}
!24 = !{i32 5, !"air.fragment_input", !"generated(16ambientOcclusionDv3_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half3", !"air.arg_name", !"ambientOcclusion", !"air.arg_unused"}
!25 = !{i32 6, !"air.fragment_input", !"generated(13worldPositionDv3_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"worldPosition"}
!26 = !{i32 7, !"air.fragment_input", !"generated(13modelPositionDv3_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half3", !"air.arg_name", !"modelPosition"}
!27 = !{i32 8, !"air.fragment_input", !"generated(6xScaleDh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half", !"air.arg_name", !"xScale"}
!28 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 12, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !29, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"Material", !"air.arg_name", !"material"}
!29 = !{i32 0, i32 4, i32 0, !"float", !"roughness", i32 4, i32 4, i32 0, !"float", !"subsurfaceStrength", i32 16, i32 16, i32 0, !"float3", !"albedo", i32 32, i32 4, i32 0, !"float", !"transmissionFactor", i32 36, i32 4, i32 0, !"float", !"diffuseFactor", i32 48, i32 16, i32 0, !"float3", !"emissive", i32 64, i32 4, i32 0, !"float", !"emissiveFactor"}
!30 = !{i32 10, !"air.buffer", !"air.buffer_size", i32 208, !"air.location_index", i32 13, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !31, !"air.arg_type_size", i32 208, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"LightingInfo", !"air.arg_name", !"lightingInfo"}
!31 = !{i32 0, i32 16, i32 0, !"float3", !"lightColor", i32 16, i32 16, i32 0, !"float3", !"lightDirection", i32 32, i32 8, i32 0, !"float2", !"handShadowStart1", i32 40, i32 8, i32 0, !"float2", !"handShadowEnd1", i32 48, i32 4, i32 0, !"float", !"handShadowHeight1", i32 52, i32 4, i32 0, !"float", !"handShadowRadius1", i32 56, i32 4, i32 0, !"float", !"handGlowStrength1", i32 64, i32 16, i32 0, !"float3", !"handGlowColor1", i32 80, i32 8, i32 0, !"float2", !"handShadowStart2", i32 88, i32 8, i32 0, !"float2", !"handShadowEnd2", i32 96, i32 4, i32 0, !"float", !"handShadowHeight2", i32 100, i32 4, i32 0, !"float", !"handShadowRadius2", i32 104, i32 4, i32 0, !"float", !"handGlowStrength2", i32 112, i32 16, i32 0, !"float3", !"handGlowColor2", i32 128, i32 8, i32 0, !"float2", !"handShadowStart3", i32 136, i32 8, i32 0, !"float2", !"handShadowEnd3", i32 144, i32 4, i32 0, !"float", !"handShadowHeight3", i32 148, i32 4, i32 0, !"float", !"handShadowRadius3", i32 152, i32 4, i32 0, !"float", !"handGlowStrength3", i32 160, i32 16, i32 0, !"float3", !"handGlowColor3", i32 176, i32 16, i32 0, !"float3", !"handsEmissiveGlowColor", i32 192, i32 4, i32 0, !"float", !"nightMode", i32 196, i32 4, i32 0, !"float", !"diagonalGradientStrength"}
!32 = !{i32 11, !"air.buffer", !"air.buffer_size", i32 32, !"air.location_index", i32 15, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !33, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"HandGeometryInfo", !"air.arg_name", !"handGeometryInfo"}
!33 = !{i32 0, i32 8, i32 0, !"float2", !"handStart", i32 8, i32 8, i32 0, !"float2", !"handEnd", i32 16, i32 4, i32 0, !"float", !"handRadius", i32 20, i32 4, i32 0, !"float", !"armWidth", i32 24, i32 4, i32 0, !"float", !"centerRadius"}
!34 = !{i32 12, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"varianceShadowMap"}
!35 = !{i32 13, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texturecube<half, sample>", !"air.arg_name", !"ambientIBLCube"}
!36 = !{i32 14, !"air.texture", !"air.location_index", i32 4, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"blurredBgMap"}
!37 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!38 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!39 = !{!40, !40, i64 0}
!40 = !{!"omnipotent char", !41, i64 0}
!41 = !{!"Simple C++ TBAA"}
!42 = !{!43}
!43 = distinct !{!43, !44, !"air-alias-scope-arg(10)"}
!44 = distinct !{!44, !"air-alias-scopes(meshFragment)"}
!45 = !{!46, !47, !48}
!46 = distinct !{!46, !44, !"air-alias-scope-arg(9)"}
!47 = distinct !{!47, !44, !"air-alias-scope-arg(11)"}
!48 = distinct !{!48, !44, !"air-alias-scope-textures"}
!49 = !{!50, !51, i64 192}
!50 = !{!"_ZTS12LightingInfo", !51, i64 0, !51, i64 16, !51, i64 32, !51, i64 40, !51, i64 48, !51, i64 52, !51, i64 56, !51, i64 64, !51, i64 80, !51, i64 88, !51, i64 96, !51, i64 100, !51, i64 104, !51, i64 112, !51, i64 128, !51, i64 136, !51, i64 144, !51, i64 148, !51, i64 152, !51, i64 160, !51, i64 176, !51, i64 192, !51, i64 196}
!51 = !{!"float", !40, i64 0}
!52 = !{!50, !51, i64 48}
!53 = !{!50, !51, i64 52}
!54 = !{!55, !51, i64 4}
!55 = !{!"_ZTS8Material", !51, i64 0, !51, i64 4, !51, i64 16, !51, i64 32, !51, i64 36, !51, i64 48, !51, i64 64}
!56 = !{!46}
!57 = !{!43, !47, !48}
!58 = !{!47}
!59 = !{!46, !43, !48}
!60 = !{!61, !51, i64 16}
!61 = !{!"_ZTS16HandGeometryInfo", !51, i64 0, !51, i64 8, !51, i64 16, !51, i64 20, !51, i64 24}
!62 = !{!55, !51, i64 32}
!63 = !{!55, !51, i64 36}
!64 = !{!50, !51, i64 56}
!65 = !{!61, !51, i64 24}
!66 = !{!55, !51, i64 64}
