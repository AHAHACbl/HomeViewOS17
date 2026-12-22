source_filename = "computeCopy"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@__air_sampler_state.2 = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601020416, i64 0], align 8
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601017856, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @computeCopy(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %2, <2 x i32> noundef %3) local_unnamed_addr #0 {
  %5 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %3) #5
  %6 = fadd fast <2 x float> %5, splat (float 5.000000e-01)
  %7 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !25, !noalias !28
  %8 = tail call fast float @air.convert.f.f32.u.i32(i32 %7) #5
  %9 = insertelement <2 x float> undef, float %8, i64 0
  %10 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !25, !noalias !28
  %11 = tail call fast float @air.convert.f.f32.u.i32(i32 %10) #5
  %12 = insertelement <2 x float> %9, float %11, i64 1
  %13 = fdiv fast <2 x float> %6, %12
  %14 = load i32, ptr addrspace(2) %2, align 4, !tbaa !30, !alias.scope !28, !noalias !25
  switch i32 %14, label %112 [
    i32 0, label %15
    i32 1, label %18
    i32 2, label %21
  ]

15:                                               ; preds = %4
  %16 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %13, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %17 = extractvalue { <4 x half>, i8 } %16, 0
  br label %112

18:                                               ; preds = %4
  %19 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %13, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %20 = extractvalue { <4 x half>, i8 } %19, 0
  br label %112

