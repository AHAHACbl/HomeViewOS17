source_filename = "glassHighlight"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::texture2d.2" = type { ptr addrspace(1) }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601053184, i64 0], align 8
@llvm.compiler.used = appending global [16 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv], section "llvm.metadata"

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
define internal <2 x float> @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <2 x float>, ptr %2, align 8, !tbaa !56
  ret <2 x float> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <2 x float>, ptr addrspace(2) %4, align 8, !tbaa !56
  store <2 x float> %5, ptr %3, align 8, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <2 x float> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <2 x float> %1, ptr %3, align 8, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal %"struct.metal::texture2d.2" @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8
  %4 = insertvalue %"struct.metal::texture2d.2" poison, ptr addrspace(1) %3, 0
  ret %"struct.metal::texture2d.2" %4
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
  %3 = load float, ptr %2, align 4, !tbaa !56
  ret float %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load float, ptr addrspace(2) %4, align 4, !tbaa !56
  store float %5, ptr %3, align 4, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf(ptr noundef %0, float noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  store float %1, ptr %3, align 4, !tbaa !56
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

; Function Attrs: convergent mustprogress nounwind willreturn
define <4 x half> @glassHighlight(<2 x float> noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, <2 x float> noundef %6, <4 x half> noundef %7, float noundef %8, float noundef %9, ptr addrspace(1) readonly captures(none) %10) local_unnamed_addr #2 {
  %12 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #6
  %13 = extractvalue { <4 x half>, i8 } %12, 0
  %14 = extractelement <4 x half> %13, i64 0
  %15 = fpext half %14 to float
  %16 = fsub fast float %9, %15
  %17 = fmul fast float %16, %8
  %18 = fsub fast float %17, %2
  %19 = fptrunc float %18 to half
  %20 = shufflevector <4 x half> %13, <4 x half> poison, <2 x i32> <i32 1, i32 2>
  %21 = fmul fast <2 x half> %20, splat (half 0xH4000)
  %22 = fsub fast <2 x half> splat (half 0xH3C00), %21
  %23 = tail call fast fastcc <4 x half> @_Z15_glassHighlightDhDv2_DhffffDv2_fDv4_Dh(half noundef %19, <2 x half> noundef %22, float noundef %1, float noundef %3, float noundef %4, float noundef %5, <2 x float> noundef %6, <4 x half> noundef %7) #7
  ret <4 x half> %23
}

