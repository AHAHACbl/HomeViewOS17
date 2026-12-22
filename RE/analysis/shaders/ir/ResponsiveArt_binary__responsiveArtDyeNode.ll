source_filename = "responsiveArtDyeNode"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ResponsiveArtDyeArguments = type { float, i32, i8 }
%struct.ResponsiveArtDyeInstance = type { <2 x float>, float, <4 x float> }

; Function Attrs: mustprogress nounwind
define void @responsiveArtDyeNode(ptr addrspace(1) %0, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(12) "air-buffer-no-alias" %1, ptr addrspace(2) noundef readonly captures(none) "air-buffer-no-alias" %2, <2 x i32> noundef %3) local_unnamed_addr #0 {
  %5 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %3) #4
  %6 = fadd fast <2 x float> %5, splat (float 5.000000e-01)
  %7 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !24, !noalias !27
  %8 = tail call fast float @air.convert.f.f32.u.i32(i32 %7) #4
  %9 = insertelement <2 x float> undef, float %8, i64 0
  %10 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !24, !noalias !27
  %11 = tail call fast float @air.convert.f.f32.u.i32(i32 %10) #4
  %12 = insertelement <2 x float> %9, float %11, i64 1
  %13 = fdiv fast <2 x float> %6, %12
  %14 = getelementptr inbounds %struct.ResponsiveArtDyeArguments, ptr addrspace(2) %1, i64 0, i32 2
  %15 = load i8, ptr addrspace(2) %14, align 4, !tbaa !30, !range !37, !alias.scope !38, !noalias !39
  %16 = icmp eq i8 %15, 0
  %17 = getelementptr inbounds %struct.ResponsiveArtDyeArguments, ptr addrspace(2) %1, i64 0, i32 0
  %18 = load float, ptr addrspace(2) %17, align 4
  %19 = getelementptr inbounds %struct.ResponsiveArtDyeArguments, ptr addrspace(2) %1, i64 0, i32 1
  %20 = load i32, ptr addrspace(2) %19, align 4
  %21 = icmp sgt i32 %20, 0
  br i1 %16, label %60, label %22

22:                                               ; preds = %4
  br i1 %21, label %23, label %56

23:                                               ; preds = %23, %22
  %24 = phi <2 x half> [ %53, %23 ], [ zeroinitializer, %22 ]
  %25 = phi i32 [ %54, %23 ], [ 0, %22 ]
  %26 = zext i32 %25 to i64
  %27 = getelementptr inbounds %struct.ResponsiveArtDyeInstance, ptr addrspace(2) %2, i64 %26, i32 0
  %28 = load <2 x float>, ptr addrspace(2) %27, align 16, !tbaa !40, !alias.scope !41, !noalias !42
  %29 = fsub fast <2 x float> %13, %28
  %30 = extractelement <2 x float> %29, i64 0
  %31 = fmul fast float %30, %18
  %32 = insertelement <2 x float> %29, float %31, i64 0
  %33 = tail call fast float @air.dot.v2f32(<2 x float> %32, <2 x float> %32) #4
  %34 = tail call fast float @air.fast_sqrt.f32(float %33) #4
  %35 = getelementptr inbounds %struct.ResponsiveArtDyeInstance, ptr addrspace(2) %2, i64 %26, i32 1
  %36 = load float, ptr addrspace(2) %35, align 8, !tbaa !43, !alias.scope !41, !noalias !42
  %37 = fdiv fast float %34, %36
  %38 = fsub fast float 1.000000e+00, %37
  %39 = fmul fast float %38, 0x3FE5555560000000
  %40 = tail call fast float @air.fast_clamp.f32(float %39, float 0.000000e+00, float 1.000000e+00) #4
  %41 = fmul fast float %40, %40
  %42 = fmul fast float %40, 2.000000e+00
  %43 = fsub fast float 3.000000e+00, %42
  %44 = fmul fast float %41, %43
  %45 = fptrunc float %44 to half
  %46 = insertelement <2 x half> poison, half %45, i64 0
  %47 = shufflevector <2 x half> %46, <2 x half> poison, <2 x i32> zeroinitializer
  %48 = getelementptr inbounds %struct.ResponsiveArtDyeInstance, ptr addrspace(2) %2, i64 %26, i32 2
  %49 = load <4 x float>, ptr addrspace(2) %48, align 16, !alias.scope !41, !noalias !42
  %50 = shufflevector <4 x float> %49, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %51 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %50) #4
  %52 = fmul fast <2 x half> %47, %51
  %53 = fadd fast <2 x half> %52, %24
  %54 = add nuw nsw i32 %25, 1
  %55 = icmp eq i32 %54, %20
  br i1 %55, label %56, label %23, !llvm.loop !45

56:                                               ; preds = %23, %22
  %57 = phi <2 x half> [ zeroinitializer, %22 ], [ %53, %23 ]
  %58 = shufflevector <2 x half> %57, <2 x half> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %59 = insertelement <3 x half> %58, half 0xH0000, i64 2
  br label %94

60:                                               ; preds = %4
  br i1 %21, label %61, label %94

