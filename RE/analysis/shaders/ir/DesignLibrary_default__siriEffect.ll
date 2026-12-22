source_filename = "siriEffect"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.SiriWaveUniforms = type { %struct.SiriEffectUniforms, %struct.WaveUniforms, %struct.FluidDotsUniforms }
%struct.SiriEffectUniforms = type { float, float, float, float, float, <2 x float>, <2 x float> }
%struct.WaveUniforms = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.FluidDotsUniforms = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_SiriEffect.metal, ptr null }]
@_ZL14siriEffectMode = internal unnamed_addr addrspace(2) global i32 undef, align 4
@_Z14siriEffectMode.MTL_FC_INIT_0_i = internal unnamed_addr addrspace(2) externally_initialized constant i32 undef, section "air.fc_initializer", align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write)
define internal void @_GLOBAL__sub_I_SiriEffect.metal() #0 section "air.static_init" {
  %1 = load i32, ptr addrspace(2) @_Z14siriEffectMode.MTL_FC_INIT_0_i, align 4, !tbaa !26
  store i32 %1, ptr addrspace(2) @_ZL14siriEffectMode, align 4, !tbaa !26
  ret void
}

; Function Attrs: convergent mustprogress nounwind
define void @siriEffect(ptr addrspace(1) %0, ptr addrspace(2) noundef readonly align 8 dereferenceable(272) "air-buffer-no-alias" %1, <2 x i32> noundef %2) local_unnamed_addr #1 {
  %4 = load i32, ptr addrspace(2) @_ZL14siriEffectMode, align 4, !tbaa !26
  switch i32 %4, label %149 [
    i32 0, label %5
    i32 1, label %92
  ]

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 0
  %7 = load float, ptr addrspace(2) %6, align 8, !tbaa.struct !30, !alias.scope !33, !noalias !36
  %8 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 1
  %9 = load float, ptr addrspace(2) %8, align 4, !tbaa.struct !38, !alias.scope !33, !noalias !36
  %10 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 2
  %11 = load float, ptr addrspace(2) %10, align 8, !tbaa.struct !39, !alias.scope !33, !noalias !36
  %12 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 3
  %13 = load float, ptr addrspace(2) %12, align 4, !tbaa.struct !40, !alias.scope !33, !noalias !36
  %14 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 4
  %15 = load float, ptr addrspace(2) %14, align 8, !tbaa.struct !41, !alias.scope !33, !noalias !36
  %16 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 5
  %17 = load <2 x float>, ptr addrspace(2) %16, align 8, !tbaa.struct !42, !alias.scope !33, !noalias !36
  %18 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 6
  %19 = load <2 x float>, ptr addrspace(2) %18, align 8, !tbaa.struct !43, !alias.scope !33, !noalias !36
  %20 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 0
  %21 = load float, ptr addrspace(2) %20, align 8, !tbaa.struct !44, !alias.scope !33, !noalias !36
  %22 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 1
  %23 = load float, ptr addrspace(2) %22, align 4, !tbaa.struct !45, !alias.scope !33, !noalias !36
  %24 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 2
  %25 = load float, ptr addrspace(2) %24, align 8, !tbaa.struct !46, !alias.scope !33, !noalias !36
  %26 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 3
  %27 = load float, ptr addrspace(2) %26, align 4, !tbaa.struct !47, !alias.scope !33, !noalias !36
  %28 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 4
  %29 = load float, ptr addrspace(2) %28, align 8, !tbaa.struct !48, !alias.scope !33, !noalias !36
  %30 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 5
  %31 = load float, ptr addrspace(2) %30, align 4, !tbaa.struct !49, !alias.scope !33, !noalias !36
  %32 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 6
  %33 = load float, ptr addrspace(2) %32, align 8, !tbaa.struct !50, !alias.scope !33, !noalias !36
  %34 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 7
  %35 = load float, ptr addrspace(2) %34, align 4, !tbaa.struct !51, !alias.scope !33, !noalias !36
  %36 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 8
  %37 = load float, ptr addrspace(2) %36, align 8, !tbaa.struct !52, !alias.scope !33, !noalias !36
  %38 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 9
  %39 = load float, ptr addrspace(2) %38, align 4, !tbaa.struct !53, !alias.scope !33, !noalias !36
  %40 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 10
  %41 = load float, ptr addrspace(2) %40, align 8, !tbaa.struct !54, !alias.scope !33, !noalias !36
  %42 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 11
  %43 = load float, ptr addrspace(2) %42, align 4, !tbaa.struct !55, !alias.scope !33, !noalias !36
  %44 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 12
  %45 = load float, ptr addrspace(2) %44, align 8, !tbaa.struct !56, !alias.scope !33, !noalias !36
  %46 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 13
  %47 = load float, ptr addrspace(2) %46, align 4, !tbaa.struct !57, !alias.scope !33, !noalias !36
  %48 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 14
  %49 = load float, ptr addrspace(2) %48, align 8, !tbaa.struct !58, !alias.scope !33, !noalias !36
  %50 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 15
  %51 = load float, ptr addrspace(2) %50, align 4, !tbaa.struct !59, !alias.scope !33, !noalias !36
  %52 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 16
  %53 = load float, ptr addrspace(2) %52, align 8, !tbaa.struct !60, !alias.scope !33, !noalias !36
  %54 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 17
  %55 = load float, ptr addrspace(2) %54, align 4, !tbaa.struct !61, !alias.scope !33, !noalias !36
  %56 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 18
  %57 = load float, ptr addrspace(2) %56, align 8, !tbaa.struct !62, !alias.scope !33, !noalias !36
  %58 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 19
  %59 = load float, ptr addrspace(2) %58, align 4, !tbaa.struct !63, !alias.scope !33, !noalias !36
  %60 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 20
  %61 = load float, ptr addrspace(2) %60, align 8, !tbaa.struct !64, !alias.scope !33, !noalias !36
  %62 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 21
  %63 = load float, ptr addrspace(2) %62, align 4, !tbaa.struct !65, !alias.scope !33, !noalias !36
  %64 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 22
  %65 = load float, ptr addrspace(2) %64, align 8, !tbaa.struct !66, !alias.scope !33, !noalias !36
  %66 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 23
  %67 = load float, ptr addrspace(2) %66, align 4, !tbaa.struct !67, !alias.scope !33, !noalias !36
  %68 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 24
  %69 = load float, ptr addrspace(2) %68, align 8, !tbaa.struct !68, !alias.scope !33, !noalias !36
  %70 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 25
  %71 = load float, ptr addrspace(2) %70, align 4, !tbaa.struct !69, !alias.scope !33, !noalias !36
  %72 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 26
  %73 = load float, ptr addrspace(2) %72, align 8, !tbaa.struct !70, !alias.scope !33, !noalias !36
  %74 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 27
  %75 = load float, ptr addrspace(2) %74, align 4, !tbaa.struct !71, !alias.scope !33, !noalias !36
  %76 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 28
  %77 = load float, ptr addrspace(2) %76, align 8, !tbaa.struct !72, !alias.scope !33, !noalias !36
  %78 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 29
  %79 = load float, ptr addrspace(2) %78, align 4, !tbaa.struct !73, !alias.scope !33, !noalias !36
  %80 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 30
  %81 = load float, ptr addrspace(2) %80, align 8, !tbaa.struct !74, !alias.scope !33, !noalias !36
  %82 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 31
  %83 = load float, ptr addrspace(2) %82, align 4, !tbaa.struct !75, !alias.scope !33, !noalias !36
  %84 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 32
  %85 = load float, ptr addrspace(2) %84, align 8, !tbaa.struct !76, !alias.scope !33, !noalias !36
  %86 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 33
  %87 = load float, ptr addrspace(2) %86, align 4, !tbaa.struct !77, !alias.scope !33, !noalias !36
  %88 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 34
  %89 = load float, ptr addrspace(2) %88, align 8, !tbaa.struct !78, !alias.scope !33, !noalias !36
  %90 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 1, i32 35
  %91 = load float, ptr addrspace(2) %90, align 4, !tbaa.struct !79, !alias.scope !33, !noalias !36
  tail call fastcc void @_Z12siriWaveCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms12WaveUniformsDv2_j(ptr addrspace(1) %0, float %7, float %9, float %11, float %13, float %15, <2 x float> %17, <2 x float> %19, float %21, float %23, float %25, float %27, float %29, float %31, float %33, float %35, float %37, float %39, float %41, float %43, float %45, float %47, float %49, float %51, float %53, float %55, float %57, float %59, float %61, float %63, float %65, float %67, float %69, float %71, float %73, float %75, float %77, float %79, float %81, float %83, float %85, float %87, float %89, float %91, <2 x i32> noundef %2) #7
  br label %149

