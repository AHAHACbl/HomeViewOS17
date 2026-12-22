source_filename = "rampNode"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.RampArguments.35 = type { i32, i32, i32 }
%struct.RampKey.36 = type { float, <4 x float> }

; Function Attrs: mustprogress nounwind
define void @rampNode(ptr addrspace(1) %0, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(12) "air-buffer-no-alias" %1, ptr addrspace(2) noundef readonly captures(none) "air-buffer-no-alias" %2, <2 x i32> noundef %3) local_unnamed_addr #0 {
  %5 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %3) #4
  %6 = fadd fast <2 x float> %5, splat (float 5.000000e-01)
  %7 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !24, !noalias !27
  %8 = tail call fast float @air.convert.f.f32.u.i32(i32 %7) #4
  %9 = insertelement <2 x float> undef, float %8, i64 0
  %10 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !24, !noalias !27
  %11 = tail call fast float @air.convert.f.f32.u.i32(i32 %10) #4
  %12 = insertelement <2 x float> %9, float %11, i64 1
  %13 = fdiv fast <2 x float> %6, %12
  %14 = getelementptr inbounds %struct.RampArguments.35, ptr addrspace(2) %1, i64 0, i32 0
  %15 = load i32, ptr addrspace(2) %14, align 4, !tbaa !30, !alias.scope !37, !noalias !38
  switch i32 %15, label %20 [
    i32 0, label %16
    i32 1, label %18
  ]

16:                                               ; preds = %4
  %17 = extractelement <2 x float> %13, i64 0
  br label %20

18:                                               ; preds = %4
  %19 = extractelement <2 x float> %13, i64 1
  br label %20

20:                                               ; preds = %18, %16, %4
  %21 = phi float [ 0.000000e+00, %4 ], [ %19, %18 ], [ %17, %16 ]
  %22 = insertelement <4 x float> poison, float %21, i64 0
  %23 = shufflevector <4 x float> %22, <4 x float> poison, <4 x i32> zeroinitializer
  %24 = getelementptr inbounds %struct.RampArguments.35, ptr addrspace(2) %1, i64 0, i32 2
  %25 = load i32, ptr addrspace(2) %24, align 4, !tbaa !39, !alias.scope !37, !noalias !38
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %70, label %27

27:                                               ; preds = %20
  %28 = getelementptr inbounds %struct.RampKey.36, ptr addrspace(2) %2, i64 0, i32 1
  %29 = load <4 x float>, ptr addrspace(2) %28, align 16, !tbaa !40, !alias.scope !41, !noalias !42
  %30 = icmp sgt i32 %25, 1
  br i1 %30, label %31, label %70

31:                                               ; preds = %27
  %32 = getelementptr inbounds %struct.RampArguments.35, ptr addrspace(2) %1, i64 0, i32 1
  %33 = load i32, ptr addrspace(2) %32, align 4, !tbaa !43, !alias.scope !37, !noalias !38
  %34 = getelementptr inbounds %struct.RampKey.36, ptr addrspace(2) %2, i64 0, i32 0
  %35 = load float, ptr addrspace(2) %34, align 16, !tbaa.struct !44, !alias.scope !41, !noalias !42
  %36 = add nsw i32 %25, -2
  br label %37

37:                                               ; preds = %67, %31
  %38 = phi float [ %35, %31 ], [ %44, %67 ]
  %39 = phi <4 x float> [ %29, %31 ], [ %68, %67 ]
  %40 = phi i32 [ 0, %31 ], [ %41, %67 ]
  %41 = add nuw nsw i32 %40, 1
  %42 = zext i32 %41 to i64
  %43 = getelementptr inbounds %struct.RampKey.36, ptr addrspace(2) %2, i64 %42, i32 0
  %44 = load float, ptr addrspace(2) %43, align 16, !tbaa.struct !44, !alias.scope !41, !noalias !42
  %45 = getelementptr inbounds %struct.RampKey.36, ptr addrspace(2) %2, i64 %42, i32 1
  %46 = load <4 x float>, ptr addrspace(2) %45, align 16, !tbaa.struct !47, !alias.scope !41, !noalias !42
  switch i32 %33, label %67 [
    i32 0, label %47
    i32 1, label %54
  ]

