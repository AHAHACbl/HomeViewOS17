source_filename = "lookupNode"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.LookupArguments.21 = type { <2 x float>, <2 x float>, <2 x float> }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601017929, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define void @lookupNode(ptr addrspace(1) %0, ptr addrspace(1) readonly captures(none) %1, ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(24) "air-buffer-no-alias" %3, <2 x i32> noundef %4) local_unnamed_addr #0 {
  %6 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %4) #5
  %7 = fadd fast <2 x float> %6, splat (float 5.000000e-01)
  %8 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !25, !noalias !28
  %9 = tail call fast float @air.convert.f.f32.u.i32(i32 %8) #5
  %10 = insertelement <2 x float> undef, float %9, i64 0
  %11 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !25, !noalias !28
  %12 = tail call fast float @air.convert.f.f32.u.i32(i32 %11) #5
  %13 = insertelement <2 x float> %10, float %12, i64 1
  %14 = fdiv fast <2 x float> %7, %13
  %15 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %14, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %16 = extractvalue { <4 x float>, i8 } %15, 0
  %17 = getelementptr inbounds %struct.LookupArguments.21, ptr addrspace(2) %3, i64 0, i32 0
  %18 = load <2 x float>, ptr addrspace(2) %17, align 8, !alias.scope !28, !noalias !25
  %19 = shufflevector <2 x float> %18, <2 x float> undef, <4 x i32> zeroinitializer
  %20 = shufflevector <2 x float> %18, <2 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %21 = tail call fast <4 x float> @air.fast_clamp.v4f32(<4 x float> %16, <4 x float> %19, <4 x float> %20) #5
  %22 = fsub fast <4 x float> %21, %19
  %23 = fdiv fast <4 x float> %22, %20
  %24 = getelementptr inbounds %struct.LookupArguments.21, ptr addrspace(2) %3, i64 0, i32 1
  %25 = load <2 x float>, ptr addrspace(2) %24, align 8, !tbaa !30, !alias.scope !28, !noalias !25
  %26 = getelementptr inbounds %struct.LookupArguments.21, ptr addrspace(2) %3, i64 0, i32 2
  %27 = load <2 x float>, ptr addrspace(2) %26, align 8, !tbaa !30, !alias.scope !28, !noalias !25
  br label %28

28:                                               ; preds = %28, %5
  %29 = phi <4 x float> [ undef, %5 ], [ %38, %28 ]
  %30 = phi i32 [ 0, %5 ], [ %39, %28 ]
  %31 = extractelement <4 x float> %23, i32 %30
  %32 = insertelement <2 x float> poison, float %31, i64 0
  %33 = shufflevector <2 x float> %32, <2 x float> poison, <2 x i32> zeroinitializer
  %34 = tail call fast <2 x float> @air.mix.v2f32(<2 x float> %25, <2 x float> %27, <2 x float> %33) #5
  %35 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %34, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %36 = extractvalue { <4 x float>, i8 } %35, 0
  %37 = extractelement <4 x float> %36, i32 %30
  %38 = insertelement <4 x float> %29, float %37, i32 %30
  %39 = add nuw nsw i32 %30, 1
  %40 = icmp eq i32 %39, 4
  br i1 %40, label %41, label %28, !llvm.loop !33

41:                                               ; preds = %28
  tail call void @air.write_texture_2d.v4f32(ptr addrspace(1) captures(none) %0, <2 x i32> %4, <4 x float> %38, i32 0, i32 2) #8, !alias.scope !25, !noalias !28
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f32(ptr addrspace(1) captures(none), <2 x i32>, <4 x float>, i32, i32) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.mix.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.fast_clamp.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #3

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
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
!15 = !{ptr @lookupNode, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !23}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<float, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"source"}
!20 = !{i32 2, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"lookup"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 24, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !22, !"air.arg_type_size", i32 24, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"LookupArguments", !"air.arg_name", !"arguments"}
!22 = !{i32 0, i32 8, i32 0, !"float2", !"indexRange", i32 8, i32 8, i32 0, !"float2", !"darkUV", i32 16, i32 8, i32 0, !"float2", !"lightUV"}
!23 = !{i32 4, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!24 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!25 = !{!26}
!26 = distinct !{!26, !27, !"air-alias-scope-textures"}
!27 = distinct !{!27, !"air-alias-scopes(lookupNode)"}
!28 = !{!29}
!29 = distinct !{!29, !27, !"air-alias-scope-arg(3)"}
!30 = !{!31, !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = distinct !{!33, !34}
!34 = !{!"llvm.loop.mustprogress"}