92:                                               ; preds = %3
  %93 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 0
  %94 = load float, ptr addrspace(2) %93, align 8, !tbaa.struct !30, !alias.scope !33, !noalias !36
  %95 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 1
  %96 = load float, ptr addrspace(2) %95, align 4, !tbaa.struct !38, !alias.scope !33, !noalias !36
  %97 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 2
  %98 = load float, ptr addrspace(2) %97, align 8, !tbaa.struct !39, !alias.scope !33, !noalias !36
  %99 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 3
  %100 = load float, ptr addrspace(2) %99, align 4, !tbaa.struct !40, !alias.scope !33, !noalias !36
  %101 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 4
  %102 = load float, ptr addrspace(2) %101, align 8, !tbaa.struct !41, !alias.scope !33, !noalias !36
  %103 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 5
  %104 = load <2 x float>, ptr addrspace(2) %103, align 8, !tbaa.struct !42, !alias.scope !33, !noalias !36
  %105 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 0, i32 6
  %106 = load <2 x float>, ptr addrspace(2) %105, align 8, !tbaa.struct !43, !alias.scope !33, !noalias !36
  %107 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 0
  %108 = load float, ptr addrspace(2) %107, align 8, !tbaa.struct !59, !alias.scope !33, !noalias !36
  %109 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 1
  %110 = load float, ptr addrspace(2) %109, align 4, !tbaa.struct !60, !alias.scope !33, !noalias !36
  %111 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 2
  %112 = load float, ptr addrspace(2) %111, align 8, !tbaa.struct !61, !alias.scope !33, !noalias !36
  %113 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 3
  %114 = load float, ptr addrspace(2) %113, align 4, !tbaa.struct !62, !alias.scope !33, !noalias !36
  %115 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 4
  %116 = load float, ptr addrspace(2) %115, align 8, !tbaa.struct !63, !alias.scope !33, !noalias !36
  %117 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 5
  %118 = load float, ptr addrspace(2) %117, align 4, !tbaa.struct !64, !alias.scope !33, !noalias !36
  %119 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 6
  %120 = load float, ptr addrspace(2) %119, align 8, !tbaa.struct !65, !alias.scope !33, !noalias !36
  %121 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 7
  %122 = load float, ptr addrspace(2) %121, align 4, !tbaa.struct !66, !alias.scope !33, !noalias !36
  %123 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 8
  %124 = load float, ptr addrspace(2) %123, align 8, !tbaa.struct !67, !alias.scope !33, !noalias !36
  %125 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 9
  %126 = load float, ptr addrspace(2) %125, align 4, !tbaa.struct !68, !alias.scope !33, !noalias !36
  %127 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 10
  %128 = load float, ptr addrspace(2) %127, align 8, !tbaa.struct !69, !alias.scope !33, !noalias !36
  %129 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 11
  %130 = load float, ptr addrspace(2) %129, align 4, !tbaa.struct !70, !alias.scope !33, !noalias !36
  %131 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 12
  %132 = load float, ptr addrspace(2) %131, align 8, !tbaa.struct !71, !alias.scope !33, !noalias !36
  %133 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 13
  %134 = load float, ptr addrspace(2) %133, align 4, !tbaa.struct !72, !alias.scope !33, !noalias !36
  %135 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 14
  %136 = load float, ptr addrspace(2) %135, align 8, !tbaa.struct !73, !alias.scope !33, !noalias !36
  %137 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 15
  %138 = load float, ptr addrspace(2) %137, align 4, !tbaa.struct !74, !alias.scope !33, !noalias !36
  %139 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 16
  %140 = load float, ptr addrspace(2) %139, align 8, !tbaa.struct !75, !alias.scope !33, !noalias !36
  %141 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 17
  %142 = load float, ptr addrspace(2) %141, align 4, !tbaa.struct !76, !alias.scope !33, !noalias !36
  %143 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 18
  %144 = load float, ptr addrspace(2) %143, align 8, !tbaa.struct !77, !alias.scope !33, !noalias !36
  %145 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 19
  %146 = load float, ptr addrspace(2) %145, align 4, !tbaa.struct !78, !alias.scope !33, !noalias !36
  %147 = getelementptr inbounds %struct.SiriWaveUniforms, ptr addrspace(2) %1, i64 0, i32 2, i32 20
  %148 = load float, ptr addrspace(2) %147, align 8, !tbaa.struct !79, !alias.scope !33, !noalias !36
  tail call fastcc void @_Z17siriFluidDotsCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms17FluidDotsUniformsDv2_j(ptr addrspace(1) %0, float %94, float %96, float %98, float %100, float %102, <2 x float> %104, <2 x float> %106, float %108, float %110, float %112, float %114, float %116, float %118, float %120, float %122, float %124, float %126, float %128, float %130, float %132, float %134, float %136, float %138, float %140, float %142, float %144, float %146, float %148, <2 x i32> noundef %2) #7
  br label %149

149:                                              ; preds = %92, %5, %3
  ret void
}

; Function Attrs: mustprogress nounwind
define internal fastcc void @_Z17siriFluidDotsCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms17FluidDotsUniformsDv2_j(ptr addrspace(1) %0, float %1, float %2, float %3, float %4, float %5, <2 x float> %6, <2 x float> %7, float %8, float %9, float %10, float %11, float %12, float %13, float %14, float %15, float %16, float %17, float %18, float %19, float %20, float %21, float %22, float %23, float %24, float %25, float %26, float %27, float %28, <2 x i32> noundef %29) unnamed_addr #2 {
  %31 = alloca [6 x float], align 4
  %32 = alloca [6 x <2 x float>], align 8
  %33 = alloca [6 x <2 x float>], align 8
  %34 = alloca [6 x float], align 4
  %35 = extractelement <2 x i32> %29, i64 0
  %36 = extractelement <2 x float> %6, i64 0
  %37 = tail call i32 @air.convert.u.i32.f.f32(float %36) #8
  %38 = icmp ult i32 %35, %37
  br i1 %38, label %39, label %238

39:                                               ; preds = %30
  %40 = extractelement <2 x i32> %29, i64 1
  %41 = extractelement <2 x float> %6, i64 1
  %42 = tail call i32 @air.convert.u.i32.f.f32(float %41) #8
  %43 = icmp ult i32 %40, %42
  br i1 %43, label %44, label %238

