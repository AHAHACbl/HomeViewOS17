source_filename = "glassMaterialSheenGradient"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@llvm.compiler.used = appending global [20 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi, ptr @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <2 x float> @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <2 x float>, ptr %2, align 8, !tbaa !52
  ret <2 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <2 x float>, ptr addrspace(2) %4, align 8, !tbaa !52
  store <2 x float> %5, ptr %3, align 8, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <2 x float> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <2 x float> %1, ptr %3, align 8, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !56
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !56
  store <4 x half> %5, ptr %3, align 8, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal ptr addrspace(1) @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8, !tbaa !58
  ret ptr addrspace(1) %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load ptr addrspace(1), ptr addrspace(2) %4, align 8, !tbaa !58
  store ptr addrspace(1) %5, ptr %3, align 8, !tbaa !58
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_(ptr noundef %0, ptr addrspace(1) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store ptr addrspace(1) %1, ptr %3, align 8, !tbaa !58
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal float @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load float, ptr %2, align 4, !tbaa !52
  ret float %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load float, ptr addrspace(2) %4, align 4, !tbaa !52
  store float %5, ptr %3, align 4, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf(ptr noundef %0, float noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store float %1, ptr %3, align 4, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal i32 @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load i32, ptr %2, align 4, !tbaa !60
  ret i32 %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load i32, ptr addrspace(2) %4, align 4, !tbaa !60
  store i32 %5, ptr %3, align 4, !tbaa !60
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi(ptr noundef %0, i32 noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store i32 %1, ptr %3, align 4, !tbaa !60
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(argmem: read)
define <4 x half> @glassMaterialSheenGradient(<2 x float> noundef %0, <4 x half> noundef %1, ptr addrspace(1) noundef readonly captures(none) %2, i32 noundef %3, float noundef %4, <2 x float> noundef %5, float noundef %6, float noundef %7, float noundef %8) local_unnamed_addr #2 {
  %10 = tail call i32 @air.convert.s.i32.f.f32(float %4) #4
  %11 = icmp sgt i32 %10, 0
  br i1 %11, label %12, label %20

12:                                               ; preds = %9
  %13 = fcmp fast ogt float %8, 5.000000e-01
  %14 = extractelement <2 x float> %5, i64 0
  %15 = fmul fast float %14, 5.000000e-01
  %16 = extractelement <2 x float> %5, i64 1
  %17 = fmul fast float %6, 0x3FD3333340000000
  %18 = fsub fast float 1.000000e+00, %17
  %19 = fcmp fast ogt float %7, 5.000000e-01
  br label %30

20:                                               ; preds = %138, %9
  %21 = phi <4 x half> [ zeroinitializer, %9 ], [ %144, %138 ]
  %22 = shufflevector <4 x half> %21, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %23 = extractelement <4 x half> %1, i64 3
  %24 = shufflevector <4 x half> %1, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %25 = fmul fast <3 x half> %22, %24
  %26 = shufflevector <3 x half> %25, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %27 = extractelement <4 x half> %21, i64 3
  %28 = fmul fast half %27, %23
  %29 = insertelement <4 x half> %26, half %28, i64 3
  ret <4 x half> %29

30:                                               ; preds = %138, %12
  %31 = phi <4 x half> [ zeroinitializer, %12 ], [ %144, %138 ]
  %32 = phi i32 [ 0, %12 ], [ %145, %138 ]
  %33 = shl nsw i32 %32, 2
  %34 = zext i32 %33 to i64
  %35 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %34
  %36 = load float, ptr addrspace(1) %35, align 4, !tbaa !52
  %37 = or i32 %33, 2
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %38
  %40 = load float, ptr addrspace(1) %39, align 4, !tbaa !52
  %41 = insertelement <2 x float> undef, float %40, i64 0
  %42 = or i32 %33, 3
  %43 = zext i32 %42 to i64
  %44 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %43
  %45 = load float, ptr addrspace(1) %44, align 4, !tbaa !52
  %46 = insertelement <2 x float> %41, float %45, i64 1
  %47 = add nuw nsw i32 %33, 4
  %48 = zext i32 %47 to i64
  %49 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %48
  %50 = load float, ptr addrspace(1) %49, align 4, !tbaa !52
  %51 = add nuw nsw i32 %33, 5
  %52 = zext i32 %51 to i64
  %53 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %52
  %54 = load float, ptr addrspace(1) %53, align 4, !tbaa !52
  br i1 %13, label %55, label %62

55:                                               ; preds = %30
  %56 = or i32 %33, 1
  %57 = zext i32 %56 to i64
  %58 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %57
  %59 = insertelement <2 x float> undef, float %36, i64 0
  %60 = load float, ptr addrspace(1) %58, align 4, !tbaa !52
  %61 = insertelement <2 x float> %59, float %60, i64 1
  br label %62

62:                                               ; preds = %55, %30
  %63 = phi <2 x float> [ %61, %55 ], [ %46, %30 ]
  %64 = fsub fast float %36, %15
  %65 = fdiv fast float %64, %14
  %66 = tail call fast float @air.fast_fabs.f32(float %65) #4
  %67 = fmul fast float %66, 2.000000e+00
  %68 = tail call fast float @air.fast_clamp.f32(float %67, float 0.000000e+00, float 1.000000e+00) #4
  %69 = fmul fast float %68, 2.000000e+00
  %70 = fsub fast float 3.000000e+00, %69
  %71 = tail call fast float @air.sign.f32(float %65) #4
  %72 = fmul fast float %68, %68
  %73 = fmul fast float %72, 0x3FEFAE1480000000
  %74 = fmul fast float %73, %71
  %75 = fmul fast float %74, %70
  %76 = tail call fast float @air.fast_asin.f32(float %75) #4
  %77 = fneg fast float %76
  %78 = tail call fast float @air.fast_sin.f32(float %77) #4
  %79 = tail call fast float @air.fast_fabs.f32(float %78) #4
  %80 = fmul fast float %79, 5.000000e-01
  %81 = fadd fast float %80, 1.000000e+00
  %82 = fmul fast float %81, %16
  %83 = fadd fast float %78, 5.000000e-01
  %84 = fmul fast float %83, %14
  %85 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %84, i64 0
  %86 = tail call fast float @air.fast_cos.f32(float %77) #4
  %87 = fmul fast float %86, %50
  %88 = insertelement <2 x float> undef, float %87, i64 0
  %89 = fmul fast float %78, %50
  %90 = insertelement <2 x float> %88, float %89, i64 1
  %91 = fadd fast <2 x float> %90, %85
  %92 = fneg fast float %50
  %93 = fmul fast float %86, %92
  %94 = insertelement <2 x float> undef, float %93, i64 0
  %95 = fmul fast float %78, %92
  %96 = insertelement <2 x float> %94, float %95, i64 1
  %97 = fadd fast <2 x float> %96, %85
  %98 = fsub fast <2 x float> %97, %91
  %99 = fsub fast <2 x float> %0, %91
  %100 = tail call fast float @air.dot.v2f32(<2 x float> %99, <2 x float> %98) #4
  %101 = tail call fast float @air.dot.v2f32(<2 x float> %98, <2 x float> %98) #4
  %102 = fdiv fast float %100, %101
  %103 = tail call fast float @air.fast_clamp.f32(float %102, float 0.000000e+00, float 1.000000e+00) #4
  %104 = insertelement <2 x float> poison, float %103, i64 0
  %105 = shufflevector <2 x float> %104, <2 x float> poison, <2 x i32> zeroinitializer
  %106 = fmul fast <2 x float> %105, %98
  %107 = fsub fast <2 x float> %99, %106
  %108 = tail call fast float @air.dot.v2f32(<2 x float> %107, <2 x float> %107) #4
  %109 = tail call fast float @air.fast_sqrt.f32(float %108) #4
  %110 = fdiv fast float %109, %82
  %111 = tail call fast float @air.fast_clamp.f32(float %110, float 0.000000e+00, float 1.000000e+00) #4
  %112 = fmul fast float %111, %111
  %113 = fmul fast float %111, 2.000000e+00
  %114 = fsub fast float 3.000000e+00, %113
  %115 = fmul fast float %112, %114
  %116 = fmul fast float %115, %18
  %117 = fsub fast float 1.000000e+00, %116
  %118 = fptrunc float %117 to half
  %119 = insertelement <4 x half> poison, half %118, i64 0
  %120 = shufflevector <4 x half> %119, <4 x half> poison, <4 x i32> zeroinitializer
  br i1 %19, label %121, label %138

121:                                              ; preds = %62
  %122 = fsub fast <2 x float> %0, %63
  %123 = tail call fast float @air.dot.v2f32(<2 x float> %122, <2 x float> %122) #4
  %124 = tail call fast float @air.fast_sqrt.f32(float %123) #4
  %125 = tail call fast float @air.fast_fabs.f32(float %124) #4
  %126 = fcmp fast olt float %125, 1.500000e+01
  %127 = select i1 %126, <4 x half> <half 0xH3C00, half 0xH0000, half 0xH0000, half 0xH3C00>, <4 x half> %120
  %128 = fsub fast <2 x float> %0, %46
  %129 = tail call fast float @air.dot.v2f32(<2 x float> %128, <2 x float> %128) #4
  %130 = tail call fast float @air.fast_sqrt.f32(float %129) #4
  %131 = tail call fast float @air.fast_fabs.f32(float %130) #4
  %132 = fcmp fast olt float %131, 1.500000e+01
  %133 = select i1 %132, <4 x half> <half 0xH0000, half 0xH3C00, half 0xH0000, half 0xH3C00>, <4 x half> %127
  %134 = fcmp fast olt float %115, 0x3FD6666660000000
  %135 = fcmp fast ogt float %115, 0x3FD3333340000000
  %136 = select i1 %134, i1 %135, i1 false
  %137 = select i1 %136, <4 x half> <half 0xH0000, half 0xH0000, half 0xH3C00, half 0xH3C00>, <4 x half> %133
  br label %138

138:                                              ; preds = %121, %62
  %139 = phi <4 x half> [ %137, %121 ], [ %120, %62 ]
  %140 = fptrunc float %54 to half
  %141 = insertelement <4 x half> poison, half %140, i64 0
  %142 = shufflevector <4 x half> %141, <4 x half> poison, <4 x i32> zeroinitializer
  %143 = fmul fast <4 x half> %139, %142
  %144 = fadd fast <4 x half> %143, %31
  %145 = add nuw nsw i32 %32, 1
  %146 = icmp eq i32 %145, %10
  br i1 %146, label %20, label %30, !llvm.loop !62
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_cos.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_asin.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.sign.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.convert.s.i32.f.f32(float) local_unnamed_addr #3

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.visible = !{!15}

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
!15 = !{ptr @glassMaterialSheenGradient, !16, !18, !28}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"ptr"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"int", !"air.arg_name", !"count"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sheenInstances"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"viewSize"}
!25 = !{i32 6, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"noUserTrackingProgress"}
!26 = !{i32 7, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"showDebug"}
!27 = !{i32 8, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"springEnabled"}
!28 = !{!"air.stitching_info", !29, !32, !36, !37, !43, !46, !48, !49, !50, !51}
!29 = !{!"air.stitching_type", !30, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!30 = !{!"air.vector_type", i32 8, i32 8, null, !31, i32 4}
!31 = !{!"air.half_type", i32 2, i32 2, null}
!32 = !{!"air.stitching_argument", !33, !"position"}
!33 = !{!"air.stitching_type", !34, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!34 = !{!"air.vector_type", i32 8, i32 8, null, !35, i32 2}
!35 = !{!"air.float_type", i32 4, i32 4, null}
!36 = !{!"air.stitching_argument", !29, !"color"}
!37 = !{!"air.stitching_argument", !38, !"ptr"}
!38 = !{!"air.stitching_type", !39, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!39 = !{!"air.pointer_type", i32 8, i32 8, null, !40}
!40 = !{!"air.float_type", i32 4, i32 4, !41}
!41 = !{!42}
!42 = !{!"air.address_space", i32 1}
!43 = !{!"air.stitching_argument", !44, !"count"}
!44 = !{!"air.stitching_type", !45, ptr @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi, ptr @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!45 = !{!"air.int_type", i32 4, i32 4, null}
!46 = !{!"air.stitching_argument", !47, !"sheenInstances"}
!47 = !{!"air.stitching_type", !35, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!48 = !{!"air.stitching_argument", !33, !"viewSize"}
!49 = !{!"air.stitching_argument", !47, !"noUserTrackingProgress"}
!50 = !{!"air.stitching_argument", !47, !"showDebug"}
!51 = !{!"air.stitching_argument", !47, !"springEnabled"}
!52 = !{!53, !53, i64 0}
!53 = !{!"float", !54, i64 0}
!54 = !{!"omnipotent char", !55, i64 0}
!55 = !{!"Simple C++ TBAA"}
!56 = !{!57, !57, i64 0}
!57 = !{!"half", !54, i64 0}
!58 = !{!59, !59, i64 0}
!59 = !{!"any pointer", !54, i64 0}
!60 = !{!61, !61, i64 0}
!61 = !{!"int", !54, i64 0}
!62 = distinct !{!62, !63}
!63 = !{!"llvm.loop.mustprogress"}
