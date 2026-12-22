source_filename = "SiriBlur"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@__air_sampler_state.4 = internal addrspace(2) constant [2 x i64] [i64 34901797601036873, i64 0], align 8
@_ZL6weight = internal unnamed_addr addrspace(2) constant [3 x float] [float 0x3FCD0F38C0000000, float 0x3FD43CE300000000, float 0x3FB1FD3B80000000], align 4
@_ZL6offset = internal unnamed_addr addrspace(2) constant [3 x float] [float 0.000000e+00, float 0x3FF6276280000000, float 0x4009D89D80000000], align 4
@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent nounwind
define void @SiriBlur(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %2, ptr addrspace(2) noundef readonly align 1 captures(none) dereferenceable(1) "air-buffer-no-alias" %3, <2 x i32> noundef %4, <2 x i32> noundef %5) local_unnamed_addr #0 {
  %7 = load float, ptr addrspace(2) %2, align 4, !tbaa !25, !alias.scope !29, !noalias !32
  %8 = tail call fast float @air.fast_floor.f32(float %7) #5
  %9 = tail call i16 @air.convert.u.i16.f.f32(float %8) #5
  %10 = load i8, ptr addrspace(2) %3, align 1, !tbaa !35, !range !37, !alias.scope !38, !noalias !39
  %11 = icmp eq i8 %10, 0
  %12 = select fast i1 %11, <2 x float> <float 0.000000e+00, float 1.000000e+00>, <2 x float> <float 1.000000e+00, float 0.000000e+00>
  %13 = zext i16 %9 to i32
  %14 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 %13) #6, !alias.scope !40, !noalias !41
  %15 = tail call fast float @air.convert.f.f32.u.i32(i32 %14) #5
  %16 = insertelement <2 x float> undef, float %15, i64 0
  %17 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 %13) #6, !alias.scope !40, !noalias !41
  %18 = tail call fast float @air.convert.f.f32.u.i32(i32 %17) #5
  %19 = insertelement <2 x float> %16, float %18, i64 1
  %20 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %4) #5
  %21 = fadd fast <2 x float> %20, splat (float 5.000000e-01)
  %22 = fdiv fast <2 x float> %21, %19
  %23 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 true, float %7, float 0.000000e+00, i32 0) #7
  %24 = extractvalue { <4 x half>, i8 } %23, 0
  %25 = fmul fast <4 x half> %24, splat (half 0xH3344)
  br label %27

26:                                               ; preds = %27
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %1, <2 x i32> %4, <4 x half> %50, i32 %13, i32 2) #8, !alias.scope !40, !noalias !41
  ret void

27:                                               ; preds = %27, %6
  %28 = phi <4 x half> [ %25, %6 ], [ %50, %27 ]
  %29 = phi i32 [ 1, %6 ], [ %51, %27 ]
  %30 = zext i32 %29 to i64
  %31 = getelementptr inbounds [3 x float], ptr addrspace(2) @_ZL6offset, i64 0, i64 %30
  %32 = load float, ptr addrspace(2) %31, align 4, !tbaa !25
  %33 = insertelement <2 x float> poison, float %32, i64 0
  %34 = shufflevector <2 x float> %33, <2 x float> poison, <2 x i32> zeroinitializer
  %35 = fmul fast <2 x float> %34, %12
  %36 = fdiv fast <2 x float> %35, %19
  %37 = fadd fast <2 x float> %36, %22
  %38 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %37, i1 true, <2 x i32> zeroinitializer, i1 true, float %7, float 0.000000e+00, i32 0) #7
  %39 = extractvalue { <4 x half>, i8 } %38, 0
  %40 = getelementptr inbounds [3 x float], ptr addrspace(2) @_ZL6weight, i64 0, i64 %30
  %41 = load float, ptr addrspace(2) %40, align 4, !tbaa !25
  %42 = fptrunc float %41 to half
  %43 = insertelement <4 x half> poison, half %42, i64 0
  %44 = shufflevector <4 x half> %43, <4 x half> poison, <4 x i32> zeroinitializer
  %45 = fsub fast <2 x float> %22, %36
  %46 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) @__air_sampler_state.4, <2 x float> %45, i1 true, <2 x i32> zeroinitializer, i1 true, float %7, float 0.000000e+00, i32 0) #7
  %47 = extractvalue { <4 x half>, i8 } %46, 0
  %48 = fadd fast <4 x half> %47, %39
  %49 = fmul fast <4 x half> %48, %44
  %50 = fadd fast <4 x half> %49, %28
  %51 = add nuw nsw i32 %29, 1
  %52 = icmp eq i32 %51, 3
  br i1 %52, label %26, label %27, !llvm.loop !42
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i16 @air.convert.u.i16.f.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_floor.f32(float) local_unnamed_addr #3

attributes #0 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #2 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { nounwind willreturn memory(none) }
attributes #6 = { nounwind willreturn memory(argmem: read) }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.sampler_states = !{!24}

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
!15 = !{ptr @SiriBlur, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"inTexture"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"outTexture"}
!20 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"LOD"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 1, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"bool", !"air.arg_name", !"isHorizontal"}
!22 = !{i32 4, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!23 = !{i32 5, !"air.threads_per_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"totalThreads", !"air.arg_unused"}
!24 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.4}
!25 = !{!26, !26, i64 0}
!26 = !{!"float", !27, i64 0}
!27 = !{!"omnipotent char", !28, i64 0}
!28 = !{!"Simple C++ TBAA"}
!29 = !{!30}
!30 = distinct !{!30, !31, !"air-alias-scope-arg(2)"}
!31 = distinct !{!31, !"air-alias-scopes(SiriBlur)"}
!32 = !{!33, !34}
!33 = distinct !{!33, !31, !"air-alias-scope-textures"}
!34 = distinct !{!34, !31, !"air-alias-scope-arg(3)"}
!35 = !{!36, !36, i64 0}
!36 = !{!"bool", !27, i64 0}
!37 = !{i8 0, i8 2}
!38 = !{!34}
!39 = !{!33, !30}
!40 = !{!33}
!41 = !{!30, !34}
!42 = distinct !{!42, !43}
!43 = !{!"llvm.loop.mustprogress"}