44:                                               ; preds = %39
  %45 = tail call fast float @air.fast_fmin.f32(float %36, float %41) #8
  %46 = fmul fast float %45, 5.000000e-01
  %47 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %29) #8
  %48 = insertelement <2 x float> poison, float %46, i64 0
  %49 = shufflevector <2 x float> %48, <2 x float> poison, <2 x i32> zeroinitializer
  %50 = fadd fast <2 x float> %7, splat (float -5.000000e-01)
  %51 = fdiv fast float %36, %46
  %52 = insertelement <2 x float> <float poison, float 2.000000e+00>, float %51, i64 0
  %53 = fmul fast <2 x float> %52, %50
  %54 = fmul fast float %26, %5
  %55 = tail call fast float @air.fast_fmax.f32(float %54, float 0x3F50624DE0000000) #8
  %56 = insertelement <2 x float> poison, float %55, i64 0
  %57 = shufflevector <2 x float> %56, <2 x float> poison, <2 x i32> zeroinitializer
  %58 = fmul fast float %55, %45
  %59 = tail call fast float @air.fast_fmod.f32(float %1, float 0x404F6A7A00000000) #8
  %60 = fmul fast float %59, %8
  %61 = bitcast ptr %31 to ptr
  call void @llvm.lifetime.start.p0(ptr %31)
  %62 = getelementptr inbounds [6 x float], ptr %31, i64 0, i64 0
  store float %14, ptr %62, align 4, !tbaa !31
  %63 = getelementptr inbounds [6 x float], ptr %31, i64 0, i64 1
  store float %15, ptr %63, align 4, !tbaa !31
  %64 = getelementptr inbounds [6 x float], ptr %31, i64 0, i64 2
  store float %16, ptr %64, align 4, !tbaa !31
  %65 = getelementptr inbounds [6 x float], ptr %31, i64 0, i64 3
  store float %17, ptr %65, align 4, !tbaa !31
  %66 = getelementptr inbounds [6 x float], ptr %31, i64 0, i64 4
  store float %18, ptr %66, align 4, !tbaa !31
  %67 = getelementptr inbounds [6 x float], ptr %31, i64 0, i64 5
  store float %19, ptr %67, align 4, !tbaa !31
  %68 = bitcast ptr %32 to ptr
  call void @llvm.lifetime.start.p0(ptr %32)
  %69 = bitcast ptr %33 to ptr
  call void @llvm.lifetime.start.p0(ptr %33)
  %70 = bitcast ptr %34 to ptr
  call void @llvm.lifetime.start.p0(ptr %34)
  %71 = tail call fast float @air.fast_cos.f32(float 0x3FF921FB60000000) #8
  %72 = tail call fast float @air.fast_sin.f32(float 0x3FF921FB60000000) #8
  %73 = tail call fast float @air.fast_fmax.f32(float %20, float 0x3F50624DE0000000) #8
  %74 = insertelement <2 x float> poison, float %9, i64 0
  %75 = insertelement <2 x float> poison, float %27, i64 0
  %76 = fmul fast <2 x float> %75, %74
  %77 = shufflevector <2 x float> %76, <2 x float> poison, <2 x i32> zeroinitializer
  %78 = fmul fast float %27, %11
  br label %90

79:                                               ; preds = %90
  %80 = fmul fast <2 x float> %6, splat (float -5.000000e-01)
  %81 = fadd fast <2 x float> %80, splat (float 5.000000e-01)
  %82 = fadd fast <2 x float> %81, %47
  %83 = fdiv fast <2 x float> %82, %49
  %84 = fsub fast <2 x float> %83, %53
  %85 = fdiv fast <2 x float> %84, %57
  %86 = fcmp fast ugt float %12, 0x3F1A36E2E0000000
  %87 = fcmp fast ugt float %13, 0x3F1A36E2E0000000
  %88 = fmul fast float %12, 2.500000e-01
  %89 = fmul fast float %13, 2.500000e-01
  br label %150

90:                                               ; preds = %90, %44
  %91 = phi i32 [ 0, %44 ], [ %135, %90 ]
  %92 = tail call fast float @air.convert.f.f32.s.i32(i32 %91) #8
  %93 = fmul fast float %92, 0x3FF0C15240000000
  %94 = fadd fast float %93, %60
  %95 = tail call fast float @air.fast_cos.f32(float %94) #8
  %96 = insertelement <2 x float> undef, float %95, i64 0
  %97 = tail call fast float @air.fast_sin.f32(float %94) #8
  %98 = insertelement <2 x float> %96, float %97, i64 1
  %99 = fmul fast float %95, %71
  %100 = fmul fast float %97, %72
  %101 = fsub fast float %99, %100
  %102 = insertelement <2 x float> undef, float %101, i64 0
  %103 = fmul fast float %95, %72
  %104 = fmul fast float %97, %71
  %105 = fadd fast float %104, %103
  %106 = insertelement <2 x float> %102, float %105, i64 1
  %107 = fmul fast float %92, %21
  %108 = fadd fast float %107, %1
  %109 = fdiv fast float %108, %73
  %110 = tail call fast float @air.fast_fract.f32(float %109) #8
  %111 = fmul fast float %110, 0x401921FB60000000
  %112 = tail call fast float @air.fast_cos.f32(float %111) #8
  %113 = fmul fast float %112, 5.000000e-01
  %114 = fsub fast float 5.000000e-01, %113
  %115 = tail call fast float @air.mix.f32(float %22, float %23, float %114) #8
  %116 = zext i32 %91 to i64
  %117 = getelementptr inbounds [6 x float], ptr %31, i64 0, i64 %116
  %118 = load float, ptr %117, align 4, !tbaa !31
  %119 = fmul fast float %118, 2.000000e+00
  %120 = fsub fast float 1.000000e+00, %119
  %121 = insertelement <2 x float> poison, float %120, i64 0
  %122 = shufflevector <2 x float> %121, <2 x float> poison, <2 x i32> zeroinitializer
  %123 = fmul fast <2 x float> %77, %98
  %124 = fmul fast <2 x float> %123, %122
  %125 = fmul fast float %78, %115
  %126 = insertelement <2 x float> poison, float %125, i64 0
  %127 = shufflevector <2 x float> %126, <2 x float> poison, <2 x i32> zeroinitializer
  %128 = fmul fast <2 x float> %127, %106
  %129 = fsub fast <2 x float> %124, %128
  %130 = getelementptr inbounds [6 x <2 x float>], ptr %32, i64 0, i64 %116
  store <2 x float> %129, ptr %130, align 8, !tbaa !31
  %131 = fadd fast <2 x float> %124, %128
  %132 = getelementptr inbounds [6 x <2 x float>], ptr %33, i64 0, i64 %116
  store <2 x float> %131, ptr %132, align 8, !tbaa !31
  %133 = fmul fast float %115, %10
  %134 = getelementptr inbounds [6 x float], ptr %34, i64 0, i64 %116
  store float %133, ptr %134, align 4, !tbaa !31
  %135 = add nuw nsw i32 %91, 1
  %136 = icmp eq i32 %135, 6
  br i1 %136, label %79, label %90, !llvm.loop !80

137:                                              ; preds = %195
  %138 = fdiv fast float 2.000000e+00, %58
  %139 = fadd fast float %196, %138
  %140 = fmul fast float %138, 2.000000e+00
  %141 = fdiv fast float %139, %140
  %142 = tail call fast float @air.fast_clamp.f32(float %141, float 0.000000e+00, float 1.000000e+00) #8
  %143 = fmul fast float %142, %142
  %144 = fmul fast float %142, 2.000000e+00
  %145 = fsub fast float 3.000000e+00, %144
  %146 = fmul fast float %143, %145
  %147 = fsub fast float 1.000000e+00, %146
  %148 = tail call fast float @air.fast_saturate.f32(float %147) #8
  %149 = fcmp fast ogt float %28, 5.000000e-01
  br i1 %149, label %223, label %226

150:                                              ; preds = %195, %79
  %151 = phi float [ 1.000000e+09, %79 ], [ %196, %195 ]
  %152 = phi float [ 0.000000e+00, %79 ], [ %220, %195 ]
  %153 = phi i32 [ 0, %79 ], [ %221, %195 ]
  %154 = zext i32 %153 to i64
  %155 = getelementptr inbounds [6 x <2 x float>], ptr %32, i64 0, i64 %154
  %156 = load <2 x float>, ptr %155, align 8, !tbaa !31
  %157 = fsub fast <2 x float> %85, %156
  %158 = tail call fast float @air.dot.v2f32(<2 x float> %157, <2 x float> %157) #8
  %159 = tail call fast float @air.fast_sqrt.f32(float %158) #8
  %160 = getelementptr inbounds [6 x float], ptr %34, i64 0, i64 %154
  %161 = load float, ptr %160, align 4, !tbaa !31
  %162 = fsub fast float %159, %161
  %163 = getelementptr inbounds [6 x <2 x float>], ptr %33, i64 0, i64 %154
  %164 = load <2 x float>, ptr %163, align 8, !tbaa !31
  %165 = fsub fast <2 x float> %85, %164
  %166 = tail call fast float @air.dot.v2f32(<2 x float> %165, <2 x float> %165) #8
  %167 = tail call fast float @air.fast_sqrt.f32(float %166) #8
  %168 = fsub fast float %167, %161
  br i1 %86, label %171, label %169

