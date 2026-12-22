source_filename = "composite_kernel"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @composite_kernel(<2 x i32> noundef %0, <2 x i32> noundef %1, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %2, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %3, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %4, ptr addrspace(1) %5, ptr addrspace(1) %6, ptr addrspace(1) %7, ptr addrspace(1) %8) local_unnamed_addr #0 {
  %10 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %5, i32 0) #5, !alias.scope !28, !noalias !31
  %11 = insertelement <2 x i32> undef, i32 %10, i64 0
  %12 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %5, i32 0) #5, !alias.scope !28, !noalias !31
  %13 = insertelement <2 x i32> %11, i32 %12, i64 1
  %14 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #5, !alias.scope !28, !noalias !31
  %15 = insertelement <2 x i32> undef, i32 %14, i64 0
  %16 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %8, i32 0) #5, !alias.scope !28, !noalias !31
  %17 = insertelement <2 x i32> %15, i32 %16, i64 1
  %18 = sub <2 x i32> %17, %13
  %19 = sdiv <2 x i32> %18, splat (i32 2)
  %20 = add <2 x i32> %19, %0
  %21 = tail call fast <2 x float> @air.convert.f.v2f32.s.v2i32(<2 x i32> %20) #6
  %22 = fadd fast <2 x float> %21, splat (float 5.000000e-01)
  %23 = tail call fast <2 x float> @air.convert.f.v2f32.s.v2i32(<2 x i32> %17) #6
  %24 = fdiv fast <2 x float> %22, %23
  %25 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %8, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %24, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %26 = extractvalue { <4 x half>, i8 } %25, 0
  %27 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %0) #6
  %28 = fadd fast <2 x float> %27, splat (float 5.000000e-01)
  %29 = tail call fast <2 x float> @air.convert.f.v2f32.s.v2i32(<2 x i32> %13) #6
  %30 = fdiv fast <2 x float> %28, %29
  %31 = load float, ptr addrspace(2) %3, align 4, !tbaa !35, !alias.scope !39, !noalias !40
  %32 = fmul fast float %31, 0x3F847AE140000000
  %33 = tail call fast float @air.fast_fract.f32(float %32) #6
  %34 = fadd fast <2 x float> %30, <float 1.562500e-02, float 0.000000e+00>
  %35 = shufflevector <2 x float> %34, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %36 = insertelement <3 x float> %35, float %33, i64 2
  %37 = tail call { <4 x float>, i8 } @air.sample_texture_3d.v4f32(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <3 x float> %36, i1 true, <3 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %38 = extractvalue { <4 x float>, i8 } %37, 0
  %39 = extractelement <4 x float> %38, i64 0
  %40 = fadd fast <2 x float> %30, <float -1.562500e-02, float -0.000000e+00>
  %41 = shufflevector <2 x float> %40, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %42 = insertelement <3 x float> %41, float %33, i64 2
  %43 = tail call { <4 x float>, i8 } @air.sample_texture_3d.v4f32(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <3 x float> %42, i1 true, <3 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %44 = extractvalue { <4 x float>, i8 } %43, 0
  %45 = extractelement <4 x float> %44, i64 0
  %46 = fsub fast float %39, %45
  %47 = fadd fast <2 x float> %30, <float 0.000000e+00, float 1.562500e-02>
  %48 = shufflevector <2 x float> %47, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %49 = insertelement <3 x float> %48, float %33, i64 2
  %50 = tail call { <4 x float>, i8 } @air.sample_texture_3d.v4f32(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <3 x float> %49, i1 true, <3 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %51 = extractvalue { <4 x float>, i8 } %50, 0
  %52 = extractelement <4 x float> %51, i64 0
  %53 = fadd fast <2 x float> %30, <float -0.000000e+00, float -1.562500e-02>
  %54 = shufflevector <2 x float> %53, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %55 = insertelement <3 x float> %54, float %33, i64 2
  %56 = tail call { <4 x float>, i8 } @air.sample_texture_3d.v4f32(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <3 x float> %55, i1 true, <3 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %57 = extractvalue { <4 x float>, i8 } %56, 0
  %58 = extractelement <4 x float> %57, i64 0
  %59 = fsub fast float %52, %58
  %60 = fmul fast float %59, 5.000000e-01
  %61 = insertelement <2 x float> undef, float %60, i64 0
  %62 = fmul fast float %46, -5.000000e-01
  %63 = insertelement <2 x float> %61, float %62, i64 1
  %64 = fmul fast <2 x float> %30, splat (float 3.125000e-02)
  %65 = fadd fast <2 x float> %64, splat (float -1.562500e-02)
  %66 = load float, ptr addrspace(2) %4, align 4, !tbaa !35, !alias.scope !41, !noalias !42
  %67 = fneg fast float %66
  %68 = insertelement <2 x float> poison, float %67, i64 0
  %69 = shufflevector <2 x float> %68, <2 x float> poison, <2 x i32> zeroinitializer
  %70 = fmul fast <2 x float> %69, %65
  %71 = fadd fast <2 x float> %63, %70
  %72 = fmul fast <2 x float> %71, splat (float 5.000000e-01)
  %73 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %6, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %30, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %74 = extractvalue { <4 x half>, i8 } %73, 0
  %75 = fadd fast <2 x float> %72, %30
  %76 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %6, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %75, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %77 = extractvalue { <4 x half>, i8 } %76, 0
  %78 = fsub fast <4 x half> splat (half 0xH3C00), %74
  %79 = fmul fast <4 x half> %78, splat (half 0xH399A)
  %80 = fmul fast <4 x half> %79, %77
  %81 = fmul fast <4 x half> %74, splat (half 0xH34CD)
  %82 = fadd fast <4 x half> %80, %81
  %83 = extractelement <4 x half> %26, i64 3
  %84 = fsub fast half 0xH3C00, %83
  %85 = insertelement <4 x half> poison, half %84, i64 0
  %86 = shufflevector <4 x half> %85, <4 x half> poison, <4 x i32> zeroinitializer
  %87 = fmul fast <4 x half> %82, %86
  %88 = load float, ptr addrspace(2) %2, align 4, !tbaa !35, !alias.scope !43, !noalias !44
  %89 = fptrunc float %88 to half
  %90 = insertelement <4 x half> poison, half %89, i64 0
  %91 = shufflevector <4 x half> %90, <4 x half> poison, <4 x i32> zeroinitializer
  %92 = fmul fast <4 x half> %87, %91
  %93 = tail call fast <4 x half> @air.clamp.v4f16(<4 x half> %92, <4 x half> zeroinitializer, <4 x half> splat (half 0xH3C00)) #6
  %94 = fadd fast <4 x half> %93, %26
  %95 = tail call fast <4 x half> @air.clamp.v4f16(<4 x half> %94, <4 x half> zeroinitializer, <4 x half> splat (half 0xH3C00)) #6
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %5, <2 x i32> %0, <4 x half> %95, i32 0, i32 2) #8, !alias.scope !28, !noalias !31
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.clamp.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_3d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <3 x float>, i1, <3 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.s.v2i32(<2 x i32>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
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
!15 = !{ptr @composite_kernel, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23, !24, !25, !26}
!18 = !{i32 0, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"thread_id"}
!19 = !{i32 1, !"air.threads_per_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"thread_count", !"air.arg_unused"}
!20 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"decay"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"time"}
!22 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 2, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"direction"}
!23 = !{i32 5, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"src_tex"}
!24 = !{i32 6, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"src_tex_smp"}
!25 = !{i32 7, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture3d<float, sample>", !"air.arg_name", !"noise_tex"}
!26 = !{i32 8, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"dst_tex_smp"}
!27 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!28 = !{!29}
!29 = distinct !{!29, !30, !"air-alias-scope-textures"}
!30 = distinct !{!30, !"air-alias-scopes(composite_kernel)"}
!31 = !{!32, !33, !34}
!32 = distinct !{!32, !30, !"air-alias-scope-arg(2)"}
!33 = distinct !{!33, !30, !"air-alias-scope-arg(3)"}
!34 = distinct !{!34, !30, !"air-alias-scope-arg(4)"}
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{!33}
!40 = !{!32, !34, !29}
!41 = !{!34}
!42 = !{!32, !33, !29}
!43 = !{!32}
!44 = !{!33, !34, !29}
