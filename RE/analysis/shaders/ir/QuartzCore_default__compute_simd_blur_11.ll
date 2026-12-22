source_filename = "compute_simd_blur_11"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::_imageblock_base.449" = type { ptr addrspace(4) }
%"struct.CA::OGL::Metal::ComputeSIMDBlurUniforms.451" = type { <2 x i16>, <2 x i16>, <2 x i16>, <2 x i16>, i16, half }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nounwind
define void @compute_simd_blur_11(%"struct.metal::_imageblock_base.449" %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef align 4 dereferenceable(20) "air-buffer-no-alias" %3, ptr addrspace(2) noundef "air-buffer-no-alias" %4, <2 x i16> noundef %5, <2 x i16> noundef %6, <2 x i16> noundef %7, i16 noundef %8, i16 noundef %9) local_unnamed_addr #0 {
  tail call fastcc void @_Z17compute_simd_blurILt11EEvN5metal10imageblockI16ComputeColorDataNS0_26imageblock_layout_explicitEvEENS0_9texture2dIDhLNS0_6accessE1ELNS0_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal23ComputeSIMDBlurUniformsEPU11MTLconstantKDhDv2_tSI_SI_tt(%"struct.metal::_imageblock_base.449" %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef align 4 dereferenceable(20) %3, ptr addrspace(2) noundef %4, <2 x i16> noundef %5, <2 x i16> noundef %6, <2 x i16> noundef %7, i16 noundef zeroext %8, i16 noundef zeroext %9) #8
  ret void
}

; Function Attrs: convergent inlinehint nounwind
define internal fastcc void @_Z17compute_simd_blurILt11EEvN5metal10imageblockI16ComputeColorDataNS0_26imageblock_layout_explicitEvEENS0_9texture2dIDhLNS0_6accessE1ELNS0_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal23ComputeSIMDBlurUniformsEPU11MTLconstantKDhDv2_tSI_SI_tt(%"struct.metal::_imageblock_base.449" %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef align 4 dereferenceable(20) %3, ptr addrspace(2) noundef %4, <2 x i16> noundef %5, <2 x i16> noundef %6, <2 x i16> noundef %7, i16 noundef zeroext %8, i16 noundef zeroext %9) unnamed_addr #1 {
  %11 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeSIMDBlurUniforms.451", ptr addrspace(2) %3, i64 0, i32 4
  %12 = load i16, ptr addrspace(2) %11, align 4, !tbaa !30
  %13 = icmp ne i16 %12, 0
  %14 = select i1 %13, i16 %8, i16 %9
  %15 = insertelement <2 x i16> undef, i16 %14, i64 0
  %16 = select i1 %13, i16 %9, i16 %8
  %17 = insertelement <2 x i16> %15, i16 %16, i64 1
  %18 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeSIMDBlurUniforms.451", ptr addrspace(2) %3, i64 0, i32 3
  %19 = load <2 x i16>, ptr addrspace(2) %18, align 4, !tbaa !36
  %20 = mul <2 x i16> %19, %7
  %21 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeSIMDBlurUniforms.451", ptr addrspace(2) %3, i64 0, i32 0
  %22 = load <2 x i16>, ptr addrspace(2) %21, align 4, !tbaa !36
  %23 = add <2 x i16> %22, %20
  %24 = add <2 x i16> %23, %17
  %25 = tail call ptr addrspace(2) @air.get_read_sampler() #9
  %26 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) %25, <2 x i16> %24, <2 x i16> zeroinitializer, i16 0, i32 1) #10
  %27 = freeze { <4 x half>, i8 } %26
  %28 = extractvalue { <4 x half>, i8 } %27, 0
  %29 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeSIMDBlurUniforms.451", ptr addrspace(2) %3, i64 0, i32 2
  %30 = load <2 x i16>, ptr addrspace(2) %29, align 4, !tbaa !36
  %31 = add <2 x i16> %24, %30
  %32 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) %25, <2 x i16> %31, <2 x i16> zeroinitializer, i16 0, i32 1) #10
  %33 = extractvalue { <4 x half>, i8 } %32, 0
  %34 = tail call i16 @air.get_simdgroup_size.i16() #11
  br label %50

35:                                               ; preds = %50
  %36 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeSIMDBlurUniforms.451", ptr addrspace(2) %3, i64 0, i32 5
  %37 = load half, ptr addrspace(2) %36, align 2, !tbaa !37
  %38 = insertelement <3 x half> poison, half %37, i64 0
  %39 = shufflevector <3 x half> %38, <3 x half> poison, <3 x i32> zeroinitializer
  %40 = shufflevector <4 x half> %59, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %41 = fmul fast <3 x half> %39, %40
  %42 = shufflevector <3 x half> %41, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %43 = shufflevector <4 x half> %42, <4 x half> %59, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %44 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %17, i32 0, i16 0) #12
  %45 = bitcast ptr addrspace(4) %44 to ptr addrspace(4)
  store <4 x half> %43, ptr addrspace(4) %45, align 8, !tbaa !36
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #13
  %46 = extractelement <2 x i16> %6, i64 0
  %47 = extractelement <2 x i16> %6, i64 1
  %48 = or i16 %46, %47
  %49 = icmp eq i16 %48, 0
  br i1 %49, label %62, label %65

