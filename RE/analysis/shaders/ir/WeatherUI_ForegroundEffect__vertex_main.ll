source_filename = "vertex_main"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.VertexIn = type { <3 x float>, <2 x float>, [8 x i8] }
%struct.ForegroundEffectShaderParameters = type { i32, <2 x float>, <2 x float>, <2 x float>, float, <2 x float>, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(argmem: read)
define <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> @vertex_main(ptr addrspace(1) noundef readonly captures(none) "air-buffer-no-alias" %0, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(112) "air-buffer-no-alias" %1, i16 noundef %2) local_unnamed_addr #0 {
  %4 = zext i16 %2 to i64
  %5 = getelementptr inbounds %struct.VertexIn, ptr addrspace(1) %0, i64 %4, i32 0
  %6 = load <3 x float>, ptr addrspace(1) %5, align 16, !tbaa !32, !alias.scope !35, !noalias !38
  %7 = shufflevector <3 x float> %6, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %8 = insertelement <4 x float> %7, float 1.000000e+00, i64 3
  %9 = getelementptr inbounds %struct.VertexIn, ptr addrspace(1) %0, i64 %4, i32 1
  %10 = load <2 x float>, ptr addrspace(1) %9, align 16, !tbaa !32, !alias.scope !35, !noalias !38
  %11 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 1
  %12 = load <2 x float>, ptr addrspace(2) %11, align 8, !tbaa !32, !alias.scope !38, !noalias !35
  %13 = fmul fast <2 x float> %12, %10
  %14 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 3
  %15 = load <2 x float>, ptr addrspace(2) %14, align 8, !alias.scope !38, !noalias !35
  %16 = extractelement <2 x float> %15, i64 0
  %17 = extractelement <2 x float> %12, i64 0
  %18 = fmul fast float %17, -5.000000e-01
  %19 = fadd fast float %16, %18
  %20 = extractelement <2 x float> %13, i64 0
  %21 = fadd fast float %19, %20
  %22 = insertelement <2 x float> poison, float %21, i64 0
  %23 = extractelement <2 x float> %15, i64 1
  %24 = extractelement <2 x float> %12, i64 1
  %25 = fmul fast float %24, -5.000000e-01
  %26 = extractelement <2 x float> %13, i64 1
  %27 = fadd fast float %25, 1.000000e+00
  %28 = fsub fast float %27, %23
  %29 = fadd fast float %28, %26
  %30 = insertelement <2 x float> %22, float %29, i64 1
  %31 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 4
  %32 = load float, ptr addrspace(2) %31, align 8, !tbaa !40, !alias.scope !38, !noalias !35
  %33 = insertelement <2 x float> <float 1.000000e+00, float poison>, float %32, i64 1
  %34 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 8
  %35 = load float, ptr addrspace(2) %34, align 8, !tbaa !44, !alias.scope !38, !noalias !35
  %36 = insertelement <2 x float> poison, float %35, i64 0
  %37 = shufflevector <2 x float> %36, <2 x float> poison, <2 x i32> zeroinitializer
  %38 = fmul fast <2 x float> %37, %10
  %39 = fdiv fast <2 x float> %38, %33
  %40 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 2
  %41 = load <2 x float>, ptr addrspace(2) %40, align 8, !tbaa !32, !alias.scope !38, !noalias !35
  %42 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 5
  %43 = load <2 x float>, ptr addrspace(2) %42, align 8, !tbaa !32, !alias.scope !38, !noalias !35
  %44 = fmul fast <2 x float> %41, %10
  %45 = fdiv fast <2 x float> %44, %43
  %46 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %45) #2
  %47 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 6
  %48 = load float, ptr addrspace(2) %47, align 8, !tbaa !45, !alias.scope !38, !noalias !35
  %49 = fptrunc float %48 to half
  %50 = insertelement <2 x half> <half 0xH3C00, half poison>, half %49, i64 1
  %51 = fdiv fast <2 x half> %46, %50
  %52 = fdiv fast <2 x float> splat (float 6.000000e+01), %43
  %53 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %52) #2
  %54 = getelementptr inbounds %struct.ForegroundEffectShaderParameters, ptr addrspace(2) %1, i64 0, i32 9
  %55 = load float, ptr addrspace(2) %54, align 4, !tbaa !46, !alias.scope !38, !noalias !35
  %56 = insertelement <2 x float> poison, float %55, i64 0
  %57 = shufflevector <2 x float> %56, <2 x float> poison, <2 x i32> zeroinitializer
  %58 = fmul fast <2 x float> %57, %39
  %59 = fmul fast <2 x float> %58, <float 1.000000e+01, float 5.000000e+00>
  %60 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> undef, <4 x float> %8, 0
  %61 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %60, <2 x float> %10, 1
  %62 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %61, <2 x float> %30, 2
  %63 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %62, <2 x float> %39, 3
  %64 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %63, <2 x half> %51, 4
  %65 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %64, <2 x half> %46, 5
  %66 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %65, <2 x half> %53, 6
  %67 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %66, <2 x float> %58, 7
  %68 = insertvalue <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %67, <2 x float> %59, 8
  ret <{ <4 x float>, <2 x float>, <2 x float>, <2 x float>, <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }> %68
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #1

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(argmem: read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { nounwind willreturn memory(none) }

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
!15 = !{ptr @vertex_main, !16, !26}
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
!26 = !{!27, !29, !31}
!27 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !28, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"VertexIn", !"air.arg_name", !"vertices"}
!28 = !{i32 0, i32 16, i32 0, !"float3", !"position", i32 16, i32 8, i32 0, !"float2", !"textureCoordinates"}
!29 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 112, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !30, !"air.arg_type_size", i32 112, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"ForegroundEffectShaderParameters", !"air.arg_name", !"fc"}
!30 = !{i32 0, i32 4, i32 0, !"int", !"randomSeed", i32 8, i32 8, i32 0, !"float2", !"drawableSizeRatioWithBackground", i32 16, i32 8, i32 0, !"float2", !"drawableSize", i32 24, i32 8, i32 0, !"float2", !"normalizedPositionInBackground", i32 32, i32 4, i32 0, !"float", !"drawableAspectRatio", i32 40, i32 8, i32 0, !"float2", !"initalDrawableSize", i32 48, i32 4, i32 0, !"float", !"initalAspectRatio", i32 52, i32 4, i32 0, !"float", !"invertedInitalAspectRatio", i32 56, i32 4, i32 0, !"float", !"horizontalScaleFactor", i32 60, i32 4, i32 0, !"float", !"dropletsScale", i32 64, i32 4, i32 0, !"float", !"dropletsRefractionStrength", i32 68, i32 4, i32 0, !"float", !"dropletsHighlightStrength", i32 72, i32 4, i32 0, !"float", !"dropletsLayer1Opacity", i32 76, i32 4, i32 0, !"float", !"dropletsStillDensity", i32 80, i32 4, i32 0, !"float", !"dropletsMovingDensity", i32 84, i32 4, i32 0, !"float", !"dropletsNotMovingTimeMultiplyer", i32 88, i32 4, i32 0, !"float", !"frostScale", i32 92, i32 4, i32 0, !"float", !"frostLayer1OverlayOpacity", i32 96, i32 4, i32 0, !"float", !"frostLayer2AdditivetOpacity", i32 100, i32 4, i32 0, !"float", !"frostAdditiveMaskTop", i32 104, i32 4, i32 0, !"float", !"frostAdditiveMaskBottom", i32 108, i32 4, i32 0, !"float", !"frostAdditiveMaskAmount"}
!31 = !{i32 2, !"air.vertex_id", !"air.arg_type_name", !"ushort", !"air.arg_name", !"vertexID"}
!32 = !{!33, !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !{!36}
!36 = distinct !{!36, !37, !"air-alias-scope-arg(0)"}
!37 = distinct !{!37, !"air-alias-scopes(vertex_main)"}
!38 = !{!39}
!39 = distinct !{!39, !37, !"air-alias-scope-arg(1)"}
!40 = !{!41, !43, i64 32}
!41 = !{!"_ZTS32ForegroundEffectShaderParameters", !42, i64 0, !43, i64 8, !43, i64 16, !43, i64 24, !43, i64 32, !43, i64 40, !43, i64 48, !43, i64 52, !43, i64 56, !43, i64 60, !43, i64 64, !43, i64 68, !43, i64 72, !43, i64 76, !43, i64 80, !43, i64 84, !43, i64 88, !43, i64 92, !43, i64 96, !43, i64 100, !43, i64 104, !43, i64 108}
!42 = !{!"int", !33, i64 0}
!43 = !{!"float", !33, i64 0}
!44 = !{!41, !43, i64 56}
!45 = !{!41, !43, i64 48}
!46 = !{!41, !43, i64 60}
