source_filename = "glassMaterialEmboss"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.SwiftUI::Layer.2" = type { %"struct.metal::texture2d.1", [5 x <2 x float>] }
%"struct.metal::texture2d.1" = type { ptr addrspace(1) }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8
@llvm.compiler.used = appending global [20 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <2 x float> @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <2 x float>, ptr %2, align 8, !tbaa !48
  ret <2 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <2 x float>, ptr addrspace(2) %4, align 8, !tbaa !48
  store <2 x float> %5, ptr %3, align 8, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <2 x float> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <2 x float> %1, ptr %3, align 8, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !52
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !52
  store <4 x half> %5, ptr %3, align 8, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x float> @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #2 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x float>, ptr %2, align 16, !tbaa !48
  ret <4 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x float>, ptr addrspace(2) %4, align 16, !tbaa !48
  store <4 x float> %5, ptr %3, align 16, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x float> noundef %1) #2 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x float> %1, ptr %3, align 16, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal %"struct.SwiftUI::Layer.2" @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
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
  %19 = insertvalue %"struct.SwiftUI::Layer.2" poison, ptr addrspace(1) %3, 0, 0
  %20 = insertvalue %"struct.SwiftUI::Layer.2" %19, <2 x float> %6, 1, 0
  %21 = insertvalue %"struct.SwiftUI::Layer.2" %20, <2 x float> %9, 1, 1
  %22 = insertvalue %"struct.SwiftUI::Layer.2" %21, <2 x float> %12, 1, 2
  %23 = insertvalue %"struct.SwiftUI::Layer.2" %22, <2 x float> %15, 1, 3
  %24 = insertvalue %"struct.SwiftUI::Layer.2" %23, <2 x float> %18, 1, 4
  ret %"struct.SwiftUI::Layer.2" %24
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  tail call void @llvm.memcpy.p0.p2.i64(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr addrspace(2) noundef align 8 dereferenceable(48) %1, i64 48, i1 false)
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE18store_return_valueEPU9MTLthreadvS2_(ptr noundef %0, %"struct.metal::texture2d.1" %1, [5 x <2 x float>] %2) #1 align 2 {
  %4 = extractvalue %"struct.metal::texture2d.1" %1, 0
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
define internal float @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load float, ptr %2, align 4, !tbaa !48
  ret float %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load float, ptr addrspace(2) %4, align 4, !tbaa !48
  store float %5, ptr %3, align 4, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf(ptr noundef %0, float noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store float %1, ptr %3, align 4, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x half> @glassMaterialEmboss(<2 x float> noundef %0, %"struct.metal::texture2d.1" %1, [5 x <2 x float>] %2, float noundef %3, <4 x float> noundef %4, float noundef %5) local_unnamed_addr #3 {
  %7 = extractvalue %"struct.metal::texture2d.1" %1, 0
  %8 = extractvalue [5 x <2 x float>] %2, 0
  %9 = extractvalue [5 x <2 x float>] %2, 1
  %10 = extractvalue [5 x <2 x float>] %2, 2
  %11 = extractvalue [5 x <2 x float>] %2, 3
  %12 = extractvalue [5 x <2 x float>] %2, 4
  %13 = extractelement <4 x float> %4, i64 0
  %14 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %13, i64 0
  %15 = fadd fast <2 x float> %14, %0
  %16 = shufflevector <2 x float> %15, <2 x float> poison, <2 x i32> zeroinitializer
  %17 = shufflevector <2 x float> %15, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %18 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %17, <2 x float> %9, <2 x float> %10) #7
  %19 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %16, <2 x float> %8, <2 x float> %18) #7
  %20 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %19, <2 x float> %11, <2 x float> %12) #7
  %21 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %20, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %22 = extractvalue { <4 x half>, i8 } %21, 0
  %23 = extractelement <4 x half> %22, i64 3
  %24 = fsub fast half 0xH3C00, %23
  %25 = fpext half %24 to float
  %26 = extractelement <4 x float> %4, i64 2
  %27 = fmul fast float %26, %25
  %28 = fptrunc float %27 to half
  %29 = insertelement <4 x half> poison, half %28, i64 0
  %30 = fsub fast <2 x float> %0, %14
  %31 = shufflevector <2 x float> %30, <2 x float> poison, <2 x i32> zeroinitializer
  %32 = shufflevector <2 x float> %30, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %33 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %32, <2 x float> %9, <2 x float> %10) #7
  %34 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %31, <2 x float> %8, <2 x float> %33) #7
  %35 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %34, <2 x float> %11, <2 x float> %12) #7
  %36 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %35, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %37 = extractvalue { <4 x half>, i8 } %36, 0
  %38 = extractelement <4 x half> %37, i64 3
  %39 = fsub fast half 0xH3C00, %38
  %40 = fpext half %39 to float
  %41 = fmul fast float %26, %40
  %42 = fptrunc float %41 to half
  %43 = insertelement <4 x half> poison, half %42, i64 0
  %44 = extractelement <4 x float> %4, i64 1
  %45 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %44, i64 1
  %46 = fadd fast <2 x float> %45, %0
  %47 = shufflevector <2 x float> %46, <2 x float> poison, <2 x i32> zeroinitializer
  %48 = shufflevector <2 x float> %46, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %49 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %48, <2 x float> %9, <2 x float> %10) #7
  %50 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %47, <2 x float> %8, <2 x float> %49) #7
  %51 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %50, <2 x float> %11, <2 x float> %12) #7
  %52 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %51, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %53 = extractvalue { <4 x half>, i8 } %52, 0
  %54 = extractelement <4 x half> %53, i64 3
  %55 = fsub fast half 0xH3C00, %54
  %56 = fpext half %55 to float
  %57 = extractelement <4 x float> %4, i64 3
  %58 = fmul fast float %57, %56
  %59 = fptrunc float %58 to half
  %60 = insertelement <4 x half> poison, half %59, i64 0
  %61 = fsub fast <2 x float> %0, %45
  %62 = shufflevector <2 x float> %61, <2 x float> poison, <2 x i32> zeroinitializer
  %63 = shufflevector <2 x float> %61, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %64 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %63, <2 x float> %9, <2 x float> %10) #7
  %65 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %62, <2 x float> %8, <2 x float> %64) #7
  %66 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %65, <2 x float> %11, <2 x float> %12) #7
  %67 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %66, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %68 = extractvalue { <4 x half>, i8 } %67, 0
  %69 = extractelement <4 x half> %68, i64 3
  %70 = fsub fast half 0xH3C00, %69
  %71 = fpext half %70 to float
  %72 = fmul fast float %57, %71
  %73 = fptrunc float %72 to half
  %74 = insertelement <4 x half> poison, half %73, i64 0
  %75 = fadd fast <4 x half> %29, %60
  %76 = fadd fast <4 x half> %43, %74
  %77 = fsub fast <4 x half> %75, %76
  %78 = fptrunc float %3 to half
  %79 = insertelement <4 x half> poison, half %78, i64 0
  %80 = fmul fast <4 x half> %77, %79
  %81 = shufflevector <2 x float> %0, <2 x float> poison, <2 x i32> zeroinitializer
  %82 = shufflevector <2 x float> %0, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %83 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %82, <2 x float> %9, <2 x float> %10) #7
  %84 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %81, <2 x float> %8, <2 x float> %83) #7
  %85 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %84, <2 x float> %11, <2 x float> %12) #7
  %86 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %85, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %87 = extractvalue { <4 x half>, i8 } %86, 0
  %88 = extractelement <4 x half> %87, i64 3
  %89 = fptrunc float %5 to half
  %90 = fadd fast half %88, %89
  %91 = tail call fast half @air.fmin.f16(half %90, half 0xH3C00) #7
  %92 = shufflevector <4 x half> %80, <4 x half> poison, <3 x i32> zeroinitializer
  %93 = insertelement <3 x half> poison, half %91, i64 0
  %94 = shufflevector <3 x half> %93, <3 x half> poison, <3 x i32> zeroinitializer
  %95 = fmul fast <3 x half> %92, %94
  %96 = shufflevector <3 x half> %95, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %97 = insertelement <4 x half> %96, half 0xH3C00, i64 3
  ret <4 x half> %97
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmin.f16(half, half) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_clamp.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fma.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #4

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p2.i64(ptr noalias writeonly captures(none), ptr addrspace(2) noalias readonly captures(none), i64, i1 immarg) #6

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nounwind willreturn memory(none) }
attributes #8 = { convergent nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.visible = !{!15}
!air.sampler_states = !{!47}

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
!15 = !{ptr @glassMaterialEmboss, !16, !18, !25}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"tex"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"info"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"strength"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float4", !"air.arg_name", !"samplingVectors"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"dontMask"}
!25 = !{!"air.stitching_info", !26, !29, !33, !41, !43, !46}
!26 = !{!"air.stitching_type", !27, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!27 = !{!"air.vector_type", i32 8, i32 8, null, !28, i32 4}
!28 = !{!"air.half_type", i32 2, i32 2, null}
!29 = !{!"air.stitching_argument", !30, !"position"}
!30 = !{!"air.stitching_type", !31, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!31 = !{!"air.vector_type", i32 8, i32 8, null, !32, i32 2}
!32 = !{!"air.float_type", i32 4, i32 4, null}
!33 = !{!"air.stitching_argument", !34, !"layer"}
!34 = !{!"air.stitching_type", !35, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN7SwiftUI5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!35 = !{!"air.struct_type", i32 48, i32 8, null, !"SwiftUI::Layer", !36}
!36 = !{!37, !39}
!37 = !{!"air.record_field", i32 0, i32 8, !38, !"tex", null}
!38 = !{!"air.texture_2d_type", i32 8, i32 8, null, !28, !"sample"}
!39 = !{!"air.record_field", i32 8, i32 8, !40, !"info", null}
!40 = !{!"air.array_type", i32 40, i32 8, null, !31, i32 5}
!41 = !{!"air.stitching_argument", !42, !"strength"}
!42 = !{!"air.stitching_type", !32, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!43 = !{!"air.stitching_argument", !44, !"samplingVectors"}
!44 = !{!"air.stitching_type", !45, ptr @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!45 = !{!"air.vector_type", i32 16, i32 16, null, !32, i32 4}
!46 = !{!"air.stitching_argument", !42, !"dontMask"}
!47 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!48 = !{!49, !49, i64 0}
!49 = !{!"float", !50, i64 0}
!50 = !{!"omnipotent char", !51, i64 0}
!51 = !{!"Simple C++ TBAA"}
!52 = !{!53, !53, i64 0}
!53 = !{!"half", !50, i64 0}
