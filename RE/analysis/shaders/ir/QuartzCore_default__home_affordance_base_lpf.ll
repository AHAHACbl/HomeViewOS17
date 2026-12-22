source_filename = "home_affordance_base_lpf"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.AffordanceUniforms.28 = type { <4 x float>, float, float, [8 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.2 = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x float> @home_affordance_base_lpf(<4 x float> %0, <4 x float> %1, <2 x float> %2, ptr addrspace(1) readonly captures(none) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(32) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %2, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3
  %8 = extractvalue { <4 x float>, i8 } %7, 0
  %9 = shufflevector <4 x float> %8, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %10 = tail call fast float @air.dot.v3f32(<3 x float> %9, <3 x float> <float 0x3FCB333340000000, float 0x3FE6E48E80000000, float 0x3FB2752540000000>) #4
  %11 = insertelement <2 x float> <float poison, float 5.000000e-01>, float %10, i64 0
  %12 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %11, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3
  %13 = extractvalue { <4 x float>, i8 } %12, 0
  %14 = shufflevector <4 x float> %13, <4 x float> undef, <4 x i32> <i32 0, i32 0, i32 0, i32 poison>
  %15 = insertelement <4 x float> %14, float 1.000000e+00, i64 3
  %16 = getelementptr inbounds %struct.AffordanceUniforms.28, ptr addrspace(2) %5, i64 0, i32 0
  %17 = load <4 x float>, ptr addrspace(2) %16, align 16, !tbaa !27, !alias.scope !30, !noalias !33
  %18 = fadd fast <4 x float> %15, %17
  %19 = tail call fast <4 x float> @air.fast_saturate.v4f32(<4 x float> %18) #4
  %20 = getelementptr inbounds %struct.AffordanceUniforms.28, ptr addrspace(2) %5, i64 0, i32 1
  %21 = load float, ptr addrspace(2) %20, align 16, !tbaa !35, !alias.scope !30, !noalias !33
  %22 = insertelement <4 x float> poison, float %21, i64 0
  %23 = shufflevector <4 x float> %22, <4 x float> poison, <4 x i32> zeroinitializer
  %24 = fmul fast <4 x float> %23, %19
  %25 = extractelement <4 x float> %24, i64 3
  %26 = fsub fast float 1.000000e+00, %25
  %27 = insertelement <4 x float> poison, float %26, i64 0
  %28 = shufflevector <4 x float> %27, <4 x float> poison, <4 x i32> zeroinitializer
  %29 = fmul fast <4 x float> %28, %8
  %30 = fadd fast <4 x float> %29, %24
  %31 = getelementptr inbounds %struct.AffordanceUniforms.28, ptr addrspace(2) %5, i64 0, i32 2
  %32 = load float, ptr addrspace(2) %31, align 4, !tbaa !38, !alias.scope !30, !noalias !33
  %33 = insertelement <4 x float> poison, float %32, i64 0
  %34 = shufflevector <4 x float> %33, <4 x float> poison, <4 x i32> zeroinitializer
  %35 = fmul fast <4 x float> %30, %34
  %36 = extractelement <4 x float> %30, i64 3
  %37 = extractelement <4 x float> %35, i64 3
  %38 = fmul fast float %37, %36
  %39 = fsub fast float 1.000000e+00, %37
  %40 = insertelement <4 x float> poison, float %39, i64 0
  %41 = shufflevector <4 x float> %40, <4 x float> poison, <4 x i32> zeroinitializer
  %42 = fmul fast <4 x float> %41, %30
  %43 = fsub fast float 1.000000e+00, %36
  %44 = insertelement <4 x float> poison, float %43, i64 0
  %45 = shufflevector <4 x float> %44, <4 x float> poison, <4 x i32> zeroinitializer
  %46 = fmul fast <4 x float> %45, %35
  %47 = fadd fast <4 x float> %42, %46
  %48 = shufflevector <4 x float> %30, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %49 = fmul fast <3 x float> %48, splat (float 2.000000e+00)
  %50 = shufflevector <4 x float> %35, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %51 = fmul fast <3 x float> %49, %50
  %52 = shufflevector <4 x float> %30, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %53 = fmul fast <3 x float> %50, %52
  %54 = shufflevector <4 x float> %35, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %55 = fsub fast <3 x float> %54, %50
  %56 = fmul fast <3 x float> %55, %48
  %57 = fadd fast <3 x float> %56, %53
  %58 = fmul fast <3 x float> %57, splat (float 2.000000e+00)
  %59 = insertelement <3 x float> poison, float %38, i64 0
  %60 = shufflevector <3 x float> %59, <3 x float> poison, <3 x i32> zeroinitializer
  %61 = fsub fast <3 x float> %58, %60
  %62 = fmul fast float %36, 5.000000e-01
  %63 = insertelement <3 x float> poison, float %62, i64 0
  %64 = shufflevector <3 x float> %63, <3 x float> poison, <3 x i32> zeroinitializer
  %65 = fcmp fast oge <3 x float> %48, %64
  %66 = tail call fast <3 x float> @air.convert.f.v3f32.u.v3i1(<3 x i1> %65) #4
  %67 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> %51, <3 x float> %61, <3 x float> %66) #4
  %68 = shufflevector <4 x float> %47, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %69 = fadd fast <3 x float> %68, %67
  %70 = shufflevector <3 x float> %69, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %71 = extractelement <4 x float> %47, i64 3
  %72 = fadd fast float %71, %38
  %73 = insertelement <4 x float> %70, float %72, i64 3
  ret <4 x float> %73
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.mix.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.u.v3i1(<3 x i1>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.fast_saturate.v4f32(<4 x float>) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #1

attributes #0 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { convergent nounwind willreturn memory(argmem: read) }
attributes #4 = { nounwind willreturn memory(none) }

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
!15 = !{ptr @home_affordance_base_lpf, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"float4"}
!18 = !{!19, !20, !21, !22, !23, !24}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(5colorDv4_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"color", !"air.arg_unused"}
!21 = !{i32 2, !"air.fragment_input", !"generated(11texcoord0_0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0_0"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"surf"}
!23 = !{i32 4, !"air.texture", !"air.location_index", i32 4, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"colormap"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 32, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"AffordanceUniforms", !"air.arg_name", !"u"}
!25 = !{i32 0, i32 16, i32 0, !"float4", !"add_color", i32 16, i32 4, i32 0, !"float", !"map_opacity", i32 20, i32 4, i32 0, !"float", !"overlay_backdrop_opacity"}
!26 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.2}
!27 = !{!28, !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!31}
!31 = distinct !{!31, !32, !"air-alias-scope-arg(5)"}
!32 = distinct !{!32, !"air-alias-scopes(home_affordance_base_lpf)"}
!33 = !{!34}
!34 = distinct !{!34, !32, !"air-alias-scope-textures"}
!35 = !{!36, !37, i64 16}
!36 = !{!"_ZTS18AffordanceUniforms", !37, i64 0, !37, i64 16, !37, i64 20}
!37 = !{!"float", !28, i64 0}
!38 = !{!36, !37, i64 20}
