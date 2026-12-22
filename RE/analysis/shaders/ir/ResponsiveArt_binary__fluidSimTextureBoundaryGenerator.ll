source_filename = "fluidSimTextureBoundaryGenerator"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

; Function Attrs: mustprogress nounwind willreturn
define void @fluidSimTextureBoundaryGenerator(ptr addrspace(1) %0, <2 x i32> noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq <2 x i32> %1, zeroinitializer
  %4 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #4, !alias.scope !20
  %5 = insertelement <2 x i32> undef, i32 %4, i64 0
  %6 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #4, !alias.scope !20
  %7 = insertelement <2 x i32> %5, i32 %6, i64 1
  %8 = add <2 x i32> %7, splat (i32 -1)
  %9 = icmp eq <2 x i32> %8, %1
  %10 = extractelement <2 x i1> %3, i64 0
  %11 = extractelement <2 x i1> %9, i64 0
  %12 = extractelement <2 x i1> %3, i64 1
  %13 = extractelement <2 x i1> %9, i64 1
  %14 = select i1 %12, i1 true, i1 %13
  %15 = select i1 %10, i1 true, i1 %11
  %16 = select i1 %15, i1 %14, i1 false
  %17 = xor i1 %15, %14
  %18 = xor i1 %17, true
  %19 = tail call fast <2 x half> @air.convert.f.v2f16.u.v2i1(<2 x i1> %3) #5
  %20 = tail call fast <2 x half> @air.convert.f.v2f16.u.v2i1(<2 x i1> %9) #5
  %21 = fsub fast <2 x half> %19, %20
  %22 = and i1 %16, %18
  %23 = shufflevector <2 x half> %21, <2 x half> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %24 = tail call fast half @air.convert.f.f16.u.i1(i1 %22) #5
  %25 = insertelement <4 x half> %23, half 0xH0000, i64 3
  %26 = insertelement <4 x half> %25, half %24, i64 2
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %1, <4 x half> %26, i32 0, i32 2) #6, !alias.scope !20
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.convert.f.f16.u.i1(i1) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.u.v2i1(<2 x i1>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #3

attributes #0 = { mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!15 = !{ptr @fluidSimTextureBoundaryGenerator, !16, !17}
!16 = !{}
!17 = !{!18, !19}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!20 = !{!21}
!21 = distinct !{!21, !22, !"air-alias-scope-textures"}
!22 = distinct !{!22, !"air-alias-scopes(fluidSimTextureBoundaryGenerator)"}
