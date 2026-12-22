source_filename = "spectralRings"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.GlassGlowUniforms = type { float, <2 x float>, [4 x [3 x <2 x float>]] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nounwind
define void @spectralRings(ptr addrspace(1) %0, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(112) "air-buffer-no-alias" %1, <2 x i32> noundef %2) local_unnamed_addr #0 {
  %4 = extractelement <2 x i32> %2, i64 0
  %5 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #4, !alias.scope !22, !noalias !25
  %6 = icmp ult i32 %4, %5
  br i1 %6, label %7, label %71

7:                                                ; preds = %3
  %8 = extractelement <2 x i32> %2, i64 1
  %9 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #4, !alias.scope !22, !noalias !25
  %10 = icmp ult i32 %8, %9
  br i1 %10, label %11, label %71

11:                                               ; preds = %7
  %12 = getelementptr inbounds %struct.GlassGlowUniforms, ptr addrspace(2) %1, i64 0, i32 1
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !27, !alias.scope !25, !noalias !22
  %14 = extractelement <2 x float> %13, i64 0
  %15 = fmul fast float %14, 2.000000e+00
  %16 = extractelement <2 x float> %13, i64 1
  %17 = fmul fast float %16, 2.000000e+00
  %18 = tail call fast float @air.fast_fmax.f32(float %15, float %17) #5
  %19 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %2) #5
  %20 = insertelement <2 x float> undef, float %18, i64 0
  %21 = shufflevector <2 x float> %20, <2 x float> poison, <2 x i32> zeroinitializer
  %22 = fdiv fast <2 x float> %19, %21
  %23 = fadd fast <2 x float> %22, splat (float -5.000000e-01)
  br label %24

24:                                               ; preds = %24, %11
  %25 = phi <3 x half> [ splat (half 0xH3C00), %11 ], [ %63, %24 ]
  %26 = phi i32 [ 0, %11 ], [ %64, %24 ]
  %27 = zext i32 %26 to i64
  %28 = getelementptr inbounds %struct.GlassGlowUniforms, ptr addrspace(2) %1, i64 0, i32 2, i64 %27, i64 0
  %29 = load <2 x float>, ptr addrspace(2) %28, align 8, !tbaa !30, !alias.scope !25, !noalias !22
  %30 = getelementptr inbounds %struct.GlassGlowUniforms, ptr addrspace(2) %1, i64 0, i32 2, i64 %27, i64 1
  %31 = load <2 x float>, ptr addrspace(2) %30, align 8, !tbaa !30, !alias.scope !25, !noalias !22
  %32 = getelementptr inbounds %struct.GlassGlowUniforms, ptr addrspace(2) %1, i64 0, i32 2, i64 %27, i64 2
  %33 = load <2 x float>, ptr addrspace(2) %32, align 8, !tbaa !30, !alias.scope !25, !noalias !22
  %34 = fsub fast <2 x float> %23, %29
  %35 = tail call fast float @air.dot.v2f32(<2 x float> %34, <2 x float> %34) #5
  %36 = tail call fast float @air.fast_sqrt.f32(float %35) #5
  %37 = fsub fast <2 x float> %23, %31
  %38 = tail call fast float @air.dot.v2f32(<2 x float> %37, <2 x float> %37) #5
  %39 = tail call fast float @air.fast_sqrt.f32(float %38) #5
  %40 = fsub fast <2 x float> %23, %33
  %41 = tail call fast float @air.dot.v2f32(<2 x float> %40, <2 x float> %40) #5
  %42 = tail call fast float @air.fast_sqrt.f32(float %41) #5
  %43 = fptrunc float %36 to half
  %44 = insertelement <3 x half> undef, half %43, i64 0
  %45 = fptrunc float %39 to half
  %46 = insertelement <3 x half> %44, half %45, i64 1
  %47 = fptrunc float %42 to half
  %48 = insertelement <3 x half> %46, half %47, i64 2
  %49 = fadd fast <3 x half> %48, splat (half 0xHB4CD)
  %50 = fmul fast <3 x half> %49, splat (half 0xH4AAC)
  %51 = tail call fast <3 x half> @air.clamp.v3f16(<3 x half> %50, <3 x half> zeroinitializer, <3 x half> splat (half 0xH3C00)) #5
  %52 = fmul fast <3 x half> %51, %51
  %53 = fmul fast <3 x half> %51, splat (half 0xH4000)
  %54 = fsub fast <3 x half> splat (half 0xH4200), %53
  %55 = fmul fast <3 x half> %52, %54
  %56 = fmul fast <3 x half> %49, splat (half 0xHCAA9)
  %57 = tail call fast <3 x half> @air.clamp.v3f16(<3 x half> %56, <3 x half> zeroinitializer, <3 x half> splat (half 0xH3C00)) #5
  %58 = fmul fast <3 x half> %57, splat (half 0xH4000)
  %59 = fsub fast <3 x half> splat (half 0xH4200), %58
  %60 = fmul fast <3 x half> %57, %57
  %61 = fmul fast <3 x half> %60, %59
  %62 = fadd fast <3 x half> %61, %55
  %63 = fmul fast <3 x half> %62, %25
  %64 = add nuw nsw i32 %26, 1
  %65 = icmp eq i32 %64, 4
  br i1 %65, label %66, label %24, !llvm.loop !32

66:                                               ; preds = %24
  %67 = fsub fast <3 x half> splat (half 0xH3C00), %63
  %68 = tail call fast half @air.dot.v3f16(<3 x half> %67, <3 x half> <half 0xH34C9, half 0xH38B2, half 0xH2F4C>) #5
  %69 = shufflevector <3 x half> %67, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %70 = insertelement <4 x half> %69, half %68, i64 3
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %2, <4 x half> %70, i32 0, i32 2) #6, !alias.scope !22, !noalias !25
  br label %71

71:                                               ; preds = %66, %7, %3
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v3f16(<3 x half>, <3 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.clamp.v3f16(<3 x half>, <3 x half>, <3 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sqrt.f32(float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

attributes #0 = { mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { nounwind willreturn memory(argmem: read) }
attributes #5 = { nounwind willreturn memory(none) }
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
!15 = !{ptr @spectralRings, !16, !17}
!16 = !{}
!17 = !{!18, !19, !21}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"outTexture"}
!19 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 112, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !20, !"air.arg_type_size", i32 112, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"GlassGlowUniforms", !"air.arg_name", !"uniforms"}
!20 = !{i32 0, i32 4, i32 0, !"float", !"time", i32 8, i32 8, i32 0, !"float2", !"size", i32 16, i32 8, i32 12, !"float2", !"ringPositions"}
!21 = !{i32 2, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!22 = !{!23}
!23 = distinct !{!23, !24, !"air-alias-scope-textures"}
!24 = distinct !{!24, !"air-alias-scopes(spectralRings)"}
!25 = !{!26}
!26 = distinct !{!26, !24, !"air-alias-scope-arg(1)"}
!27 = !{!28, !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !28, i64 0}
!32 = distinct !{!32, !33}
!33 = !{!"llvm.loop.mustprogress"}
