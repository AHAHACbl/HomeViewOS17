source_filename = "siriEffect_wave"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.SiriWaveUniforms.4 = type { %struct.SiriEffectUniforms.1, %struct.WaveUniforms.2, %struct.FluidDotsUniforms.3 }
%struct.SiriEffectUniforms.1 = type { float, float, float, float, float, <2 x float>, <2 x float> }
%struct.WaveUniforms.2 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.FluidDotsUniforms.3 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nounwind memory(argmem: readwrite)
define void @siriEffect_wave(ptr addrspace(1) captures(none) %0, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(272) "air-buffer-no-alias" %1, <2 x i32> noundef %2) local_unnamed_addr #0 {
  %4 = alloca [4 x <2 x float>], align 8
  %5 = alloca [3 x <3 x float>], align 16
  %6 = alloca [3 x <3 x float>], align 16
  %7 = alloca [3 x float], align 4
  %8 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 0, i32 1
  %9 = load float, ptr addrspace(2) %8, align 4, !tbaa.struct !29, !alias.scope !34, !noalias !37
  %10 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 0, i32 2
  %11 = load float, ptr addrspace(2) %10, align 8, !tbaa.struct !39, !alias.scope !34, !noalias !37
  %12 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 0, i32 4
  %13 = load float, ptr addrspace(2) %12, align 8, !tbaa.struct !40, !alias.scope !34, !noalias !37
  %14 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 0, i32 5
  %15 = load <2 x float>, ptr addrspace(2) %14, align 8, !tbaa.struct !41, !alias.scope !34, !noalias !37
  %16 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 0, i32 6
  %17 = load <2 x float>, ptr addrspace(2) %16, align 8, !tbaa.struct !42, !alias.scope !34, !noalias !37
  %18 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 0
  %19 = load float, ptr addrspace(2) %18, align 8, !tbaa.struct !43, !alias.scope !34, !noalias !37
  %20 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 1
  %21 = load float, ptr addrspace(2) %20, align 4, !tbaa.struct !44, !alias.scope !34, !noalias !37
  %22 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 2
  %23 = load float, ptr addrspace(2) %22, align 8, !tbaa.struct !45, !alias.scope !34, !noalias !37
  %24 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 3
  %25 = load float, ptr addrspace(2) %24, align 4, !tbaa.struct !46, !alias.scope !34, !noalias !37
  %26 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 4
  %27 = load float, ptr addrspace(2) %26, align 8, !tbaa.struct !47, !alias.scope !34, !noalias !37
  %28 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 5
  %29 = load float, ptr addrspace(2) %28, align 4, !tbaa.struct !48, !alias.scope !34, !noalias !37
  %30 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 6
  %31 = load float, ptr addrspace(2) %30, align 8, !tbaa.struct !49, !alias.scope !34, !noalias !37
  %32 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 7
  %33 = load float, ptr addrspace(2) %32, align 4, !tbaa.struct !50, !alias.scope !34, !noalias !37
  %34 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 8
  %35 = load float, ptr addrspace(2) %34, align 8, !tbaa.struct !51, !alias.scope !34, !noalias !37
  %36 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 9
  %37 = load float, ptr addrspace(2) %36, align 4, !tbaa.struct !52, !alias.scope !34, !noalias !37
  %38 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 10
  %39 = load float, ptr addrspace(2) %38, align 8, !tbaa.struct !53, !alias.scope !34, !noalias !37
  %40 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 11
  %41 = load float, ptr addrspace(2) %40, align 4, !tbaa.struct !54, !alias.scope !34, !noalias !37
  %42 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 12
  %43 = load float, ptr addrspace(2) %42, align 8, !tbaa.struct !55, !alias.scope !34, !noalias !37
  %44 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 13
  %45 = load float, ptr addrspace(2) %44, align 4, !tbaa.struct !56, !alias.scope !34, !noalias !37
  %46 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 14
  %47 = load float, ptr addrspace(2) %46, align 8, !tbaa.struct !57, !alias.scope !34, !noalias !37
  %48 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 15
  %49 = load float, ptr addrspace(2) %48, align 4, !tbaa.struct !58, !alias.scope !34, !noalias !37
  %50 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 16
  %51 = load float, ptr addrspace(2) %50, align 8, !tbaa.struct !59, !alias.scope !34, !noalias !37
  %52 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 17
  %53 = load float, ptr addrspace(2) %52, align 4, !tbaa.struct !60, !alias.scope !34, !noalias !37
  %54 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 18
  %55 = load float, ptr addrspace(2) %54, align 8, !tbaa.struct !61, !alias.scope !34, !noalias !37
  %56 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 19
  %57 = load float, ptr addrspace(2) %56, align 4, !tbaa.struct !62, !alias.scope !34, !noalias !37
  %58 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 20
  %59 = load float, ptr addrspace(2) %58, align 8, !tbaa.struct !63, !alias.scope !34, !noalias !37
  %60 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 21
  %61 = load float, ptr addrspace(2) %60, align 4, !tbaa.struct !64, !alias.scope !34, !noalias !37
  %62 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 22
  %63 = load float, ptr addrspace(2) %62, align 8, !tbaa.struct !65, !alias.scope !34, !noalias !37
  %64 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 23
  %65 = load float, ptr addrspace(2) %64, align 4, !tbaa.struct !66, !alias.scope !34, !noalias !37
  %66 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 24
  %67 = load float, ptr addrspace(2) %66, align 8, !tbaa.struct !67, !alias.scope !34, !noalias !37
  %68 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 25
  %69 = load float, ptr addrspace(2) %68, align 4, !tbaa.struct !68, !alias.scope !34, !noalias !37
  %70 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 26
  %71 = load float, ptr addrspace(2) %70, align 8, !tbaa.struct !69, !alias.scope !34, !noalias !37
  %72 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 27
  %73 = load float, ptr addrspace(2) %72, align 4, !tbaa.struct !70, !alias.scope !34, !noalias !37
  %74 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 28
  %75 = load float, ptr addrspace(2) %74, align 8, !tbaa.struct !71, !alias.scope !34, !noalias !37
  %76 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 29
  %77 = load float, ptr addrspace(2) %76, align 4, !tbaa.struct !72, !alias.scope !34, !noalias !37
  %78 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 30
  %79 = load float, ptr addrspace(2) %78, align 8, !tbaa.struct !73, !alias.scope !34, !noalias !37
  %80 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 31
  %81 = load float, ptr addrspace(2) %80, align 4, !tbaa.struct !74, !alias.scope !34, !noalias !37
  %82 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 32
  %83 = load float, ptr addrspace(2) %82, align 8, !tbaa.struct !75, !alias.scope !34, !noalias !37
  %84 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 33
  %85 = load float, ptr addrspace(2) %84, align 4, !tbaa.struct !76, !alias.scope !34, !noalias !37
  %86 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 34
  %87 = load float, ptr addrspace(2) %86, align 8, !tbaa.struct !77, !alias.scope !34, !noalias !37
  %88 = getelementptr inbounds %struct.SiriWaveUniforms.4, ptr addrspace(2) %1, i64 0, i32 1, i32 35
  %89 = load float, ptr addrspace(2) %88, align 4, !tbaa.struct !78, !alias.scope !34, !noalias !37
  %90 = extractelement <2 x i32> %2, i64 0
  %91 = extractelement <2 x float> %15, i64 0
  %92 = tail call i32 @air.convert.u.i32.f.f32(float %91) #4
  %93 = icmp ult i32 %90, %92
  br i1 %93, label %94, label %_Z12siriWaveCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms12WaveUniformsDv2_j.exit

