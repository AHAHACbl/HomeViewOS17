source_filename = "rampLookupNode"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::matrix" = type { [3 x <3 x float>] }
%struct.ColorMatrixNodeShaderArgument = type { %"struct.metal::matrix.17", <4 x float> }
%"struct.metal::matrix.17" = type { [4 x <4 x float>] }
%struct.LookupArguments = type { <2 x float>, <2 x float>, <2 x float> }
%struct.RampArguments = type { i32, i32, i32 }
%struct.RampKey = type { float, <4 x float> }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @rampLookupNode(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(48) "air-buffer-no-alias" %2, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %3, ptr addrspace(2) noundef readnone align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(12) "air-buffer-no-alias" %5, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(12) "air-buffer-no-alias" %6, ptr addrspace(2) noundef readnone align 8 captures(none) dereferenceable(24) "air-buffer-no-alias" %7, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %8, ptr addrspace(2) noundef readnone align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %9, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(12) "air-buffer-no-alias" %10, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(12) "air-buffer-no-alias" %11, ptr addrspace(2) noundef readnone align 8 captures(none) dereferenceable(24) "air-buffer-no-alias" %12, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %13, ptr addrspace(2) noundef readnone captures(none) "air-buffer-no-alias" %14, ptr addrspace(2) noundef readnone captures(none) "air-buffer-no-alias" %15, ptr addrspace(2) noundef readnone captures(none) "air-buffer-no-alias" %16, ptr addrspace(2) noundef readnone captures(none) "air-buffer-no-alias" %17, <2 x i32> noundef %18) local_unnamed_addr #0 {
  %20 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %18) #6
  %21 = fadd fast <2 x float> %20, splat (float 5.000000e-01)
  %22 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #7, !alias.scope !42, !noalias !45
  %23 = tail call fast float @air.convert.f.f32.u.i32(i32 %22) #6
  %24 = insertelement <2 x float> undef, float %23, i64 0
  %25 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #7, !alias.scope !42, !noalias !45
  %26 = tail call fast float @air.convert.f.f32.u.i32(i32 %25) #6
  %27 = insertelement <2 x float> %24, float %26, i64 1
  %28 = fdiv fast <2 x float> %21, %27
  %29 = getelementptr inbounds %"struct.metal::matrix", ptr addrspace(2) %2, i64 0, i32 0, i64 0
  %30 = load <3 x float>, ptr addrspace(2) %29, align 16, !tbaa.struct !62, !alias.scope !66, !noalias !67
  %31 = getelementptr inbounds %"struct.metal::matrix", ptr addrspace(2) %2, i64 0, i32 0, i64 1
  %32 = load <3 x float>, ptr addrspace(2) %31, align 16, !tbaa.struct !68, !alias.scope !66, !noalias !67
  %33 = fadd fast <2 x float> %28, splat (float -5.000000e-01)
  %34 = shufflevector <2 x float> %33, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %35 = insertelement <3 x float> %34, float 1.000000e+00, i64 2
  %36 = tail call fast float @air.dot.v3f32(<3 x float> %35, <3 x float> %30) #6
  %37 = insertelement <2 x float> undef, float %36, i64 0
  %38 = tail call fast float @air.dot.v3f32(<3 x float> %35, <3 x float> %32) #6
  %39 = insertelement <2 x float> %37, float %38, i64 1
  %40 = fadd fast <2 x float> %39, splat (float 5.000000e-01)
  %41 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %1, i32 0) #7, !alias.scope !42, !noalias !45
  %42 = tail call fast float @air.convert.f.f32.u.i32(i32 %41) #6
  %43 = insertelement <2 x float> undef, float %42, i64 0
  %44 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %1, i32 0) #7, !alias.scope !42, !noalias !45
  %45 = tail call fast float @air.convert.f.f32.u.i32(i32 %44) #6
  %46 = insertelement <2 x float> %43, float %45, i64 1
  %47 = fmul fast <2 x float> %46, %40
  %48 = tail call fast <2 x float> @air.fast_trunc.v2f32(<2 x float> %47) #6
  %49 = fsub <2 x float> %47, %48
  %50 = bitcast <2 x float> %47 to <2 x i32>
  %51 = and <2 x i32> %50, splat (i32 2147483647)
  %52 = icmp eq <2 x i32> %51, splat (i32 2139095040)
  %53 = and <2 x i32> %50, splat (i32 -2147483648)
  %54 = bitcast <2 x float> %49 to <2 x i32>
  %55 = and <2 x i32> %54, splat (i32 2147483647)
  %56 = select <2 x i1> %52, <2 x i32> zeroinitializer, <2 x i32> %55
  %57 = or <2 x i32> %56, %53
  %58 = bitcast <2 x i32> %57 to <2 x float>
  %59 = fadd fast <2 x float> %48, splat (float 5.000000e-01)
  %60 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %58) #6
  %61 = fmul fast <2 x half> %60, %60
  %62 = fmul fast <2 x half> %61, %60
  %63 = fmul fast <2 x half> %60, splat (half 0xH4200)
  %64 = fmul fast <2 x half> %61, splat (half 0xH4200)
  %65 = fadd fast <2 x half> %63, %62
  %66 = fsub fast <2 x half> splat (half 0xH3C00), %65
  %67 = fadd fast <2 x half> %66, %64
  %68 = fmul fast <2 x half> %67, splat (half 0xH3155)
  %69 = fmul fast <2 x half> %62, splat (half 0xHC200)
  %70 = fadd fast <2 x half> %63, splat (half 0xH3C00)
  %71 = fadd fast <2 x half> %70, %64
  %72 = fadd fast <2 x half> %71, %69
  %73 = fmul fast <2 x half> %72, splat (half 0xH3155)
  %74 = fmul fast <2 x half> %62, splat (half 0xH3155)
  %75 = fadd fast <2 x half> %74, %73
  %76 = fadd fast <2 x half> %75, %68
  %77 = fsub fast <2 x half> splat (half 0xH3C00), %76
  %78 = fadd fast <2 x half> %77, %68
  %79 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %59) #6
  %80 = fadd fast <2 x half> %79, splat (half 0xHBC00)
  %81 = fdiv fast <2 x half> %77, %78
  %82 = fadd fast <2 x half> %80, %81
  %83 = fadd fast <2 x half> %73, %74
  %84 = fadd fast <2 x half> %79, splat (half 0xH3C00)
  %85 = fdiv fast <2 x half> %74, %83
  %86 = fadd fast <2 x half> %84, %85
  %87 = extractelement <2 x half> %78, i64 0
  %88 = extractelement <2 x half> %78, i64 1
  %89 = fmul fast half %87, %88
  %90 = insertelement <4 x half> poison, half %89, i64 0
  %91 = shufflevector <4 x half> %90, <4 x half> poison, <4 x i32> zeroinitializer
  %92 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %82) #6
  %93 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %92, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %94 = extractvalue { <4 x half>, i8 } %93, 0
  %95 = fmul fast <4 x half> %91, %94
  %96 = extractelement <2 x half> %83, i64 0
  %97 = fmul fast half %88, %96
  %98 = insertelement <4 x half> poison, half %97, i64 0
  %99 = shufflevector <4 x half> %98, <4 x half> poison, <4 x i32> zeroinitializer
  %100 = extractelement <2 x half> %86, i64 0
  %101 = fpext half %100 to float
  %102 = insertelement <2 x float> undef, float %101, i64 0
  %103 = extractelement <2 x half> %82, i64 1
  %104 = fpext half %103 to float
  %105 = insertelement <2 x float> %102, float %104, i64 1
  %106 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %105, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %107 = extractvalue { <4 x half>, i8 } %106, 0
  %108 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %99, <4 x half> %107, <4 x half> %95) #6
  %109 = extractelement <2 x half> %83, i64 1
  %110 = fmul fast half %87, %109
  %111 = insertelement <4 x half> poison, half %110, i64 0
  %112 = shufflevector <4 x half> %111, <4 x half> poison, <4 x i32> zeroinitializer
  %113 = extractelement <2 x half> %82, i64 0
  %114 = fpext half %113 to float
  %115 = insertelement <2 x float> undef, float %114, i64 0
  %116 = extractelement <2 x half> %86, i64 1
  %117 = fpext half %116 to float
  %118 = insertelement <2 x float> %115, float %117, i64 1
  %119 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %118, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %120 = extractvalue { <4 x half>, i8 } %119, 0
  %121 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %112, <4 x half> %120, <4 x half> %108) #6
  %122 = fmul fast half %96, %109
  %123 = insertelement <4 x half> poison, half %122, i64 0
  %124 = shufflevector <4 x half> %123, <4 x half> poison, <4 x i32> zeroinitializer
  %125 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %86) #6
  %126 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %125, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %127 = extractvalue { <4 x half>, i8 } %126, 0
  %128 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %124, <4 x half> %127, <4 x half> %121) #6
  %129 = tail call fastcc <4 x half> @_ZN10rampLookupL20applyABInterpolationIDv4_DhDhEET_Dv2_fS2_RU11MTLconstantK29ColorMatrixNodeShaderArgumentRU11MTLconstantK13RampArgumentsS9_RU11MTLconstantK15LookupArgumentsRU11MTLconstantKfPU11MTLconstantK7RampKeySH_(<4 x half> noundef %128, ptr addrspace(2) noundef align 16 dereferenceable(80) %4, ptr addrspace(2) noundef align 4 dereferenceable(12) %5, ptr addrspace(2) noundef align 4 dereferenceable(12) %6, ptr addrspace(2) noundef align 8 dereferenceable(24) %7, ptr addrspace(2) noundef align 4 dereferenceable(4) %8, ptr addrspace(2) noundef %14, ptr addrspace(2) noundef %15) #9
  %130 = tail call fastcc <4 x half> @_ZN10rampLookupL20applyABInterpolationIDv4_DhDhEET_Dv2_fS2_RU11MTLconstantK29ColorMatrixNodeShaderArgumentRU11MTLconstantK13RampArgumentsS9_RU11MTLconstantK15LookupArgumentsRU11MTLconstantKfPU11MTLconstantK7RampKeySH_(<4 x half> noundef %128, ptr addrspace(2) noundef align 16 dereferenceable(80) %9, ptr addrspace(2) noundef align 4 dereferenceable(12) %10, ptr addrspace(2) noundef align 4 dereferenceable(12) %11, ptr addrspace(2) noundef align 8 dereferenceable(24) %12, ptr addrspace(2) noundef align 4 dereferenceable(4) %13, ptr addrspace(2) noundef %16, ptr addrspace(2) noundef %17) #9
  %131 = load float, ptr addrspace(2) %3, align 4, !tbaa !69, !alias.scope !71, !noalias !72
  %132 = fptrunc float %131 to half
  %133 = insertelement <4 x half> poison, half %132, i64 0
  %134 = shufflevector <4 x half> %133, <4 x half> poison, <4 x i32> zeroinitializer
  %135 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %129, <4 x half> %130, <4 x half> %134) #6
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %18, <4 x half> %135, i32 0, i32 2) #10, !alias.scope !42, !noalias !45
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.mix.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: inlinehint mustprogress nofree nosync nounwind willreturn memory(none)
define internal fastcc <4 x half> @_ZN10rampLookupL20applyABInterpolationIDv4_DhDhEET_Dv2_fS2_RU11MTLconstantK29ColorMatrixNodeShaderArgumentRU11MTLconstantK13RampArgumentsS9_RU11MTLconstantK15LookupArgumentsRU11MTLconstantKfPU11MTLconstantK7RampKeySH_(<4 x half> noundef %0, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) %1, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(12) %2, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(12) %3, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(24) %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) %5, ptr addrspace(2) noundef readonly captures(none) %6, ptr addrspace(2) noundef readonly captures(none) %7) unnamed_addr #3 {
  %9 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument, ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 0
  %10 = load <4 x float>, ptr addrspace(2) %9, align 16, !tbaa.struct !73
  %11 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument, ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 1
  %12 = load <4 x float>, ptr addrspace(2) %11, align 16, !tbaa.struct !74
  %13 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument, ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 2
  %14 = load <4 x float>, ptr addrspace(2) %13, align 16, !tbaa.struct !75
  %15 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument, ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 3
  %16 = load <4 x float>, ptr addrspace(2) %15, align 16, !tbaa.struct !76
  %17 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument, ptr addrspace(2) %1, i64 0, i32 1
  %18 = load <4 x float>, ptr addrspace(2) %17, align 16, !tbaa.struct !77
  %19 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %10) #6
  %20 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %12) #6
  %21 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %14) #6
  %22 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %16) #6
  %23 = tail call fast half @air.dot.v4f16(<4 x half> %0, <4 x half> %19) #6
  %24 = insertelement <4 x half> undef, half %23, i64 0
  %25 = tail call fast half @air.dot.v4f16(<4 x half> %0, <4 x half> %20) #6
  %26 = insertelement <4 x half> %24, half %25, i64 1
  %27 = tail call fast half @air.dot.v4f16(<4 x half> %0, <4 x half> %21) #6
  %28 = insertelement <4 x half> %26, half %27, i64 2
  %29 = tail call fast half @air.dot.v4f16(<4 x half> %0, <4 x half> %22) #6
  %30 = insertelement <4 x half> %28, half %29, i64 3
  %31 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %18) #6
  %32 = fadd fast <4 x half> %30, %31
  %33 = getelementptr inbounds %struct.LookupArguments, ptr addrspace(2) %4, i64 0, i32 0
  %34 = load <2 x float>, ptr addrspace(2) %33, align 8
  %35 = extractelement <2 x float> %34, i64 0
  %36 = fptrunc float %35 to half
  %37 = insertelement <4 x half> poison, half %36, i64 0
  %38 = shufflevector <4 x half> %37, <4 x half> poison, <4 x i32> zeroinitializer
  %39 = extractelement <2 x float> %34, i64 1
  %40 = fptrunc float %39 to half
  %41 = insertelement <4 x half> poison, half %40, i64 0
  %42 = shufflevector <4 x half> %41, <4 x half> poison, <4 x i32> zeroinitializer
  %43 = tail call fast <4 x half> @air.clamp.v4f16(<4 x half> %32, <4 x half> %38, <4 x half> %42) #6
  %44 = fsub fast <4 x half> %43, %38
  %45 = fdiv fast <4 x half> %44, %42
  %46 = getelementptr inbounds %struct.LookupArguments, ptr addrspace(2) %4, i64 0, i32 1
  %47 = load <2 x float>, ptr addrspace(2) %46, align 8
  %48 = extractelement <2 x float> %47, i64 0
  %49 = fptrunc float %48 to half
  %50 = insertelement <4 x half> poison, half %49, i64 0
  %51 = shufflevector <4 x half> %50, <4 x half> poison, <4 x i32> zeroinitializer
  %52 = getelementptr inbounds %struct.LookupArguments, ptr addrspace(2) %4, i64 0, i32 2
  %53 = load <2 x float>, ptr addrspace(2) %52, align 8
  %54 = extractelement <2 x float> %53, i64 0
  %55 = fptrunc float %54 to half
  %56 = insertelement <4 x half> poison, half %55, i64 0
  %57 = shufflevector <4 x half> %56, <4 x half> poison, <4 x i32> zeroinitializer
  %58 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %51, <4 x half> %57, <4 x half> %45) #6
  %59 = getelementptr inbounds %struct.RampArguments, ptr addrspace(2) %2, i64 0, i32 2
  %60 = load i32, ptr addrspace(2) %59, align 4, !tbaa !78
  %61 = icmp eq i32 %60, 0
  br i1 %61, label %113, label %62

