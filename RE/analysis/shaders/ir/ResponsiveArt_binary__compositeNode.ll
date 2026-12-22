source_filename = "compositeNode"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ColorMatrixNodeShaderArgument.28 = type { %"struct.metal::matrix.27", <4 x float> }
%"struct.metal::matrix.27" = type { [4 x <4 x float>] }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601017929, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @compositeNode(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %5, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %6, <2 x i32> noundef %7) local_unnamed_addr #0 {
  %9 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %7) #5
  %10 = fadd fast <2 x float> %9, splat (float 5.000000e-01)
  %11 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !28, !noalias !31
  %12 = tail call fast float @air.convert.f.f32.u.i32(i32 %11) #5
  %13 = insertelement <2 x float> undef, float %12, i64 0
  %14 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !28, !noalias !31
  %15 = tail call fast float @air.convert.f.f32.u.i32(i32 %14) #5
  %16 = insertelement <2 x float> %13, float %15, i64 1
  %17 = fdiv fast <2 x float> %10, %16
  %18 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %17, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %19 = extractvalue { <4 x half>, i8 } %18, 0
  %20 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 0
  %21 = load <4 x float>, ptr addrspace(2) %20, align 16, !tbaa.struct !36, !alias.scope !42, !noalias !43
  %22 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 1
  %23 = load <4 x float>, ptr addrspace(2) %22, align 16, !tbaa.struct !44, !alias.scope !42, !noalias !43
  %24 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 2
  %25 = load <4 x float>, ptr addrspace(2) %24, align 16, !tbaa.struct !45, !alias.scope !42, !noalias !43
  %26 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 3
  %27 = load <4 x float>, ptr addrspace(2) %26, align 16, !tbaa.struct !46, !alias.scope !42, !noalias !43
  %28 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %4, i64 0, i32 1
  %29 = load <4 x float>, ptr addrspace(2) %28, align 16, !tbaa.struct !47, !alias.scope !42, !noalias !43
  %30 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %21) #5
  %31 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %23) #5
  %32 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %25) #5
  %33 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %27) #5
  %34 = tail call fast half @air.dot.v4f16(<4 x half> %19, <4 x half> %30) #5
  %35 = insertelement <4 x half> undef, half %34, i64 0
  %36 = tail call fast half @air.dot.v4f16(<4 x half> %19, <4 x half> %31) #5
  %37 = insertelement <4 x half> %35, half %36, i64 1
  %38 = tail call fast half @air.dot.v4f16(<4 x half> %19, <4 x half> %32) #5
  %39 = insertelement <4 x half> %37, half %38, i64 2
  %40 = tail call fast half @air.dot.v4f16(<4 x half> %19, <4 x half> %33) #5
  %41 = insertelement <4 x half> %39, half %40, i64 3
  %42 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %29) #5
  %43 = fadd fast <4 x half> %41, %42
  %44 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %17, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %45 = extractvalue { <4 x half>, i8 } %44, 0
  %46 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %5, i64 0, i32 0, i32 0, i64 0
  %47 = load <4 x float>, ptr addrspace(2) %46, align 16, !tbaa.struct !36, !alias.scope !48, !noalias !49
  %48 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %5, i64 0, i32 0, i32 0, i64 1
  %49 = load <4 x float>, ptr addrspace(2) %48, align 16, !tbaa.struct !44, !alias.scope !48, !noalias !49
  %50 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %5, i64 0, i32 0, i32 0, i64 2
  %51 = load <4 x float>, ptr addrspace(2) %50, align 16, !tbaa.struct !45, !alias.scope !48, !noalias !49
  %52 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %5, i64 0, i32 0, i32 0, i64 3
  %53 = load <4 x float>, ptr addrspace(2) %52, align 16, !tbaa.struct !46, !alias.scope !48, !noalias !49
  %54 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %5, i64 0, i32 1
  %55 = load <4 x float>, ptr addrspace(2) %54, align 16, !tbaa.struct !47, !alias.scope !48, !noalias !49
  %56 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %47) #5
  %57 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %49) #5
  %58 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %51) #5
  %59 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %53) #5
  %60 = tail call fast half @air.dot.v4f16(<4 x half> %45, <4 x half> %56) #5
  %61 = insertelement <4 x half> undef, half %60, i64 0
  %62 = tail call fast half @air.dot.v4f16(<4 x half> %45, <4 x half> %57) #5
  %63 = insertelement <4 x half> %61, half %62, i64 1
  %64 = tail call fast half @air.dot.v4f16(<4 x half> %45, <4 x half> %58) #5
  %65 = insertelement <4 x half> %63, half %64, i64 2
  %66 = tail call fast half @air.dot.v4f16(<4 x half> %45, <4 x half> %59) #5
  %67 = insertelement <4 x half> %65, half %66, i64 3
  %68 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %55) #5
  %69 = fadd fast <4 x half> %67, %68
  %70 = load i32, ptr addrspace(2) %3, align 4, !tbaa !50, !alias.scope !52, !noalias !53
  switch i32 %70, label %119 [
    i32 0, label %71
    i32 1, label %96
    i32 2, label %110
    i32 3, label %112
    i32 4, label %114
    i32 5, label %117
  ]