169:                                              ; preds = %150
  %170 = tail call fast float @air.fast_fmin.f32(float %162, float %168) #8
  br label %181

171:                                              ; preds = %150
  %172 = fsub fast float %159, %167
  %173 = tail call fast float @air.fast_fabs.f32(float %172) #8
  %174 = fsub fast float %12, %173
  %175 = tail call fast float @air.fast_fmax.f32(float %174, float 0.000000e+00) #8
  %176 = fdiv fast float %175, %12
  %177 = tail call fast float @air.fast_fmin.f32(float %162, float %168) #8
  %178 = fmul fast float %176, %176
  %179 = fmul fast float %178, %88
  %180 = fsub fast float %177, %179
  br label %181

181:                                              ; preds = %171, %169
  %182 = phi float [ %170, %169 ], [ %180, %171 ]
  br i1 %87, label %185, label %183

183:                                              ; preds = %181
  %184 = tail call fast float @air.fast_fmin.f32(float %151, float %182) #8
  br label %195

185:                                              ; preds = %181
  %186 = fsub fast float %151, %182
  %187 = tail call fast float @air.fast_fabs.f32(float %186) #8
  %188 = fsub fast float %13, %187
  %189 = tail call fast float @air.fast_fmax.f32(float %188, float 0.000000e+00) #8
  %190 = fdiv fast float %189, %13
  %191 = tail call fast float @air.fast_fmin.f32(float %151, float %182) #8
  %192 = fmul fast float %190, %190
  %193 = fmul fast float %192, %89
  %194 = fsub fast float %191, %193
  br label %195

195:                                              ; preds = %185, %183
  %196 = phi float [ %184, %183 ], [ %194, %185 ]
  %197 = tail call fast float @air.fast_fmax.f32(float %162, float 0.000000e+00) #8
  %198 = fmul fast float %161, %24
  %199 = tail call fast float @air.fast_fmax.f32(float %198, float 0x3F1A36E2E0000000) #8
  %200 = fdiv fast float %197, %199
  %201 = fadd fast float %200, 1.000000e+00
  %202 = fmul fast float %200, 0x3FC5555560000000
  %203 = tail call fast float @air.fast_saturate.f32(float %202) #8
  %204 = fmul fast float %203, %203
  %205 = fmul fast float %204, %204
  %206 = fsub fast float 1.000000e+00, %205
  %207 = fdiv fast float %206, %201
  %208 = fmul fast float %207, %207
  %209 = fadd fast float %208, %152
  %210 = tail call fast float @air.fast_fmax.f32(float %168, float 0.000000e+00) #8
  %211 = fdiv fast float %210, %199
  %212 = fadd fast float %211, 1.000000e+00
  %213 = fmul fast float %211, 0x3FC5555560000000
  %214 = tail call fast float @air.fast_saturate.f32(float %213) #8
  %215 = fmul fast float %214, %214
  %216 = fmul fast float %215, %215
  %217 = fsub fast float 1.000000e+00, %216
  %218 = fdiv fast float %217, %212
  %219 = fmul fast float %218, %218
  %220 = fadd fast float %209, %219
  %221 = add nuw nsw i32 %153, 1
  %222 = icmp eq i32 %221, 6
  br i1 %222, label %137, label %150, !llvm.loop !82

223:                                              ; preds = %137
  %224 = fptrunc float %148 to half
  %225 = insertelement <4 x half> <half 0xH0000, half 0xH0000, half 0xH0000, half poison>, half %224, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %29, <4 x half> %225, i32 0, i32 2) #9
  br label %237

226:                                              ; preds = %137
  %227 = fmul fast float %148, 4.000000e+00
  %228 = fmul fast float %220, %25
  %229 = fadd fast float %227, %228
  %230 = fneg fast float %229
  %231 = tail call fast float @air.fast_exp.f32(float %230) #8
  %232 = fsub fast float 1.000000e+00, %231
  %233 = fptrunc float %232 to half
  %234 = insertelement <3 x half> poison, half %233, i64 0
  %235 = shufflevector <3 x half> %234, <3 x half> poison, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %236 = insertelement <4 x half> %235, half %233, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %29, <4 x half> %236, i32 0, i32 2) #9
  br label %237

237:                                              ; preds = %226, %223
  call void @llvm.lifetime.end.p0(ptr %34)
  call void @llvm.lifetime.end.p0(ptr %33)
  call void @llvm.lifetime.end.p0(ptr %32)
  call void @llvm.lifetime.end.p0(ptr %31)
  br label %238

238:                                              ; preds = %237, %39, %30
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_exp.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.mix.f32(float, float, float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_cos.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmod.f32(float, float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.convert.u.i32.f.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nounwind
define internal fastcc void @_Z12siriWaveCoreN5metal9texture2dIDhLNS_6accessE2ELNS_16memory_coherenceE0EvEE18SiriEffectUniforms12WaveUniformsDv2_j(ptr addrspace(1) %0, float %1, float %2, float %3, float %4, float %5, <2 x float> %6, <2 x float> %7, float %8, float %9, float %10, float %11, float %12, float %13, float %14, float %15, float %16, float %17, float %18, float %19, float %20, float %21, float %22, float %23, float %24, float %25, float %26, float %27, float %28, float %29, float %30, float %31, float %32, float %33, float %34, float %35, float %36, float %37, float %38, float %39, float %40, float %41, float %42, float %43, <2 x i32> noundef %44) unnamed_addr #5 {
  %46 = alloca [4 x <2 x float>], align 8
  %47 = alloca [3 x <3 x float>], align 16
  %48 = alloca [3 x <3 x float>], align 16
  %49 = alloca [3 x float], align 4
  %50 = extractelement <2 x i32> %44, i64 0
  %51 = extractelement <2 x float> %6, i64 0
  %52 = tail call i32 @air.convert.u.i32.f.f32(float %51) #8
  %53 = icmp ult i32 %50, %52
  br i1 %53, label %54, label %386

54:                                               ; preds = %45
  %55 = extractelement <2 x i32> %44, i64 1
  %56 = extractelement <2 x float> %6, i64 1
  %57 = tail call i32 @air.convert.u.i32.f.f32(float %56) #8
  %58 = icmp ult i32 %55, %57
  br i1 %58, label %59, label %386

59:                                               ; preds = %54
  %60 = tail call fast float @air.fast_fmod.f32(float %12, float 0x404F6A7A00000000) #8
  %61 = tail call fast float @air.fast_saturate.f32(float %33) #8
  %62 = tail call fast float @air.fast_saturate.f32(float %34) #8
  %63 = tail call fast float @air.fast_saturate.f32(float %35) #8
  %64 = tail call fast float @air.fast_saturate.f32(float %2) #8
  %65 = fmul fast float %15, 0x3F847AE140000000
  %66 = fmul fast float %17, 0x3F847AE140000000
  %67 = fmul fast float %62, %42
  %68 = fadd fast float %67, %21
  %69 = fmul fast float %23, 0x3F847AE140000000
  %70 = fmul fast float %61, 0x3F847AE140000000
  %71 = fmul fast float %70, %36
  %72 = fadd fast float %71, %8
  %73 = tail call fast float @air.fast_fmax.f32(float 0x3FD3333340000000, float %8) #8
  %74 = tail call fast float @air.fast_fmin.f32(float %72, float %73) #8
  %75 = fmul fast float %61, %38
  %76 = fmul fast float %62, %41
  %77 = fmul fast float %63, %43
  %78 = tail call fast float @air.fast_fmax.f32(float 4.000000e+00, float %14) #8
  %79 = fmul fast float %74, %64
  %80 = fadd fast float %40, %37
  %81 = fmul fast float %70, %80
  %82 = fadd fast float %81, %66
  %83 = tail call fast float @air.fast_fmax.f32(float 0x3FC99999A0000000, float %66) #8
  %84 = tail call fast float @air.fast_fmin.f32(float %82, float %83) #8
  %85 = fmul fast float %61, %39
  %86 = fadd fast float %62, %61
  %87 = fadd fast float %86, %63
  %88 = fmul fast float %87, %27
  %89 = fadd fast float %88, 1.000000e+00
  %90 = tail call fast float @air.fast_fmin.f32(float %89, float 1.250000e+00) #8
  %91 = fmul fast float %62, 1.000000e+01
  %92 = fmul fast float %61, 1.400000e+01
  %93 = fadd fast float %65, 0x3F1A36E2E0000000
  %94 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %66, float %64) #8
  %95 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %84, float %64) #8
  %96 = fsub fast float 1.000000e+00, %64
  %97 = fmul fast float %13, %5
  %98 = fdiv fast float %51, %56
  %99 = tail call fast float @air.fast_fmax.f32(float %32, float 0x3F1A36E2E0000000) #8
  %100 = bitcast ptr %46 to ptr
  call void @llvm.lifetime.start.p0(ptr %46)
  %101 = getelementptr inbounds [4 x <2 x float>], ptr %46, i64 0, i64 0
  store <2 x float> <float -1.250000e-01, float -3.750000e-01>, ptr %101, align 8
  %102 = getelementptr inbounds [4 x <2 x float>], ptr %46, i64 0, i64 1
  store <2 x float> <float 3.750000e-01, float -1.250000e-01>, ptr %102, align 8
  %103 = getelementptr inbounds [4 x <2 x float>], ptr %46, i64 0, i64 2
  store <2 x float> <float -3.750000e-01, float 1.250000e-01>, ptr %103, align 8
  %104 = getelementptr inbounds [4 x <2 x float>], ptr %46, i64 0, i64 3
  store <2 x float> <float 1.250000e-01, float 3.750000e-01>, ptr %104, align 8
  %105 = bitcast ptr %47 to ptr
  call void @llvm.lifetime.start.p0(ptr %47)
  %106 = getelementptr inbounds [3 x <3 x float>], ptr %47, i64 0, i64 0
  store <3 x float> splat (float 0x3FC1EB8520000000), ptr %106, align 16, !tbaa !31
  %107 = getelementptr inbounds [3 x <3 x float>], ptr %47, i64 0, i64 1
  store <3 x float> splat (float 0x3FB3333340000000), ptr %107, align 16, !tbaa !31
  %108 = getelementptr inbounds [3 x <3 x float>], ptr %47, i64 0, i64 2
  store <3 x float> splat (float 0x3FD353F7C0000000), ptr %108, align 16, !tbaa !31
  %109 = bitcast ptr %48 to ptr
  call void @llvm.lifetime.start.p0(ptr %48)
  %110 = insertelement <3 x float> poison, float %64, i64 0
  %111 = shufflevector <3 x float> %110, <3 x float> poison, <3 x i32> zeroinitializer
  br label %175

