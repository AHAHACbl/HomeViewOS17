source_filename = "chromatic_aberration_lph"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ChromaticAberrationUniforms = type { <2 x half>, <2 x half>, <2 x half>, <2 x float>, <2 x float> }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.2 = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x half> @chromatic_aberration_lph(<4 x float> %0, <4 x half> %1, <2 x float> %2, ptr addrspace(1) %3, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(32) "air-buffer-no-alias" %4) local_unnamed_addr #0 {
  %6 = getelementptr inbounds %struct.ChromaticAberrationUniforms, ptr addrspace(2) %4, i64 0, i32 0
  %7 = load <2 x half>, ptr addrspace(2) %6, align 8, !tbaa !26, !alias.scope !29, !noalias !32
  %8 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %7) #3
  %9 = fadd fast <2 x float> %8, %2
  %10 = getelementptr inbounds %struct.ChromaticAberrationUniforms, ptr addrspace(2) %4, i64 0, i32 1
  %11 = load <2 x half>, ptr addrspace(2) %10, align 4, !tbaa !26, !alias.scope !29, !noalias !32
  %12 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %11) #3
  %13 = fadd fast <2 x float> %12, %2
  %14 = getelementptr inbounds %struct.ChromaticAberrationUniforms, ptr addrspace(2) %4, i64 0, i32 2
  %15 = load <2 x half>, ptr addrspace(2) %14, align 8, !tbaa !26, !alias.scope !29, !noalias !32
  %16 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %15) #3
  %17 = fadd fast <2 x float> %16, %2
  %18 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %9, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %19 = extractvalue { <4 x half>, i8 } %18, 0
  %20 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %13, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %21 = extractvalue { <4 x half>, i8 } %20, 0
  %22 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %17, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #4
  %23 = extractvalue { <4 x half>, i8 } %22, 0
  %24 = getelementptr inbounds %struct.ChromaticAberrationUniforms, ptr addrspace(2) %4, i64 0, i32 3
  %25 = load <2 x float>, ptr addrspace(2) %24, align 8, !tbaa !26, !alias.scope !29, !noalias !32
  %26 = fcmp fast oge <2 x float> %9, %25
  %27 = tail call i1 @air.all.v2i1(<2 x i1> %26) #3
  br i1 %27, label %28, label %40

28:                                               ; preds = %5
  %29 = getelementptr inbounds %struct.ChromaticAberrationUniforms, ptr addrspace(2) %4, i64 0, i32 4
  %30 = load <2 x float>, ptr addrspace(2) %29, align 8, !tbaa !26, !alias.scope !29, !noalias !32
  %31 = fcmp fast ole <2 x float> %9, %30
  %32 = tail call i1 @air.all.v2i1(<2 x i1> %31) #3
  br i1 %32, label %33, label %40

33:                                               ; preds = %28
  %34 = extractelement <4 x half> %19, i64 3
  %35 = extractelement <4 x half> %19, i64 0
  %36 = tail call fast half @air.fmax.f16(half %34, half 0xH068E) #3
  %37 = fdiv fast half %35, %36
  %38 = insertelement <4 x half> <half poison, half 0xH0000, half 0xH0000, half poison>, half %37, i64 0
  %39 = shufflevector <4 x half> %38, <4 x half> %19, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %40

40:                                               ; preds = %33, %28, %5
  %41 = phi <4 x half> [ %39, %33 ], [ zeroinitializer, %28 ], [ zeroinitializer, %5 ]
  %42 = fcmp fast oge <2 x float> %13, %25
  %43 = tail call i1 @air.all.v2i1(<2 x i1> %42) #3
  br i1 %43, label %44, label %58

44:                                               ; preds = %40
  %45 = getelementptr inbounds %struct.ChromaticAberrationUniforms, ptr addrspace(2) %4, i64 0, i32 4
  %46 = load <2 x float>, ptr addrspace(2) %45, align 8, !tbaa !26, !alias.scope !29, !noalias !32
  %47 = fcmp fast ole <2 x float> %13, %46
  %48 = tail call i1 @air.all.v2i1(<2 x i1> %47) #3
  br i1 %48, label %49, label %58