71:                                               ; preds = %8
  %72 = extractelement <4 x half> %43, i64 3
  %73 = extractelement <4 x half> %69, i64 3
  %74 = fsub fast half 0xH3C00, %72
  %75 = fmul fast half %73, %74
  %76 = fadd fast half %75, %72
  %77 = fcmp fast ogt half %76, 0xH0000
  br i1 %77, label %78, label %92

78:                                               ; preds = %71
  %79 = shufflevector <4 x half> %43, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %80 = shufflevector <4 x half> %43, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %81 = fmul fast <3 x half> %79, %80
  %82 = shufflevector <4 x half> %69, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %83 = shufflevector <4 x half> %69, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %84 = insertelement <3 x half> poison, half %74, i64 0
  %85 = shufflevector <3 x half> %84, <3 x half> poison, <3 x i32> zeroinitializer
  %86 = fmul fast <3 x half> %83, %85
  %87 = fmul fast <3 x half> %86, %82
  %88 = fadd fast <3 x half> %87, %81
  %89 = insertelement <3 x half> poison, half %76, i64 0
  %90 = shufflevector <3 x half> %89, <3 x half> poison, <3 x i32> zeroinitializer
  %91 = fdiv fast <3 x half> %88, %90
  br label %92

92:                                               ; preds = %78, %71
  %93 = phi fast <3 x half> [ %91, %78 ], [ zeroinitializer, %71 ]
  %94 = shufflevector <3 x half> %93, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %95 = insertelement <4 x half> %94, half %76, i64 3
  br label %119

96:                                               ; preds = %8
  %97 = extractelement <4 x half> %43, i64 3
  %98 = extractelement <4 x half> %69, i64 3
  %99 = fsub fast half 0xH3C00, %97
  %100 = fmul fast half %98, %99
  %101 = fadd fast half %100, %97
  %102 = shufflevector <4 x half> %43, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %103 = shufflevector <4 x half> %69, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %104 = insertelement <3 x half> poison, half %99, i64 0
  %105 = shufflevector <3 x half> %104, <3 x half> poison, <3 x i32> zeroinitializer
  %106 = fmul fast <3 x half> %103, %105
  %107 = fadd fast <3 x half> %106, %102
  %108 = shufflevector <3 x half> %107, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %109 = insertelement <4 x half> %108, half %101, i64 3
  br label %119

110:                                              ; preds = %8
  %111 = fadd fast <4 x half> %69, %43
  br label %119

112:                                              ; preds = %8
  %113 = fsub fast <4 x half> %43, %69
  br label %119

114:                                              ; preds = %8
  %115 = fadd fast <4 x half> %69, %43
  %116 = fmul fast <4 x half> %115, splat (half 0xH3800)
  br label %119

117:                                              ; preds = %8
  %118 = fmul fast <4 x half> %69, %43
  br label %119