62:                                               ; preds = %8
  %63 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %6, i64 0, i32 1
  %64 = load <4 x float>, ptr addrspace(2) %63, align 16, !tbaa !63
  %65 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %64) #6
  %66 = icmp sgt i32 %60, 1
  br i1 %66, label %67, label %113

67:                                               ; preds = %62
  %68 = getelementptr inbounds %struct.RampArguments, ptr addrspace(2) %2, i64 0, i32 1
  %69 = load i32, ptr addrspace(2) %68, align 4, !tbaa !83
  %70 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %6, i64 0, i32 0
  %71 = load float, ptr addrspace(2) %70, align 16, !tbaa.struct !84
  %72 = add nsw i32 %60, -2
  br label %73

73:                                               ; preds = %110, %67
  %74 = phi float [ %71, %67 ], [ %80, %110 ]
  %75 = phi <4 x half> [ %65, %67 ], [ %111, %110 ]
  %76 = phi i32 [ 0, %67 ], [ %77, %110 ]
  %77 = add nuw nsw i32 %76, 1
  %78 = zext i32 %77 to i64
  %79 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %6, i64 %78, i32 0
  %80 = load float, ptr addrspace(2) %79, align 16, !tbaa.struct !84
  %81 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %6, i64 %78, i32 1
  %82 = load <4 x float>, ptr addrspace(2) %81, align 16, !tbaa.struct !77
  switch i32 %69, label %110 [
    i32 0, label %83
    i32 1, label %93
  ]