94:                                               ; preds = %3
  %95 = extractelement <2 x i32> %2, i64 1
  %96 = extractelement <2 x float> %15, i64 1
  %97 = tail call i32 @air.convert.u.i32.f.f32(float %96) #4
  %98 = icmp ult i32 %95, %97
  br i1 %98, label %99, label %_Z12siriWaveCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms12WaveUniformsDv2_j.exit

99:                                               ; preds = %94
  %100 = tail call fast float @air.fast_saturate.f32(float %69) #4
  %101 = tail call fast float @air.fast_saturate.f32(float %71) #4
  %102 = tail call fast float @air.fast_saturate.f32(float %73) #4
  %103 = tail call fast float @air.fast_saturate.f32(float %9) #4
  %104 = fmul fast float %37, 0x3F847AE140000000
  %105 = fmul fast float %101, %87
  %106 = fmul fast float %100, 0x3F847AE140000000
  %107 = fmul fast float %106, %75
  %108 = tail call fast float @air.fast_fmax.f32(float 0x3FD3333340000000, float %19) #4
  %109 = fmul fast float %101, %85
  %110 = fadd fast float %83, %77
  %111 = fmul fast float %106, %110
  %112 = tail call fast float @air.fast_fmax.f32(float 0x3FC99999A0000000, float %104) #4
  %113 = fadd fast float %101, %100
  %114 = fadd fast float %113, %102
  %115 = fmul fast float %114, %57
  %116 = fadd fast float %115, 1.000000e+00
  %117 = fmul fast float %100, 1.400000e+01
  %118 = fsub fast float 1.000000e+00, %103
  %119 = bitcast ptr %4 to ptr
  call void @llvm.lifetime.start.p0(ptr %4)
  %120 = getelementptr inbounds [4 x <2 x float>], ptr %4, i64 0, i64 0
  store <2 x float> <float -1.250000e-01, float -3.750000e-01>, ptr %120, align 8
  %121 = getelementptr inbounds [4 x <2 x float>], ptr %4, i64 0, i64 1
  store <2 x float> <float 3.750000e-01, float -1.250000e-01>, ptr %121, align 8
  %122 = getelementptr inbounds [4 x <2 x float>], ptr %4, i64 0, i64 2
  store <2 x float> <float -3.750000e-01, float 1.250000e-01>, ptr %122, align 8
  %123 = getelementptr inbounds [4 x <2 x float>], ptr %4, i64 0, i64 3
  store <2 x float> <float 1.250000e-01, float 3.750000e-01>, ptr %123, align 8
  %124 = bitcast ptr %5 to ptr
  call void @llvm.lifetime.start.p0(ptr %5)
  %125 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 0
  store <3 x float> splat (float 0x3FC1EB8520000000), ptr %125, align 16, !tbaa !30
  %126 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 1
  store <3 x float> splat (float 0x3FB3333340000000), ptr %126, align 16, !tbaa !30
  %127 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 2
  store <3 x float> splat (float 0x3FD353F7C0000000), ptr %127, align 16, !tbaa !30
  %128 = bitcast ptr %6 to ptr
  call void @llvm.lifetime.start.p0(ptr %6)
  %129 = insertelement <3 x float> poison, float %103, i64 0
  %130 = shufflevector <3 x float> %129, <3 x float> poison, <3 x i32> zeroinitializer
  br label %218

