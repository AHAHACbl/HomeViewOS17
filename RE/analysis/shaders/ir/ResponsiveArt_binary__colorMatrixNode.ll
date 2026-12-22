source_filename = "colorMatrixNode"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ColorMatrixNodeShaderArgument.42 = type { %"struct.metal::matrix.41", <4 x float> }
%"struct.metal::matrix.41" = type { [4 x <4 x float>] }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @colorMatrixNode(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %2, <2 x i32> noundef %3) local_unnamed_addr #0 {
  %5 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %3) #5
  %6 = fadd fast <2 x float> %5, splat (float 5.000000e-01)
  %7 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !24, !noalias !27
  %8 = tail call fast float @air.convert.f.f32.u.i32(i32 %7) #5
  %9 = insertelement <2 x float> undef, float %8, i64 0
  %10 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !24, !noalias !27
  %11 = tail call fast float @air.convert.f.f32.u.i32(i32 %10) #5
  %12 = insertelement <2 x float> %9, float %11, i64 1
  %13 = fdiv fast <2 x float> %6, %12
  %14 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %13, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %15 = extractvalue { <4 x half>, i8 } %14, 0
  %16 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.42, ptr addrspace(2) %2, i64 0, i32 0, i32 0, i64 0
  %17 = load <4 x float>, ptr addrspace(2) %16, align 16, !tbaa.struct !29, !alias.scope !27, !noalias !24
  %18 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.42, ptr addrspace(2) %2, i64 0, i32 0, i32 0, i64 1
  %19 = load <4 x float>, ptr addrspace(2) %18, align 16, !tbaa.struct !35, !alias.scope !27, !noalias !24
  %20 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.42, ptr addrspace(2) %2, i64 0, i32 0, i32 0, i64 2
  %21 = load <4 x float>, ptr addrspace(2) %20, align 16, !tbaa.struct !36, !alias.scope !27, !noalias !24
  %22 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.42, ptr addrspace(2) %2, i64 0, i32 0, i32 0, i64 3
  %23 = load <4 x float>, ptr addrspace(2) %22, align 16, !tbaa.struct !37, !alias.scope !27, !noalias !24
  %24 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.42, ptr addrspace(2) %2, i64 0, i32 1
  %25 = load <4 x float>, ptr addrspace(2) %24, align 16, !tbaa.struct !38, !alias.scope !27, !noalias !24
  %26 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %17) #5
  %27 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %19) #5
  %28 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %21) #5
  %29 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %23) #5
  %30 = tail call fast half @air.dot.v4f16(<4 x half> %15, <4 x half> %26) #5
  %31 = insertelement <4 x half> undef, half %30, i64 0
  %32 = tail call fast half @air.dot.v4f16(<4 x half> %15, <4 x half> %27) #5
  %33 = insertelement <4 x half> %31, half %32, i64 1
  %34 = tail call fast half @air.dot.v4f16(<4 x half> %15, <4 x half> %28) #5
  %35 = insertelement <4 x half> %33, half %34, i64 2
  %36 = tail call fast half @air.dot.v4f16(<4 x half> %15, <4 x half> %29) #5
  %37 = insertelement <4 x half> %35, half %36, i64 3
  %38 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %25) #5
  %39 = fadd fast <4 x half> %37, %38
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %3, <4 x half> %39, i32 0, i32 2) #8, !alias.scope !24, !noalias !27
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v4f16(<4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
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
!air.sampler_states = !{!23}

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
!15 = !{ptr @colorMatrixNode, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !22}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"input"}
!20 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !21, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"colorMatrix"}
!21 = !{i32 0, i32 64, i32 0, !"float4x4", !"col1To4", i32 64, i32 16, i32 0, !"float4", !"col5"}
!22 = !{i32 3, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!23 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!24 = !{!25}
!25 = distinct !{!25, !26, !"air-alias-scope-textures"}
!26 = distinct !{!26, !"air-alias-scopes(colorMatrixNode)"}
!27 = !{!28}
!28 = distinct !{!28, !26, !"air-alias-scope-arg(2)"}
!29 = !{i64 0, i64 64, !30, i64 64, i64 16, !33}
!30 = !{!31, !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !{!34, !34, i64 0}
!34 = !{!"float", !31, i64 0}
!35 = !{i64 0, i64 48, !30, i64 48, i64 16, !33}
!36 = !{i64 0, i64 32, !30, i64 32, i64 16, !33}
!37 = !{i64 0, i64 16, !30, i64 16, i64 16, !33}
!38 = !{i64 0, i64 16, !33}
