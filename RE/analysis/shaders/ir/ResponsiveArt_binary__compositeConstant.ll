source_filename = "compositeConstant"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ColorMatrixNodeShaderArgument.46 = type { %"struct.metal::matrix.45", <4 x float> }
%"struct.metal::matrix.45" = type { [4 x <4 x float>] }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601017929, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @compositeConstant(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %2, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(16) "air-buffer-no-alias" %3, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 1 captures(none) dereferenceable(1) "air-buffer-no-alias" %5, <2 x i32> noundef %6) local_unnamed_addr #0 {
  %8 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %6) #5
  %9 = fadd fast <2 x float> %8, splat (float 5.000000e-01)
  %10 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !27, !noalias !30
  %11 = tail call fast float @air.convert.f.f32.u.i32(i32 %10) #5
  %12 = insertelement <2 x float> undef, float %11, i64 0
  %13 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !27, !noalias !30
  %14 = tail call fast float @air.convert.f.f32.u.i32(i32 %13) #5
  %15 = insertelement <2 x float> %12, float %14, i64 1
  %16 = fdiv fast <2 x float> %9, %15
  %17 = load <4 x float>, ptr addrspace(2) %3, align 16, !tbaa !35, !alias.scope !39, !noalias !40
  %18 = tail call { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %16, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %19 = extractvalue { <4 x float>, i8 } %18, 0
  %20 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.46, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 0
  %21 = load <4 x float>, ptr addrspace(2) %20, align 16, !tbaa.struct !41, !alias.scope !43, !noalias !44
  %22 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.46, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 1
  %23 = load <4 x float>, ptr addrspace(2) %22, align 16, !tbaa.struct !45, !alias.scope !43, !noalias !44
  %24 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.46, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 2
  %25 = load <4 x float>, ptr addrspace(2) %24, align 16, !tbaa.struct !46, !alias.scope !43, !noalias !44
  %26 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.46, ptr addrspace(2) %4, i64 0, i32 0, i32 0, i64 3
  %27 = load <4 x float>, ptr addrspace(2) %26, align 16, !tbaa.struct !47, !alias.scope !43, !noalias !44
  %28 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.46, ptr addrspace(2) %4, i64 0, i32 1
  %29 = load <4 x float>, ptr addrspace(2) %28, align 16, !tbaa.struct !48, !alias.scope !43, !noalias !44
  %30 = tail call fast float @air.dot.v4f32(<4 x float> %19, <4 x float> %21) #5
  %31 = insertelement <4 x float> undef, float %30, i64 0
  %32 = tail call fast float @air.dot.v4f32(<4 x float> %19, <4 x float> %23) #5
  %33 = insertelement <4 x float> %31, float %32, i64 1
  %34 = tail call fast float @air.dot.v4f32(<4 x float> %19, <4 x float> %25) #5
  %35 = insertelement <4 x float> %33, float %34, i64 2
  %36 = tail call fast float @air.dot.v4f32(<4 x float> %19, <4 x float> %27) #5
  %37 = insertelement <4 x float> %35, float %36, i64 3
  %38 = fadd fast <4 x float> %37, %29
  %39 = load i8, ptr addrspace(2) %5, align 1, !tbaa !49, !range !51, !alias.scope !52, !noalias !53
  %40 = icmp eq i8 %39, 0
  %41 = select i1 %40, <4 x float> %38, <4 x float> %17
  %42 = select i1 %40, <4 x float> %17, <4 x float> %38
  %43 = load i32, ptr addrspace(2) %2, align 4, !tbaa !54, !alias.scope !56, !noalias !57
  switch i32 %43, label %92 [
    i32 0, label %44
    i32 1, label %69
    i32 2, label %83
    i32 3, label %85
    i32 4, label %87
    i32 5, label %90
  ]

44:                                               ; preds = %7
  %45 = extractelement <4 x float> %42, i64 3
  %46 = extractelement <4 x float> %41, i64 3
  %47 = fsub fast float 1.000000e+00, %45
  %48 = fmul fast float %47, %46
  %49 = fadd fast float %48, %45
  %50 = fcmp fast ogt float %49, 0.000000e+00
  br i1 %50, label %51, label %65

51:                                               ; preds = %44
  %52 = shufflevector <4 x float> %42, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %53 = shufflevector <4 x float> %42, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %54 = fmul fast <3 x float> %52, %53
  %55 = shufflevector <4 x float> %41, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %56 = shufflevector <4 x float> %41, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %57 = fmul fast <3 x float> %55, %56
  %58 = insertelement <3 x float> poison, float %47, i64 0
  %59 = shufflevector <3 x float> %58, <3 x float> poison, <3 x i32> zeroinitializer
  %60 = fmul fast <3 x float> %57, %59
  %61 = fadd fast <3 x float> %60, %54
  %62 = insertelement <3 x float> poison, float %49, i64 0
  %63 = shufflevector <3 x float> %62, <3 x float> poison, <3 x i32> zeroinitializer
  %64 = fdiv fast <3 x float> %61, %63
  br label %65

65:                                               ; preds = %51, %44
  %66 = phi fast <3 x float> [ %64, %51 ], [ zeroinitializer, %44 ]
  %67 = shufflevector <3 x float> %66, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %68 = insertelement <4 x float> %67, float %49, i64 3
  br label %92

69:                                               ; preds = %7
  %70 = extractelement <4 x float> %42, i64 3
  %71 = extractelement <4 x float> %41, i64 3
  %72 = fsub fast float 1.000000e+00, %70
  %73 = fmul fast float %72, %71
  %74 = fadd fast float %73, %70
  %75 = shufflevector <4 x float> %42, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %76 = shufflevector <4 x float> %41, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %77 = insertelement <3 x float> poison, float %72, i64 0
  %78 = shufflevector <3 x float> %77, <3 x float> poison, <3 x i32> zeroinitializer
  %79 = fmul fast <3 x float> %78, %76
  %80 = fadd fast <3 x float> %79, %75
  %81 = shufflevector <3 x float> %80, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %82 = insertelement <4 x float> %81, float %74, i64 3
  br label %92

83:                                               ; preds = %7
  %84 = fadd fast <4 x float> %41, %42
  br label %92

85:                                               ; preds = %7
  %86 = fsub fast <4 x float> %42, %41
  br label %92

87:                                               ; preds = %7
  %88 = fadd fast <4 x float> %41, %42
  %89 = fmul fast <4 x float> %88, splat (float 5.000000e-01)
  br label %92

90:                                               ; preds = %7
  %91 = fmul fast <4 x float> %41, %42
  br label %92

92:                                               ; preds = %90, %87, %85, %83, %69, %65, %7
  %93 = phi <4 x float> [ undef, %7 ], [ %91, %90 ], [ %89, %87 ], [ %86, %85 ], [ %84, %83 ], [ %82, %69 ], [ %68, %65 ]
  tail call void @air.write_texture_2d.v4f32(ptr addrspace(1) captures(none) %0, <2 x i32> %6, <4 x float> %93, i32 0, i32 2) #8, !alias.scope !27, !noalias !30
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f32(ptr addrspace(1) captures(none), <2 x i32>, <4 x float>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v4f32(<4 x float>, <4 x float>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x float>, i8 } @air.sample_texture_2d.v4f32(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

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
!15 = !{ptr @compositeConstant, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !24, !25}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<float, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<float, sample>", !"air.arg_name", !"input"}
!20 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"int", !"air.arg_name", !"operation"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 16, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 16, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"float4", !"air.arg_name", !"color"}
!22 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 2, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"inputPreCompositeColorMatrix"}
!23 = !{i32 0, i32 64, i32 0, !"float4x4", !"col1To4", i32 64, i32 16, i32 0, !"float4", !"col5"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 1, !"air.location_index", i32 3, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"bool", !"air.arg_name", !"inputOnTop"}
!25 = !{i32 6, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!26 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!27 = !{!28}
!28 = distinct !{!28, !29, !"air-alias-scope-textures"}
!29 = distinct !{!29, !"air-alias-scopes(compositeConstant)"}
!30 = !{!31, !32, !33, !34}
!31 = distinct !{!31, !29, !"air-alias-scope-arg(2)"}
!32 = distinct !{!32, !29, !"air-alias-scope-arg(3)"}
!33 = distinct !{!33, !29, !"air-alias-scope-arg(4)"}
!34 = distinct !{!34, !29, !"air-alias-scope-arg(5)"}
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{!32}
!40 = !{!28, !31, !33, !34}
!41 = !{i64 0, i64 64, !42, i64 64, i64 16, !35}
!42 = !{!37, !37, i64 0}
!43 = !{!33}
!44 = !{!28, !31, !32, !34}
!45 = !{i64 0, i64 48, !42, i64 48, i64 16, !35}
!46 = !{i64 0, i64 32, !42, i64 32, i64 16, !35}
!47 = !{i64 0, i64 16, !42, i64 16, i64 16, !35}
!48 = !{i64 0, i64 16, !35}
!49 = !{!50, !50, i64 0}
!50 = !{!"bool", !37, i64 0}
!51 = !{i8 0, i8 2}
!52 = !{!34}
!53 = !{!28, !31, !32, !33}
!54 = !{!55, !55, i64 0}
!55 = !{!"_ZTS24CompositeKernelOperation", !37, i64 0}
!56 = !{!31}
!57 = !{!28, !32, !33, !34}