131:                                              ; preds = %218
  %132 = fadd fast float %105, %45
  %133 = fadd fast float %107, %19
  %134 = tail call fast float @air.fast_fmin.f32(float %133, float %108) #4
  %135 = tail call fast float @air.fast_fmax.f32(float 4.000000e+00, float %31) #4
  %136 = fadd fast float %111, %104
  %137 = tail call fast float @air.fast_fmin.f32(float %136, float %112) #4
  %138 = tail call fast float @air.fast_fmin.f32(float %116, float 1.250000e+00) #4
  %139 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %104, float %103) #4
  %140 = fdiv fast float %91, %96
  %141 = tail call fast float @air.fast_fmod.f32(float %27, float 0x404F6A7A00000000) #4
  %142 = fmul fast float %33, 0x3F847AE140000000
  %143 = fmul fast float %49, 0x3F847AE140000000
  %144 = fmul fast float %100, %79
  %145 = fmul fast float %102, %89
  %146 = fmul fast float %134, %103
  %147 = fmul fast float %100, %81
  %148 = fmul fast float %101, 1.000000e+01
  %149 = fadd fast float %142, 0x3F1A36E2E0000000
  %150 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %137, float %103) #4
  %151 = fmul fast float %29, %13
  %152 = tail call fast float @air.fast_fmax.f32(float %67, float 0x3F1A36E2E0000000) #4
  %153 = fmul fast float %141, %25
  %154 = fmul fast float %132, 0x3F1A36E2E0000000
  %155 = fmul fast float %51, 0x3F847AE140000000
  %156 = fadd fast float %144, %31
  %157 = fadd fast float %156, %109
  %158 = fadd fast float %157, %145
  %159 = tail call fast float @air.fast_fmin.f32(float %158, float %135) #4
  %160 = fmul fast float %159, %103
  %161 = fadd fast float %147, %35
  %162 = fmul fast float %161, 0x3F847AE140000000
  %163 = fmul fast float %23, 0x3F847AE140000000
  %164 = fmul fast float %163, %138
  %165 = fmul fast float %164, %53
  %166 = fmul fast float %164, %55
  %167 = fadd fast float %148, 4.000000e+00
  %168 = fadd fast float %117, 4.000000e+00
  %169 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %149, float %103) #4
  %170 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %162, float %103) #4
  %171 = tail call fast float @air.mix.f32(float %167, float 1.000000e+00, float %103) #4
  %172 = fmul fast float %118, %168
  %173 = tail call fast float @air.fast_fmax.f32(float %151, float 0x3F847AE140000000) #4
  %174 = tail call fast float @air.fast_fmax.f32(float %140, float 1.000000e+00) #4
  %175 = tail call fast float @air.mix.f32(float 0x3FC1EB8520000000, float %11, float %103) #4
  %176 = bitcast ptr %7 to ptr
  call void @llvm.lifetime.start.p0(ptr %7)
  %177 = getelementptr inbounds [3 x float], ptr %7, i64 0, i64 0
  store float 0xBFE3333340000000, ptr %177, align 4, !tbaa !30
  %178 = getelementptr inbounds [3 x float], ptr %7, i64 0, i64 1
  store float 0.000000e+00, ptr %178, align 4, !tbaa !30
  %179 = getelementptr inbounds [3 x float], ptr %7, i64 0, i64 2
  store float 1.000000e+00, ptr %179, align 4, !tbaa !30
  %180 = fmul fast float %173, %96
  %181 = fdiv fast float 4.000000e+00, %180
  %182 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %2) #4
  %183 = fadd fast <2 x float> %182, splat (float 5.000000e-01)
  %184 = fmul fast <2 x float> %17, splat (float 2.000000e+00)
  %185 = fadd fast <2 x float> %184, splat (float -1.000000e+00)
  %186 = insertelement <2 x float> <float poison, float 1.000000e+00>, float %140, i64 0
  %187 = fmul fast <2 x float> %185, %186
  %188 = insertelement <2 x float> poison, float %173, i64 0
  %189 = fdiv fast <2 x float> <float 1.000000e+00, float poison>, %188
  %190 = shufflevector <2 x float> %189, <2 x float> poison, <2 x i32> zeroinitializer
  %191 = insertelement <3 x float> <float poison, float poison, float 0.000000e+00>, float %165, i64 0
  %192 = insertelement <3 x float> %191, float %166, i64 1
  %193 = insertelement <3 x float> poison, float %150, i64 0
  %194 = shufflevector <3 x float> %193, <3 x float> poison, <3 x i32> zeroinitializer
  %195 = insertelement <3 x float> poison, float %170, i64 0
  %196 = shufflevector <3 x float> %195, <3 x float> poison, <3 x i32> zeroinitializer
  %197 = tail call fast float @air.fast_fmax.f32(float %47, float 0x3F1A36E2E0000000) #4
  %198 = insertelement <3 x float> poison, float %197, i64 0
  %199 = shufflevector <3 x float> %198, <3 x float> poison, <3 x i32> zeroinitializer
  %200 = insertelement <3 x float> poison, float %154, i64 0
  %201 = fmul fast <3 x float> %193, %200
  %202 = shufflevector <3 x float> %201, <3 x float> poison, <3 x i32> zeroinitializer
  %203 = insertelement <3 x float> poison, float %143, i64 0
  %204 = tail call fast float @air.fast_fmax.f32(float %155, float 0x3F1A36E2E0000000) #4
  %205 = insertelement <3 x float> poison, float %204, i64 0
  %206 = shufflevector <3 x float> %205, <3 x float> poison, <3 x i32> zeroinitializer
  %207 = fmul fast <3 x float> %129, %203
  %208 = shufflevector <3 x float> %207, <3 x float> poison, <3 x i32> zeroinitializer
  %209 = insertelement <3 x float> poison, float %171, i64 0
  %210 = shufflevector <3 x float> %209, <3 x float> poison, <3 x i32> zeroinitializer
  %211 = fmul fast float %49, 0x3F747AE140000000
  %212 = fmul fast float %211, %103
  %213 = fmul fast float %139, 5.000000e-01
  %214 = fdiv fast <2 x float> splat (float 1.000000e+00), %15
  %215 = fdiv fast float 1.000000e+00, %174
  %216 = fdiv fast float 1.000000e+00, %152
  %217 = fdiv fast <3 x float> splat (float 1.000000e+00), %226
  br label %229

