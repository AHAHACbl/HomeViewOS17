source_filename = "specularEdgeHightlightBoxSearch"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.SwiftUI::Layer" = type { %"struct.metal::texture2d", [5 x <2 x float>] }
%"struct.metal::texture2d" = type { ptr addrspace(1) }
%struct.InterceptResult = type { i8, <2 x float> }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8
@llvm.compiler.used = appending global [24 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi, ptr @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <2 x float> @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <2 x float>, ptr %2, align 8, !tbaa !57
  ret <2 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <2 x float>, ptr addrspace(2) %4, align 8, !tbaa !57
  store <2 x float> %5, ptr %3, align 8, !tbaa !57
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <2 x float> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <2 x float> %1, ptr %3, align 8, !tbaa !57
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !61
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !61
  store <4 x half> %5, ptr %3, align 8, !tbaa !61
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !61
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal %"struct.SwiftUI::Layer" @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8
  %4 = getelementptr inbounds i8, ptr %0, i64 8
  %5 = bitcast ptr %4 to ptr
  %6 = load <2 x float>, ptr %5, align 8
  %7 = getelementptr inbounds i8, ptr %0, i64 16
  %8 = bitcast ptr %7 to ptr
  %9 = load <2 x float>, ptr %8, align 8
  %10 = getelementptr inbounds i8, ptr %0, i64 24
  %11 = bitcast ptr %10 to ptr
  %12 = load <2 x float>, ptr %11, align 8
  %13 = getelementptr inbounds i8, ptr %0, i64 32
  %14 = bitcast ptr %13 to ptr
  %15 = load <2 x float>, ptr %14, align 8
  %16 = getelementptr inbounds i8, ptr %0, i64 40
  %17 = bitcast ptr %16 to ptr
  %18 = load <2 x float>, ptr %17, align 8
  %19 = insertvalue %"struct.SwiftUI::Layer" poison, ptr addrspace(1) %3, 0, 0
  %20 = insertvalue %"struct.SwiftUI::Layer" %19, <2 x float> %6, 1, 0
  %21 = insertvalue %"struct.SwiftUI::Layer" %20, <2 x float> %9, 1, 1
  %22 = insertvalue %"struct.SwiftUI::Layer" %21, <2 x float> %12, 1, 2
  %23 = insertvalue %"struct.SwiftUI::Layer" %22, <2 x float> %15, 1, 3
  %24 = insertvalue %"struct.SwiftUI::Layer" %23, <2 x float> %18, 1, 4
  ret %"struct.SwiftUI::Layer" %24
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  tail call void @llvm.memcpy.p0.p2.i64(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr addrspace(2) noundef align 8 dereferenceable(48) %1, i64 48, i1 false)
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE18store_return_valueEPU9MTLthreadvS2_(ptr noundef %0, %"struct.metal::texture2d" %1, [5 x <2 x float>] %2) #1 align 2 {
  %4 = extractvalue %"struct.metal::texture2d" %1, 0
  %5 = extractvalue [5 x <2 x float>] %2, 0
  %6 = extractvalue [5 x <2 x float>] %2, 1
  %7 = extractvalue [5 x <2 x float>] %2, 2
  %8 = extractvalue [5 x <2 x float>] %2, 3
  %9 = extractvalue [5 x <2 x float>] %2, 4
  %10 = bitcast ptr %0 to ptr
  store ptr addrspace(1) %4, ptr %10, align 8
  %11 = getelementptr inbounds i8, ptr %0, i64 8
  %12 = bitcast ptr %11 to ptr
  store <2 x float> %5, ptr %12, align 8
  %13 = getelementptr inbounds i8, ptr %0, i64 16
  %14 = bitcast ptr %13 to ptr
  store <2 x float> %6, ptr %14, align 8
  %15 = getelementptr inbounds i8, ptr %0, i64 24
  %16 = bitcast ptr %15 to ptr
  store <2 x float> %7, ptr %16, align 8
  %17 = getelementptr inbounds i8, ptr %0, i64 32
  %18 = bitcast ptr %17 to ptr
  store <2 x float> %8, ptr %18, align 8
  %19 = getelementptr inbounds i8, ptr %0, i64 40
  %20 = bitcast ptr %19 to ptr
  store <2 x float> %9, ptr %20, align 8
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal ptr addrspace(1) @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8, !tbaa !63
  ret ptr addrspace(1) %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load ptr addrspace(1), ptr addrspace(2) %4, align 8, !tbaa !63
  store ptr addrspace(1) %5, ptr %3, align 8, !tbaa !63
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_(ptr noundef %0, ptr addrspace(1) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store ptr addrspace(1) %1, ptr %3, align 8, !tbaa !63
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal float @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load float, ptr %2, align 4, !tbaa !57
  ret float %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load float, ptr addrspace(2) %4, align 4, !tbaa !57
  store float %5, ptr %3, align 4, !tbaa !57
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf(ptr noundef %0, float noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store float %1, ptr %3, align 4, !tbaa !57
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal i32 @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load i32, ptr %2, align 4, !tbaa !65
  ret i32 %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load i32, ptr addrspace(2) %4, align 4, !tbaa !65
  store i32 %5, ptr %3, align 4, !tbaa !65
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi(ptr noundef %0, i32 noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store i32 %1, ptr %3, align 4, !tbaa !65
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x half> @specularEdgeHightlightBoxSearch(<2 x float> noundef %0, %"struct.metal::texture2d" %1, [5 x <2 x float>] %2, float noundef %3, float noundef %4, float noundef %5, ptr addrspace(1) noundef readonly captures(none) %6, i32 noundef %7) local_unnamed_addr #2 {
  %9 = extractvalue %"struct.metal::texture2d" %1, 0
  %10 = extractvalue [5 x <2 x float>] %2, 0
  %11 = extractvalue [5 x <2 x float>] %2, 1
  %12 = extractvalue [5 x <2 x float>] %2, 2
  %13 = extractvalue [5 x <2 x float>] %2, 3
  %14 = extractvalue [5 x <2 x float>] %2, 4
  %15 = shufflevector <2 x float> %0, <2 x float> poison, <2 x i32> zeroinitializer
  %16 = shufflevector <2 x float> %0, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %17 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %16, <2 x float> %11, <2 x float> %12) #7
  %18 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %15, <2 x float> %10, <2 x float> %17) #7
  %19 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %18, <2 x float> %13, <2 x float> %14) #7
  %20 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %9, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %21 = extractvalue { <4 x half>, i8 } %20, 0
  %22 = extractelement <4 x half> %21, i64 3
  %23 = fpext half %22 to float
  %24 = fcmp fast ugt float %23, 0x3E80000000000000
  br i1 %24, label %25, label %129

25:                                               ; preds = %8
  %26 = tail call fastcc %struct.InterceptResult @_Z25interceptsOutsideForBevelDv2_fN7SwiftUI5LayerEf(<2 x float> noundef %0, %"struct.metal::texture2d" %1, [5 x <2 x float>] %2, float noundef %3) #9
  %27 = extractvalue %struct.InterceptResult %26, 0
  %28 = extractvalue %struct.InterceptResult %26, 1
  %29 = and i8 %27, 1
  %30 = icmp eq i8 %29, 0
  br i1 %30, label %129, label %31

31:                                               ; preds = %25
  %32 = fneg fast float %4
  %33 = fcmp fast ult float %4, 0.000000e+00
  br i1 %33, label %44, label %34

34:                                               ; preds = %31
  %35 = fmul fast float %4, %4
  %36 = extractelement <2 x float> %0, i64 0
  %37 = extractelement <2 x float> %0, i64 1
  br label %38

38:                                               ; preds = %67, %34
  %39 = phi <2 x float> [ zeroinitializer, %34 ], [ %92, %67 ]
  %40 = phi float [ 0.000000e+00, %34 ], [ %91, %67 ]
  %41 = phi float [ %32, %34 ], [ %68, %67 ]
  %42 = fmul fast float %41, %41
  %43 = fadd fast float %41, %37
  br label %70

44:                                               ; preds = %67, %31
  %45 = phi float [ 0.000000e+00, %31 ], [ %91, %67 ]
  %46 = phi <2 x float> [ zeroinitializer, %31 ], [ %92, %67 ]
  %47 = icmp sgt i32 %7, 0
  br i1 %47, label %48, label %95

48:                                               ; preds = %44
  %49 = insertelement <2 x float> poison, float %45, i64 0
  %50 = shufflevector <2 x float> %49, <2 x float> poison, <2 x i32> zeroinitializer
  %51 = fdiv fast <2 x float> %46, %50
  %52 = tail call fast float @air.dot.v2f32(<2 x float> %51, <2 x float> %51) #7
  %53 = tail call fast float @air.fast_rsqrt.f32(float %52) #7
  %54 = insertelement <2 x float> poison, float %53, i64 0
  %55 = shufflevector <2 x float> %54, <2 x float> poison, <2 x i32> zeroinitializer
  %56 = fmul fast <2 x float> %55, %51
  %57 = shufflevector <2 x float> %56, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %58 = insertelement <3 x float> %57, float 1.000000e+00, i64 2
  %59 = fmul fast float %5, %3
  %60 = tail call fast float @air.dot.v2f32(<2 x float> %28, <2 x float> %28) #7
  %61 = tail call fast float @air.fast_sqrt.f32(float %60) #7
  %62 = fsub fast float %3, %61
  %63 = fdiv fast float %62, %59
  %64 = tail call fast float @air.fast_fmin.f32(float %63, float 1.000000e+00) #7
  %65 = fmul fast float %64, 0x3FC99999A0000000
  %66 = fptrunc float %65 to half
  br label %98

67:                                               ; preds = %90
  %68 = fadd fast float %41, 1.000000e+00
  %69 = fcmp fast ugt float %68, %4
  br i1 %69, label %44, label %38, !llvm.loop !67

70:                                               ; preds = %90, %38
  %71 = phi <2 x float> [ %39, %38 ], [ %92, %90 ]
  %72 = phi float [ %40, %38 ], [ %91, %90 ]
  %73 = phi float [ %32, %38 ], [ %93, %90 ]
  %74 = fmul fast float %73, %73
  %75 = fadd fast float %74, %42
  %76 = fcmp fast ogt float %75, %35
  br i1 %76, label %90, label %77

77:                                               ; preds = %70
  %78 = fadd fast float %73, %36
  %79 = insertelement <2 x float> undef, float %78, i64 0
  %80 = insertelement <2 x float> %79, float %43, i64 1
  %81 = tail call fastcc %struct.InterceptResult @_Z25interceptsOutsideForBevelDv2_fN7SwiftUI5LayerEf(<2 x float> noundef %80, %"struct.metal::texture2d" %1, [5 x <2 x float>] %2, float noundef %3) #9
  %82 = extractvalue %struct.InterceptResult %81, 0
  %83 = and i8 %82, 1
  %84 = icmp eq i8 %83, 0
  %85 = extractvalue %struct.InterceptResult %81, 1
  %86 = fadd fast <2 x float> %85, %71
  %87 = fadd fast float %72, 1.000000e+00
  %88 = select i1 %84, float %72, float %87
  %89 = select i1 %84, <2 x float> %71, <2 x float> %86
  br label %90

90:                                               ; preds = %77, %70
  %91 = phi float [ %72, %70 ], [ %88, %77 ]
  %92 = phi <2 x float> [ %71, %70 ], [ %89, %77 ]
  %93 = fadd fast float %73, 1.000000e+00
  %94 = fcmp fast ugt float %93, %4
  br i1 %94, label %67, label %70, !llvm.loop !69

95:                                               ; preds = %98, %44
  %96 = phi <4 x half> [ zeroinitializer, %44 ], [ %126, %98 ]
  %97 = tail call fast <4 x half> @air.saturate.v4f16(<4 x half> %96) #7
  br label %129

98:                                               ; preds = %98, %48
  %99 = phi <4 x half> [ zeroinitializer, %48 ], [ %126, %98 ]
  %100 = phi i32 [ 0, %48 ], [ %127, %98 ]
  %101 = zext i32 %100 to i64
  %102 = getelementptr inbounds float, ptr addrspace(1) %6, i64 %101
  %103 = load float, ptr addrspace(1) %102, align 4, !tbaa !57
  %104 = or i32 %100, 1
  %105 = zext i32 %104 to i64
  %106 = getelementptr inbounds float, ptr addrspace(1) %6, i64 %105
  %107 = load float, ptr addrspace(1) %106, align 4, !tbaa !57
  %108 = fmul fast float %103, -1.000000e+01
  %109 = fmul fast float %107, 1.000000e+01
  %110 = insertelement <3 x float> <float poison, float poison, float 1.000000e+00>, float %108, i64 0
  %111 = insertelement <3 x float> %110, float %109, i64 1
  %112 = tail call fast float @air.dot.v3f32(<3 x float> %111, <3 x float> %111) #7
  %113 = tail call fast float @air.fast_rsqrt.f32(float %112) #7
  %114 = insertelement <3 x float> poison, float %113, i64 0
  %115 = shufflevector <3 x float> %114, <3 x float> poison, <3 x i32> zeroinitializer
  %116 = fmul fast <3 x float> %115, %111
  %117 = tail call fast float @air.dot.v3f32(<3 x float> %58, <3 x float> %116) #7
  %118 = fmul fast float %117, 2.500000e-01
  %119 = fadd fast float %118, 0xBFB99999A0000000
  %120 = fmul fast float %119, %64
  %121 = fptrunc float %120 to half
  %122 = insertelement <4 x half> undef, half %121, i64 0
  %123 = insertelement <4 x half> %122, half %121, i64 1
  %124 = insertelement <4 x half> %123, half %121, i64 2
  %125 = insertelement <4 x half> %124, half %66, i64 3
  %126 = fadd fast <4 x half> %125, %99
  %127 = add nuw nsw i32 %100, 2
  %128 = icmp slt i32 %127, %7
  br i1 %128, label %98, label %95, !llvm.loop !70

129:                                              ; preds = %95, %25, %8
  %130 = phi <4 x half> [ zeroinitializer, %8 ], [ %97, %95 ], [ zeroinitializer, %25 ]
  ret <4 x half> %130
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_rsqrt.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.saturate.v4f16(<4 x half>) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define internal fastcc %struct.InterceptResult @_Z25interceptsOutsideForBevelDv2_fN7SwiftUI5LayerEf(<2 x float> noundef %0, %"struct.metal::texture2d" %1, [5 x <2 x float>] %2, float noundef %3) unnamed_addr #4 {
  %5 = fcmp fast ult float %3, 0.000000e+00
  br i1 %5, label %68, label %6

6:                                                ; preds = %4
  %7 = extractvalue %"struct.metal::texture2d" %1, 0
  %8 = extractvalue [5 x <2 x float>] %2, 0
  %9 = extractvalue [5 x <2 x float>] %2, 1
  %10 = extractvalue [5 x <2 x float>] %2, 2
  %11 = extractvalue [5 x <2 x float>] %2, 3
  %12 = extractvalue [5 x <2 x float>] %2, 4
  br label %17

13:                                               ; preds = %63
  %14 = add nuw nsw i32 %19, 1
  %15 = tail call fast float @air.convert.f.f32.s.i32(i32 %14) #7
  %16 = fcmp fast ugt float %15, %3
  br i1 %16, label %68, label %17, !llvm.loop !71

17:                                               ; preds = %13, %6
  %18 = phi float [ 0.000000e+00, %6 ], [ %15, %13 ]
  %19 = phi i32 [ 0, %6 ], [ %14, %13 ]
  %20 = fneg fast float %18
  %21 = fcmp fast ult float %18, 0.000000e+00
  br i1 %21, label %63, label %22

22:                                               ; preds = %27, %17
  %23 = phi i8 [ %60, %27 ], [ 0, %17 ]
  %24 = phi float [ %59, %27 ], [ %18, %17 ]
  %25 = phi <2 x float> [ %58, %27 ], [ zeroinitializer, %17 ]
  %26 = phi float [ %28, %27 ], [ %20, %17 ]
  br label %30

27:                                               ; preds = %57
  %28 = fadd fast float %26, 1.000000e+00
  %29 = fcmp fast ugt float %28, %18
  br i1 %29, label %63, label %22, !llvm.loop !72

30:                                               ; preds = %57, %22
  %31 = phi i8 [ %60, %57 ], [ %23, %22 ]
  %32 = phi float [ %59, %57 ], [ %24, %22 ]
  %33 = phi <2 x float> [ %58, %57 ], [ %25, %22 ]
  %34 = phi float [ %61, %57 ], [ %20, %22 ]
  %35 = insertelement <2 x float> undef, float %34, i64 0
  %36 = insertelement <2 x float> %35, float %26, i64 1
  %37 = tail call fast float @air.dot.v2f32(<2 x float> %36, <2 x float> %36) #7
  %38 = tail call fast float @air.fast_sqrt.f32(float %37) #7
  %39 = fcmp fast ogt float %38, %18
  br i1 %39, label %57, label %40

40:                                               ; preds = %30
  %41 = fadd fast <2 x float> %36, %0
  %42 = shufflevector <2 x float> %41, <2 x float> poison, <2 x i32> zeroinitializer
  %43 = shufflevector <2 x float> %41, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %44 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %43, <2 x float> %9, <2 x float> %10) #7
  %45 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %42, <2 x float> %8, <2 x float> %44) #7
  %46 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %45, <2 x float> %11, <2 x float> %12) #7
  %47 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %46, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %48 = extractvalue { <4 x half>, i8 } %47, 0
  %49 = extractelement <4 x half> %48, i64 3
  %50 = fpext half %49 to float
  %51 = fcmp fast ole float %50, 0x3E80000000000000
  %52 = fcmp fast olt float %38, %32
  %53 = select i1 %51, i1 %52, i1 false
  %54 = select i1 %53, <2 x float> %36, <2 x float> %33
  %55 = select i1 %53, float %38, float %32
  %56 = select i1 %53, i8 1, i8 %31
  br label %57

