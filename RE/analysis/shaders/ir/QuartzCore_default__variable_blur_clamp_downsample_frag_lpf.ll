source_filename = "variable_blur_clamp_downsample_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.VariableBlurDownsampleUniforms.13.110 = type { float, float, float, float, <4 x float> }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.6 = internal addrspace(2) constant [2 x i64] [i64 34901797601028608, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @variable_blur_clamp_downsample_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) %2, ptr addrspace(2) %3, ptr addrspace(2) noundef align 16 dereferenceable(32) "air-buffer-no-alias" %4, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = tail call fast fastcc <4 x float> @_Z29variable_blur_downsample_baseILb1EEDv4_f20VertexDownBlurOutputN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEENS2_7samplerERU11MTLconstantK30VariableBlurDownsampleUniformsRU11MTLconstantKf(<4 x float> %0, <2 x float> %1, [8 x i8] undef, ptr addrspace(1) %2, ptr addrspace(2) %3, ptr addrspace(2) noundef align 16 dereferenceable(32) %4, ptr addrspace(2) noundef align 4 dereferenceable(4) %5) #3
  ret <4 x float> %7
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc <4 x float> @_Z29variable_blur_downsample_baseILb1EEDv4_f20VertexDownBlurOutputN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEENS2_7samplerERU11MTLconstantK30VariableBlurDownsampleUniformsRU11MTLconstantKf(<4 x float> %0, <2 x float> %1, [8 x i8] %2, ptr addrspace(1) %3, ptr addrspace(2) %4, ptr addrspace(2) noundef align 16 dereferenceable(32) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #0 {
  %8 = getelementptr inbounds %struct.VariableBlurDownsampleUniforms.13.110, ptr addrspace(2) %5, i64 0, i32 1
  %9 = load float, ptr addrspace(2) %8, align 4, !tbaa !27
  %10 = fmul fast float %9, 0xC00F5D8B60000000
  %11 = getelementptr inbounds %struct.VariableBlurDownsampleUniforms.13.110, ptr addrspace(2) %5, i64 0, i32 2
  %12 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %10, i64 0
  %13 = fadd fast <2 x float> %12, %1
  %14 = getelementptr inbounds %struct.VariableBlurDownsampleUniforms.13.110, ptr addrspace(2) %5, i64 0, i32 4
  %15 = load <4 x float>, ptr addrspace(2) %14, align 16
  %16 = shufflevector <4 x float> %15, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %17 = shufflevector <4 x float> %15, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %18 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %13, <2 x float> %16, <2 x float> %17) #4
  %19 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %18, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %20 = extractvalue { <4 x float>, i8 } %19, 0
  %21 = fmul fast float %9, 0xBFFF5C8220000000
  %22 = insertelement <2 x float> undef, float %21, i64 0
  %23 = load float, ptr addrspace(2) %11, align 8, !tbaa !32
  %24 = fmul fast float %23, 0xBFFF5C8220000000
  %25 = insertelement <2 x float> %22, float %24, i64 1
  %26 = fadd fast <2 x float> %25, %1
  %27 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %26, <2 x float> %16, <2 x float> %17) #4
  %28 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %27, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %29 = extractvalue { <4 x float>, i8 } %28, 0
  %30 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %21, i64 0
  %31 = fadd fast <2 x float> %30, %1
  %32 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %31, <2 x float> %16, <2 x float> %17) #4
  %33 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %32, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %34 = extractvalue { <4 x float>, i8 } %33, 0
  %35 = fmul fast float %23, 0x3FFF5C8220000000
  %36 = insertelement <2 x float> %22, float %35, i64 1
  %37 = fadd fast <2 x float> %36, %1
  %38 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %37, <2 x float> %16, <2 x float> %17) #4
  %39 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %38, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %40 = extractvalue { <4 x float>, i8 } %39, 0
  %41 = fmul fast float %23, 0xC00F5D8B60000000
  %42 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %41, i64 1
  %43 = fadd fast <2 x float> %42, %1
  %44 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %43, <2 x float> %16, <2 x float> %17) #4
  %45 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %46 = extractvalue { <4 x float>, i8 } %45, 0
  %47 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %24, i64 1
  %48 = fadd fast <2 x float> %47, %1
  %49 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %48, <2 x float> %16, <2 x float> %17) #4
  %50 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %49, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %51 = extractvalue { <4 x float>, i8 } %50, 0
  %52 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %1, <2 x float> %16, <2 x float> %17) #4
  %53 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %52, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %54 = extractvalue { <4 x float>, i8 } %53, 0
  %55 = fmul fast <4 x float> %54, splat (float 0x3FBB01DA00000000)
  %56 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %35, i64 1
  %57 = fadd fast <2 x float> %56, %1
  %58 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %57, <2 x float> %16, <2 x float> %17) #4
  %59 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %58, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %60 = extractvalue { <4 x float>, i8 } %59, 0
  %61 = fmul fast float %23, 0x400F5D8B60000000
  %62 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %61, i64 1
  %63 = fadd fast <2 x float> %62, %1
  %64 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %63, <2 x float> %16, <2 x float> %17) #4
  %65 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %64, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %66 = extractvalue { <4 x float>, i8 } %65, 0
  %67 = fmul fast float %9, 0x3FFF5C8220000000
  %68 = insertelement <2 x float> undef, float %67, i64 0
  %69 = insertelement <2 x float> %68, float %24, i64 1
  %70 = fadd fast <2 x float> %69, %1
  %71 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %70, <2 x float> %16, <2 x float> %17) #4
  %72 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %71, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %73 = extractvalue { <4 x float>, i8 } %72, 0
  %74 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %67, i64 0
  %75 = fadd fast <2 x float> %74, %1
  %76 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %75, <2 x float> %16, <2 x float> %17) #4
  %77 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %76, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %78 = extractvalue { <4 x float>, i8 } %77, 0
  %79 = insertelement <2 x float> %68, float %35, i64 1
  %80 = fadd fast <2 x float> %79, %1
  %81 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %80, <2 x float> %16, <2 x float> %17) #4
  %82 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %81, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %83 = extractvalue { <4 x float>, i8 } %82, 0
  %84 = fmul fast float %9, 0x400F5D8B60000000
  %85 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %84, i64 0
  %86 = fadd fast <2 x float> %85, %1
  %87 = tail call fast <2 x float> @air.fast_clamp.v2f32(<2 x float> %86, <2 x float> %16, <2 x float> %17) #4
  %88 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %87, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #5
  %89 = extractvalue { <4 x float>, i8 } %88, 0
  %90 = fadd fast <4 x float> %51, %34
  %91 = fadd fast <4 x float> %90, %60
  %92 = fadd fast <4 x float> %91, %78
  %93 = fmul fast <4 x float> %92, splat (float 0x3FB7166E00000000)
  %94 = fadd fast <4 x float> %40, %29
  %95 = fadd fast <4 x float> %94, %73
  %96 = fadd fast <4 x float> %95, %83
  %97 = fmul fast <4 x float> %96, splat (float 0x3FB3BCB1C0000000)
  %98 = fadd fast <4 x float> %46, %20
  %99 = fadd fast <4 x float> %98, %66
  %100 = fadd fast <4 x float> %99, %89
  %101 = fmul fast <4 x float> %100, splat (float 0x3FACD8BA40000000)
  %102 = fadd fast <4 x float> %93, %55
  %103 = fadd fast <4 x float> %102, %97
  %104 = fadd fast <4 x float> %103, %101
  ret <4 x float> %104
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_clamp.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent nobuiltin "no-builtins" }
attributes #4 = { nounwind willreturn memory(none) }
attributes #5 = { convergent nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!26}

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
!15 = !{ptr @variable_blur_clamp_downsample_frag_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !25}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"texture0"}
!22 = !{i32 3, !"air.sampler", !"air.location_index", i32 0, i32 1, !"air.arg_type_name", !"sampler", !"air.arg_name", !"sampler0"}
!23 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 32, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !24, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"VariableBlurDownsampleUniforms", !"air.arg_name", !"u"}
!24 = !{i32 0, i32 4, i32 0, !"float", !"source_level", i32 4, i32 4, i32 0, !"float", !"dx", i32 8, i32 4, i32 0, !"float", !"dy", i32 12, i32 4, i32 0, !"float", !"_unused", i32 16, i32 16, i32 0, !"float4", !"clamp"}
!25 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"edr_scale"}
!26 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.6}
!27 = !{!28, !29, i64 4}
!28 = !{!"_ZTS30VariableBlurDownsampleUniforms", !29, i64 0, !29, i64 4, !29, i64 8, !29, i64 12, !29, i64 16}
!29 = !{!"float", !30, i64 0}
!30 = !{!"omnipotent char", !31, i64 0}
!31 = !{!"Simple C++ TBAA"}
!32 = !{!28, !29, i64 8}