119:                                              ; preds = %117, %114, %112, %110, %96, %92, %8
  %120 = phi <4 x half> [ undef, %8 ], [ %118, %117 ], [ %116, %114 ], [ %113, %112 ], [ %111, %110 ], [ %109, %96 ], [ %95, %92 ]
  %121 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 0
  %122 = load <4 x float>, ptr addrspace(2) %121, align 16, !tbaa.struct !36, !alias.scope !54, !noalias !55
  %123 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 1
  %124 = load <4 x float>, ptr addrspace(2) %123, align 16, !tbaa.struct !44, !alias.scope !54, !noalias !55
  %125 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 2
  %126 = load <4 x float>, ptr addrspace(2) %125, align 16, !tbaa.struct !45, !alias.scope !54, !noalias !55
  %127 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 3
  %128 = load <4 x float>, ptr addrspace(2) %127, align 16, !tbaa.struct !46, !alias.scope !54, !noalias !55
  %129 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.28, ptr addrspace(2) %6, i64 0, i32 1
  %130 = load <4 x float>, ptr addrspace(2) %129, align 16, !tbaa.struct !47, !alias.scope !54, !noalias !55
  %131 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %122) #5
  %132 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %124) #5
  %133 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %126) #5
  %134 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %128) #5
  %135 = tail call fast half @air.dot.v4f16(<4 x half> %120, <4 x half> %131) #5
  %136 = insertelement <4 x half> undef, half %135, i64 0
  %137 = tail call fast half @air.dot.v4f16(<4 x half> %120, <4 x half> %132) #5
  %138 = insertelement <4 x half> %136, half %137, i64 1
  %139 = tail call fast half @air.dot.v4f16(<4 x half> %120, <4 x half> %133) #5
  %140 = insertelement <4 x half> %138, half %139, i64 2
  %141 = tail call fast half @air.dot.v4f16(<4 x half> %120, <4 x half> %134) #5
  %142 = insertelement <4 x half> %140, half %141, i64 3
  %143 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %130) #5
  %144 = fadd fast <4 x half> %142, %143
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %7, <4 x half> %144, i32 0, i32 2) #8, !alias.scope !28, !noalias !31
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v4f16(<4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!15 = !{ptr @compositeNode, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !24, !25, !26}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"inputTop"}
!20 = !{i32 2, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"inputBottom"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"int", !"air.arg_name", !"operation"}
!22 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"topPreCompositeColorMatrix"}
!23 = !{i32 0, i32 64, i32 0, !"float4x4", !"col1To4", i32 64, i32 16, i32 0, !"float4", !"col5"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 2, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"bottomPreCompositeColorMatrix"}
!25 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 3, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"postCompositeColorMatrix"}
!26 = !{i32 7, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!27 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!28 = !{!29}
!29 = distinct !{!29, !30, !"air-alias-scope-textures"}
!30 = distinct !{!30, !"air-alias-scopes(compositeNode)"}
!31 = !{!32, !33, !34, !35}
!32 = distinct !{!32, !30, !"air-alias-scope-arg(3)"}
!33 = distinct !{!33, !30, !"air-alias-scope-arg(4)"}
!34 = distinct !{!34, !30, !"air-alias-scope-arg(5)"}
!35 = distinct !{!35, !30, !"air-alias-scope-arg(6)"}
!36 = !{i64 0, i64 64, !37, i64 64, i64 16, !40}
!37 = !{!38, !38, i64 0}
!38 = !{!"omnipotent char", !39, i64 0}
!39 = !{!"Simple C++ TBAA"}
!40 = !{!41, !41, i64 0}
!41 = !{!"float", !38, i64 0}
!42 = !{!33}
!43 = !{!29, !32, !34, !35}
!44 = !{i64 0, i64 48, !37, i64 48, i64 16, !40}
!45 = !{i64 0, i64 32, !37, i64 32, i64 16, !40}
!46 = !{i64 0, i64 16, !37, i64 16, i64 16, !40}
!47 = !{i64 0, i64 16, !40}
!48 = !{!34}
!49 = !{!29, !32, !33, !35}
!50 = !{!51, !51, i64 0}
!51 = !{!"_ZTS24CompositeKernelOperation", !38, i64 0}
!52 = !{!32}
!53 = !{!29, !33, !34, !35}
!54 = !{!35}
!55 = !{!29, !32, !33, !34}