83:                                               ; preds = %73
  %84 = fptrunc float %74 to half
  %85 = insertelement <4 x half> poison, half %84, i64 0
  %86 = shufflevector <4 x half> %85, <4 x half> poison, <4 x i32> zeroinitializer
  %87 = fptrunc float %80 to half
  %88 = insertelement <4 x half> poison, half %87, i64 0
  %89 = shufflevector <4 x half> %88, <4 x half> poison, <4 x i32> zeroinitializer
  %90 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %86, <4 x half> %89, <4 x half> %58) #6
  %91 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %82) #6
  %92 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %75, <4 x half> %91, <4 x half> %90) #6
  br label %110

93:                                               ; preds = %73
  %94 = fptrunc float %74 to half
  %95 = insertelement <4 x half> poison, half %94, i64 0
  %96 = shufflevector <4 x half> %95, <4 x half> poison, <4 x i32> zeroinitializer
  %97 = fptrunc float %80 to half
  %98 = insertelement <4 x half> poison, half %97, i64 0
  %99 = fsub fast <4 x half> %58, %96
  %100 = fsub fast <4 x half> %98, %95
  %101 = shufflevector <4 x half> %100, <4 x half> poison, <4 x i32> zeroinitializer
  %102 = fdiv fast <4 x half> %99, %101
  %103 = tail call fast <4 x half> @air.clamp.v4f16(<4 x half> %102, <4 x half> zeroinitializer, <4 x half> splat (half 0xH3C00)) #6
  %104 = fmul fast <4 x half> %103, %103
  %105 = fmul fast <4 x half> %103, splat (half 0xH4000)
  %106 = fsub fast <4 x half> splat (half 0xH4200), %105
  %107 = fmul fast <4 x half> %104, %106
  %108 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %82) #6
  %109 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %75, <4 x half> %108, <4 x half> %107) #6
  br label %110

