source_filename = "downsample_blur_2_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.DownsampleBlurUniforms.10.82 = type { [8 x <2 x float>], [2 x <4 x float>] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x float> @downsample_blur_2_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) %2, ptr addrspace(2) readonly captures(none) %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(96) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = getelementptr inbounds %struct.DownsampleBlurUniforms.10.82, ptr addrspace(2) %4, i64 0, i32 0, i64 2
  %8 = load <2 x float>, ptr addrspace(2) %7, align 16, !tbaa !26, !alias.scope !30, !noalias !33
  %9 = fsub fast <2 x float> %1, %8
  %10 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %9, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #2, !alias.scope !37, !noalias !38
  %11 = extractvalue { <4 x float>, i8 } %10, 0
  %12 = getelementptr inbounds %struct.DownsampleBlurUniforms.10.82, ptr addrspace(2) %4, i64 0, i32 0, i64 1
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !26, !alias.scope !30, !noalias !33
  %14 = fsub fast <2 x float> %1, %13
  %15 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %14, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #2, !alias.scope !37, !noalias !38
  %16 = extractvalue { <4 x float>, i8 } %15, 0
  %17 = getelementptr inbounds %struct.DownsampleBlurUniforms.10.82, ptr addrspace(2) %4, i64 0, i32 0, i64 0
  %18 = load <2 x float>, ptr addrspace(2) %17, align 16, !tbaa !26, !alias.scope !30, !noalias !33
  %19 = fsub fast <2 x float> %1, %18
  %20 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #2, !alias.scope !37, !noalias !38
  %21 = extractvalue { <4 x float>, i8 } %20, 0
  %22 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #2, !alias.scope !37, !noalias !38
  %23 = extractvalue { <4 x float>, i8 } %22, 0
  %24 = fadd fast <2 x float> %18, %1
  %25 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %24, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #2, !alias.scope !37, !noalias !38
  %26 = extractvalue { <4 x float>, i8 } %25, 0
  %27 = fadd fast <2 x float> %13, %1
  %28 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %27, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #2, !alias.scope !37, !noalias !38
  %29 = extractvalue { <4 x float>, i8 } %28, 0
  %30 = fadd fast <2 x float> %8, %1
  %31 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) %3, <2 x float> %30, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #2, !alias.scope !37, !noalias !38
  %32 = extractvalue { <4 x float>, i8 } %31, 0
  %33 = getelementptr inbounds %struct.DownsampleBlurUniforms.10.82, ptr addrspace(2) %4, i64 0, i32 1, i64 0
  %34 = load <4 x float>, ptr addrspace(2) %33, align 16, !alias.scope !30, !noalias !33
  %35 = shufflevector <4 x float> %34, <4 x float> poison, <4 x i32> zeroinitializer
  %36 = fmul fast <4 x float> %35, %23
  %37 = shufflevector <4 x float> %34, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %38 = shufflevector <4 x float> %34, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %39 = shufflevector <4 x float> %34, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %40 = fadd fast <4 x float> %32, %11
  %41 = fmul fast <4 x float> %40, %39
  %42 = fadd fast <4 x float> %29, %16
  %43 = fmul fast <4 x float> %38, %42
  %44 = fadd fast <4 x float> %26, %21
  %45 = fmul fast <4 x float> %37, %44
  %46 = fadd fast <4 x float> %41, %36
  %47 = fadd fast <4 x float> %46, %43
  %48 = fadd fast <4 x float> %47, %45
  %49 = load float, ptr addrspace(2) %5, align 4, !tbaa !26, !alias.scope !39, !noalias !40
  %50 = insertelement <3 x float> poison, float %49, i64 0
  %51 = shufflevector <3 x float> %50, <3 x float> poison, <3 x i32> zeroinitializer
  %52 = shufflevector <4 x float> %48, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %53 = fmul fast <3 x float> %52, %51
  %54 = shufflevector <3 x float> %53, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %55 = shufflevector <4 x float> %54, <4 x float> %48, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x float> %55
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #1

attributes #0 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #2 = { convergent nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}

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
!15 = !{ptr @downsample_blur_2_frag_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !25}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"texture0"}
!22 = !{i32 3, !"air.sampler", !"air.location_index", i32 0, i32 1, !"air.arg_type_name", !"sampler", !"air.arg_name", !"sampler0"}
!23 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 96, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !24, !"air.arg_type_size", i32 96, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"DownsampleBlurUniforms", !"air.arg_name", !"u"}
!24 = !{i32 0, i32 8, i32 8, !"float2", !"offset", i32 64, i32 16, i32 2, !"float4", !"weight"}
!25 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"edr_scale"}
!26 = !{!27, !27, i64 0}
!27 = !{!"float", !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!31}
!31 = distinct !{!31, !32, !"air-alias-scope-arg(4)"}
!32 = distinct !{!32, !"air-alias-scopes(downsample_blur_2_frag_lpf)"}
!33 = !{!34, !35, !36}
!34 = distinct !{!34, !32, !"air-alias-scope-textures"}
!35 = distinct !{!35, !32, !"air-alias-scope-samplers"}
!36 = distinct !{!36, !32, !"air-alias-scope-arg(5)"}
!37 = !{!34, !35}
!38 = !{!31, !36}
!39 = !{!36}
!40 = !{!34, !35, !31}
