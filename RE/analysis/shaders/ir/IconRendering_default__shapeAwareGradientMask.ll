source_filename = "shapeAwareGradientMask"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::texture2d.2.3" = type { ptr addrspace(1) }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601053184, i64 0], align 8
@llvm.compiler.used = appending global [20 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv3_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv3_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv3_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv3_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !50
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !50
  store <4 x half> %5, ptr %3, align 8, !tbaa !50
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !50
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <2 x float> @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <2 x float>, ptr %2, align 8, !tbaa !54
  ret <2 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <2 x float>, ptr addrspace(2) %4, align 8, !tbaa !54
  store <2 x float> %5, ptr %3, align 8, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <2 x float> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <2 x float> %1, ptr %3, align 8, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal %"struct.metal::texture2d.2.3" @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8
  %4 = insertvalue %"struct.metal::texture2d.2.3" poison, ptr addrspace(1) %3, 0
  ret %"struct.metal::texture2d.2.3" %4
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
  %3 = load float, ptr %2, align 4, !tbaa !54
  ret float %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load float, ptr addrspace(2) %4, align 4, !tbaa !54
  store float %5, ptr %3, align 4, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf(ptr noundef %0, float noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store float %1, ptr %3, align 4, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal <3 x float> @_ZN5metal22_stitching_traits_implIDv3_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #2 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <3 x float>, ptr %2, align 16, !tbaa !54
  ret <3 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv3_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <3 x float>, ptr addrspace(2) %4, align 16, !tbaa !54
  store <3 x float> %5, ptr %3, align 16, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv3_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <3 x float> noundef %1) #2 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <3 x float> %1, ptr %3, align 16, !tbaa !54
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv3_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
define <4 x half> @shapeAwareGradientMask(<2 x float> noundef %0, float noundef %1, float noundef %2, <2 x float> noundef %3, float noundef %4, <3 x float> noundef %5, float noundef %6, float noundef %7, ptr addrspace(1) readonly captures(none) %8) local_unnamed_addr #3 {
  %10 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #6
  %11 = extractvalue { <4 x half>, i8 } %10, 0
  %12 = extractelement <4 x half> %11, i64 0
  %13 = fpext half %12 to float
  %14 = fsub fast float %7, %13
  %15 = fmul fast float %14, %6
  %16 = fptrunc float %15 to half
  %17 = fpext half %16 to float
  %18 = fdiv fast float %17, %1
  %19 = tail call fast float @air.fast_saturate.f32(float %18) #7
  %20 = fptrunc float %19 to half
  %21 = shufflevector <3 x float> %5, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %22 = fsub fast <2 x float> %3, %0
  %23 = tail call fast float @air.dot.v2f32(<2 x float> %21, <2 x float> %22) #7
  %24 = fdiv fast float %23, %4
  %25 = tail call fast float @air.fast_saturate.f32(float %24) #7
  %26 = fptrunc float %25 to half
  %27 = fsub fast half 0xH3C00, %26
  %28 = tail call fast half @air.mix.f16(half %27, half %26, half %20) #7
  %29 = fptrunc float %2 to half
  %30 = tail call fast half @air.mix.f16(half 0xH3C00, half %29, half %28) #7
  %31 = tail call fast half @air.clamp.f16(half %30, half 0xH0000, half 0xH3C00) #7
  %32 = fmul fast half %31, %31
  %33 = fmul fast half %31, 0xH4000
  %34 = fsub fast half 0xH4200, %33
  %35 = fmul fast half %32, %34
  %36 = insertelement <4 x half> poison, half %35, i64 0
  %37 = shufflevector <4 x half> %36, <4 x half> poison, <4 x i32> zeroinitializer
  ret <4 x half> %37
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!air.sampler_states = !{!49}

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
!15 = !{ptr @shapeAwareGradientMask, !16, !18, !28}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"borderWidth"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"minOpacity"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"opaqueEnd"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"length"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float3", !"air.arg_name", !"lightDirection"}
!25 = !{i32 6, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfScale"}
!26 = !{i32 7, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfZero"}
!27 = !{i32 8, !"air.visible_input", !"air.arg_type_name", !"__metal_texture_2d_t", !"air.arg_name", !"t"}
!28 = !{!"air.stitching_info", !29, !32, !36, !38, !39, !40, !41, !44, !45, !46}
!29 = !{!"air.stitching_type", !30, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!30 = !{!"air.vector_type", i32 8, i32 8, null, !31, i32 4}
!31 = !{!"air.half_type", i32 2, i32 2, null}
!32 = !{!"air.stitching_argument", !33, !"position"}
!33 = !{!"air.stitching_type", !34, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!34 = !{!"air.vector_type", i32 8, i32 8, null, !35, i32 2}
!35 = !{!"air.float_type", i32 4, i32 4, null}
!36 = !{!"air.stitching_argument", !37, !"borderWidth"}
!37 = !{!"air.stitching_type", !35, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!38 = !{!"air.stitching_argument", !37, !"minOpacity"}
!39 = !{!"air.stitching_argument", !33, !"opaqueEnd"}
!40 = !{!"air.stitching_argument", !37, !"length"}
!41 = !{!"air.stitching_argument", !42, !"lightDirection"}
!42 = !{!"air.stitching_type", !43, ptr @_ZN5metal22_stitching_traits_implIDv3_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv3_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv3_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv3_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!43 = !{!"air.vector_type", i32 16, i32 16, null, !35, i32 3}
!44 = !{!"air.stitching_argument", !37, !"sdfScale"}
!45 = !{!"air.stitching_argument", !37, !"sdfZero"}
!46 = !{!"air.stitching_argument", !47, !"texture"}
!47 = !{!"air.stitching_type", !48, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!48 = !{!"air.texture_2d_type", i32 8, i32 8, null, !31, !"sample"}
!49 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!50 = !{!51, !51, i64 0}
!51 = !{!"half", !52, i64 0}
!52 = !{!"omnipotent char", !53, i64 0}
!53 = !{!"Simple C++ TBAA"}
!54 = !{!55, !55, i64 0}
!55 = !{!"float", !52, i64 0}