110:                                              ; preds = %93, %83, %73
  %111 = phi <4 x half> [ %75, %73 ], [ %109, %93 ], [ %92, %83 ]
  %112 = icmp eq i32 %76, %72
  br i1 %112, label %113, label %73, !llvm.loop !85

113:                                              ; preds = %110, %62, %8
  %114 = phi <4 x half> [ zeroinitializer, %8 ], [ %65, %62 ], [ %111, %110 ]
  %115 = getelementptr inbounds %struct.RampArguments, ptr addrspace(2) %3, i64 0, i32 2
  %116 = load i32, ptr addrspace(2) %115, align 4, !tbaa !78
  %117 = icmp eq i32 %116, 0
  br i1 %117, label %169, label %118

118:                                              ; preds = %113
  %119 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %7, i64 0, i32 1
  %120 = load <4 x float>, ptr addrspace(2) %119, align 16, !tbaa !63
  %121 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %120) #6
  %122 = icmp sgt i32 %116, 1
  br i1 %122, label %123, label %169

123:                                              ; preds = %118
  %124 = getelementptr inbounds %struct.RampArguments, ptr addrspace(2) %3, i64 0, i32 1
  %125 = load i32, ptr addrspace(2) %124, align 4, !tbaa !83
  %126 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %7, i64 0, i32 0
  %127 = load float, ptr addrspace(2) %126, align 16, !tbaa.struct !84
  %128 = add nsw i32 %116, -2
  br label %129

