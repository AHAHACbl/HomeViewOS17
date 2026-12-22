source_filename = "variable_blur_downsample_frag_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.VariableBlurDownsampleUniforms.13 = type { float, float, float, float, <4 x float> }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.6 = internal addrspace(2) constant [2 x i64] [i64 34901797601028608, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind
define <4 x float> @variable_blur_downsample_frag_lpf(<4 x float> %0, <2 x float> %1, ptr addrspace(1) %2, ptr addrspace(2) %3, ptr addrspace(2) noundef align 16 dereferenceable(32) "air-buffer-no-alias" %4, ptr addrspace(2) noundef align 4 dereferenceable(4) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = tail call fast fastcc <4 x float> @_Z29variable_blur_downsample_baseILb0EEDv4_f20VertexDownBlurOutputN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEENS2_7samplerERU11MTLconstantK30VariableBlurDownsampleUniformsRU11MTLconstantKf(<4 x float> %0, <2 x float> %1, [8 x i8] undef, ptr addrspace(1) %2, ptr addrspace(2) %3, ptr addrspace(2) noundef align 16 dereferenceable(32) %4, ptr addrspace(2) noundef align 4 dereferenceable(4) %5) #3
  ret <4 x float> %7
}

; Function Attrs: convergent nounwind
define internal fastcc <4 x float> @_Z29variable_blur_downsample_baseILb0EEDv4_f20VertexDownBlurOutputN5metal9texture2dIfLNS2_6accessE0ELNS2_16memory_coherenceE0EvEENS2_7samplerERU11MTLconstantK30VariableBlurDownsampleUniformsRU11MTLconstantKf(<4 x float> %0, <2 x float> %1, [8 x i8] %2, ptr addrspace(1) %3, ptr addrspace(2) %4, ptr addrspace(2) noundef align 16 dereferenceable(32) %5, ptr addrspace(2) noundef align 4 dereferenceable(4) %6) unnamed_addr #1 {
  %8 = getelementptr inbounds %struct.VariableBlurDownsampleUniforms.13, ptr addrspace(2) %5, i64 0, i32 0
  %9 = load float, ptr addrspace(2) %8, align 16, !tbaa !27
  %10 = getelementptr inbounds %struct.VariableBlurDownsampleUniforms.13, ptr addrspace(2) %5, i64 0, i32 1
  %11 = load float, ptr addrspace(2) %10, align 4, !tbaa !32
  %12 = fmul fast float %11, 0xC00F5D8B60000000
  %13 = getelementptr inbounds %struct.VariableBlurDownsampleUniforms.13, ptr addrspace(2) %5, i64 0, i32 2
  %14 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %12, i64 0
  %15 = fadd fast <2 x float> %14, %1
  %16 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %15, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %17 = extractvalue { <4 x float>, i8 } %16, 0
  %18 = fmul fast float %11, 0xBFFF5C8220000000
  %19 = insertelement <2 x float> undef, float %18, i64 0
  %20 = load float, ptr addrspace(2) %13, align 8, !tbaa !33
  %21 = fmul fast float %20, 0xBFFF5C8220000000
  %22 = insertelement <2 x float> %19, float %21, i64 1
  %23 = fadd fast <2 x float> %22, %1
  %24 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %23, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %25 = extractvalue { <4 x float>, i8 } %24, 0
  %26 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %18, i64 0
  %27 = fadd fast <2 x float> %26, %1
  %28 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %27, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %29 = extractvalue { <4 x float>, i8 } %28, 0
  %30 = fmul fast float %20, 0x3FFF5C8220000000
  %31 = insertelement <2 x float> %19, float %30, i64 1
  %32 = fadd fast <2 x float> %31, %1
  %33 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %32, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %34 = extractvalue { <4 x float>, i8 } %33, 0
  %35 = fmul fast float %20, 0xC00F5D8B60000000
  %36 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %35, i64 1
  %37 = fadd fast <2 x float> %36, %1
  %38 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %37, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %39 = extractvalue { <4 x float>, i8 } %38, 0
  %40 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %21, i64 1
  %41 = fadd fast <2 x float> %40, %1
  %42 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %43 = extractvalue { <4 x float>, i8 } %42, 0
  %44 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %45 = extractvalue { <4 x float>, i8 } %44, 0
  %46 = fmul fast <4 x float> %45, splat (float 0x3FBB01DA00000000)
  %47 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %30, i64 1
  %48 = fadd fast <2 x float> %47, %1
  %49 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %48, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %50 = extractvalue { <4 x float>, i8 } %49, 0
  %51 = fmul fast float %20, 0x400F5D8B60000000
  %52 = insertelement <2 x float> <float 0.000000e+00, float poison>, float %51, i64 1
  %53 = fadd fast <2 x float> %52, %1
  %54 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %53, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %55 = extractvalue { <4 x float>, i8 } %54, 0
  %56 = fmul fast float %11, 0x3FFF5C8220000000
  %57 = insertelement <2 x float> undef, float %56, i64 0
  %58 = insertelement <2 x float> %57, float %21, i64 1
  %59 = fadd fast <2 x float> %58, %1
  %60 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %61 = extractvalue { <4 x float>, i8 } %60, 0
  %62 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %56, i64 0
  %63 = fadd fast <2 x float> %62, %1
  %64 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %63, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %65 = extractvalue { <4 x float>, i8 } %64, 0
  %66 = insertelement <2 x float> %57, float %30, i64 1
  %67 = fadd fast <2 x float> %66, %1
  %68 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %67, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %69 = extractvalue { <4 x float>, i8 } %68, 0
  %70 = fmul fast float %11, 0x400F5D8B60000000
  %71 = insertelement <2 x float> <float poison, float 0.000000e+00>, float %70, i64 0
  %72 = fadd fast <2 x float> %71, %1
  %73 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.6, <2 x float> %72, i1 true, <2 x i32> zeroinitializer, i1 true, float %9, float 0.000000e+00, i32 0) #4
  %74 = extractvalue { <4 x float>, i8 } %73, 0
  %75 = fadd fast <4 x float> %43, %29
  %76 = fadd fast <4 x float> %75, %50
  %77 = fadd fast <4 x float> %76, %65
  %78 = fmul fast <4 x float> %77, splat (float 0x3FB7166E00000000)
  %79 = fadd fast <4 x float> %34, %25
  %80 = fadd fast <4 x float> %79, %61
  %81 = fadd fast <4 x float> %80, %69
  %82 = fmul fast <4 x float> %81, splat (float 0x3FB3BCB1C0000000)
  %83 = fadd fast <4 x float> %39, %17
  %84 = fadd fast <4 x float> %83, %55
  %85 = fadd fast <4 x float> %84, %74
  %86 = fmul fast <4 x float> %85, splat (float 0x3FACD8BA40000000)
  %87 = fadd fast <4 x float> %78, %46
  %88 = fadd fast <4 x float> %87, %82
  %89 = fadd fast <4 x float> %88, %86
  ret <4 x float> %89
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { convergent nobuiltin "no-builtins" }
attributes #4 = { convergent nounwind willreturn memory(argmem: read) }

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
!15 = !{ptr @variable_blur_downsample_frag_lpf, !16, !18}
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
!27 = !{!28, !29, i64 0}
!28 = !{!"_ZTS30VariableBlurDownsampleUniforms", !29, i64 0, !29, i64 4, !29, i64 8, !29, i64 12, !29, i64 16}
!29 = !{!"float", !30, i64 0}
!30 = !{!"omnipotent char", !31, i64 0}
!31 = !{!"Simple C++ TBAA"}
!32 = !{!28, !29, i64 4}
!33 = !{!28, !29, i64 8}