57:                                               ; preds = %40, %30
  %58 = phi <2 x float> [ %54, %40 ], [ %33, %30 ]
  %59 = phi float [ %55, %40 ], [ %32, %30 ]
  %60 = phi i8 [ %56, %40 ], [ %31, %30 ]
  %61 = fadd fast float %34, 1.000000e+00
  %62 = fcmp fast ugt float %61, %18
  br i1 %62, label %27, label %30, !llvm.loop !73

63:                                               ; preds = %27, %17
  %64 = phi <2 x float> [ zeroinitializer, %17 ], [ %58, %27 ]
  %65 = phi i8 [ 0, %17 ], [ %60, %27 ]
  %66 = and i8 %65, 1
  %67 = icmp eq i8 %66, 0
  br i1 %67, label %13, label %68

68:                                               ; preds = %63, %13, %4
  %69 = phi i8 [ 0, %4 ], [ 1, %63 ], [ 0, %13 ]
  %70 = phi <2 x float> [ undef, %4 ], [ %64, %63 ], [ %64, %13 ]
  %71 = insertvalue %struct.InterceptResult poison, i8 %69, 0
  %72 = insertvalue %struct.InterceptResult %71, <2 x float> %70, 1
  ret %struct.InterceptResult %72
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_clamp.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fma.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #3

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p2.i64(ptr noalias writeonly captures(none), ptr addrspace(2) noalias readonly captures(none), i64, i1 immarg) #6

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nounwind willreturn memory(none) }
attributes #8 = { convergent nounwind willreturn memory(argmem: read) }
attributes #9 = { convergent nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.visible = !{!15}
!air.sampler_states = !{!56}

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
!15 = !{ptr @specularEdgeHightlightBoxSearch, !16, !18, !27}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"p"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"tex"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"info"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"bevelWidth"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"softenRadius"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"bevelAlphaInnerProportion"}
!25 = !{i32 6, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"positions"}
!26 = !{i32 7, !"air.visible_input", !"air.arg_type_name", !"int", !"air.arg_name", !"count"}
!27 = !{!"air.stitching_info", !28, !31, !35, !43, !45, !46, !47, !53}
!28 = !{!"air.stitching_type", !29, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!29 = !{!"air.vector_type", i32 8, i32 8, null, !30, i32 4}
!30 = !{!"air.half_type", i32 2, i32 2, null}
!31 = !{!"air.stitching_argument", !32, !"p"}
!32 = !{!"air.stitching_type", !33, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!33 = !{!"air.vector_type", i32 8, i32 8, null, !34, i32 2}
!34 = !{!"air.float_type", i32 4, i32 4, null}
!35 = !{!"air.stitching_argument", !36, !"layer"}
!36 = !{!"air.stitching_type", !37, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!37 = !{!"air.struct_type", i32 48, i32 8, null, !"SwiftUI::Layer", !38}
!38 = !{!39, !41}
!39 = !{!"air.record_field", i32 0, i32 8, !40, !"tex", null}
!40 = !{!"air.texture_2d_type", i32 8, i32 8, null, !30, !"sample"}
!41 = !{!"air.record_field", i32 8, i32 8, !42, !"info", null}
!42 = !{!"air.array_type", i32 40, i32 8, null, !33, i32 5}
!43 = !{!"air.stitching_argument", !44, !"bevelWidth"}
!44 = !{!"air.stitching_type", !34, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!45 = !{!"air.stitching_argument", !44, !"softenRadius"}
!46 = !{!"air.stitching_argument", !44, !"bevelAlphaInnerProportion"}
!47 = !{!"air.stitching_argument", !48, !"positions"}
!48 = !{!"air.stitching_type", !49, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!49 = !{!"air.pointer_type", i32 8, i32 8, null, !50}
!50 = !{!"air.float_type", i32 4, i32 4, !51}
!51 = !{!52}
!52 = !{!"air.address_space", i32 1}
!53 = !{!"air.stitching_argument", !54, !"count"}
!54 = !{!"air.stitching_type", !55, ptr @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi, ptr @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!55 = !{!"air.int_type", i32 4, i32 4, null}
!56 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!57 = !{!58, !58, i64 0}
!58 = !{!"float", !59, i64 0}
!59 = !{!"omnipotent char", !60, i64 0}
!60 = !{!"Simple C++ TBAA"}
!61 = !{!62, !62, i64 0}
!62 = !{!"half", !59, i64 0}
!63 = !{!64, !64, i64 0}
!64 = !{!"any pointer", !59, i64 0}
!65 = !{!66, !66, i64 0}
!66 = !{!"int", !59, i64 0}
!67 = distinct !{!67, !68}
!68 = !{!"llvm.loop.mustprogress"}
!69 = distinct !{!69, !68}
!70 = distinct !{!70, !68}
!71 = distinct !{!71, !68}
!72 = distinct !{!72, !68}
!73 = distinct !{!73, !68}