61:                                               ; preds = %61, %60
  %62 = phi <3 x half> [ %91, %61 ], [ zeroinitializer, %60 ]
  %63 = phi i32 [ %92, %61 ], [ 0, %60 ]
  %64 = zext i32 %63 to i64
  %65 = getelementptr inbounds %struct.ResponsiveArtDyeInstance, ptr addrspace(2) %2, i64 %64, i32 0
  %66 = load <2 x float>, ptr addrspace(2) %65, align 16, !tbaa !40, !alias.scope !41, !noalias !42
  %67 = fsub fast <2 x float> %13, %66
  %68 = extractelement <2 x float> %67, i64 0
  %69 = fmul fast float %68, %18
  %70 = insertelement <2 x float> %67, float %69, i64 0
  %71 = tail call fast float @air.dot.v2f32(<2 x float> %70, <2 x float> %70) #4
  %72 = tail call fast float @air.fast_sqrt.f32(float %71) #4
  %73 = getelementptr inbounds %struct.ResponsiveArtDyeInstance, ptr addrspace(2) %2, i64 %64, i32 1
  %74 = load float, ptr addrspace(2) %73, align 8, !tbaa !43, !alias.scope !41, !noalias !42
  %75 = fdiv fast float %72, %74
  %76 = fsub fast float 1.000000e+00, %75
  %77 = fmul fast float %76, 0x3FE5555560000000
  %78 = tail call fast float @air.fast_clamp.f32(float %77, float 0.000000e+00, float 1.000000e+00) #4
  %79 = fmul fast float %78, %78
  %80 = fmul fast float %78, 2.000000e+00
  %81 = fsub fast float 3.000000e+00, %80
  %82 = fmul fast float %79, %81
  %83 = fptrunc float %82 to half
  %84 = insertelement <3 x half> poison, half %83, i64 0
  %85 = shufflevector <3 x half> %84, <3 x half> poison, <3 x i32> zeroinitializer
  %86 = getelementptr inbounds %struct.ResponsiveArtDyeInstance, ptr addrspace(2) %2, i64 %64, i32 2
  %87 = load <4 x float>, ptr addrspace(2) %86, align 16, !alias.scope !41, !noalias !42
  %88 = shufflevector <4 x float> %87, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %89 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %88) #4
  %90 = fmul fast <3 x half> %85, %89
  %91 = fadd fast <3 x half> %90, %62
  %92 = add nuw nsw i32 %63, 1
  %93 = icmp eq i32 %92, %20
  br i1 %93, label %94, label %61, !llvm.loop !47

94:                                               ; preds = %61, %60, %56
  %95 = phi <3 x half> [ %59, %56 ], [ zeroinitializer, %60 ], [ %91, %61 ]
  %96 = shufflevector <3 x half> %95, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %97 = insertelement <4 x half> %96, half 0xH3C00, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %3, <4 x half> %97, i32 0, i32 2) #6, !alias.scope !24, !noalias !27
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

attributes #0 = { mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!15 = !{ptr @responsiveArtDyeNode, !16, !17}
!16 = !{}
!17 = !{!18, !19, !21, !23}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 12, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !20, !"air.arg_type_size", i32 12, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"ResponsiveArtDyeArguments", !"air.arg_name", !"arguments"}
!20 = !{i32 0, i32 4, i32 0, !"float", !"aspectRatio", i32 4, i32 4, i32 0, !"int", !"numInstances", i32 8, i32 1, i32 0, !"bool", !"velocityTreatment"}
!21 = !{i32 2, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !22, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ResponsiveArtDyeInstance", !"air.arg_name", !"instances"}
!22 = !{i32 0, i32 8, i32 0, !"float2", !"normalizedPoint", i32 8, i32 4, i32 0, !"float", !"radius", i32 16, i32 16, i32 0, !"float4", !"color"}
!23 = !{i32 3, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!24 = !{!25}
!25 = distinct !{!25, !26, !"air-alias-scope-textures"}
!26 = distinct !{!26, !"air-alias-scopes(responsiveArtDyeNode)"}
!27 = !{!28, !29}
!28 = distinct !{!28, !26, !"air-alias-scope-arg(1)"}
!29 = distinct !{!29, !26, !"air-alias-scope-arg(2)"}
!30 = !{!31, !36, i64 8}
!31 = !{!"_ZTS25ResponsiveArtDyeArguments", !32, i64 0, !35, i64 4, !36, i64 8}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !{!"int", !33, i64 0}
!36 = !{!"bool", !33, i64 0}
!37 = !{i8 0, i8 2}
!38 = !{!28}
!39 = !{!25, !29}
!40 = !{!33, !33, i64 0}
!41 = !{!29}
!42 = !{!25, !28}
!43 = !{!44, !32, i64 8}
!44 = !{!"_ZTS24ResponsiveArtDyeInstance", !32, i64 0, !32, i64 8, !32, i64 16}
!45 = distinct !{!45, !46}
!46 = !{!"llvm.loop.mustprogress"}
!47 = distinct !{!47, !46}