; Function Attrs: convergent mustprogress nounwind willreturn
define internal fastcc <4 x half> @_Z15_glassHighlightDhDv2_DhffffDv2_fDv4_Dh(half noundef %0, <2 x half> noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, <2 x float> noundef %6, <4 x half> noundef %7) unnamed_addr #2 {
  %9 = fpext half %0 to float
  %10 = fdiv fast float %9, %2
  %11 = tail call fast float @air.fast_saturate.f32(float %10) #8
  %12 = fptrunc float %11 to half
  %13 = tail call fast half @air.fwidth.f16(half %0) #9
  %14 = tail call fast half @air.clamp.f16(half %13, half 0xH1400, half 0xH4000) #8
  %15 = fmul fast half %14, 0xH3AAA
  %16 = fptrunc float %5 to half
  %17 = fptrunc float %2 to half
  %18 = fadd fast half %17, 0xHBC00
  %19 = fmul fast half %18, 0xH3800
  %20 = tail call fast half @air.clamp.f16(half %19, half 0xH0000, half 0xH3C00) #8
  %21 = fmul fast half %20, 0xH4000
  %22 = fsub fast half 0xH4200, %21
  %23 = fmul fast half %20, %20
  %24 = fmul fast half %23, %16
  %25 = fmul fast half %24, %22
  %26 = fsub fast half 0xH3C00, %12
  %27 = tail call fast half @air.mix.f16(half 0xH3C00, half %26, half %25) #8
  %28 = fsub fast float %2, %9
  %29 = fpext half %15 to float
  %30 = fdiv fast float %28, %29
  %31 = fadd fast float %30, 5.000000e-01
  %32 = tail call fast float @air.fast_saturate.f32(float %31) #8
  %33 = fptrunc float %32 to half
  %34 = fdiv fast half %0, %15
  %35 = fadd fast half %34, 0xH3800
  %36 = tail call fast half @air.saturate.f16(half %35) #8
  %37 = fmul fast half %36, %33
  %38 = fpext half %27 to float
  %39 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %6) #8
  %40 = tail call fast half @air.dot.v2f16(<2 x half> %39, <2 x half> %1) #8
  %41 = fpext half %40 to float
  %42 = fsub fast float %41, %3
  %43 = fptrunc float %3 to half
  %44 = fsub fast half 0xH3C00, %43
  %45 = tail call fast half @air.fmax.f16(half %44, half 0xH1400) #8
  %46 = fpext half %45 to float
  %47 = fdiv fast float %42, %46
  %48 = tail call fast float @air.fast_saturate.f32(float %47) #8
  %49 = fmul fast float %48, %38
  %50 = fptrunc float %49 to half
  %51 = fpext half %50 to float
  %52 = fsub fast float 1.000000e+00, %51
  %53 = fmul fast float %52, %4
  %54 = fadd fast float %53, 1.000000e+00
  %55 = fptrunc float %54 to half
  %56 = tail call fast half @air.fmax.f16(half %55, half 0xH1400) #8
  %57 = fmul fast half %37, %50
  %58 = fdiv fast half %57, %56
  %59 = insertelement <4 x half> poison, half %58, i64 0
  %60 = shufflevector <4 x half> %59, <4 x half> poison, <4 x i32> zeroinitializer
  %61 = fmul fast <4 x half> %60, %7
  ret <4 x half> %61
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_saturate.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.mix.f16(half, half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nounwind willreturn
declare half @air.fwidth.f16(half) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { convergent mustprogress nounwind willreturn }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { convergent nounwind willreturn memory(argmem: read) }
attributes #7 = { convergent nobuiltin nounwind "no-builtins" }
attributes #8 = { nounwind willreturn memory(none) }
attributes #9 = { convergent nounwind willreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.visible = !{!15}
!air.sampler_states = !{!51}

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
!15 = !{ptr @glassHighlight, !16, !18, !30}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"height"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"inset"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"spread"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"bias_amount"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"curvature"}
!25 = !{i32 6, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"light_dir"}
!26 = !{i32 7, !"air.visible_input", !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!27 = !{i32 8, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfScale"}
!28 = !{i32 9, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfZero"}
!29 = !{i32 10, !"air.visible_input", !"air.arg_type_name", !"__metal_texture_2d_t", !"air.arg_name", !"t"}
!30 = !{!"air.stitching_info", !31, !34, !38, !40, !41, !42, !43, !44, !45, !46, !47, !48}
!31 = !{!"air.stitching_type", !32, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!32 = !{!"air.vector_type", i32 8, i32 8, null, !33, i32 4}
!33 = !{!"air.half_type", i32 2, i32 2, null}
!34 = !{!"air.stitching_argument", !35, !"position"}
!35 = !{!"air.stitching_type", !36, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!36 = !{!"air.vector_type", i32 8, i32 8, null, !37, i32 2}
!37 = !{!"air.float_type", i32 4, i32 4, null}
!38 = !{!"air.stitching_argument", !39, !"height"}
!39 = !{!"air.stitching_type", !37, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!40 = !{!"air.stitching_argument", !39, !"inset"}
!41 = !{!"air.stitching_argument", !39, !"spread"}
!42 = !{!"air.stitching_argument", !39, !"bias_amount"}
!43 = !{!"air.stitching_argument", !39, !"curvature"}
!44 = !{!"air.stitching_argument", !35, !"light_dir"}
!45 = !{!"air.stitching_argument", !31, !"color"}
!46 = !{!"air.stitching_argument", !39, !"sdfScale"}
!47 = !{!"air.stitching_argument", !39, !"sdfZero"}
!48 = !{!"air.stitching_argument", !49, !"texture"}
!49 = !{!"air.stitching_type", !50, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!50 = !{!"air.texture_2d_type", i32 8, i32 8, null, !33, !"sample"}
!51 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!52 = !{!53, !53, i64 0}
!53 = !{!"half", !54, i64 0}
!54 = !{!"omnipotent char", !55, i64 0}
!55 = !{!"Simple C++ TBAA"}
!56 = !{!57, !57, i64 0}
!57 = !{!"float", !54, i64 0}