112:                                              ; preds = %175
  %113 = fmul fast float %60, %11
  %114 = fmul fast float %68, 0x3F1A36E2E0000000
  %115 = fmul fast float %24, 0x3F847AE140000000
  %116 = fadd fast float %75, %14
  %117 = fadd fast float %116, %76
  %118 = fadd fast float %117, %77
  %119 = tail call fast float @air.fast_fmin.f32(float %118, float %78) #8
  %120 = fmul fast float %119, %64
  %121 = fadd fast float %85, %16
  %122 = fmul fast float %121, 0x3F847AE140000000
  %123 = fmul fast float %10, 0x3F847AE140000000
  %124 = fmul fast float %123, %25
  %125 = fmul fast float %124, %90
  %126 = fmul fast float %123, %26
  %127 = fmul fast float %126, %90
  %128 = fadd fast float %91, 4.000000e+00
  %129 = fadd fast float %92, 4.000000e+00
  %130 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %93, float %64) #8
  %131 = tail call fast float @air.mix.f32(float 0x3FB99999A0000000, float %122, float %64) #8
  %132 = tail call fast float @air.mix.f32(float %128, float 1.000000e+00, float %64) #8
  %133 = fmul fast float %96, %129
  %134 = tail call fast float @air.fast_fmax.f32(float %97, float 0x3F847AE140000000) #8
  %135 = tail call fast float @air.fast_fmax.f32(float %98, float 1.000000e+00) #8
  %136 = tail call fast float @air.mix.f32(float 0x3FC1EB8520000000, float %3, float %64) #8
  %137 = bitcast ptr %49 to ptr
  call void @llvm.lifetime.start.p0(ptr %49)
  %138 = getelementptr inbounds [3 x float], ptr %49, i64 0, i64 0
  store float 0xBFE3333340000000, ptr %138, align 4, !tbaa !31
  %139 = getelementptr inbounds [3 x float], ptr %49, i64 0, i64 1
  store float 0.000000e+00, ptr %139, align 4, !tbaa !31
  %140 = getelementptr inbounds [3 x float], ptr %49, i64 0, i64 2
  store float 1.000000e+00, ptr %140, align 4, !tbaa !31
  %141 = fmul fast float %134, %56
  %142 = fdiv fast float 4.000000e+00, %141
  %143 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %44) #8
  %144 = fadd fast <2 x float> %143, splat (float 5.000000e-01)
  %145 = fmul fast <2 x float> %7, splat (float 2.000000e+00)
  %146 = fadd fast <2 x float> %145, splat (float -1.000000e+00)
  %147 = insertelement <2 x float> <float poison, float 1.000000e+00>, float %98, i64 0
  %148 = fmul fast <2 x float> %146, %147
  %149 = insertelement <2 x float> poison, float %134, i64 0
  %150 = fdiv fast <2 x float> <float 1.000000e+00, float poison>, %149
  %151 = shufflevector <2 x float> %150, <2 x float> poison, <2 x i32> zeroinitializer
  %152 = insertelement <3 x float> <float poison, float poison, float 0.000000e+00>, float %125, i64 0
  %153 = insertelement <3 x float> %152, float %127, i64 1
  %154 = insertelement <3 x float> poison, float %95, i64 0
  %155 = shufflevector <3 x float> %154, <3 x float> poison, <3 x i32> zeroinitializer
  %156 = insertelement <3 x float> poison, float %131, i64 0
  %157 = shufflevector <3 x float> %156, <3 x float> poison, <3 x i32> zeroinitializer
  %158 = tail call fast float @air.fast_fmax.f32(float %22, float 0x3F1A36E2E0000000) #8
  %159 = insertelement <3 x float> poison, float %158, i64 0
  %160 = shufflevector <3 x float> %159, <3 x float> poison, <3 x i32> zeroinitializer
  %161 = insertelement <3 x float> poison, float %114, i64 0
  %162 = fmul fast <3 x float> %154, %161
  %163 = shufflevector <3 x float> %162, <3 x float> poison, <3 x i32> zeroinitializer
  %164 = insertelement <3 x float> poison, float %69, i64 0
  %165 = tail call fast float @air.fast_fmax.f32(float %115, float 0x3F1A36E2E0000000) #8
  %166 = insertelement <3 x float> poison, float %165, i64 0
  %167 = shufflevector <3 x float> %166, <3 x float> poison, <3 x i32> zeroinitializer
  %168 = fmul fast <3 x float> %110, %164
  %169 = shufflevector <3 x float> %168, <3 x float> poison, <3 x i32> zeroinitializer
  %170 = insertelement <3 x float> poison, float %132, i64 0
  %171 = shufflevector <3 x float> %170, <3 x float> poison, <3 x i32> zeroinitializer
  %172 = fmul fast float %23, 0x3F747AE140000000
  %173 = fmul fast float %172, %64
  %174 = fmul fast float %94, 5.000000e-01
  br label %186