129:                                              ; preds = %166, %123
  %130 = phi float [ %127, %123 ], [ %136, %166 ]
  %131 = phi <4 x half> [ %121, %123 ], [ %167, %166 ]
  %132 = phi i32 [ 0, %123 ], [ %133, %166 ]
  %133 = add nuw nsw i32 %132, 1
  %134 = zext i32 %133 to i64
  %135 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %7, i64 %134, i32 0
  %136 = load float, ptr addrspace(2) %135, align 16, !tbaa.struct !84
  %137 = getelementptr inbounds %struct.RampKey, ptr addrspace(2) %7, i64 %134, i32 1
  %138 = load <4 x float>, ptr addrspace(2) %137, align 16, !tbaa.struct !77
  switch i32 %125, label %166 [
    i32 0, label %139
    i32 1, label %149
  ]

139:                                              ; preds = %129
  %140 = fptrunc float %130 to half
  %141 = insertelement <4 x half> poison, half %140, i64 0
  %142 = shufflevector <4 x half> %141, <4 x half> poison, <4 x i32> zeroinitializer
  %143 = fptrunc float %136 to half
  %144 = insertelement <4 x half> poison, half %143, i64 0
  %145 = shufflevector <4 x half> %144, <4 x half> poison, <4 x i32> zeroinitializer
  %146 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %142, <4 x half> %145, <4 x half> %58) #6
  %147 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %138) #6
  %148 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %131, <4 x half> %147, <4 x half> %146) #6
  br label %166

