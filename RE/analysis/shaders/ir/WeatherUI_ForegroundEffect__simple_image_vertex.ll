source_filename = "simple_image_vertex"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.VertexIn.0 = type { <3 x float>, <2 x float>, [8 x i8] }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> @simple_image_vertex(ptr addrspace(1) noundef readonly captures(none) "air-buffer-no-alias" %0, i16 noundef %1) local_unnamed_addr #0 {
  %3 = zext i16 %1 to i64
  %4 = getelementptr inbounds %struct.VertexIn.0, ptr addrspace(1) %0, i64 %3, i32 0
  %5 = load <3 x float>, ptr addrspace(1) %4, align 16, !tbaa !30, !alias.scope !33
  %6 = shufflevector <3 x float> %5, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %7 = insertelement <4 x float> %6, float 1.000000e+00, i64 3
  %8 = getelementptr inbounds %struct.VertexIn.0, ptr addrspace(1) %0, i64 %3, i32 1
  %9 = load <2 x float>, ptr addrspace(1) %8, align 16, !tbaa !30, !alias.scope !33
  %10 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> undef, <4 x float> %7, 0
  %11 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %10, <2 x float> %9, 1
  ret <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %11
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.vertex = !{!15}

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
!15 = !{ptr @simple_image_vertex, !16, !26}
!16 = !{!17, !18, !19, !20, !21, !22, !23, !24, !25}
!17 = !{!"air.position", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!18 = !{!"air.vertex_output", !"generated(2uvDv2_f)", !"air.arg_type_name", !"float2", !"air.arg_name", !"uv"}
!19 = !{!"air.vertex_output", !"generated(12backgroundUVDv2_f)", !"air.arg_type_name", !"float2", !"air.arg_name", !"backgroundUV"}
!20 = !{!"air.vertex_output", !"generated(8aspectUVDv2_f)", !"air.arg_type_name", !"float2", !"air.arg_name", !"aspectUV"}
!21 = !{!"air.vertex_output", !"generated(14initalAspactUVDv2_Dh)", !"air.arg_type_name", !"half2", !"air.arg_name", !"initalAspactUV"}
!22 = !{!"air.vertex_output", !"generated(9croppedUVDv2_Dh)", !"air.arg_type_name", !"half2", !"air.arg_name", !"croppedUV"}
!23 = !{!"air.vertex_output", !"generated(6borderDv2_Dh)", !"air.arg_type_name", !"half2", !"air.arg_name", !"border"}
!24 = !{!"air.vertex_output", !"generated(15dropletUVScaledDv2_f)", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaled"}
!25 = !{!"air.vertex_output", !"generated(17dropletUVScaledUpDv2_f)", !"air.arg_type_name", !"float2", !"air.arg_name", !"dropletUVScaledUp"}
!26 = !{!27, !29}
!27 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !28, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"VertexIn", !"air.arg_name", !"vertices"}
!28 = !{i32 0, i32 16, i32 0, !"float3", !"position", i32 16, i32 8, i32 0, !"float2", !"textureCoordinates"}
!29 = !{i32 1, !"air.vertex_id", !"air.arg_type_name", !"ushort", !"air.arg_name", !"vertexID"}
!30 = !{!31, !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !{!34}
!34 = distinct !{!34, !35, !"air-alias-scope-arg(0)"}
!35 = distinct !{!35, !"air-alias-scopes(simple_image_vertex)"}