175:                                              ; preds = %175, %59
  %176 = phi <3 x float> [ zeroinitializer, %59 ], [ %183, %175 ]
  %177 = phi i32 [ 0, %59 ], [ %184, %175 ]
  %178 = zext i32 %177 to i64
  %179 = getelementptr inbounds [3 x <3 x float>], ptr %47, i64 0, i64 %178
  %180 = load <3 x float>, ptr %179, align 16, !tbaa !31
  %181 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> splat (float 1.000000e+00), <3 x float> %180, <3 x float> %111) #8
  %182 = getelementptr inbounds [3 x <3 x float>], ptr %48, i64 0, i64 %178
  store <3 x float> %181, ptr %182, align 16, !tbaa !31
  %183 = fadd fast <3 x float> %181, %176
  %184 = add nuw nsw i32 %177, 1
  %185 = icmp eq i32 %184, 3
  br i1 %185, label %112, label %175, !llvm.loop !83

186:                                              ; preds = %326, %112
  %187 = phi <2 x float> [ <float -1.250000e-01, float -3.750000e-01>, %112 ], [ %330, %326 ]
  %188 = phi <3 x float> [ zeroinitializer, %112 ], [ %264, %326 ]
  %189 = phi i32 [ 0, %112 ], [ %265, %326 ]
  %190 = phi i32 [ 0, %112 ], [ %327, %326 ]
  %191 = fadd fast <2 x float> %144, %187
  %192 = fmul fast <2 x float> %191, splat (float 2.000000e+00)
  %193 = fdiv fast <2 x float> %192, %6
  %194 = fadd fast <2 x float> %193, splat (float -1.000000e+00)
  %195 = extractelement <2 x float> %194, i64 0
  %196 = fmul fast float %195, %98
  %197 = insertelement <2 x float> %194, float %196, i64 0
  %198 = fsub fast <2 x float> %197, %148
  %199 = fmul fast <2 x float> %198, %151
  %200 = tail call fast float @air.dot.v2f32(<2 x float> %199, <2 x float> %199) #8
  %201 = tail call fast float @air.fast_sqrt.f32(float %200) #8
  %202 = fsub fast float %201, %136
  %203 = tail call fast float @air.fast_fmax.f32(float %202, float 0.000000e+00) #8
  %204 = extractelement <2 x float> %199, i64 0
  %205 = fdiv fast float %204, %135
  %206 = fmul fast float %205, %29
  %207 = tail call fast float @air.fast_fabs.f32(float %206) #8
  %208 = tail call fast float @air.fast_fmin.f32(float %207, float 1.000000e+00) #8
  %209 = fmul fast float %208, 0x3FF921FB60000000
  %210 = tail call fast float @air.fast_cos.f32(float %209) #8
  %211 = fmul fast float %205, %30
  %212 = tail call fast float @air.fast_fabs.f32(float %211) #8
  %213 = tail call fast float @air.fast_fmin.f32(float %212, float 1.000000e+00) #8
  %214 = fmul fast float %213, 0x3FF921FB60000000
  %215 = tail call fast float @air.fast_cos.f32(float %214) #8
  %216 = fmul fast float %205, %31
  %217 = tail call fast float @air.fast_pow.f32(float %216, float 2.000000e+00) #8
  %218 = fadd fast float %217, 1.000000e+00
  %219 = fmul fast float %205, %99
  %220 = tail call fast float @air.fast_atan.f32(float %219) #8
  %221 = fmul fast float %220, %135
  %222 = fdiv fast float %221, %99
  %223 = fmul fast float %215, %215
  %224 = fmul fast float %223, %79
  %225 = fmul fast float %222, %9
  %226 = fadd fast float %225, %113
  %227 = tail call fast float @air.fast_sin.f32(float %226) #8
  %228 = fmul fast float %210, %210
  %229 = fmul fast float %228, %79
  %230 = fmul fast float %229, %227
  %231 = fmul fast float %222, %10
  %232 = fadd fast float %231, %113
  %233 = insertelement <3 x float> poison, float %224, i64 0
  %234 = shufflevector <3 x float> %233, <3 x float> poison, <3 x i32> zeroinitializer
  %235 = insertelement <3 x float> poison, float %203, i64 0
  %236 = shufflevector <3 x float> %235, <3 x float> poison, <3 x i32> zeroinitializer
  %237 = shufflevector <2 x float> %199, <2 x float> undef, <3 x i32> <i32 1, i32 1, i32 1>
  %238 = insertelement <3 x float> poison, float %230, i64 0
  %239 = shufflevector <3 x float> %238, <3 x float> poison, <3 x i32> zeroinitializer
  br label %267

240:                                              ; preds = %267
  %241 = fdiv fast <3 x float> %317, %183
  %242 = extractelement <2 x float> %199, i64 1
  %243 = fsub fast float %242, %230
  %244 = tail call fast float @air.fast_fabs.f32(float %243) #8
  %245 = tail call fast float @air.mix.f32(float %203, float %244, float %64) #8
  %246 = fadd fast float %245, %130
  %247 = fmul fast float %245, 0x3F947AE140000000
  %248 = fmul fast float %247, %247
  %249 = fadd fast float %248, 1.000000e+00
  %250 = fdiv fast float 1.000000e+00, %249
  %251 = tail call fast float @air.mix.f32(float %250, float 1.000000e+00, float %64) #8
  %252 = fadd fast float %251, %133
  %253 = fmul fast float %174, %252
  %254 = fdiv fast float %253, %246
  %255 = insertelement <3 x float> poison, float %254, i64 0
  %256 = shufflevector <3 x float> %255, <3 x float> poison, <3 x i32> zeroinitializer
  %257 = fadd fast float %245, %165
  %258 = fdiv fast float %173, %257
  %259 = insertelement <3 x float> poison, float %258, i64 0
  %260 = shufflevector <3 x float> %259, <3 x float> poison, <3 x i32> zeroinitializer
  %261 = fadd fast <3 x float> %260, %241
  %262 = fadd fast <3 x float> %261, %256
  %263 = tail call fast <3 x float> @air.fast_pow.v3f32(<3 x float> %262, <3 x float> splat (float 1.500000e+00)) #8
  %264 = fadd fast <3 x float> %263, %188
  %265 = add nuw nsw i32 %189, 1
  %266 = icmp eq i32 %190, 0
  br i1 %266, label %320, label %323

267:                                              ; preds = %267, %186
  %268 = phi <3 x float> [ zeroinitializer, %186 ], [ %317, %267 ]
  %269 = phi float [ 1.000000e+09, %186 ], [ %290, %267 ]
  %270 = phi i32 [ 0, %186 ], [ %318, %267 ]
  %271 = zext i32 %270 to i64
  %272 = getelementptr inbounds [3 x float], ptr %49, i64 0, i64 %271
  %273 = load float, ptr %272, align 4, !tbaa !31
  %274 = fmul fast float %120, %273
  %275 = fdiv fast float %274, %218
  %276 = fadd fast float %232, %275
  %277 = insertelement <3 x float> poison, float %276, i64 0
  %278 = shufflevector <3 x float> %277, <3 x float> poison, <3 x i32> zeroinitializer
  %279 = fadd fast <3 x float> %278, %153
  %280 = tail call fast <3 x float> @air.fast_sin.v3f32(<3 x float> %279) #8
  %281 = fmul fast <3 x float> %280, %234
  %282 = fsub fast <3 x float> %237, %281
  %283 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %282) #8
  %284 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %236, <3 x float> %283, <3 x float> %111) #8
  %285 = extractelement <3 x float> %284, i64 0
  %286 = extractelement <3 x float> %284, i64 1
  %287 = extractelement <3 x float> %284, i64 2
  %288 = tail call fast float @air.fast_fmin.f32(float %286, float %287) #8
  %289 = tail call fast float @air.fast_fmin.f32(float %285, float %288) #8
  %290 = tail call fast float @air.fast_fmin.f32(float %269, float %289) #8
  %291 = fadd fast <3 x float> %284, %157
  %292 = fmul fast <3 x float> %284, splat (float 0x3F947AE140000000)
  %293 = fmul fast <3 x float> %292, %292
  %294 = fadd fast <3 x float> %293, splat (float 1.000000e+00)
  %295 = fdiv fast <3 x float> splat (float 1.000000e+00), %294
  %296 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %295, <3 x float> splat (float 1.000000e+00), <3 x float> %111) #8
  %297 = fmul fast <3 x float> %296, %155
  %298 = fdiv fast <3 x float> %297, %291
  %299 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %239, <3 x float> %281) #8
  %300 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %239, <3 x float> %281) #8
  %301 = fsub fast <3 x float> %237, %300
  %302 = fsub fast <3 x float> %299, %237
  %303 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %301, <3 x float> %302) #8
  %304 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> zeroinitializer, <3 x float> %303) #8
  %305 = fadd fast <3 x float> %304, %160
  %306 = fdiv fast <3 x float> %163, %305
  %307 = tail call fast <3 x float> @air.fast_fmin.v3f32(<3 x float> %306, <3 x float> splat (float 5.000000e-01)) #8
  %308 = fmul fast <3 x float> %307, %111
  %309 = fadd fast <3 x float> %284, %167
  %310 = fdiv fast <3 x float> %169, %309
  %311 = fadd fast <3 x float> %298, %310
  %312 = fadd fast <3 x float> %311, %308
  %313 = getelementptr inbounds [3 x <3 x float>], ptr %48, i64 0, i64 %271
  %314 = load <3 x float>, ptr %313, align 16, !tbaa !31
  %315 = fmul fast <3 x float> %314, %171
  %316 = fmul fast <3 x float> %315, %312
  %317 = fadd fast <3 x float> %316, %268
  %318 = add nuw nsw i32 %270, 1
  %319 = icmp eq i32 %318, 3
  br i1 %319, label %240, label %267, !llvm.loop !84