149:                                              ; preds = %129
  %150 = fptrunc float %130 to half
  %151 = insertelement <4 x half> poison, half %150, i64 0
  %152 = shufflevector <4 x half> %151, <4 x half> poison, <4 x i32> zeroinitializer
  %153 = fptrunc float %136 to half
  %154 = insertelement <4 x half> poison, half %153, i64 0
  %155 = fsub fast <4 x half> %58, %152
  %156 = fsub fast <4 x half> %154, %151
  %157 = shufflevector <4 x half> %156, <4 x half> poison, <4 x i32> zeroinitializer
  %158 = fdiv fast <4 x half> %155, %157
  %159 = tail call fast <4 x half> @air.clamp.v4f16(<4 x half> %158, <4 x half> zeroinitializer, <4 x half> splat (half 0xH3C00)) #6
  %160 = fmul fast <4 x half> %159, %159
  %161 = fmul fast <4 x half> %159, splat (half 0xH4000)
  %162 = fsub fast <4 x half> splat (half 0xH4200), %161
  %163 = fmul fast <4 x half> %160, %162
  %164 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %138) #6
  %165 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %131, <4 x half> %164, <4 x half> %163) #6
  br label %166

166:                                              ; preds = %149, %139, %129
  %167 = phi <4 x half> [ %131, %129 ], [ %165, %149 ], [ %148, %139 ]
  %168 = icmp eq i32 %132, %128
  br i1 %168, label %169, label %129, !llvm.loop !85

