source_filename = "clampedPlusL"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@llvm.compiler.used = appending global [4 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !27
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !27
  store <4 x half> %5, ptr %3, align 8, !tbaa !27
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !27
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
define <4 x half> @clampedPlusL(<4 x half> noundef %0, <4 x half> noundef %1) local_unnamed_addr #2 {
  %3 = fadd fast <4 x half> %1, %0
  %4 = shufflevector <4 x half> %3, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %5 = tail call fast <3 x half> @air.fmin.v3f16(<3 x half> splat (half 0xH3C00), <3 x half> %4) #4
  %6 = shufflevector <3 x half> %5, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %7 = extractelement <4 x half> %0, i64 3
  %8 = extractelement <4 x half> %1, i64 3
  %9 = fadd fast half %8, %7
  %10 = tail call fast half @air.saturate.f16(half %9) #4
  %11 = insertelement <4 x half> %6, half %10, i64 3
  %12 = tail call fast <4 x half> @air.fmax.v4f16(<4 x half> %1, <4 x half> %11) #4
  ret <4 x half> %12
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.fmax.v4f16(<4 x half>, <4 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fmin.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #3

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!15 = !{ptr @clampedPlusL, !16, !18, !21}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"half4", !"air.arg_name", !"source"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"half4", !"air.arg_name", !"dest"}
!21 = !{!"air.stitching_info", !22, !25, !26}
!22 = !{!"air.stitching_type", !23, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!23 = !{!"air.vector_type", i32 8, i32 8, null, !24, i32 4}
!24 = !{!"air.half_type", i32 2, i32 2, null}
!25 = !{!"air.stitching_argument", !22, !"source"}
!26 = !{!"air.stitching_argument", !22, !"dest"}
!27 = !{!28, !28, i64 0}
!28 = !{!"half", !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