50:                                               ; preds = %50, %10
  %51 = phi <4 x half> [ zeroinitializer, %10 ], [ %59, %50 ]
  %52 = phi i16 [ 0, %10 ], [ %60, %50 ]
  %53 = zext i16 %52 to i64
  %54 = getelementptr inbounds half, ptr addrspace(2) %4, i64 %53
  %55 = load half, ptr addrspace(2) %54, align 2, !tbaa !38
  %56 = insertelement <4 x half> poison, half %55, i64 0
  %57 = shufflevector <4 x half> %56, <4 x half> poison, <4 x i32> zeroinitializer
  %58 = tail call fast <4 x half> @air.simd_shuffle_and_fill_down.v4f16(<4 x half> %28, <4 x half> %33, i16 %52, i16 %34) #13
  %59 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %57, <4 x half> %58, <4 x half> %51) #11
  %60 = add nuw nsw i16 %52, 1
  %61 = icmp eq i16 %60, 11
  br i1 %61, label %35, label %50, !llvm.loop !39

62:                                               ; preds = %35
  %63 = shl <2 x i16> %7, splat (i16 5)
  %64 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #12
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %2, ptr addrspace(4) captures(none) %64, i1 true, <2 x i16> zeroinitializer, <2 x i16> splat (i16 32), <2 x i16> %63, i16 0, i1 false, i32 2) #14
  br label %65

65:                                               ; preds = %62, %35
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none), ptr addrspace(4) captures(none), i1, <2 x i16>, <2 x i16>, <2 x i16>, i16, i1, i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare ptr addrspace(4) @air.imageblock_data(<2 x i16>, i32, i16) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.fma.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nounwind willreturn
declare <4 x half> @air.simd_shuffle_and_fill_down.v4f16(<4 x half>, <4 x half>, i16, i16) local_unnamed_addr #5

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.wg.barrier(i32, i32, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i16 @air.get_simdgroup_size.i16() local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2), <2 x i16>, <2 x i16>, i16, i32) local_unnamed_addr #6

; Function Attrs: mustprogress nofree nounwind willreturn memory(inaccessiblemem: read)
declare ptr addrspace(2) @air.get_read_sampler() local_unnamed_addr #7

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="32" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent inlinehint nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree nounwind willreturn memory(read) }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #5 = { convergent mustprogress nounwind willreturn }
attributes #6 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #7 = { mustprogress nofree nounwind willreturn memory(inaccessiblemem: read) }
attributes #8 = { convergent nobuiltin "no-builtins" }
attributes #9 = { nounwind willreturn memory(inaccessiblemem: read) }
attributes #10 = { nounwind willreturn memory(argmem: read) }
attributes #11 = { nounwind willreturn memory(none) }
attributes #12 = { nounwind willreturn memory(read) }
attributes #13 = { convergent nounwind willreturn }
attributes #14 = { nounwind willreturn memory(argmem: readwrite) }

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
!15 = !{ptr @compute_simd_blur_11, !16, !17}
!16 = !{}
!17 = !{!18, !20, !21, !22, !24, !25, !26, !27, !28, !29}
!18 = !{i32 0, !"air.imageblock", !"explicit", !"air.imageblock_data_size", i32 8, !"air.struct_type_info", !19, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"imageblock<ComputeColorData, layout_explicit>", !"air.arg_name", !"block"}
!19 = !{i32 0, i32 8, i32 0, !"half4", !"data"}
!20 = !{i32 1, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.read", !"air.arg_type_name", !"texture2d<half, read>", !"air.arg_name", !"in_tex"}
!21 = !{i32 2, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"out_tex"}
!22 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 20, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"CA::OGL::Metal::ComputeSIMDBlurUniforms", !"air.arg_name", !"uniforms"}
!23 = !{i32 0, i32 4, i32 0, !"ushort2", !"src_offset", i32 4, i32 4, i32 0, !"ushort2", !"dst_offset", i32 8, i32 4, i32 0, !"ushort2", !"fill_offset", i32 12, i32 4, i32 0, !"ushort2", !"group_size", i32 16, i32 2, i32 0, !"ushort", !"horizontal", i32 18, i32 2, i32 0, !"half", !"edr_scale"}
!24 = !{i32 4, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"half", !"air.arg_name", !"weights"}
!25 = !{i32 5, !"air.thread_position_in_grid", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"gid"}
!26 = !{i32 6, !"air.thread_position_in_threadgroup", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tid"}
!27 = !{i32 7, !"air.threadgroup_position_in_grid", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"group_pos"}
!28 = !{i32 8, !"air.thread_index_in_simdgroup", !"air.arg_type_name", !"ushort", !"air.arg_name", !"simd_lane"}
!29 = !{i32 9, !"air.simdgroup_index_in_threadgroup", !"air.arg_type_name", !"ushort", !"air.arg_name", !"simd_group"}
!30 = !{!31, !32, i64 16}
!31 = !{!"_ZTSN2CA3OGL5Metal23ComputeSIMDBlurUniformsE", !32, i64 0, !32, i64 4, !32, i64 8, !32, i64 12, !32, i64 16, !35, i64 18}
!32 = !{!"short", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !{!"half", !33, i64 0}
!36 = !{!33, !33, i64 0}
!37 = !{!31, !35, i64 18}
!38 = !{!35, !35, i64 0}
!39 = distinct !{!39, !40}
!40 = !{!"llvm.loop.mustprogress"}