169:                                              ; preds = %166, %118, %113
  %170 = phi <4 x half> [ zeroinitializer, %113 ], [ %121, %118 ], [ %167, %166 ]
  %171 = load float, ptr addrspace(2) %5, align 4, !tbaa !69
  %172 = tail call fast float @air.fast_clamp.f32(float %171, float 0.000000e+00, float 1.000000e+00) #6
  %173 = fmul fast float %172, %172
  %174 = fmul fast float %172, 2.000000e+00
  %175 = fsub fast float 3.000000e+00, %174
  %176 = fmul fast float %173, %175
  %177 = fptrunc float %176 to half
  %178 = insertelement <4 x half> poison, half %177, i64 0
  %179 = shufflevector <4 x half> %178, <4 x half> poison, <4 x i32> zeroinitializer
  %180 = tail call fast <4 x half> @air.mix.v4f16(<4 x half> %114, <4 x half> %170, <4 x half> %179) #6
  ret <4 x half> %180
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.clamp.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v4f16(<4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.fma.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_trunc.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { inlinehint mustprogress nofree nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { nounwind willreturn memory(argmem: read) }
attributes #8 = { convergent nounwind willreturn memory(argmem: read) }
attributes #9 = { nobuiltin "no-builtins" }
attributes #10 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.sampler_states = !{!41}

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
!15 = !{ptr @rampLookupNode, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !24, !26, !27, !29, !30, !31, !32, !33, !34, !35, !37, !38, !39, !40}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"input"}
!20 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 48, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 48, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"float3x3", !"air.arg_name", !"transform"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"interpolationProgress01"}
!22 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 2, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"colorMatrix0"}
!23 = !{i32 0, i32 64, i32 0, !"float4x4", !"col1To4", i32 64, i32 16, i32 0, !"float4", !"col5"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 12, !"air.location_index", i32 3, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 12, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"RampArguments", !"air.arg_name", !"rampParameters0A"}
!25 = !{i32 0, i32 4, i32 0, !"int", !"type", i32 4, i32 4, i32 0, !"int", !"interpolationMode", i32 8, i32 4, i32 0, !"int", !"rampKeysLength"}
!26 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 12, !"air.location_index", i32 4, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 12, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"RampArguments", !"air.arg_name", !"rampParameters0B"}
!27 = !{i32 7, !"air.buffer", !"air.buffer_size", i32 24, !"air.location_index", i32 5, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !28, !"air.arg_type_size", i32 24, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"LookupArguments", !"air.arg_name", !"lookupParameters0"}
!28 = !{i32 0, i32 8, i32 0, !"float2", !"indexRange", i32 8, i32 8, i32 0, !"float2", !"darkUV", i32 16, i32 8, i32 0, !"float2", !"lightUV"}
!29 = !{i32 8, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"interpolationProgress0"}
!30 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 7, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"colorMatrix1"}
!31 = !{i32 10, !"air.buffer", !"air.buffer_size", i32 12, !"air.location_index", i32 8, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 12, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"RampArguments", !"air.arg_name", !"rampParameters1A"}
!32 = !{i32 11, !"air.buffer", !"air.buffer_size", i32 12, !"air.location_index", i32 9, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 12, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"RampArguments", !"air.arg_name", !"rampParameters1B"}
!33 = !{i32 12, !"air.buffer", !"air.buffer_size", i32 24, !"air.location_index", i32 10, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !28, !"air.arg_type_size", i32 24, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"LookupArguments", !"air.arg_name", !"lookupParameters1"}
!34 = !{i32 13, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 11, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"interpolationProgress1"}
!35 = !{i32 14, !"air.buffer", !"air.location_index", i32 12, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !36, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"RampKey", !"air.arg_name", !"rampKeys0A"}
!36 = !{i32 0, i32 4, i32 0, !"float", !"position", i32 16, i32 16, i32 0, !"float4", !"color"}
!37 = !{i32 15, !"air.buffer", !"air.location_index", i32 13, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !36, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"RampKey", !"air.arg_name", !"rampKeys0B"}
!38 = !{i32 16, !"air.buffer", !"air.location_index", i32 14, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !36, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"RampKey", !"air.arg_name", !"rampKeys1A"}
!39 = !{i32 17, !"air.buffer", !"air.location_index", i32 15, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !36, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"RampKey", !"air.arg_name", !"rampKeys1B"}
!40 = !{i32 18, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!41 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!42 = !{!43}
!43 = distinct !{!43, !44, !"air-alias-scope-textures"}
!44 = distinct !{!44, !"air-alias-scopes(rampLookupNode)"}
!45 = !{!46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!46 = distinct !{!46, !44, !"air-alias-scope-arg(2)"}
!47 = distinct !{!47, !44, !"air-alias-scope-arg(3)"}
!48 = distinct !{!48, !44, !"air-alias-scope-arg(4)"}
!49 = distinct !{!49, !44, !"air-alias-scope-arg(5)"}
!50 = distinct !{!50, !44, !"air-alias-scope-arg(6)"}
!51 = distinct !{!51, !44, !"air-alias-scope-arg(7)"}
!52 = distinct !{!52, !44, !"air-alias-scope-arg(8)"}
!53 = distinct !{!53, !44, !"air-alias-scope-arg(9)"}
!54 = distinct !{!54, !44, !"air-alias-scope-arg(10)"}
!55 = distinct !{!55, !44, !"air-alias-scope-arg(11)"}
!56 = distinct !{!56, !44, !"air-alias-scope-arg(12)"}
!57 = distinct !{!57, !44, !"air-alias-scope-arg(13)"}
!58 = distinct !{!58, !44, !"air-alias-scope-arg(14)"}
!59 = distinct !{!59, !44, !"air-alias-scope-arg(15)"}
!60 = distinct !{!60, !44, !"air-alias-scope-arg(16)"}
!61 = distinct !{!61, !44, !"air-alias-scope-arg(17)"}
!62 = !{i64 0, i64 48, !63}
!63 = !{!64, !64, i64 0}
!64 = !{!"omnipotent char", !65, i64 0}
!65 = !{!"Simple C++ TBAA"}
!66 = !{!46}
!67 = !{!43, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!68 = !{i64 0, i64 32, !63}
!69 = !{!70, !70, i64 0}
!70 = !{!"float", !64, i64 0}
!71 = !{!47}
!72 = !{!43, !46, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!73 = !{i64 0, i64 64, !63, i64 64, i64 16, !69}
!74 = !{i64 0, i64 48, !63, i64 48, i64 16, !69}
!75 = !{i64 0, i64 32, !63, i64 32, i64 16, !69}
!76 = !{i64 0, i64 16, !63, i64 16, i64 16, !69}
!77 = !{i64 0, i64 16, !69}
!78 = !{!79, !82, i64 8}
!79 = !{!"_ZTS13RampArguments", !80, i64 0, !81, i64 4, !82, i64 8}
!80 = !{!"_ZTS8RampType", !64, i64 0}
!81 = !{!"_ZTS21RampInterpolationMode", !64, i64 0}
!82 = !{!"int", !64, i64 0}
!83 = !{!79, !81, i64 4}
!84 = !{i64 0, i64 4, !69, i64 16, i64 16, !69}
!85 = distinct !{!85, !86}
!86 = !{!"llvm.loop.mustprogress"}