320:                                              ; preds = %240
  %321 = tail call fast float @air.fast_fmin.f32(float %290, float %245) #8
  %322 = fcmp fast ule float %321, %142
  br i1 %322, label %326, label %331

323:                                              ; preds = %240
  %324 = add nuw nsw i32 %190, 1
  %325 = icmp ult i32 %190, 3
  br i1 %325, label %326, label %331

326:                                              ; preds = %323, %320
  %327 = phi i32 [ %324, %323 ], [ 1, %320 ]
  %328 = zext i32 %327 to i64
  %329 = getelementptr inbounds [4 x <2 x float>], ptr %46, i64 0, i64 %328
  %330 = load <2 x float>, ptr %329, align 8, !tbaa !31
  br label %186, !llvm.loop !85

331:                                              ; preds = %323, %320
  %332 = tail call fast float @air.convert.f.f32.s.i32(i32 %265) #8
  %333 = insertelement <3 x float> poison, float %332, i64 0
  %334 = shufflevector <3 x float> %333, <3 x float> poison, <3 x i32> zeroinitializer
  %335 = fmul fast <2 x float> %144, splat (float 2.000000e+00)
  %336 = fdiv fast <2 x float> %335, %6
  %337 = fadd fast <2 x float> %336, splat (float -1.000000e+00)
  %338 = extractelement <2 x float> %337, i64 0
  %339 = fmul fast float %338, %98
  %340 = insertelement <2 x float> %337, float %339, i64 0
  %341 = fsub fast <2 x float> %340, %148
  %342 = shufflevector <2 x float> %149, <2 x float> poison, <2 x i32> zeroinitializer
  %343 = fdiv fast <2 x float> %341, %342
  %344 = extractelement <2 x float> %343, i64 0
  %345 = extractelement <2 x float> %343, i64 1
  %346 = tail call fast float @air.fast_fabs.f32(float %345) #8
  %347 = tail call fast float @air.fast_clamp.f32(float %19, float 0.000000e+00, float 1.000000e+00) #8
  %348 = tail call fast float @air.fast_clamp.f32(float %20, float 0.000000e+00, float 1.000000e+00) #8
  %349 = tail call fast float @air.fast_fmax.f32(float %347, float 0x3F1A36E2E0000000) #8
  %350 = fadd fast float %346, -1.000000e+00
  %351 = fadd fast float %350, %348
  %352 = fneg fast float %349
  %353 = fdiv fast float %351, %352
  %354 = tail call fast float @air.fast_clamp.f32(float %353, float 0.000000e+00, float 1.000000e+00) #8
  %355 = fmul fast float %354, %354
  %356 = fmul fast float %354, 2.000000e+00
  %357 = fsub fast float 3.000000e+00, %356
  %358 = fmul fast float %355, %357
  %359 = fmul fast float %344, %18
  %360 = fdiv fast float %359, %135
  %361 = tail call fast float @air.fast_pow.f32(float %360, float 2.000000e+00) #8
  %362 = fneg fast float %361
  %363 = tail call fast float @air.fast_exp.f32(float %362) #8
  %364 = fmul fast float %358, %363
  %365 = tail call fast float @air.mix.f32(float 1.000000e+00, float %364, float %64) #8
  %366 = insertelement <3 x float> poison, float %365, i64 0
  %367 = shufflevector <3 x float> %366, <3 x float> poison, <3 x i32> zeroinitializer
  %368 = fmul fast <3 x float> %367, %264
  %369 = fdiv fast <3 x float> %368, %334
  %370 = tail call fast float @air.dot.v3f32(<3 x float> %369, <3 x float> <float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000>) #8
  %371 = insertelement <3 x float> poison, float %370, i64 0
  %372 = shufflevector <3 x float> %371, <3 x float> poison, <3 x i32> zeroinitializer
  %373 = insertelement <3 x float> poison, float %28, i64 0
  %374 = shufflevector <3 x float> %373, <3 x float> poison, <3 x i32> zeroinitializer
  %375 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %372, <3 x float> %369, <3 x float> %374) #8
  %376 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %375, <3 x float> zeroinitializer) #8
  %377 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> zeroinitializer, <3 x float> %376, <3 x float> %111) #8
  %378 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %377) #8
  %379 = extractelement <3 x half> %378, i64 0
  %380 = extractelement <3 x half> %378, i64 1
  %381 = extractelement <3 x half> %378, i64 2
  %382 = tail call fast half @air.fmax.f16(half %380, half %381) #8
  %383 = tail call fast half @air.fmax.f16(half %379, half %382) #8
  %384 = shufflevector <3 x half> %378, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %385 = insertelement <4 x half> %384, half %383, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %44, <4 x half> %385, i32 0, i32 2) #9
  call void @llvm.lifetime.end.p0(ptr %49)
  call void @llvm.lifetime.end.p0(ptr %48)
  call void @llvm.lifetime.end.p0(ptr %47)
  call void @llvm.lifetime.end.p0(ptr %46)
  br label %386