47:                                               ; preds = %37
  %48 = insertelement <4 x float> poison, float %38, i64 0
  %49 = shufflevector <4 x float> %48, <4 x float> poison, <4 x i32> zeroinitializer
  %50 = insertelement <4 x float> poison, float %44, i64 0
  %51 = shufflevector <4 x float> %50, <4 x float> poison, <4 x i32> zeroinitializer
  %52 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %49, <4 x float> %51, <4 x float> %23) #4
  %53 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %39, <4 x float> %46, <4 x float> %52) #4
  br label %67

54:                                               ; preds = %37
  %55 = insertelement <4 x float> poison, float %38, i64 0
  %56 = insertelement <4 x float> poison, float %44, i64 0
  %57 = fsub fast <4 x float> %22, %55
  %58 = fsub fast <4 x float> %56, %55
  %59 = fdiv fast <4 x float> %57, %58
  %60 = shufflevector <4 x float> %59, <4 x float> poison, <4 x i32> zeroinitializer
  %61 = tail call fast <4 x float> @air.fast_clamp.v4f32(<4 x float> %60, <4 x float> zeroinitializer, <4 x float> splat (float 1.000000e+00)) #4
  %62 = fmul fast <4 x float> %61, %61
  %63 = fmul fast <4 x float> %61, splat (float 2.000000e+00)
  %64 = fsub fast <4 x float> splat (float 3.000000e+00), %63
  %65 = fmul fast <4 x float> %62, %64
  %66 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %39, <4 x float> %46, <4 x float> %65) #4
  br label %67

67:                                               ; preds = %54, %47, %37
  %68 = phi <4 x float> [ %39, %37 ], [ %66, %54 ], [ %53, %47 ]
  %69 = icmp eq i32 %40, %36
  br i1 %69, label %70, label %37, !llvm.loop !48

70:                                               ; preds = %67, %27, %20
  %71 = phi <4 x float> [ zeroinitializer, %20 ], [ %29, %27 ], [ %68, %67 ]
  tail call void @air.write_texture_2d.v4f32(ptr addrspace(1) captures(none) %0, <2 x i32> %3, <4 x float> %71, i32 0, i32 2) #6, !alias.scope !24, !noalias !27
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f32(ptr addrspace(1) captures(none), <2 x i32>, <4 x float>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.mix.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.fast_clamp.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

attributes #0 = { mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { nounwind willreturn memory(none) }
attributes #5 = { nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}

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
!15 = !{ptr @rampNode, !16, !17}
!16 = !{}
!17 = !{!18, !19, !21, !23}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<float, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 12, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !20, !"air.arg_type_size", i32 12, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"RampArguments", !"air.arg_name", !"arguments"}
!20 = !{i32 0, i32 4, i32 0, !"int", !"type", i32 4, i32 4, i32 0, !"int", !"interpolationMode", i32 8, i32 4, i32 0, !"int", !"rampKeysLength"}
!21 = !{i32 2, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !22, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"RampKey", !"air.arg_name", !"rampKeys"}
!22 = !{i32 0, i32 4, i32 0, !"float", !"position", i32 16, i32 16, i32 0, !"float4", !"color"}
!23 = !{i32 3, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!24 = !{!25}
!25 = distinct !{!25, !26, !"air-alias-scope-textures"}
!26 = distinct !{!26, !"air-alias-scopes(rampNode)"}
!27 = !{!28, !29}
!28 = distinct !{!28, !26, !"air-alias-scope-arg(1)"}
!29 = distinct !{!29, !26, !"air-alias-scope-arg(2)"}
!30 = !{!31, !32, i64 0}
!31 = !{!"_ZTS13RampArguments", !32, i64 0, !35, i64 4, !36, i64 8}
!32 = !{!"_ZTS8RampType", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !{!"_ZTS21RampInterpolationMode", !33, i64 0}
!36 = !{!"int", !33, i64 0}
!37 = !{!28}
!38 = !{!25, !29}
!39 = !{!31, !36, i64 8}
!40 = !{!33, !33, i64 0}
!41 = !{!29}
!42 = !{!25, !28}
!43 = !{!31, !35, i64 4}
!44 = !{i64 0, i64 4, !45, i64 16, i64 16, !45}
!45 = !{!46, !46, i64 0}
!46 = !{!"float", !33, i64 0}
!47 = !{i64 0, i64 16, !45}
!48 = distinct !{!48, !49}
!49 = !{!"llvm.loop.mustprogress"}
