source_filename = "chromatic_aberration_map_lph"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.DisplacementMapUniforms.22.588 = type { <4 x float>, <2 x float>, <2 x float> }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x half> @chromatic_aberration_map_lph(<4 x float> %0, <2 x float> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(32) "air-buffer-no-alias" %5, ptr addrspace(2) noundef readonly align 2 captures(none) dereferenceable(2) "air-buffer-no-alias" %6) local_unnamed_addr #0 {
  %8 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %4, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %2, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3
  %9 = extractvalue { <4 x half>, i8 } %8, 0
  %10 = shufflevector <4 x half> %9, <4 x half> poison, <2 x i32> <i32 0, i32 1>
  %11 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %10) #4
  %12 = getelementptr inbounds %struct.DisplacementMapUniforms.22.588, ptr addrspace(2) %5, i64 0, i32 2
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !28, !alias.scope !31, !noalias !34
  %14 = fsub fast <2 x float> %11, %13
  %15 = getelementptr inbounds %struct.DisplacementMapUniforms.22.588, ptr addrspace(2) %5, i64 0, i32 0
  %16 = load <4 x float>, ptr addrspace(2) %15, align 16, !alias.scope !31, !noalias !34
  %17 = shufflevector <4 x float> %16, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %18 = tail call fast float @air.dot.v2f32(<2 x float> %14, <2 x float> %17) #4
  %19 = insertelement <2 x float> undef, float %18, i64 0
  %20 = shufflevector <4 x float> %16, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %21 = tail call fast float @air.dot.v2f32(<2 x float> %14, <2 x float> %20) #4
  %22 = insertelement <2 x float> %19, float %21, i64 1
  %23 = fadd fast <2 x float> %22, %1
  %24 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %23, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3
  %25 = extractvalue { <4 x half>, i8 } %24, 0
  %26 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %1, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3
  %27 = extractvalue { <4 x half>, i8 } %26, 0
  %28 = fsub fast <2 x float> %1, %22
  %29 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %28, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #3
  %30 = extractvalue { <4 x half>, i8 } %29, 0
  %31 = extractelement <4 x half> %25, i64 0
  %32 = extractelement <4 x half> %25, i64 3
  %33 = tail call fast half @air.fmax.f16(half %32, half 0xH068E) #4
  %34 = fdiv fast half %31, %33
  %35 = insertelement <3 x half> undef, half %34, i64 0
  %36 = extractelement <4 x half> %27, i64 1
  %37 = extractelement <4 x half> %27, i64 3
  %38 = tail call fast half @air.fmax.f16(half %37, half 0xH068E) #4
  %39 = fdiv fast half %36, %38
  %40 = insertelement <3 x half> %35, half %39, i64 1
  %41 = fadd fast half %37, %32
  %42 = extractelement <4 x half> %30, i64 2
  %43 = extractelement <4 x half> %30, i64 3
  %44 = tail call fast half @air.fmax.f16(half %43, half 0xH068E) #4
  %45 = fdiv fast half %42, %44
  %46 = insertelement <3 x half> %40, half %45, i64 2
  %47 = fadd fast half %41, %43
  %48 = extractelement <4 x half> %9, i64 2
  %49 = fpext half %48 to float
  %50 = fmul fast float %49, 0x3FD5555560000000
  %51 = fpext half %47 to float
  %52 = fmul fast float %50, %51
  %53 = fptrunc float %52 to half
  %54 = load half, ptr addrspace(2) %6, align 2, !tbaa !37, !alias.scope !39, !noalias !40
  %55 = fmul fast half %54, %53
  %56 = insertelement <3 x half> poison, half %55, i64 0
  %57 = shufflevector <3 x half> %56, <3 x half> poison, <3 x i32> zeroinitializer
  %58 = fmul fast <3 x half> %57, %46
  %59 = shufflevector <3 x half> %58, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %60 = insertelement <4 x half> %59, half %53, i64 3
  ret <4 x half> %60
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #1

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
!air.sampler_states = !{!27}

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
!15 = !{ptr @chromatic_aberration_map_lph, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23, !24, !26}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(9texcoord0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0"}
!21 = !{i32 2, !"air.fragment_input", !"generated(9texcoord1Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord1"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"source_texture"}
!23 = !{i32 4, !"air.texture", !"air.location_index", i32 4, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"mask_texture"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 32, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"DisplacementMapUniforms", !"air.arg_name", !"u"}
!25 = !{i32 0, i32 16, i32 0, !"float4", !"mat", i32 16, i32 8, i32 0, !"float2", !"clamp", i32 24, i32 8, i32 0, !"float2", !"offset"}
!26 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 2, !"air.location_index", i32 6, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"half", !"air.arg_name", !"edr_scale"}
!27 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!28 = !{!29, !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !{!32}
!32 = distinct !{!32, !33, !"air-alias-scope-arg(5)"}
!33 = distinct !{!33, !"air-alias-scopes(chromatic_aberration_map_lph)"}
!34 = !{!35, !36}
!35 = distinct !{!35, !33, !"air-alias-scope-textures"}
!36 = distinct !{!36, !33, !"air-alias-scope-arg(6)"}
!37 = !{!38, !38, i64 0}
!38 = !{!"half", !29, i64 0}
!39 = !{!36}
!40 = !{!35, !32}