218:                                              ; preds = %218, %99
  %219 = phi <3 x float> [ zeroinitializer, %99 ], [ %226, %218 ]
  %220 = phi i32 [ 0, %99 ], [ %227, %218 ]
  %221 = zext i32 %220 to i64
  %222 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 %221
  %223 = load <3 x float>, ptr %222, align 16, !tbaa !30
  %224 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> splat (float 1.000000e+00), <3 x float> %223, <3 x float> %130) #4
  %225 = getelementptr inbounds [3 x <3 x float>], ptr %6, i64 0, i64 %221
  store <3 x float> %224, ptr %225, align 16, !tbaa !30
  %226 = fadd fast <3 x float> %224, %219
  %227 = add nuw nsw i32 %220, 1
  %228 = icmp eq i32 %227, 3
  br i1 %228, label %131, label %218, !llvm.loop !79

229:                                              ; preds = %368, %131
  %230 = phi <2 x float> [ <float -1.250000e-01, float -3.750000e-01>, %131 ], [ %371, %368 ]
  %231 = phi <3 x float> [ zeroinitializer, %131 ], [ %307, %368 ]
  %232 = phi i32 [ 0, %131 ], [ %308, %368 ]
  %233 = fadd fast <2 x float> %230, %183
  %234 = fmul fast <2 x float> %233, splat (float 2.000000e+00)
  %235 = fmul fast <2 x float> %234, %214
  %236 = fadd fast <2 x float> %235, splat (float -1.000000e+00)
  %237 = extractelement <2 x float> %236, i64 0
  %238 = fmul fast float %237, %140
  %239 = insertelement <2 x float> %236, float %238, i64 0
  %240 = fsub fast <2 x float> %239, %187
  %241 = fmul fast <2 x float> %240, %190
  %242 = tail call fast float @air.dot.v2f32(<2 x float> %241, <2 x float> %241) #4
  %243 = tail call fast float @air.fast_sqrt.f32(float %242) #4
  %244 = fsub fast float %243, %175
  %245 = tail call fast float @air.fast_fmax.f32(float %244, float 0.000000e+00) #4
  %246 = extractelement <2 x float> %241, i64 0
  %247 = fmul fast float %246, %215
  %248 = fmul fast float %247, %61
  %249 = tail call fast float @air.fast_fabs.f32(float %248) #4
  %250 = tail call fast float @air.fast_fmin.f32(float %249, float 1.000000e+00) #4
  %251 = fmul fast float %250, 0x3FF921FB60000000
  %252 = tail call fast float @air.fast_cos.f32(float %251) #4
  %253 = fmul fast float %247, %63
  %254 = tail call fast float @air.fast_fabs.f32(float %253) #4
  %255 = tail call fast float @air.fast_fmin.f32(float %254, float 1.000000e+00) #4
  %256 = fmul fast float %255, 0x3FF921FB60000000
  %257 = tail call fast float @air.fast_cos.f32(float %256) #4
  %258 = fmul fast float %247, %65
  %259 = tail call fast float @air.fast_pow.f32(float %258, float 2.000000e+00) #4
  %260 = fadd fast float %259, 1.000000e+00
  %261 = fmul fast float %247, %152
  %262 = tail call fast float @air.fast_atan.f32(float %261) #4
  %263 = fmul fast float %262, %174
  %264 = fmul fast float %263, %216
  %265 = fmul fast float %257, %257
  %266 = fmul fast float %265, %146
  %267 = fmul fast float %264, %21
  %268 = fadd fast float %267, %153
  %269 = tail call fast float @air.fast_sin.f32(float %268) #4
  %270 = fmul fast float %252, %252
  %271 = fmul fast float %270, %146
  %272 = fmul fast float %271, %269
  %273 = fmul fast float %264, %23
  %274 = fadd fast float %273, %153
  %275 = insertelement <3 x float> poison, float %266, i64 0
  %276 = shufflevector <3 x float> %275, <3 x float> poison, <3 x i32> zeroinitializer
  %277 = insertelement <3 x float> poison, float %245, i64 0
  %278 = shufflevector <3 x float> %277, <3 x float> poison, <3 x i32> zeroinitializer
  %279 = shufflevector <2 x float> %241, <2 x float> undef, <3 x i32> <i32 1, i32 1, i32 1>
  %280 = insertelement <3 x float> poison, float %272, i64 0
  %281 = shufflevector <3 x float> %280, <3 x float> poison, <3 x i32> zeroinitializer
  %282 = fdiv fast float 1.000000e+00, %260
  br label %310