21:                                               ; preds = %4
  %22 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %1, i32 0) #6, !alias.scope !25, !noalias !28
  %23 = tail call fast float @air.convert.f.f32.u.i32(i32 %22) #5
  %24 = insertelement <2 x float> undef, float %23, i64 0
  %25 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %1, i32 0) #6, !alias.scope !25, !noalias !28
  %26 = tail call fast float @air.convert.f.f32.u.i32(i32 %25) #5
  %27 = insertelement <2 x float> %24, float %26, i64 1
  %28 = fadd fast <2 x float> %27, splat (float 5.000000e-01)
  %29 = fmul fast <2 x float> %28, %13
  %30 = fadd fast <2 x float> %29, splat (float -5.000000e-01)
  %31 = tail call fast <2 x float> @air.fast_trunc.v2f32(<2 x float> %30) #5
  %32 = fsub <2 x float> %30, %31
  %33 = bitcast <2 x float> %30 to <2 x i32>
  %34 = and <2 x i32> %33, splat (i32 2147483647)
  %35 = icmp eq <2 x i32> %34, splat (i32 2139095040)
  %36 = and <2 x i32> %33, splat (i32 -2147483648)
  %37 = bitcast <2 x float> %32 to <2 x i32>
  %38 = and <2 x i32> %37, splat (i32 2147483647)
  %39 = select <2 x i1> %35, <2 x i32> zeroinitializer, <2 x i32> %38
  %40 = or <2 x i32> %39, %36
  %41 = bitcast <2 x i32> %40 to <2 x float>
  %42 = fadd fast <2 x float> %31, splat (float 5.000000e-01)
  %43 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %41) #5
  %44 = fmul fast <2 x half> %43, %43
  %45 = fmul fast <2 x half> %44, %43
  %46 = fmul fast <2 x half> %43, splat (half 0xH4200)
  %47 = fmul fast <2 x half> %44, splat (half 0xH4200)
  %48 = fadd fast <2 x half> %46, %45
  %49 = fsub fast <2 x half> splat (half 0xH3C00), %48
  %50 = fadd fast <2 x half> %49, %47
  %51 = fmul fast <2 x half> %50, splat (half 0xH3155)
  %52 = fmul fast <2 x half> %45, splat (half 0xHC200)
  %53 = fadd fast <2 x half> %46, splat (half 0xH3C00)
  %54 = fadd fast <2 x half> %53, %47
  %55 = fadd fast <2 x half> %54, %52
  %56 = fmul fast <2 x half> %55, splat (half 0xH3155)
  %57 = fmul fast <2 x half> %45, splat (half 0xH3155)
  %58 = fadd fast <2 x half> %57, %56
  %59 = fadd fast <2 x half> %58, %51
  %60 = fsub fast <2 x half> splat (half 0xH3C00), %59
  %61 = fadd fast <2 x half> %60, %51
  %62 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %42) #5
  %63 = fadd fast <2 x half> %62, splat (half 0xHBC00)
  %64 = fdiv fast <2 x half> %60, %61
  %65 = fadd fast <2 x half> %63, %64
  %66 = fadd fast <2 x half> %56, %57
  %67 = fadd fast <2 x half> %62, splat (half 0xH3C00)
  %68 = fdiv fast <2 x half> %57, %66
  %69 = fadd fast <2 x half> %67, %68
  %70 = extractelement <2 x half> %61, i64 0
  %71 = extractelement <2 x half> %61, i64 1
  %72 = fmul fast half %70, %71
  %73 = insertelement <4 x half> poison, half %72, i64 0
  %74 = shufflevector <4 x half> %73, <4 x half> poison, <4 x i32> zeroinitializer
  %75 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %65) #5
  %76 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %75, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %77 = extractvalue { <4 x half>, i8 } %76, 0
  %78 = fmul fast <4 x half> %74, %77
  %79 = extractelement <2 x half> %66, i64 0
  %80 = fmul fast half %71, %79
  %81 = insertelement <4 x half> poison, half %80, i64 0
  %82 = shufflevector <4 x half> %81, <4 x half> poison, <4 x i32> zeroinitializer
  %83 = extractelement <2 x half> %69, i64 0
  %84 = fpext half %83 to float
  %85 = insertelement <2 x float> undef, float %84, i64 0
  %86 = extractelement <2 x half> %65, i64 1
  %87 = fpext half %86 to float
  %88 = insertelement <2 x float> %85, float %87, i64 1
  %89 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %88, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %90 = extractvalue { <4 x half>, i8 } %89, 0
  %91 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %82, <4 x half> %90, <4 x half> %78) #5
  %92 = extractelement <2 x half> %66, i64 1
  %93 = fmul fast half %70, %92
  %94 = insertelement <4 x half> poison, half %93, i64 0
  %95 = shufflevector <4 x half> %94, <4 x half> poison, <4 x i32> zeroinitializer
  %96 = extractelement <2 x half> %65, i64 0
  %97 = fpext half %96 to float
  %98 = insertelement <2 x float> undef, float %97, i64 0
  %99 = extractelement <2 x half> %69, i64 1
  %100 = fpext half %99 to float
  %101 = insertelement <2 x float> %98, float %100, i64 1
  %102 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %101, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %103 = extractvalue { <4 x half>, i8 } %102, 0
  %104 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %95, <4 x half> %103, <4 x half> %91) #5
  %105 = fmul fast half %79, %92
  %106 = insertelement <4 x half> poison, half %105, i64 0
  %107 = shufflevector <4 x half> %106, <4 x half> poison, <4 x i32> zeroinitializer
  %108 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %69) #5
  %109 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.2, <2 x float> %108, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %110 = extractvalue { <4 x half>, i8 } %109, 0
  %111 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %107, <4 x half> %110, <4 x half> %104) #5
  br label %112

112:                                              ; preds = %21, %18, %15, %4
  %113 = phi <4 x half> [ undef, %4 ], [ %111, %21 ], [ %20, %18 ], [ %17, %15 ]
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %3, <4 x half> %113, i32 0, i32 2) #8, !alias.scope !25, !noalias !28
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.fma.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_trunc.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { nounwind willreturn memory(none) }
attributes #6 = { nounwind willreturn memory(argmem: read) }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.sampler_states = !{!22, !23, !24}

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
!15 = !{ptr @computeCopy, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"input"}
!20 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"int", !"air.arg_name", !"copySampleMode"}
!21 = !{i32 3, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!22 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.2}
!23 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!24 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!25 = !{!26}
!26 = distinct !{!26, !27, !"air-alias-scope-textures"}
!27 = distinct !{!27, !"air-alias-scopes(computeCopy)"}
!28 = !{!29}
!29 = distinct !{!29, !27, !"air-alias-scope-arg(2)"}
!30 = !{!31, !31, i64 0}
!31 = !{!"_ZTS14CopySampleMode", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
