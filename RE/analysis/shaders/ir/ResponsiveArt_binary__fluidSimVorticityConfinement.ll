source_filename = "fluidSimVorticityConfinement"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020416, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @fluidSimVorticityConfinement(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %3, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %4, <2 x i32> noundef %5) local_unnamed_addr #0 {
  %7 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !25, !noalias !28
  %8 = tail call fast float @air.convert.f.f32.u.i32(i32 %7) #6
  %9 = insertelement <2 x float> undef, float %8, i64 0
  %10 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !25, !noalias !28
  %11 = tail call fast float @air.convert.f.f32.u.i32(i32 %10) #6
  %12 = insertelement <2 x float> %9, float %11, i64 1
  %13 = fdiv fast <2 x float> splat (float 1.000000e+00), %12
  %14 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %5) #6
  %15 = fadd fast <2 x float> %14, splat (float 5.000000e-01)
  %16 = fmul fast <2 x float> %15, %13
  %17 = insertelement <2 x float> %13, float 0.000000e+00, i64 1
  %18 = fsub fast <2 x float> %16, %17
  %19 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %18, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %20 = extractvalue { <4 x half>, i8 } %19, 0
  %21 = extractelement <4 x half> %20, i64 0
  %22 = fadd fast <2 x float> %16, %17
  %23 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %22, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %24 = extractvalue { <4 x half>, i8 } %23, 0
  %25 = extractelement <4 x half> %24, i64 0
  %26 = insertelement <2 x float> %13, float 0.000000e+00, i64 0
  %27 = fsub fast <2 x float> %16, %26
  %28 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %27, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %29 = extractvalue { <4 x half>, i8 } %28, 0
  %30 = extractelement <4 x half> %29, i64 0
  %31 = fadd fast <2 x float> %16, %26
  %32 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %31, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %33 = extractvalue { <4 x half>, i8 } %32, 0
  %34 = extractelement <4 x half> %33, i64 0
  %35 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %16, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %36 = extractvalue { <4 x half>, i8 } %35, 0
  %37 = tail call fast half @air.fabs.f16(half %25) #6
  %38 = tail call fast half @air.fabs.f16(half %21) #6
  %39 = fsub fast half %37, %38
  %40 = tail call fast half @air.fabs.f16(half %34) #6
  %41 = tail call fast half @air.fabs.f16(half %30) #6
  %42 = fsub fast half %40, %41
  %43 = insertelement <2 x half> undef, half %39, i64 0
  %44 = insertelement <2 x half> %43, half %42, i64 1
  %45 = fmul fast <2 x half> %44, splat (half 0xH3800)
  %46 = tail call fast half @air.dot.v2f16(<2 x half> %45, <2 x half> %45) #6
  %47 = tail call fast half @air.sqrt.f16(half %46) #6
  %48 = fpext half %47 to float
  %49 = fadd fast float %48, 0x3F1A36E2E0000000
  %50 = fptrunc float %49 to half
  %51 = insertelement <2 x half> poison, half %50, i64 0
  %52 = shufflevector <2 x half> %51, <2 x half> poison, <2 x i32> zeroinitializer
  %53 = fdiv fast <2 x half> %45, %52
  %54 = extractelement <2 x half> %53, i64 1
  %55 = fneg fast half %54
  %56 = insertelement <2 x half> %53, half %55, i64 1
  %57 = shufflevector <4 x half> %36, <4 x half> undef, <2 x i32> zeroinitializer
  %58 = load float, ptr addrspace(2) %3, align 4, !tbaa !31, !alias.scope !35, !noalias !36
  %59 = fptrunc float %58 to half
  %60 = insertelement <2 x half> poison, half %59, i64 0
  %61 = shufflevector <2 x half> %60, <2 x half> poison, <2 x i32> zeroinitializer
  %62 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %16, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %63 = extractvalue { <4 x half>, i8 } %62, 0
  %64 = shufflevector <4 x half> %63, <4 x half> poison, <2 x i32> <i32 0, i32 1>
  %65 = load float, ptr addrspace(2) %4, align 4, !tbaa !31, !alias.scope !37, !noalias !38
  %66 = fptrunc float %65 to half
  %67 = insertelement <2 x half> poison, half %66, i64 0
  %68 = shufflevector <2 x half> %67, <2 x half> poison, <2 x i32> zeroinitializer
  %69 = fmul fast <2 x half> %61, %57
  %70 = fmul fast <2 x half> %69, %68
  %71 = fmul fast <2 x half> %70, %56
  %72 = fadd fast <2 x half> %71, %64
  %73 = shufflevector <2 x half> %72, <2 x half> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %74 = shufflevector <4 x half> %73, <4 x half> <half poison, half poison, half 0xH0000, half 0xH0000>, <4 x i32> <i32 0, i32 1, i32 6, i32 7>
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %5, <4 x half> %74, i32 0, i32 2) #8, !alias.scope !25, !noalias !28
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.sqrt.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v2f16(<2 x half>, <2 x half>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fabs.f16(half) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.sampler_states = !{!24}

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
!15 = !{ptr @fluidSimVorticityConfinement, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"omega"}
!20 = !{i32 2, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"u"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"epsilon"}
!22 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"deltaTime"}
!23 = !{i32 5, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!24 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!25 = !{!26}
!26 = distinct !{!26, !27, !"air-alias-scope-textures"}
!27 = distinct !{!27, !"air-alias-scopes(fluidSimVorticityConfinement)"}
!28 = !{!29, !30}
!29 = distinct !{!29, !27, !"air-alias-scope-arg(3)"}
!30 = distinct !{!30, !27, !"air-alias-scope-arg(4)"}
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !{!29}
!36 = !{!26, !30}
!37 = !{!30}
!38 = !{!26, !29}
