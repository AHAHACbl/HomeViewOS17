source_filename = "glassMaterialSheen"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@llvm.compiler.used = appending global [20 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi, ptr @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv], section "llvm.metadata"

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
define internal ptr addrspace(1) @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8, !tbaa !54
  ret ptr addrspace(1) %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load ptr addrspace(1), ptr addrspace(2) %4, align 8, !tbaa !54
  store ptr addrspace(1) %5, ptr %3, align 8, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_(ptr noundef %0, ptr addrspace(1) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store ptr addrspace(1) %1, ptr %3, align 8, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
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

; Function Attrs: alwaysinline mustprogress nounwind
define internal i32 @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load i32, ptr %2, align 4, !tbaa !56
  ret i32 %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load i32, ptr addrspace(2) %4, align 4, !tbaa !56
  store i32 %5, ptr %3, align 4, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi(ptr noundef %0, i32 noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store i32 %1, ptr %3, align 4, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(argmem: read)
define <4 x half> @glassMaterialSheen(<2 x float> noundef %0, <4 x half> noundef %1, ptr addrspace(1) noundef readonly captures(none) %2, i32 noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #2 {
  %8 = tail call i32 @air.convert.s.i32.f.f32(float %4) #4
  %9 = icmp sgt i32 %8, 0
  br i1 %9, label %10, label %13

10:                                               ; preds = %7
  %11 = fcmp fast ogt float %6, 5.000000e-01
  %12 = fcmp fast ogt float %5, 5.000000e-01
  br label %19

13:                                               ; preds = %76, %7
  %14 = phi <4 x half> [ zeroinitializer, %7 ], [ %82, %76 ]
  %15 = extractelement <4 x half> %14, i64 3
  %16 = extractelement <4 x half> %1, i64 3
  %17 = fmul fast half %15, %16
  %18 = insertelement <4 x half> %14, half %17, i64 3
  ret <4 x half> %18

19:                                               ; preds = %76, %10
  %20 = phi <4 x half> [ zeroinitializer, %10 ], [ %82, %76 ]
  %21 = phi i32 [ 0, %10 ], [ %83, %76 ]
  %22 = shl nsw i32 %21, 2
  %23 = or i32 %22, 2
  %24 = zext i32 %23 to i64
  %25 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %24
  %26 = load float, ptr addrspace(1) %25, align 4, !tbaa !48
  %27 = insertelement <2 x float> undef, float %26, i64 0
  %28 = or i32 %22, 3
  %29 = zext i32 %28 to i64
  %30 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %29
  %31 = load float, ptr addrspace(1) %30, align 4, !tbaa !48
  %32 = insertelement <2 x float> %27, float %31, i64 1
  %33 = add nuw nsw i32 %22, 4
  %34 = zext i32 %33 to i64
  %35 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %34
  %36 = load float, ptr addrspace(1) %35, align 4, !tbaa !48
  %37 = add nuw nsw i32 %22, 5
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %38
  %40 = load float, ptr addrspace(1) %39, align 4, !tbaa !48
  br i1 %11, label %41, label %51

41:                                               ; preds = %19
  %42 = or i32 %22, 1
  %43 = zext i32 %42 to i64
  %44 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %43
  %45 = zext i32 %22 to i64
  %46 = getelementptr inbounds float, ptr addrspace(1) %2, i64 %45
  %47 = load float, ptr addrspace(1) %46, align 4, !tbaa !48
  %48 = insertelement <2 x float> undef, float %47, i64 0
  %49 = load float, ptr addrspace(1) %44, align 4, !tbaa !48
  %50 = insertelement <2 x float> %48, float %49, i64 1
  br label %51

51:                                               ; preds = %41, %19
  %52 = phi <2 x float> [ %50, %41 ], [ %32, %19 ]
  %53 = fsub fast <2 x float> %0, %52
  %54 = tail call fast float @air.dot.v2f32(<2 x float> %53, <2 x float> %53) #4
  %55 = tail call fast float @air.fast_sqrt.f32(float %54) #4
  %56 = fdiv fast float %55, %36
  %57 = tail call fast float @air.fast_clamp.f32(float %56, float 0.000000e+00, float 1.000000e+00) #4
  %58 = fmul fast float %57, %57
  %59 = fmul fast float %57, 2.000000e+00
  %60 = fsub fast float 3.000000e+00, %59
  %61 = fmul fast float %58, %60
  %62 = fsub fast float 1.000000e+00, %61
  %63 = fptrunc float %62 to half
  %64 = insertelement <4 x half> poison, half %63, i64 0
  %65 = shufflevector <4 x half> %64, <4 x half> poison, <4 x i32> zeroinitializer
  br i1 %12, label %66, label %76

66:                                               ; preds = %51
  %67 = tail call fast float @air.fast_fabs.f32(float %55) #4
  %68 = fcmp fast olt float %67, 1.500000e+01
  %69 = select i1 %68, <4 x half> <half 0xH3C00, half 0xH0000, half 0xH0000, half 0xH3C00>, <4 x half> %65
  %70 = fsub fast <2 x float> %0, %32
  %71 = tail call fast float @air.dot.v2f32(<2 x float> %70, <2 x float> %70) #4
  %72 = tail call fast float @air.fast_sqrt.f32(float %71) #4
  %73 = tail call fast float @air.fast_fabs.f32(float %72) #4
  %74 = fcmp fast olt float %73, 1.500000e+01
  %75 = select i1 %74, <4 x half> <half 0xH0000, half 0xH3C00, half 0xH0000, half 0xH3C00>, <4 x half> %69
  br label %76

76:                                               ; preds = %66, %51
  %77 = phi <4 x half> [ %75, %66 ], [ %65, %51 ]
  %78 = fptrunc float %40 to half
  %79 = insertelement <4 x half> poison, half %78, i64 0
  %80 = shufflevector <4 x half> %79, <4 x half> poison, <4 x i32> zeroinitializer
  %81 = fmul fast <4 x half> %77, %80
  %82 = fadd fast <4 x half> %81, %20
  %83 = add nuw nsw i32 %21, 1
  %84 = icmp eq i32 %83, %8
  br i1 %84, label %13, label %19, !llvm.loop !58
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
!15 = !{ptr @glassMaterialSheen, !16, !18, !26}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"ptr"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"int", !"air.arg_name", !"count"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sheenInstances"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"showDebug"}
!25 = !{i32 6, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"springEnabled"}
!26 = !{!"air.stitching_info", !27, !30, !34, !35, !41, !44, !46, !47}
!27 = !{!"air.stitching_type", !28, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!28 = !{!"air.vector_type", i32 8, i32 8, null, !29, i32 4}
!29 = !{!"air.half_type", i32 2, i32 2, null}
!30 = !{!"air.stitching_argument", !31, !"position"}
!31 = !{!"air.stitching_type", !32, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!32 = !{!"air.vector_type", i32 8, i32 8, null, !33, i32 2}
!33 = !{!"air.float_type", i32 4, i32 4, null}
!34 = !{!"air.stitching_argument", !27, !"color"}
!35 = !{!"air.stitching_argument", !36, !"ptr"}
!36 = !{!"air.stitching_type", !37, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIPU9MTLdeviceKfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!37 = !{!"air.pointer_type", i32 8, i32 8, null, !38}
!38 = !{!"air.float_type", i32 4, i32 4, !39}
!39 = !{!40}
!40 = !{!"air.address_space", i32 1}
!41 = !{!"air.stitching_argument", !42, !"count"}
!42 = !{!"air.stitching_type", !43, ptr @_ZN5metal22_stitching_traits_implIiE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE18store_return_valueEPU9MTLthreadvi, ptr @_ZN5metal22_stitching_traits_implIiE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIiE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!43 = !{!"air.int_type", i32 4, i32 4, null}
!44 = !{!"air.stitching_argument", !45, !"sheenInstances"}
!45 = !{!"air.stitching_type", !33, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!46 = !{!"air.stitching_argument", !45, !"showDebug"}
!47 = !{!"air.stitching_argument", !45, !"springEnabled"}
!48 = !{!49, !49, i64 0}
!49 = !{!"float", !50, i64 0}
!50 = !{!"omnipotent char", !51, i64 0}
!51 = !{!"Simple C++ TBAA"}
!52 = !{!53, !53, i64 0}
!53 = !{!"half", !50, i64 0}
!54 = !{!55, !55, i64 0}
!55 = !{!"any pointer", !50, i64 0}
!56 = !{!57, !57, i64 0}
!57 = !{!"int", !50, i64 0}
!58 = distinct !{!58, !59}
!59 = !{!"llvm.loop.mustprogress"}