386:                                              ; preds = %331, %54, %45
  ret void
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.mix.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmax.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_pow.f32(float, float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmin.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_sin.v3f32(<3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_pow.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_atan.f32(float) local_unnamed_addr #4

declare void @llvm.lifetime.end.i64(i64)

declare void @llvm.lifetime.start.i64(i64)

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #6

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #5 = { mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nobuiltin nounwind "no-builtins" }
attributes #8 = { nounwind willreturn memory(none) }
attributes #9 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.function_constants = !{!25}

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
!15 = !{ptr @siriEffect, !16, !17}
!16 = !{}
!17 = !{!18, !19, !24}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"out"}
!19 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 272, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !20, !"air.arg_type_size", i32 272, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"SiriWaveUniforms", !"air.arg_name", !"u"}
!20 = !{!"air.struct_type_info", !21, i32 0, i32 40, i32 0, !"SiriEffectUniforms", !"effect", !"air.struct_type_info", !22, i32 40, i32 144, i32 0, !"WaveUniforms", !"wave", !"air.struct_type_info", !23, i32 184, i32 84, i32 0, !"FluidDotsUniforms", !"fluidDots"}
!21 = !{i32 0, i32 4, i32 0, !"float", !"time", i32 4, i32 4, i32 0, !"float", !"resolved", i32 8, i32 4, i32 0, !"float", !"unresolvedScale", i32 12, i32 4, i32 0, !"float", !"power", i32 16, i32 4, i32 0, !"float", !"scale", i32 24, i32 8, i32 0, !"float2", !"size", i32 32, i32 8, i32 0, !"float2", !"anchor"}
!22 = !{i32 0, i32 4, i32 0, !"float", !"amplitude", i32 4, i32 4, i32 0, !"float", !"freq", i32 8, i32 4, i32 0, !"float", !"aberrationFreq", i32 12, i32 4, i32 0, !"float", !"speed", i32 16, i32 4, i32 0, !"float", !"phase", i32 20, i32 4, i32 0, !"float", !"scale", i32 24, i32 4, i32 0, !"float", !"aberration", i32 28, i32 4, i32 0, !"float", !"centerThickness", i32 32, i32 4, i32 0, !"float", !"aberrationThickness", i32 36, i32 4, i32 0, !"float", !"intensity", i32 40, i32 4, i32 0, !"float", !"falloff", i32 44, i32 4, i32 0, !"float", !"edgeMask", i32 48, i32 4, i32 0, !"float", !"edgeMaskInset", i32 52, i32 4, i32 0, !"float", !"bandFill", i32 56, i32 4, i32 0, !"float", !"bandFillThickness", i32 60, i32 4, i32 0, !"float", !"bloom", i32 64, i32 4, i32 0, !"float", !"bloomThickness", i32 68, i32 4, i32 0, !"float", !"redChannelShift", i32 72, i32 4, i32 0, !"float", !"greenChannelShift", i32 76, i32 4, i32 0, !"float", !"chromaBoost", i32 80, i32 4, i32 0, !"float", !"waveSaturation", i32 84, i32 4, i32 0, !"float", !"amplitudeTaper", i32 88, i32 4, i32 0, !"float", !"aberrationAmplitudeTaper", i32 92, i32 4, i32 0, !"float", !"aberrationTaper", i32 96, i32 4, i32 0, !"float", !"freqTaper", i32 100, i32 4, i32 0, !"float", !"low", i32 104, i32 4, i32 0, !"float", !"mid", i32 108, i32 4, i32 0, !"float", !"high", i32 112, i32 4, i32 0, !"float", !"lowAmplitude", i32 116, i32 4, i32 0, !"float", !"lowIntensity", i32 120, i32 4, i32 0, !"float", !"lowAberration", i32 124, i32 4, i32 0, !"float", !"lowAberrationThickness", i32 128, i32 4, i32 0, !"float", !"lowAberrationIntensity", i32 132, i32 4, i32 0, !"float", !"midAberration", i32 136, i32 4, i32 0, !"float", !"midBandFill", i32 140, i32 4, i32 0, !"float", !"highAberration"}
!23 = !{i32 0, i32 4, i32 0, !"float", !"rotation", i32 4, i32 4, i32 0, !"float", !"ringRadius", i32 8, i32 4, i32 0, !"float", !"dotRadius", i32 12, i32 4, i32 0, !"float", !"pairOffset", i32 16, i32 4, i32 0, !"float", !"pairSmoothness", i32 20, i32 4, i32 0, !"float", !"smoothness", i32 24, i32 4, i32 0, !"float", !"progress0", i32 28, i32 4, i32 0, !"float", !"progress1", i32 32, i32 4, i32 0, !"float", !"progress2", i32 36, i32 4, i32 0, !"float", !"progress3", i32 40, i32 4, i32 0, !"float", !"progress4", i32 44, i32 4, i32 0, !"float", !"progress5", i32 48, i32 4, i32 0, !"float", !"scaleDuration", i32 52, i32 4, i32 0, !"float", !"scaleStagger", i32 56, i32 4, i32 0, !"float", !"scaleMin", i32 60, i32 4, i32 0, !"float", !"scaleMax", i32 64, i32 4, i32 0, !"float", !"glowRadius", i32 68, i32 4, i32 0, !"float", !"glowStrength", i32 72, i32 4, i32 0, !"float", !"scale", i32 76, i32 4, i32 0, !"float", !"appear", i32 80, i32 4, i32 0, !"float", !"useBlack"}
!24 = !{i32 2, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!25 = !{ptr addrspace(2) @_Z14siriEffectMode.MTL_FC_INIT_0_i, !"int", !"siriEffectMode", i32 0, i1 true}
!26 = !{!27, !27, i64 0}
!27 = !{!"int", !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 24, i64 8, !31, i64 32, i64 8, !31}
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !28, i64 0}
!33 = !{!34}
!34 = distinct !{!34, !35, !"air-alias-scope-arg(1)"}
!35 = distinct !{!35, !"air-alias-scopes(siriEffect)"}
!36 = !{!37}
!37 = distinct !{!37, !35, !"air-alias-scope-textures"}
!38 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 20, i64 8, !31, i64 28, i64 8, !31}
!39 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 16, i64 8, !31, i64 24, i64 8, !31}
!40 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 12, i64 8, !31, i64 20, i64 8, !31}
!41 = !{i64 0, i64 4, !31, i64 8, i64 8, !31, i64 16, i64 8, !31}
!42 = !{i64 0, i64 8, !31, i64 8, i64 8, !31}
!43 = !{i64 0, i64 8, !31}
!44 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31, i64 116, i64 4, !31, i64 120, i64 4, !31, i64 124, i64 4, !31, i64 128, i64 4, !31, i64 132, i64 4, !31, i64 136, i64 4, !31, i64 140, i64 4, !31}
!45 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31, i64 116, i64 4, !31, i64 120, i64 4, !31, i64 124, i64 4, !31, i64 128, i64 4, !31, i64 132, i64 4, !31, i64 136, i64 4, !31}
!46 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31, i64 116, i64 4, !31, i64 120, i64 4, !31, i64 124, i64 4, !31, i64 128, i64 4, !31, i64 132, i64 4, !31}
!47 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31, i64 116, i64 4, !31, i64 120, i64 4, !31, i64 124, i64 4, !31, i64 128, i64 4, !31}
!48 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31, i64 116, i64 4, !31, i64 120, i64 4, !31, i64 124, i64 4, !31}
!49 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31, i64 116, i64 4, !31, i64 120, i64 4, !31}
!50 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31, i64 116, i64 4, !31}
!51 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31, i64 112, i64 4, !31}
!52 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31, i64 108, i64 4, !31}
!53 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31, i64 104, i64 4, !31}
!54 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31, i64 100, i64 4, !31}
!55 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31, i64 96, i64 4, !31}
!56 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31, i64 92, i64 4, !31}
!57 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31, i64 88, i64 4, !31}
!58 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31, i64 84, i64 4, !31}
!59 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31, i64 80, i64 4, !31}
!60 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31, i64 76, i64 4, !31}
!61 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31, i64 72, i64 4, !31}
!62 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31, i64 68, i64 4, !31}
!63 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31, i64 64, i64 4, !31}
!64 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31, i64 60, i64 4, !31}
!65 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31, i64 56, i64 4, !31}
!66 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31, i64 52, i64 4, !31}
!67 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31, i64 48, i64 4, !31}
!68 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31, i64 44, i64 4, !31}
!69 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31, i64 40, i64 4, !31}
!70 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31, i64 36, i64 4, !31}
!71 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31, i64 32, i64 4, !31}
!72 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31, i64 28, i64 4, !31}
!73 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31, i64 24, i64 4, !31}
!74 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31, i64 20, i64 4, !31}
!75 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31, i64 16, i64 4, !31}
!76 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31, i64 12, i64 4, !31}
!77 = !{i64 0, i64 4, !31, i64 4, i64 4, !31, i64 8, i64 4, !31}
!78 = !{i64 0, i64 4, !31, i64 4, i64 4, !31}
!79 = !{i64 0, i64 4, !31}
!80 = distinct !{!80, !81}
!81 = !{!"llvm.loop.mustprogress"}
!82 = distinct !{!82, !81}
!83 = distinct !{!83, !81}
!84 = distinct !{!84, !81}
!85 = distinct !{!85, !81}
