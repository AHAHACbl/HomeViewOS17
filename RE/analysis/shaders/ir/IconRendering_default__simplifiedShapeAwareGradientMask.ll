source_filename = "simplifiedShapeAwareGradientMask"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::texture2d.2.8" = type { ptr addrspace(1) }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601053184, i64 0], align 8
@llvm.compiler.used = appending global [20 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !48
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !48
  store <4 x half> %5, ptr %3, align 8, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !48
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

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
define internal %"struct.metal::texture2d.2.8" @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8
  %4 = insertvalue %"struct.metal::texture2d.2.8" poison, ptr addrspace(1) %3, 0
  ret %"struct.metal::texture2d.2.8" %4
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %4 = bitcast ptr %0 to ptr
  %5 = load i64, ptr addrspace(2) %3, align 8
  store i64 %5, ptr %4, align 8
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_(ptr noundef %0, ptr addrspace(1) %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store ptr addrspace(1) %1, ptr %3, align 8
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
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
define internal <4 x float> @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #2 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x float>, ptr %2, align 16, !tbaa !52
  ret <4 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x float>, ptr addrspace(2) %4, align 16, !tbaa !52
  store <4 x float> %5, ptr %3, align 16, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x float> noundef %1) #2 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x float> %1, ptr %3, align 16, !tbaa !52
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x half> @simplifiedShapeAwareGradientMask(<2 x float> noundef %0, float noundef %1, <2 x float> noundef %2, <2 x float> noundef %3, float noundef %4, float noundef %5, <4 x float> noundef %6, ptr addrspace(1) readonly captures(none) %7) local_unnamed_addr #3 {
  %9 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #6
  %10 = extractvalue { <4 x half>, i8 } %9, 0
  %11 = extractelement <4 x half> %10, i64 0
  %12 = fpext half %11 to float
  %13 = fsub fast float %5, %12
  %14 = fmul fast float %13, %4
  %15 = fptrunc float %14 to half
  %16 = fpext half %15 to float
  %17 = fdiv fast float %16, %1
  %18 = tail call fast float @air.fast_saturate.f32(float %17) #7
  %19 = fptrunc float %18 to half
  %20 = extractelement <2 x float> %0, i64 1
  %21 = extractelement <4 x float> %6, i64 1
  %22 = fsub fast float %20, %21
  %23 = extractelement <4 x float> %6, i64 3
  %24 = fdiv fast float %22, %23
  %25 = tail call fast float @air.fast_saturate.f32(float %24) #7
  %26 = fptrunc float %25 to half
  %27 = extractelement <2 x float> %2, i64 1
  %28 = fptrunc float %27 to half
  %29 = extractelement <2 x float> %2, i64 0
  %30 = fptrunc float %29 to half
  %31 = tail call fast half @air.mix.f16(half %28, half %30, half %26) #7
  %32 = extractelement <2 x float> %3, i64 1
  %33 = fptrunc float %32 to half
  %34 = extractelement <2 x float> %3, i64 0
  %35 = fptrunc float %34 to half
  %36 = tail call fast half @air.mix.f16(half %33, half %35, half %26) #7
  %37 = tail call fast half @air.mix.f16(half %36, half %31, half %19) #7
  %38 = tail call fast half @air.clamp.f16(half %37, half 0xH0000, half 0xH3C00) #7
  %39 = fmul fast half %38, %38
  %40 = fmul fast half %38, 0xH4000
  %41 = fsub fast half 0xH4200, %40
  %42 = fmul fast half %39, %41
  %43 = fadd fast half %15, 0xH3C00
  %44 = tail call fast half @air.saturate.f16(half %43) #7
  %45 = tail call fast half @air.mix.f16(half 0xH3C00, half %42, half %44) #7
  %46 = insertelement <4 x half> poison, half %45, i64 0
  %47 = shufflevector <4 x half> %46, <4 x half> poison, <4 x i32> zeroinitializer
  ret <4 x half> %47
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { convergent nounwind willreturn memory(argmem: read) }
attributes #7 = { nounwind willreturn memory(none) }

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
!15 = !{ptr @simplifiedShapeAwareGradientMask, !16, !18, !27}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"borderWidth"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"opacityBounds"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"contourOpacityBounds"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfScale"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfZero"}
!25 = !{i32 6, !"air.visible_input", !"air.arg_type_name", !"float4", !"air.arg_name", !"bounds"}
!26 = !{i32 7, !"air.visible_input", !"air.arg_type_name", !"__metal_texture_2d_t", !"air.arg_name", !"t"}
!27 = !{!"air.stitching_info", !28, !31, !35, !37, !38, !39, !40, !41, !44}
!28 = !{!"air.stitching_type", !29, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!29 = !{!"air.vector_type", i32 8, i32 8, null, !30, i32 4}
!30 = !{!"air.half_type", i32 2, i32 2, null}
!31 = !{!"air.stitching_argument", !32, !"position"}
!32 = !{!"air.stitching_type", !33, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!33 = !{!"air.vector_type", i32 8, i32 8, null, !34, i32 2}
!34 = !{!"air.float_type", i32 4, i32 4, null}
!35 = !{!"air.stitching_argument", !36, !"borderWidth"}
!36 = !{!"air.stitching_type", !34, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!37 = !{!"air.stitching_argument", !32, !"opacityBounds"}
!38 = !{!"air.stitching_argument", !32, !"contourOpacityBounds"}
!39 = !{!"air.stitching_argument", !36, !"sdfScale"}
!40 = !{!"air.stitching_argument", !36, !"sdfZero"}
!41 = !{!"air.stitching_argument", !42, !"bounds"}
!42 = !{!"air.stitching_type", !43, ptr @_ZN5metal22_stitching_traits_implIDv4_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!43 = !{!"air.vector_type", i32 16, i32 16, null, !34, i32 4}
!44 = !{!"air.stitching_argument", !45, !"texture"}
!45 = !{!"air.stitching_type", !46, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!46 = !{!"air.texture_2d_type", i32 8, i32 8, null, !30, !"sample"}
!47 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!48 = !{!49, !49, i64 0}
!49 = !{!"half", !50, i64 0}
!50 = !{!"omnipotent char", !51, i64 0}
!51 = !{!"Simple C++ TBAA"}
!52 = !{!53, !53, i64 0}
!53 = !{!"float", !50, i64 0}
