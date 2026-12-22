source_filename = "clampToEdges"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.RB::Layer" = type { %"struct.metal::texture2d.2.13", [5 x <2 x float>] }
%"struct.metal::texture2d.2.13" = type { ptr addrspace(1) }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8
@llvm.compiler.used = appending global [16 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !43
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !43
  store <4 x half> %5, ptr %3, align 8, !tbaa !43
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !43
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <2 x float> @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <2 x float>, ptr %2, align 8, !tbaa !47
  ret <2 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <2 x float>, ptr addrspace(2) %4, align 8, !tbaa !47
  store <2 x float> %5, ptr %3, align 8, !tbaa !47
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <2 x float> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <2 x float> %1, ptr %3, align 8, !tbaa !47
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x float> @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #2 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x float>, ptr %2, align 16, !tbaa !47
  ret <4 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x float>, ptr addrspace(2) %4, align 16, !tbaa !47
  store <4 x float> %5, ptr %3, align 16, !tbaa !47
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x float> noundef %1) #2 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x float> %1, ptr %3, align 16, !tbaa !47
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal %"struct.RB::Layer" @_ZN5metal22_stitching_traits_implIN2RB5LayerEE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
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
  %19 = insertvalue %"struct.RB::Layer" poison, ptr addrspace(1) %3, 0, 0
  %20 = insertvalue %"struct.RB::Layer" %19, <2 x float> %6, 1, 0
  %21 = insertvalue %"struct.RB::Layer" %20, <2 x float> %9, 1, 1
  %22 = insertvalue %"struct.RB::Layer" %21, <2 x float> %12, 1, 2
  %23 = insertvalue %"struct.RB::Layer" %22, <2 x float> %15, 1, 3
  %24 = insertvalue %"struct.RB::Layer" %23, <2 x float> %18, 1, 4
  ret %"struct.RB::Layer" %24
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIN2RB5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  tail call void @llvm.memcpy.p0.p2.i64(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr addrspace(2) noundef align 8 dereferenceable(48) %1, i64 48, i1 false)
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIN2RB5LayerEE18store_return_valueEPU9MTLthreadvS2_(ptr noundef %0, %"struct.metal::texture2d.2.13" %1, [5 x <2 x float>] %2) #1 align 2 {
  %4 = extractvalue %"struct.metal::texture2d.2.13" %1, 0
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
define internal void @_ZN5metal22_stitching_traits_implIN2RB5LayerEE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x half> @clampToEdges(<2 x float> noundef %0, %"struct.metal::texture2d.2.13" %1, [5 x <2 x float>] %2, <4 x float> noundef %3) local_unnamed_addr #3 {
  %5 = extractvalue %"struct.metal::texture2d.2.13" %1, 0
  %6 = extractvalue [5 x <2 x float>] %2, 0
  %7 = extractvalue [5 x <2 x float>] %2, 1
  %8 = extractvalue [5 x <2 x float>] %2, 2
  %9 = extractvalue [5 x <2 x float>] %2, 3
  %10 = extractvalue [5 x <2 x float>] %2, 4
  %11 = shufflevector <4 x float> %3, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %12 = shufflevector <4 x float> %3, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %13 = fadd fast <2 x float> %11, %12
  %14 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %0, <2 x float> %11, <2 x float> %13) #7
  %15 = shufflevector <2 x float> %14, <2 x float> poison, <2 x i32> zeroinitializer
  %16 = shufflevector <2 x float> %14, <2 x float> undef, <2 x i32> <i32 1, i32 1>
  %17 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %16, <2 x float> %7, <2 x float> %8) #7
  %18 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %15, <2 x float> %6, <2 x float> %17) #7
  %19 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %18, <2 x float> %9, <2 x float> %10) #7
  %20 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %5, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %21 = extractvalue { <4 x half>, i8 } %20, 0
  ret <4 x half> %21
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_clamp.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fma.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p2.i64(ptr noalias writeonly captures(none), ptr addrspace(2) noalias readonly captures(none), i64, i1 immarg) #6

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #6 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nounwind willreturn memory(none) }
attributes #8 = { convergent nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.visible = !{!15}
!air.sampler_states = !{!42}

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
!15 = !{ptr @clampToEdges, !16, !18, !23}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"tex"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"info"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"float4", !"air.arg_name", !"frame"}
!23 = !{!"air.stitching_info", !24, !27, !31, !39}
!24 = !{!"air.stitching_type", !25, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!25 = !{!"air.vector_type", i32 8, i32 8, null, !26, i32 4}
!26 = !{!"air.half_type", i32 2, i32 2, null}
!27 = !{!"air.stitching_argument", !28, !"position"}
!28 = !{!"air.stitching_type", !29, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!29 = !{!"air.vector_type", i32 8, i32 8, null, !30, i32 2}
!30 = !{!"air.float_type", i32 4, i32 4, null}
!31 = !{!"air.stitching_argument", !32, !"src"}
!32 = !{!"air.stitching_type", !33, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE18store_return_valueEPU9MTLthreadvS2_, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIN2RB5LayerEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!33 = !{!"air.struct_type", i32 48, i32 8, null, !"RB::Layer", !34}
!34 = !{!35, !37}
!35 = !{!"air.record_field", i32 0, i32 8, !36, !"tex", null}
!36 = !{!"air.texture_2d_type", i32 8, i32 8, null, !26, !"sample"}
!37 = !{!"air.record_field", i32 8, i32 8, !38, !"info", null}
!38 = !{!"air.array_type", i32 40, i32 8, null, !29, i32 5}
!39 = !{!"air.stitching_argument", !40, !"frame"}
!40 = !{!"air.stitching_type", !41, ptr @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!41 = !{!"air.vector_type", i32 16, i32 16, null, !30, i32 4}
!42 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!43 = !{!44, !44, i64 0}
!44 = !{!"half", !45, i64 0}
!45 = !{!"omnipotent char", !46, i64 0}
!46 = !{!"Simple C++ TBAA"}
!47 = !{!48, !48, i64 0}
!48 = !{!"float", !45, i64 0}
