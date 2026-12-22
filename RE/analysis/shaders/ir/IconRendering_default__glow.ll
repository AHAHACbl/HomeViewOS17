source_filename = "glow"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::texture2d.2.25" = type { ptr addrspace(1) }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601053184, i64 0], align 8
@llvm.compiler.used = appending global [16 x ptr] [ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv], section "llvm.metadata"

; Function Attrs: alwaysinline mustprogress nounwind
define internal <4 x half> @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv(ptr noundef %0) #0 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load <4 x half>, ptr %2, align 8, !tbaa !44
  ret <4 x half> %3
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv(ptr noundef %0, ptr addrspace(2) noundef %1) #1 align 2 {
  %3 = bitcast ptr %0 to ptr
  %4 = bitcast ptr addrspace(2) %1 to ptr addrspace(2)
  %5 = load <4 x half>, ptr addrspace(2) %4, align 8, !tbaa !44
  store <4 x half> %5, ptr %3, align 8, !tbaa !44
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_(ptr noundef %0, <4 x half> noundef %1) #0 align 2 {
  %3 = bitcast ptr %0 to ptr
  store <4 x half> %1, ptr %3, align 8, !tbaa !44
  ret void
}

; Function Attrs: alwaysinline mustprogress nounwind
define internal void @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  ret void
}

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
define internal %"struct.metal::texture2d.2.25" @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv(ptr noundef %0) #1 align 2 {
  %2 = bitcast ptr %0 to ptr
  %3 = load ptr addrspace(1), ptr %2, align 8
  %4 = insertvalue %"struct.metal::texture2d.2.25" poison, ptr addrspace(1) %3, 0
  ret %"struct.metal::texture2d.2.25" %4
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

; Function Attrs: convergent mustprogress nounwind willreturn
define <4 x half> @glow(<2 x float> noundef %0, float noundef %1, float noundef %2, <4 x half> noundef %3, float noundef %4, float noundef %5, ptr addrspace(1) readonly captures(none) %6) local_unnamed_addr #2 {
  %8 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %6, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %0, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #6
  %9 = extractvalue { <4 x half>, i8 } %8, 0
  %10 = extractelement <4 x half> %9, i64 0
  %11 = fpext half %10 to float
  %12 = fsub fast float %11, %5
  %13 = fmul fast float %12, %4
  %14 = fptrunc float %13 to half
  %15 = fpext half %14 to float
  %16 = fdiv fast float %15, %1
  %17 = fptrunc float %16 to half
  %18 = fpext half %17 to float
  %19 = fmul fast float %18, %18
  %20 = fmul fast float %19, -5.000000e-01
  %21 = tail call fast float @air.fast_exp.f32(float %20) #7
  %22 = fptrunc float %21 to half
  %23 = fpext half %22 to float
  %24 = fsub fast float 1.000000e+00, %23
  %25 = fmul fast float %24, %2
  %26 = fadd fast float %25, 1.000000e+00
  %27 = fptrunc float %26 to half
  %28 = tail call fast half @air.fmax.f16(half %27, half 0xH1400) #7
  %29 = tail call fast half @air.fwidth.f16(half %17) #8
  %30 = tail call fast half @air.clamp.f16(half %29, half 0xH1400, half 0xH4000) #7
  %31 = fmul fast half %30, 0xH3AAA
  %32 = fdiv fast half %17, %31
  %33 = fadd fast half %32, 0xH3800
  %34 = tail call fast half @air.saturate.f16(half %33) #7
  %35 = fmul fast half %34, %22
  %36 = fdiv fast half %35, %28
  %37 = insertelement <4 x half> poison, half %36, i64 0
  %38 = shufflevector <4 x half> %37, <4 x half> poison, <4 x i32> zeroinitializer
  %39 = fmul fast <4 x half> %38, %3
  ret <4 x half> %39
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.clamp.f16(half, half, half) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nounwind willreturn
declare half @air.fwidth.f16(half) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_exp.f32(float) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

attributes #0 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { alwaysinline mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { convergent mustprogress nounwind willreturn }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { convergent nounwind willreturn memory(argmem: read) }
attributes #7 = { nounwind willreturn memory(none) }
attributes #8 = { convergent nounwind willreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.visible = !{!15}
!air.sampler_states = !{!43}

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
!15 = !{ptr @glow, !16, !18, !26}
!16 = !{!17}
!17 = !{!"air.visible_output", !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !25}
!19 = !{i32 0, !"air.visible_input", !"air.arg_type_name", !"float2", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"radius"}
!21 = !{i32 2, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"bias_amount"}
!22 = !{i32 3, !"air.visible_input", !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!23 = !{i32 4, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfScale"}
!24 = !{i32 5, !"air.visible_input", !"air.arg_type_name", !"float", !"air.arg_name", !"sdfZero"}
!25 = !{i32 6, !"air.visible_input", !"air.arg_type_name", !"__metal_texture_2d_t", !"air.arg_name", !"t"}
!26 = !{!"air.stitching_info", !27, !30, !34, !36, !37, !38, !39, !40}
!27 = !{!"air.stitching_type", !28, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv4_DhE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!28 = !{!"air.vector_type", i32 8, i32 8, null, !29, i32 4}
!29 = !{!"air.half_type", i32 2, i32 2, null}
!30 = !{!"air.stitching_argument", !31, !"position"}
!31 = !{!"air.stitching_type", !32, ptr @_ZN5metal22_stitching_traits_implIDv2_fE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE18store_return_valueEPU9MTLthreadvS1_, ptr @_ZN5metal22_stitching_traits_implIDv2_fE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIDv2_fE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!32 = !{!"air.vector_type", i32 8, i32 8, null, !33, i32 2}
!33 = !{!"air.float_type", i32 4, i32 4, null}
!34 = !{!"air.stitching_argument", !35, !"radius"}
!35 = !{!"air.stitching_type", !33, ptr @_ZN5metal22_stitching_traits_implIfE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE18store_return_valueEPU9MTLthreadvf, ptr @_ZN5metal22_stitching_traits_implIfE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implIfE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!36 = !{!"air.stitching_argument", !35, !"bias_amount"}
!37 = !{!"air.stitching_argument", !27, !"color"}
!38 = !{!"air.stitching_argument", !35, !"sdfScale"}
!39 = !{!"air.stitching_argument", !35, !"sdfZero"}
!40 = !{!"air.stitching_argument", !41, !"texture"}
!41 = !{!"air.stitching_type", !42, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE13load_argumentEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE18store_return_valueEPU9MTLthreadvS4_, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE7destroyEPU9MTLthreadv, ptr @_ZN5metal22_stitching_traits_implINS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEEE16copy_from_bufferEPU9MTLthreadvPU11MTLconstantKv}
!42 = !{!"air.texture_2d_type", i32 8, i32 8, null, !29, !"sample"}
!43 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!44 = !{!45, !45, i64 0}
!45 = !{!"half", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C++ TBAA"}
!48 = !{!49, !49, i64 0}
!49 = !{!"float", !46, i64 0}