49:                                               ; preds = %44
  %50 = extractelement <4 x half> %41, i64 3
  %51 = extractelement <4 x half> %21, i64 3
  %52 = fadd fast half %50, %51
  %53 = extractelement <4 x half> %21, i64 1
  %54 = tail call fast half @air.fmax.f16(half %51, half 0xH068E) #3
  %55 = fdiv fast half %53, %54
  %56 = insertelement <4 x half> %41, half %55, i64 1
  %57 = insertelement <4 x half> %56, half %52, i64 3
  br label %58

58:                                               ; preds = %49, %44, %40
  %59 = phi <4 x half> [ %57, %49 ], [ %41, %44 ], [ %41, %40 ]
  %60 = fcmp fast oge <2 x float> %17, %25
  %61 = tail call i1 @air.all.v2i1(<2 x i1> %60) #3
  br i1 %61, label %62, label %76

62:                                               ; preds = %58
  %63 = getelementptr inbounds %struct.ChromaticAberrationUniforms, ptr addrspace(2) %4, i64 0, i32 4
  %64 = load <2 x float>, ptr addrspace(2) %63, align 8, !tbaa !26, !alias.scope !29, !noalias !32
  %65 = fcmp fast ole <2 x float> %17, %64
  %66 = tail call i1 @air.all.v2i1(<2 x i1> %65) #3
  br i1 %66, label %67, label %76

67:                                               ; preds = %62
  %68 = extractelement <4 x half> %59, i64 3
  %69 = extractelement <4 x half> %23, i64 3
  %70 = fadd fast half %68, %69
  %71 = extractelement <4 x half> %23, i64 2
  %72 = tail call fast half @air.fmax.f16(half %69, half 0xH068E) #3
  %73 = fdiv fast half %71, %72
  %74 = insertelement <4 x half> %59, half %73, i64 2
  %75 = insertelement <4 x half> %74, half %70, i64 3
  br label %76

76:                                               ; preds = %67, %62, %58
  %77 = phi <4 x half> [ %75, %67 ], [ %59, %62 ], [ %59, %58 ]
  %78 = extractelement <4 x half> %77, i64 3
  %79 = fpext half %78 to float
  %80 = fmul fast float %79, 0x3FD5555560000000
  %81 = fptrunc float %80 to half
  %82 = insertelement <3 x half> poison, half %81, i64 0
  %83 = shufflevector <3 x half> %82, <3 x half> poison, <3 x i32> zeroinitializer
  %84 = shufflevector <4 x half> %77, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %85 = fmul fast <3 x half> %83, %84
  %86 = shufflevector <3 x half> %85, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %87 = insertelement <4 x half> %86, half %81, i64 3
  ret <4 x half> %87
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.all.v2i1(<2 x i1>) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #1

attributes #0 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { nounwind willreturn memory(none) }
attributes #4 = { convergent nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.sampler_states = !{!25}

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
!15 = !{ptr @chromatic_aberration_lph, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !21, !22, !23}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position", !"air.arg_unused"}
!20 = !{i32 1, !"air.fragment_input", !"generated(5colorDv4_Dh)", !"air.center", !"air.perspective", !"air.arg_type_name", !"half4", !"air.arg_name", !"color", !"air.arg_unused"}
!21 = !{i32 2, !"air.fragment_input", !"generated(11texcoord0_0Dv2_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float2", !"air.arg_name", !"texcoord0_0"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"surf"}
!23 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 32, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !24, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"ChromaticAberrationUniforms", !"air.arg_name", !"u"}
!24 = !{i32 0, i32 4, i32 0, !"half2", !"r_offset", i32 4, i32 4, i32 0, !"half2", !"g_offset", i32 8, i32 4, i32 0, !"half2", !"b_offset", i32 16, i32 8, i32 0, !"float2", !"uv_min", i32 24, i32 8, i32 0, !"float2", !"uv_max"}
!25 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.2}
!26 = !{!27, !27, i64 0}
!27 = !{!"omnipotent char", !28, i64 0}
!28 = !{!"Simple C++ TBAA"}
!29 = !{!30}
!30 = distinct !{!30, !31, !"air-alias-scope-arg(4)"}
!31 = distinct !{!31, !"air-alias-scopes(chromatic_aberration_lph)"}
!32 = !{!33}
!33 = distinct !{!33, !31, !"air-alias-scope-textures"}
