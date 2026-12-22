source_filename = "fullscreenQuadVertex"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@_ZL12quadVertices = internal unnamed_addr addrspace(2) constant [4 x <3 x float>] [<3 x float> <float -1.000000e+00, float 1.000000e+00, float 0.000000e+00>, <3 x float> <float -1.000000e+00, float -1.000000e+00, float 0.000000e+00>, <3 x float> <float 1.000000e+00, float 1.000000e+00, float 0.000000e+00>, <3 x float> <float 1.000000e+00, float -1.000000e+00, float 0.000000e+00>], align 16

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define <{ <4 x float>, <2 x float> }> @fullscreenQuadVertex(i16 noundef %0) local_unnamed_addr #0 {
  %2 = zext i16 %0 to i64
  %3 = getelementptr inbounds [4 x <3 x float>], ptr addrspace(2) @_ZL12quadVertices, i64 0, i64 %2
  %4 = load <3 x float>, ptr addrspace(2) %3, align 16, !tbaa !21
  %5 = shufflevector <3 x float> %4, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %6 = fmul fast <2 x float> %5, splat (float 5.000000e-01)
  %7 = fadd fast <2 x float> %6, splat (float 5.000000e-01)
  %8 = extractelement <2 x float> %7, i64 1
  %9 = fsub fast float 1.000000e+00, %8
  %10 = insertelement <2 x float> %7, float %9, i64 1
  %11 = shufflevector <3 x float> %4, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %12 = insertelement <4 x float> %11, float 1.000000e+00, i64 3
  %13 = insertvalue <{ <4 x float>, <2 x float> }> undef, <4 x float> %12, 0
  %14 = insertvalue <{ <4 x float>, <2 x float> }> %13, <2 x float> %10, 1
  ret <{ <4 x float>, <2 x float> }> %14
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }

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
!15 = !{ptr @fullscreenQuadVertex, !16, !19}
!16 = !{!17, !18}
!17 = !{!"air.position", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!18 = !{!"air.vertex_output", !"generated(2uvDv2_f)", !"air.arg_type_name", !"float2", !"air.arg_name", !"uv"}
!19 = !{!20}
!20 = !{i32 0, !"air.vertex_id", !"air.arg_type_name", !"ushort", !"air.arg_name", !"vertexIndex"}
!21 = !{!22, !22, i64 0}
!22 = !{!"float", !23, i64 0}
!23 = !{!"omnipotent char", !24, i64 0}
!24 = !{!"Simple C++ TBAA"}