283:                                              ; preds = %310
  %284 = fmul fast <3 x float> %360, %217
  %285 = extractelement <2 x float> %241, i64 1
  %286 = fsub fast float %285, %272
  %287 = tail call fast float @air.fast_fabs.f32(float %286) #4
  %288 = tail call fast float @air.mix.f32(float %245, float %287, float %103) #4
  %289 = fadd fast float %288, %169
  %290 = fmul fast float %288, 0x3F947AE140000000
  %291 = fmul fast float %290, %290
  %292 = fadd fast float %291, 1.000000e+00
  %293 = fdiv fast float 1.000000e+00, %292
  %294 = tail call fast float @air.mix.f32(float %293, float 1.000000e+00, float %103) #4
  %295 = fadd fast float %294, %172
  %296 = fmul fast float %213, %295
  %297 = fdiv fast float %296, %289
  %298 = insertelement <3 x float> poison, float %297, i64 0
  %299 = shufflevector <3 x float> %298, <3 x float> poison, <3 x i32> zeroinitializer
  %300 = fadd fast float %288, %204
  %301 = fdiv fast float %212, %300
  %302 = insertelement <3 x float> poison, float %301, i64 0
  %303 = shufflevector <3 x float> %302, <3 x float> poison, <3 x i32> zeroinitializer
  %304 = fadd fast <3 x float> %303, %284
  %305 = fadd fast <3 x float> %304, %299
  %306 = tail call fast <3 x float> @air.fast_pow.v3f32(<3 x float> %305, <3 x float> splat (float 1.500000e+00)) #4
  %307 = fadd fast <3 x float> %306, %231
  %308 = add nuw nsw i32 %232, 1
  %309 = icmp eq i32 %232, 0
  br i1 %309, label %363, label %366

310:                                              ; preds = %310, %229
  %311 = phi <3 x float> [ zeroinitializer, %229 ], [ %360, %310 ]
  %312 = phi float [ 1.000000e+09, %229 ], [ %333, %310 ]
  %313 = phi i32 [ 0, %229 ], [ %361, %310 ]
  %314 = zext i32 %313 to i64
  %315 = getelementptr inbounds [3 x float], ptr %7, i64 0, i64 %314
  %316 = load float, ptr %315, align 4, !tbaa !30
  %317 = fmul fast float %160, %316
  %318 = fmul fast float %317, %282
  %319 = fadd fast float %274, %318
  %320 = insertelement <3 x float> poison, float %319, i64 0
  %321 = shufflevector <3 x float> %320, <3 x float> poison, <3 x i32> zeroinitializer
  %322 = fadd fast <3 x float> %321, %192
  %323 = tail call fast <3 x float> @air.fast_sin.v3f32(<3 x float> %322) #4
  %324 = fmul fast <3 x float> %323, %276
  %325 = fsub fast <3 x float> %279, %324
  %326 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %325) #4
  %327 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %278, <3 x float> %326, <3 x float> %130) #4
  %328 = extractelement <3 x float> %327, i64 0
  %329 = extractelement <3 x float> %327, i64 1
  %330 = extractelement <3 x float> %327, i64 2
  %331 = tail call fast float @air.fast_fmin.f32(float %329, float %330) #4
  %332 = tail call fast float @air.fast_fmin.f32(float %328, float %331) #4
  %333 = tail call fast float @air.fast_fmin.f32(float %312, float %332) #4
  %334 = fadd fast <3 x float> %327, %196
  %335 = fmul fast <3 x float> %327, splat (float 0x3F947AE140000000)
  %336 = fmul fast <3 x float> %335, %335
  %337 = fadd fast <3 x float> %336, splat (float 1.000000e+00)
  %338 = fdiv fast <3 x float> splat (float 1.000000e+00), %337
  %339 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %338, <3 x float> splat (float 1.000000e+00), <3 x float> %130) #4
  %340 = fmul fast <3 x float> %339, %194
  %341 = fdiv fast <3 x float> %340, %334
  %342 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %281, <3 x float> %324) #4
  %343 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %281, <3 x float> %324) #4
  %344 = fsub fast <3 x float> %279, %343
  %345 = fsub fast <3 x float> %342, %279
  %346 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %344, <3 x float> %345) #4
  %347 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> zeroinitializer, <3 x float> %346) #4
  %348 = fadd fast <3 x float> %347, %199
  %349 = fdiv fast <3 x float> %202, %348
  %350 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %349, <3 x float> splat (float 5.000000e-01)) #4
  %351 = fmul fast <3 x float> %350, %130
  %352 = fadd fast <3 x float> %327, %206
  %353 = fdiv fast <3 x float> %208, %352
  %354 = fadd fast <3 x float> %341, %353
  %355 = fadd fast <3 x float> %354, %351
  %356 = getelementptr inbounds [3 x <3 x float>], ptr %6, i64 0, i64 %314
  %357 = load <3 x float>, ptr %356, align 16, !tbaa !30
  %358 = fmul fast <3 x float> %357, %210
  %359 = fmul fast <3 x float> %358, %355
  %360 = fadd fast <3 x float> %359, %311
  %361 = add nuw nsw i32 %313, 1
  %362 = icmp eq i32 %361, 3
  br i1 %362, label %283, label %310, !llvm.loop !81

