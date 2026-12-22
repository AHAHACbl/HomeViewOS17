source_filename = "render_intermediate_kernel"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_Shaders.metal, ptr null }]
@_ZL15useSuperEllipse = internal unnamed_addr addrspace(2) global i8 undef, align 1
@_Z15useSuperEllipse.MTL_FC_INIT_0_b = internal unnamed_addr addrspace(2) externally_initialized constant i8 undef, section "air.fc_initializer", align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write)
define internal void @_GLOBAL__sub_I_Shaders.metal() #0 section "air.static_init" {
  %1 = load i8, ptr addrspace(2) @_Z15useSuperEllipse.MTL_FC_INIT_0_b, align 1, !tbaa !25, !range !29
  store i8 %1, ptr addrspace(2) @_ZL15useSuperEllipse, align 1, !tbaa !25
  ret void
}

; Function Attrs: mustprogress nounwind willreturn
define void @render_intermediate_kernel(<2 x i32> noundef %0, <2 x i32> noundef %1, ptr addrspace(2) noundef readnone align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %2, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %3, ptr addrspace(1) readnone captures(none) %4, ptr addrspace(1) %5) local_unnamed_addr #1 {
  %7 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %5, i32 0) #5, !alias.scope !30, !noalias !33
  %8 = insertelement <2 x i32> undef, i32 %7, i64 0
  %9 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %5, i32 0) #5, !alias.scope !30, !noalias !33
  %10 = insertelement <2 x i32> %8, i32 %9, i64 1
  %11 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %0) #6
  %12 = fadd fast <2 x float> %11, splat (float 5.000000e-01)
  %13 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %10) #6
  %14 = load i8, ptr addrspace(2) @_ZL15useSuperEllipse, align 1, !tbaa !25, !range !29
  %15 = icmp eq i8 %14, 0
  %16 = fmul fast <2 x float> %12, splat (float 2.000000e+00)
  %17 = fdiv fast <2 x float> %16, %13
  %18 = fadd fast <2 x float> %17, splat (float -1.000000e+00)
  br i1 %15, label %38, label %19

19:                                               ; preds = %6
  %20 = extractelement <2 x float> %18, i64 0
  %21 = tail call fast float @air.fast_fabs.f32(float %20) #6
  %22 = tail call fast float @air.fast_pow.f32(float %21, float 4.000000e+00) #6
  %23 = extractelement <2 x float> %18, i64 1
  %24 = tail call fast float @air.fast_fabs.f32(float %23) #6
  %25 = tail call fast float @air.fast_pow.f32(float %24, float 4.000000e+00) #6
  %26 = fadd fast float %25, %22
  %27 = tail call fast float @air.fast_sqrt.f32(float %26) #6
  %28 = load float, ptr addrspace(2) %3, align 4, !tbaa !35, !alias.scope !33, !noalias !30
  %29 = fsub fast float %27, %28
  %30 = tail call fast float @air.fast_fmax.f32(float %29, float 0.000000e+00) #6
  %31 = tail call fast float @air.fast_pow.f32(float %30, float 4.000000e+00) #6
  %32 = fmul fast float %31, -5.000000e+00
  %33 = tail call fast float @air.fast_exp.f32(float %32) #6
  %34 = fsub fast float 1.000000e+00, %33
  %35 = fptrunc float %34 to half
  %36 = insertelement <4 x half> poison, half %35, i64 0
  %37 = shufflevector <4 x half> %36, <4 x half> poison, <4 x i32> zeroinitializer
  br label %51

38:                                               ; preds = %6
  %39 = tail call fast <2 x float> @air.fast_fabs.v2f32(<2 x float> %18) #6
  %40 = load float, ptr addrspace(2) %3, align 4, !tbaa !35, !alias.scope !33, !noalias !30
  %41 = insertelement <2 x float> poison, float %40, i64 0
  %42 = shufflevector <2 x float> %41, <2 x float> poison, <2 x i32> zeroinitializer
  %43 = fsub fast <2 x float> %39, %42
  %44 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> %43, <2 x float> zeroinitializer) #6
  %45 = tail call fast <2 x float> @air.fast_pow.v2f32(<2 x float> %44, <2 x float> splat (float 2.000000e+00)) #6
  %46 = tail call fast float @air.dot.v2f32(<2 x float> %45, <2 x float> %45) #6
  %47 = tail call fast float @air.fast_pow.f32(float %46, float 4.000000e+00) #6
  %48 = fptrunc float %47 to half
  %49 = insertelement <4 x half> poison, half %48, i64 0
  %50 = shufflevector <4 x half> %49, <4 x half> poison, <4 x i32> zeroinitializer
  br label %51

51:                                               ; preds = %38, %19
  %52 = phi <4 x half> [ %37, %19 ], [ %50, %38 ]
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %5, <2 x i32> %0, <4 x half> %52, i32 0, i32 2) #7, !alias.scope !30, !noalias !33
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_pow.f32(float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_pow.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fmax.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fabs.v2f32(<2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_exp.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.function_constants = !{!24}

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
!15 = !{ptr @render_intermediate_kernel, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23}
!18 = !{i32 0, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"thread_id"}
!19 = !{i32 1, !"air.threads_per_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"thread_count", !"air.arg_unused"}
!20 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"time", !"air.arg_unused"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"radius"}
!22 = !{i32 4, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture3d<float, sample>", !"air.arg_name", !"noise_tex", !"air.arg_unused"}
!23 = !{i32 5, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"tex"}
!24 = !{ptr addrspace(2) @_Z15useSuperEllipse.MTL_FC_INIT_0_b, !"bool", !"useSuperEllipse", i32 0, i1 true}
!25 = !{!26, !26, i64 0}
!26 = !{!"bool", !27, i64 0}
!27 = !{!"omnipotent char", !28, i64 0}
!28 = !{!"Simple C++ TBAA"}
!29 = !{i8 0, i8 2}
!30 = !{!31}
!31 = distinct !{!31, !32, !"air-alias-scope-textures"}
!32 = distinct !{!32, !"air-alias-scopes(render_intermediate_kernel)"}
!33 = !{!34}
!34 = distinct !{!34, !32, !"air-alias-scope-arg(3)"}
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !27, i64 0}