363:                                              ; preds = %283
  %364 = tail call fast float @air.fast_fmin.f32(float %333, float %288) #4
  %365 = fcmp fast ule float %364, %181
  br i1 %365, label %368, label %372

366:                                              ; preds = %283
  %367 = icmp ult i32 %232, 3
  br i1 %367, label %368, label %372

368:                                              ; preds = %366, %363
  %369 = zext i32 %308 to i64
  %370 = getelementptr inbounds [4 x <2 x float>], ptr %4, i64 0, i64 %369
  %371 = load <2 x float>, ptr %370, align 8, !tbaa !30
  br label %229, !llvm.loop !82

372:                                              ; preds = %366, %363
  %373 = tail call fast float @air.convert.f.f32.s.i32(i32 %308) #4
  %374 = insertelement <3 x float> poison, float %373, i64 0
  %375 = shufflevector <3 x float> %374, <3 x float> poison, <3 x i32> zeroinitializer
  %376 = fmul fast <2 x float> %183, splat (float 2.000000e+00)
  %377 = fdiv fast <2 x float> %376, %15
  %378 = fadd fast <2 x float> %377, splat (float -1.000000e+00)
  %379 = extractelement <2 x float> %378, i64 0
  %380 = fmul fast float %379, %140
  %381 = insertelement <2 x float> %378, float %380, i64 0
  %382 = fsub fast <2 x float> %381, %187
  %383 = shufflevector <2 x float> %188, <2 x float> poison, <2 x i32> zeroinitializer
  %384 = fdiv fast <2 x float> %382, %383
  %385 = extractelement <2 x float> %384, i64 0
  %386 = extractelement <2 x float> %384, i64 1
  %387 = tail call fast float @air.fast_fabs.f32(float %386) #4
  %388 = tail call fast float @air.fast_clamp.f32(float %41, float 0.000000e+00, float 1.000000e+00) #4
  %389 = tail call fast float @air.fast_clamp.f32(float %43, float 0.000000e+00, float 1.000000e+00) #4
  %390 = tail call fast float @air.fast_fmax.f32(float %388, float 0x3F1A36E2E0000000) #4
  %391 = fadd fast float %387, -1.000000e+00
  %392 = fadd fast float %391, %389
  %393 = fneg fast float %390
  %394 = fdiv fast float %392, %393
  %395 = tail call fast float @air.fast_clamp.f32(float %394, float 0.000000e+00, float 1.000000e+00) #4
  %396 = fmul fast float %395, %395
  %397 = fmul fast float %395, 2.000000e+00
  %398 = fsub fast float 3.000000e+00, %397
  %399 = fmul fast float %396, %398
  %400 = fmul fast float %385, %39
  %401 = fdiv fast float %400, %174
  %402 = tail call fast float @air.fast_pow.f32(float %401, float 2.000000e+00) #4
  %403 = fneg fast float %402
  %404 = tail call fast float @air.fast_exp.f32(float %403) #4
  %405 = fmul fast float %399, %404
  %406 = tail call fast float @air.mix.f32(float 1.000000e+00, float %405, float %103) #4
  %407 = insertelement <3 x float> poison, float %406, i64 0
  %408 = shufflevector <3 x float> %407, <3 x float> poison, <3 x i32> zeroinitializer
  %409 = fmul fast <3 x float> %408, %307
  %410 = fdiv fast <3 x float> %409, %375
  %411 = tail call fast float @air.dot.v3f32(<3 x float> %410, <3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>) #4
  %412 = insertelement <3 x float> poison, float %411, i64 0
  %413 = shufflevector <3 x float> %412, <3 x float> poison, <3 x i32> zeroinitializer
  %414 = insertelement <3 x float> poison, float %59, i64 0
  %415 = shufflevector <3 x float> %414, <3 x float> poison, <3 x i32> zeroinitializer
  %416 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %413, <3 x float> %410, <3 x float> %415) #4
  %417 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %416, <3 x float> zeroinitializer) #4
  %418 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> zeroinitializer, <3 x float> %417, <3 x float> %130) #4
  %419 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %418) #4
  %420 = extractelement <3 x half> %419, i64 0
  %421 = extractelement <3 x half> %419, i64 1
  %422 = extractelement <3 x half> %419, i64 2
  %423 = tail call fast half @air.fmax.f16(half %421, half %422) #4
  %424 = tail call fast half @air.fmax.f16(half %420, half %423) #4
  %425 = shufflevector <3 x half> %419, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %426 = insertelement <4 x half> %425, half %424, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %2, <4 x half> %426, i32 0, i32 2) #5, !alias.scope !37, !noalias !34
  call void @llvm.lifetime.end.p0(ptr %7)
  call void @llvm.lifetime.end.p0(ptr %6)
  call void @llvm.lifetime.end.p0(ptr %5)
  call void @llvm.lifetime.end.p0(ptr %4)
  br label %_Z12siriWaveCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms12WaveUniformsDv2_j.exit

_Z12siriWaveCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms12WaveUniformsDv2_j.exit: ; preds = %372, %94, %3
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
declare float @air.fast_sin.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmod.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.convert.u.i32.f.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.mix.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmax.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_pow.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmin.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_sin.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_pow.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_atan.f32(float) local_unnamed_addr #2

declare void @llvm.lifetime.end.i64(i64)

declare void @llvm.lifetime.start.i64(i64)

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

attributes #0 = { mustprogress nounwind memory(argmem: readwrite) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!15 = !{ptr @siriEffect_wave, !16, !17}
!16 = !{}
!17 = !{!18, !19, !24}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"out"}
!19 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 272, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !20, !"air.arg_type_size", i32 272, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"SiriWaveUniforms", !"air.arg_name", !"u"}
!20 = !{!"air.struct_type_info", !21, i32 0, i32 40, i32 0, !"SiriEffectUniforms", !"effect", !"air.struct_type_info", !22, i32 40, i32 144, i32 0, !"WaveUniforms", !"wave", !"air.struct_type_info", !23, i32 184, i32 84, i32 0, !"FluidDotsUniforms", !"fluidDots"}
!21 = !{i32 0, i32 4, i32 0, !"float", !"time", i32 4, i32 4, i32 0, !"float", !"resolved", i32 8, i32 4, i32 0, !"float", !"unresolvedScale", i32 12, i32 4, i32 0, !"float", !"power", i32 16, i32 4, i32 0, !"float", !"scale", i32 24, i32 8, i32 0, !"float2", !"size", i32 32, i32 8, i32 0, !"float2", !"anchor"}
!22 = !{i32 0, i32 4, i32 0, !"float", !"amplitude", i32 4, i32 4, i32 0, !"float", !"freq", i32 8, i32 4, i32 0, !"float", !"aberrationFreq", i32 12, i32 4, i32 0, !"float", !"speed", i32 16, i32 4, i32 0, !"float", !"phase", i32 20, i32 4, i32 0, !"float", !"scale", i32 24, i32 4, i32 0, !"float", !"aberration", i32 28, i32 4, i32 0, !"float", !"centerThickness", i32 32, i32 4, i32 0, !"float", !"aberrationThickness", i32 36, i32 4, i32 0, !"float", !"intensity", i32 40, i32 4, i32 0, !"float", !"falloff", i32 44, i32 4, i32 0, !"float", !"edgeMask", i32 48, i32 4, i32 0, !"float", !"edgeMaskInset", i32 52, i32 4, i32 0, !"float", !"bandFill", i32 56, i32 4, i32 0, !"float", !"bandFillThickness", i32 60, i32 4, i32 0, !"float", !"bloom", i32 64, i32 4, i32 0, !"float", !"bloomThickness", i32 68, i32 4, i32 0, !"float", !"redChannelShift", i32 72, i32 4, i32 0, !"float", !"greenChannelShift", i32 76, i32 4, i32 0, !"float", !"chromaBoost", i32 80, i32 4, i32 0, !"float", !"waveSaturation", i32 84, i32 4, i32 0, !"float", !"amplitudeTaper", i32 88, i32 4, i32 0, !"float", !"aberrationAmplitudeTaper", i32 92, i32 4, i32 0, !"float", !"aberrationTaper", i32 96, i32 4, i32 0, !"float", !"freqTaper", i32 100, i32 4, i32 0, !"float", !"low", i32 104, i32 4, i32 0, !"float", !"mid", i32 108, i32 4, i32 0, !"float", !"high", i32 112, i32 4, i32 0, !"float", !"lowAmplitude", i32 116, i32 4, i32 0, !"float", !"lowIntensity", i32 120, i32 4, i32 0, !"float", !"lowAberration", i32 124, i32 4, i32 0, !"float", !"lowAberrationThickness", i32 128, i32 4, i32 0, !"float", !"lowAberrationIntensity", i32 132, i32 4, i32 0, !"float", !"midAberration", i32 136, i32 4, i32 0, !"float", !"midBandFill", i32 140, i32 4, i32 0, !"float", !"highAberration"}
!23 = !{i32 0, i32 4, i32 0, !"float", !"rotation", i32 4, i32 4, i32 0, !"float", !"ringRadius", i32 8, i32 4, i32 0, !"float", !"dotRadius", i32 12, i32 4, i32 0, !"float", !"pairOffset", i32 16, i32 4, i32 0, !"float", !"pairSmoothness", i32 20, i32 4, i32 0, !"float", !"smoothness", i32 24, i32 4, i32 0, !"float", !"progress0", i32 28, i32 4, i32 0, !"float", !"progress1", i32 32, i32 4, i32 0, !"float", !"progress2", i32 36, i32 4, i32 0, !"float", !"progress3", i32 40, i32 4, i32 0, !"float", !"progress4", i32 44, i32 4, i32 0, !"float", !"progress5", i32 48, i32 4, i32 0, !"float", !"scaleDuration", i32 52, i32 4, i32 0, !"float", !"scaleStagger", i32 56, i32 4, i32 0, !"float", !"scaleMin", i32 60, i32 4, i32 0, !"float", !"scaleMax", i32 64, i32 4, i32 0, !"float", !"glowRadius", i32 68, i32 4, i32 0, !"float", !"glowStrength", i32 72, i32 4, i32 0, !"float", !"scale", i32 76, i32 4, i32 0, !"float", !"appear", i32 80, i32 4, i32 0, !"float", !"useBlack"}
!24 = !{i32 2, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!25 = !{!"air.rename_qualified_function_signature", !26, !"siriEffect_wave"}
!26 = !{!"air.linked_constants_signature", !27, !28}
!27 = !{!"air.module_signature", !"716779987B0F4E10CD37C578D418FE2B30492AB313758DEB9FE2150C95C8E8BA"}
!28 = !{i32 0, !"int", i32 0}
!29 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 20, i64 8, !30, i64 28, i64 8, !30}
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !{!35}
!35 = distinct !{!35, !36, !"air-alias-scope-arg(1)"}
!36 = distinct !{!36, !"air-alias-scopes(siriEffect)"}
!37 = !{!38}
!38 = distinct !{!38, !36, !"air-alias-scope-textures"}
!39 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 16, i64 8, !30, i64 24, i64 8, !30}
!40 = !{i64 0, i64 4, !30, i64 8, i64 8, !30, i64 16, i64 8, !30}
!41 = !{i64 0, i64 8, !30, i64 8, i64 8, !30}
!42 = !{i64 0, i64 8, !30}
!43 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30, i64 116, i64 4, !30, i64 120, i64 4, !30, i64 124, i64 4, !30, i64 128, i64 4, !30, i64 132, i64 4, !30, i64 136, i64 4, !30, i64 140, i64 4, !30}
!44 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30, i64 116, i64 4, !30, i64 120, i64 4, !30, i64 124, i64 4, !30, i64 128, i64 4, !30, i64 132, i64 4, !30, i64 136, i64 4, !30}
!45 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30, i64 116, i64 4, !30, i64 120, i64 4, !30, i64 124, i64 4, !30, i64 128, i64 4, !30, i64 132, i64 4, !30}
!46 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30, i64 116, i64 4, !30, i64 120, i64 4, !30, i64 124, i64 4, !30, i64 128, i64 4, !30}
!47 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30, i64 116, i64 4, !30, i64 120, i64 4, !30, i64 124, i64 4, !30}
!48 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30, i64 116, i64 4, !30, i64 120, i64 4, !30}
!49 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30, i64 116, i64 4, !30}
!50 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30, i64 112, i64 4, !30}
!51 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30, i64 108, i64 4, !30}
!52 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30, i64 104, i64 4, !30}
!53 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30, i64 100, i64 4, !30}
!54 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30, i64 96, i64 4, !30}
!55 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30, i64 92, i64 4, !30}
!56 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30, i64 88, i64 4, !30}
!57 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30, i64 84, i64 4, !30}
!58 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30, i64 80, i64 4, !30}
!59 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30, i64 76, i64 4, !30}
!60 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30, i64 72, i64 4, !30}
!61 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30, i64 68, i64 4, !30}
!62 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30, i64 64, i64 4, !30}
!63 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30, i64 60, i64 4, !30}
!64 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30, i64 56, i64 4, !30}
!65 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30, i64 52, i64 4, !30}
!66 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30, i64 48, i64 4, !30}
!67 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30, i64 44, i64 4, !30}
!68 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30, i64 40, i64 4, !30}
!69 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30, i64 36, i64 4, !30}
!70 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30, i64 32, i64 4, !30}
!71 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30, i64 28, i64 4, !30}
!72 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30, i64 24, i64 4, !30}
!73 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30, i64 20, i64 4, !30}
!74 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30, i64 16, i64 4, !30}
!75 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30, i64 12, i64 4, !30}
!76 = !{i64 0, i64 4, !30, i64 4, i64 4, !30, i64 8, i64 4, !30}
!77 = !{i64 0, i64 4, !30, i64 4, i64 4, !30}
!78 = !{i64 0, i64 4, !30}
!79 = distinct !{!79, !80}
!80 = !{!"llvm.loop.mustprogress"}
!81 = distinct !{!81, !80}
!82 = distinct !{!82, !80}
