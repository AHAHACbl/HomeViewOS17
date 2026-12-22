source_filename = "narrow_blur_27_compute"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::_imageblock_base.345" = type { ptr addrspace(4) }
%"struct.CA::OGL::Metal::ComputeBlurUniforms.347" = type { [8 x <2 x float>], [2 x <4 x float>], [4 x i32], <2 x i16>, half, half, <2 x float>, <2 x float>, <4 x float>, <2 x float>, i32, i32, i8, i32, [8 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.5 = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8

; Function Attrs: convergent nounwind
define void @narrow_blur_27_compute(%"struct.metal::_imageblock_base.345" %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef align 16 dereferenceable(192) "air-buffer-no-alias" %3, <2 x i16> noundef %4, <2 x i16> noundef %5, <2 x i16> noundef %6) local_unnamed_addr #0 {
  %8 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 3
  %9 = load <2 x i16>, ptr addrspace(2) %8, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %10 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 10
  %11 = load i32, ptr addrspace(2) %10, align 8, !tbaa !36, !alias.scope !31, !noalias !34
  %12 = trunc i32 %11 to i16
  %13 = insertelement <2 x i16> undef, i16 %12, i64 0
  %14 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 11
  %15 = load i32, ptr addrspace(2) %14, align 4, !tbaa !43, !alias.scope !31, !noalias !34
  %16 = trunc i32 %15 to i16
  %17 = insertelement <2 x i16> %13, i16 %16, i64 1
  %18 = mul <2 x i16> %17, %9
  %19 = add <2 x i16> %18, %4
  %20 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16> %19) #7
  %21 = fadd fast <2 x float> %20, splat (float 5.000000e-01)
  %22 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 6
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !28, !alias.scope !31, !noalias !34
  %24 = fmul fast <2 x float> %23, %21
  %25 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 7
  %26 = load <2 x float>, ptr addrspace(2) %25, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %27 = fadd fast <2 x float> %24, %26
  %28 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 8
  %29 = load <4 x float>, ptr addrspace(2) %28, align 16, !alias.scope !31, !noalias !34
  %30 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %31 = fmul fast <2 x float> %30, %27
  %32 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %33 = fadd fast <2 x float> %31, %32
  %34 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 9
  %35 = load <2 x float>, ptr addrspace(2) %34, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %36 = fmul fast <2 x float> %33, %35
  %37 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 4
  %38 = load half, ptr addrspace(2) %37, align 4, !tbaa !44, !alias.scope !31, !noalias !34
  %39 = fcmp fast une half %38, 0xH0000
  %40 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 0, i64 0
  %41 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 1, i64 0
  %42 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 5
  %43 = load half, ptr addrspace(2) %42, align 2, !tbaa !45
  br i1 %39, label %44, label %46

44:                                               ; preds = %7
  %45 = tail call fast fastcc <4 x half> @_Z21narrow_blur_27_sampleIDv4_fLb1EEDv4_DhN5metal9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_DhS7_NS2_7samplerE(ptr addrspace(1) %1, ptr addrspace(2) noundef %40, ptr addrspace(2) noundef %41, half noundef %43, <2 x float> noundef %36, ptr addrspace(2) @__air_sampler_state.5) #8
  br label %48

46:                                               ; preds = %7
  %47 = tail call fast fastcc <4 x half> @_Z21narrow_blur_27_sampleIDv4_fLb0EEDv4_DhN5metal9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_DhS7_NS2_7samplerE(ptr addrspace(1) %1, ptr addrspace(2) noundef %40, ptr addrspace(2) noundef %41, half noundef %43, <2 x float> noundef %36, ptr addrspace(2) @__air_sampler_state.5) #8
  br label %48

48:                                               ; preds = %46, %44
  %49 = phi <4 x half> [ %45, %44 ], [ %47, %46 ]
  %50 = add <2 x i16> %17, %6
  %51 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 2, i64 0
  %52 = extractelement <2 x i16> %50, i64 0
  %53 = zext i16 %52 to i32
  %54 = extractelement <2 x i16> %9, i64 0
  %55 = zext i16 %54 to i32
  %56 = mul nuw nsw i32 %53, %55
  %57 = load i32, ptr addrspace(2) %51, align 16, !tbaa !46, !alias.scope !31, !noalias !34
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %62

59:                                               ; preds = %48
  %60 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %61 = load i32, ptr addrspace(2) %60, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  br label %86

62:                                               ; preds = %48
  %63 = extractelement <2 x i16> %50, i64 1
  %64 = zext i16 %63 to i32
  %65 = extractelement <2 x i16> %9, i64 1
  %66 = zext i16 %65 to i32
  %67 = mul nuw nsw i32 %64, %66
  %68 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %69 = load i32, ptr addrspace(2) %68, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  %70 = icmp slt i32 %67, %69
  br i1 %70, label %86, label %71

71:                                               ; preds = %62
  %72 = add nuw nsw i32 %53, 1
  %73 = mul nuw nsw i32 %72, %55
  %74 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %75 = load i32, ptr addrspace(2) %74, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %76 = icmp sle i32 %73, %75
  %77 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %78 = add nuw nsw i32 %64, 1
  %79 = mul nuw nsw i32 %78, %66
  %80 = load i32, ptr addrspace(2) %77, align 4
  %81 = icmp sle i32 %79, %80
  %82 = select i1 %76, i1 %81, i1 false
  br i1 %82, label %83, label %86

83:                                               ; preds = %71
  %84 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #9
  %85 = bitcast ptr addrspace(4) %84 to ptr addrspace(4)
  store <4 x half> %49, ptr addrspace(4) %85, align 8, !tbaa !28
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #10
  br label %147

86:                                               ; preds = %71, %62, %59
  %87 = phi i32 [ %61, %59 ], [ %69, %62 ], [ %69, %71 ]
  %88 = extractelement <2 x float> %20, i64 0
  %89 = tail call fast float @air.convert.f.f32.s.i32(i32 %57) #7
  %90 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %91 = load i32, ptr addrspace(2) %90, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %92 = tail call fast float @air.convert.f.f32.s.i32(i32 %91) #7
  %93 = fadd fast float %92, -1.000000e+00
  %94 = tail call fast float @air.fast_clamp.f32(float %88, float %89, float %93) #7
  %95 = insertelement <2 x float> undef, float %94, i64 0
  %96 = extractelement <2 x float> %20, i64 1
  %97 = tail call fast float @air.convert.f.f32.s.i32(i32 %87) #7
  %98 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %99 = load i32, ptr addrspace(2) %98, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  %100 = tail call fast float @air.convert.f.f32.s.i32(i32 %99) #7
  %101 = fadd fast float %100, -1.000000e+00
  %102 = tail call fast float @air.fast_clamp.f32(float %96, float %97, float %101) #7
  %103 = insertelement <2 x float> %95, float %102, i64 1
  %104 = fadd fast <2 x float> %103, splat (float 5.000000e-01)
  %105 = fmul fast <2 x float> %104, %23
  %106 = fadd fast <2 x float> %105, %26
  %107 = fmul fast <2 x float> %106, %30
  %108 = fadd fast <2 x float> %107, %32
  %109 = fmul fast <2 x float> %108, %35
  %110 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %109, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %111 = extractvalue { <4 x half>, i8 } %110, 0
  %112 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.347", ptr addrspace(2) %3, i64 0, i32 12
  %113 = load i8, ptr addrspace(2) %112, align 16, !tbaa !47, !range !48, !alias.scope !31, !noalias !34
  %114 = icmp eq i8 %113, 0
  %115 = extractelement <2 x i16> %19, i64 0
  %116 = zext i16 %115 to i32
  %117 = icmp sgt i32 %57, %116
  br i1 %114, label %132, label %118

118:                                              ; preds = %86
  br i1 %117, label %128, label %119

119:                                              ; preds = %118
  %120 = extractelement <2 x i16> %19, i64 1
  %121 = zext i16 %120 to i32
  %122 = icmp sgt i32 %87, %121
  br i1 %122, label %128, label %123

123:                                              ; preds = %119
  %124 = icmp sgt i32 %91, %116
  %125 = icmp sgt i32 %99, %121
  %126 = select i1 %124, i1 %125, i1 false
  %127 = select i1 %126, <4 x half> %49, <4 x half> %111
  br label %128

128:                                              ; preds = %123, %119, %118
  %129 = phi <4 x half> [ %111, %119 ], [ %111, %118 ], [ %127, %123 ]
  %130 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #9
  %131 = bitcast ptr addrspace(4) %130 to ptr addrspace(4)
  store <4 x half> %129, ptr addrspace(4) %131, align 8, !tbaa !28
  br label %146

132:                                              ; preds = %86
  br i1 %117, label %142, label %133

133:                                              ; preds = %132
  %134 = extractelement <2 x i16> %19, i64 1
  %135 = zext i16 %134 to i32
  %136 = icmp sgt i32 %87, %135
  br i1 %136, label %142, label %137

137:                                              ; preds = %133
  %138 = icmp sgt i32 %91, %116
  %139 = icmp sgt i32 %99, %135
  %140 = select i1 %138, i1 %139, i1 false
  %141 = select i1 %140, <4 x half> %49, <4 x half> zeroinitializer
  br label %142

142:                                              ; preds = %137, %133, %132
  %143 = phi <4 x half> [ zeroinitializer, %133 ], [ zeroinitializer, %132 ], [ %141, %137 ]
  %144 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #9
  %145 = bitcast ptr addrspace(4) %144 to ptr addrspace(4)
  store <4 x half> %143, ptr addrspace(4) %145, align 8, !tbaa !28
  br label %146

146:                                              ; preds = %142, %128
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #10
  br label %147

147:                                              ; preds = %146, %83
  %148 = extractelement <2 x i16> %5, i64 0
  %149 = extractelement <2 x i16> %5, i64 1
  %150 = or i16 %148, %149
  %151 = icmp eq i16 %150, 0
  br i1 %151, label %152, label %155

152:                                              ; preds = %147
  %153 = mul <2 x i16> %50, %9
  %154 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #9
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %2, ptr addrspace(4) captures(none) %154, i1 true, <2 x i16> zeroinitializer, <2 x i16> %9, <2 x i16> %153, i16 0, i1 false, i32 2) #12
  br label %155

155:                                              ; preds = %152, %147
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none), ptr addrspace(4) captures(none), i1, <2 x i16>, <2 x i16>, <2 x i16>, i16, i1, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare ptr addrspace(4) @air.imageblock_data(<2 x i16>, i32, i16) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.wg.barrier(i32, i32, i32) local_unnamed_addr #3

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #5

; Function Attrs: convergent inlinehint mustprogress nounwind
define internal fastcc <4 x half> @_Z21narrow_blur_27_sampleIDv4_fLb0EEDv4_DhN5metal9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_DhS7_NS2_7samplerE(ptr addrspace(1) %0, ptr addrspace(2) noundef %1, ptr addrspace(2) noundef %2, half noundef %3, <2 x float> noundef %4, ptr addrspace(2) %5) unnamed_addr #6 {
  %7 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 6
  %8 = load <2 x float>, ptr addrspace(2) %7, align 8, !tbaa !49
  %9 = fsub fast <2 x float> %4, %8
  %10 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %9, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %11 = extractvalue { <4 x half>, i8 } %10, 0
  %12 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 5
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !49
  %14 = fsub fast <2 x float> %4, %13
  %15 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %14, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %16 = extractvalue { <4 x half>, i8 } %15, 0
  %17 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 4
  %18 = load <2 x float>, ptr addrspace(2) %17, align 8, !tbaa !49
  %19 = fsub fast <2 x float> %4, %18
  %20 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %21 = extractvalue { <4 x half>, i8 } %20, 0
  %22 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 3
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !49
  %24 = fsub fast <2 x float> %4, %23
  %25 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %24, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %26 = extractvalue { <4 x half>, i8 } %25, 0
  %27 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 2
  %28 = load <2 x float>, ptr addrspace(2) %27, align 8, !tbaa !49
  %29 = fsub fast <2 x float> %4, %28
  %30 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %29, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %31 = extractvalue { <4 x half>, i8 } %30, 0
  %32 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 1
  %33 = load <2 x float>, ptr addrspace(2) %32, align 8, !tbaa !49
  %34 = fsub fast <2 x float> %4, %33
  %35 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %34, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %36 = extractvalue { <4 x half>, i8 } %35, 0
  %37 = load <2 x float>, ptr addrspace(2) %1, align 8, !tbaa !49
  %38 = fsub fast <2 x float> %4, %37
  %39 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %38, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %40 = extractvalue { <4 x half>, i8 } %39, 0
  %41 = fadd fast <2 x float> %37, %4
  %42 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %43 = extractvalue { <4 x half>, i8 } %42, 0
  %44 = fadd fast <2 x float> %33, %4
  %45 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %46 = extractvalue { <4 x half>, i8 } %45, 0
  %47 = fadd fast <2 x float> %28, %4
  %48 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %47, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %49 = extractvalue { <4 x half>, i8 } %48, 0
  %50 = fadd fast <2 x float> %23, %4
  %51 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %50, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %52 = extractvalue { <4 x half>, i8 } %51, 0
  %53 = fadd fast <2 x float> %18, %4
  %54 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %53, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %55 = extractvalue { <4 x half>, i8 } %54, 0
  %56 = fadd fast <2 x float> %13, %4
  %57 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %56, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %58 = extractvalue { <4 x half>, i8 } %57, 0
  %59 = fadd fast <2 x float> %8, %4
  %60 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %61 = extractvalue { <4 x half>, i8 } %60, 0
  %62 = load <4 x float>, ptr addrspace(2) %2, align 16
  %63 = extractelement <4 x float> %62, i64 0
  %64 = fptrunc float %63 to half
  %65 = insertelement <4 x half> poison, half %64, i64 0
  %66 = shufflevector <4 x half> %65, <4 x half> poison, <4 x i32> zeroinitializer
  %67 = fadd fast <4 x half> %43, %40
  %68 = fmul fast <4 x half> %66, %67
  %69 = extractelement <4 x float> %62, i64 1
  %70 = fptrunc float %69 to half
  %71 = insertelement <4 x half> poison, half %70, i64 0
  %72 = shufflevector <4 x half> %71, <4 x half> poison, <4 x i32> zeroinitializer
  %73 = extractelement <4 x float> %62, i64 2
  %74 = fptrunc float %73 to half
  %75 = insertelement <4 x half> poison, half %74, i64 0
  %76 = shufflevector <4 x half> %75, <4 x half> poison, <4 x i32> zeroinitializer
  %77 = extractelement <4 x float> %62, i64 3
  %78 = fptrunc float %77 to half
  %79 = insertelement <4 x half> poison, half %78, i64 0
  %80 = shufflevector <4 x half> %79, <4 x half> poison, <4 x i32> zeroinitializer
  %81 = getelementptr inbounds <4 x float>, ptr addrspace(2) %2, i64 1
  %82 = load <4 x float>, ptr addrspace(2) %81, align 16
  %83 = extractelement <4 x float> %82, i64 0
  %84 = fptrunc float %83 to half
  %85 = insertelement <4 x half> poison, half %84, i64 0
  %86 = shufflevector <4 x half> %85, <4 x half> poison, <4 x i32> zeroinitializer
  %87 = extractelement <4 x float> %82, i64 1
  %88 = fptrunc float %87 to half
  %89 = insertelement <4 x half> poison, half %88, i64 0
  %90 = shufflevector <4 x half> %89, <4 x half> poison, <4 x i32> zeroinitializer
  %91 = extractelement <4 x float> %82, i64 2
  %92 = fptrunc float %91 to half
  %93 = insertelement <4 x half> poison, half %92, i64 0
  %94 = shufflevector <4 x half> %93, <4 x half> poison, <4 x i32> zeroinitializer
  %95 = fadd fast <4 x half> %61, %11
  %96 = fmul fast <4 x half> %94, %95
  %97 = fadd fast <4 x half> %58, %16
  %98 = fmul fast <4 x half> %90, %97
  %99 = fadd fast <4 x half> %55, %21
  %100 = fmul fast <4 x half> %86, %99
  %101 = fadd fast <4 x half> %52, %26
  %102 = fmul fast <4 x half> %80, %101
  %103 = fadd fast <4 x half> %49, %31
  %104 = fmul fast <4 x half> %76, %103
  %105 = fadd fast <4 x half> %46, %36
  %106 = fmul fast <4 x half> %72, %105
  %107 = fadd fast <4 x half> %102, %68
  %108 = fadd fast <4 x half> %107, %104
  %109 = fadd fast <4 x half> %108, %106
  %110 = fadd fast <4 x half> %109, %96
  %111 = fadd fast <4 x half> %110, %98
  %112 = fadd fast <4 x half> %111, %100
  %113 = insertelement <3 x half> poison, half %3, i64 0
  %114 = shufflevector <3 x half> %113, <3 x half> poison, <3 x i32> zeroinitializer
  %115 = shufflevector <4 x half> %112, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %116 = fmul fast <3 x half> %115, %114
  %117 = shufflevector <3 x half> %116, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %118 = shufflevector <4 x half> %117, <4 x half> %112, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x half> %118
}

; Function Attrs: convergent inlinehint mustprogress nounwind
define internal fastcc <4 x half> @_Z21narrow_blur_27_sampleIDv4_fLb1EEDv4_DhN5metal9texture2dIDhLNS2_6accessE0ELNS2_16memory_coherenceE0EvEEPU11MTLconstantKDv2_fPU11MTLconstantKT_DhS7_NS2_7samplerE(ptr addrspace(1) %0, ptr addrspace(2) noundef %1, ptr addrspace(2) noundef %2, half noundef %3, <2 x float> noundef %4, ptr addrspace(2) %5) unnamed_addr #6 {
  %7 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 6
  %8 = load <2 x float>, ptr addrspace(2) %7, align 8, !tbaa !49
  %9 = fsub fast <2 x float> %4, %8
  %10 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %9, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %11 = extractvalue { <4 x half>, i8 } %10, 0
  %12 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 5
  %13 = load <2 x float>, ptr addrspace(2) %12, align 8, !tbaa !49
  %14 = fsub fast <2 x float> %4, %13
  %15 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %14, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %16 = extractvalue { <4 x half>, i8 } %15, 0
  %17 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 4
  %18 = load <2 x float>, ptr addrspace(2) %17, align 8, !tbaa !49
  %19 = fsub fast <2 x float> %4, %18
  %20 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %19, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %21 = extractvalue { <4 x half>, i8 } %20, 0
  %22 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 3
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !49
  %24 = fsub fast <2 x float> %4, %23
  %25 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %24, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %26 = extractvalue { <4 x half>, i8 } %25, 0
  %27 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 2
  %28 = load <2 x float>, ptr addrspace(2) %27, align 8, !tbaa !49
  %29 = fsub fast <2 x float> %4, %28
  %30 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %29, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %31 = extractvalue { <4 x half>, i8 } %30, 0
  %32 = getelementptr inbounds <2 x float>, ptr addrspace(2) %1, i64 1
  %33 = load <2 x float>, ptr addrspace(2) %32, align 8, !tbaa !49
  %34 = fsub fast <2 x float> %4, %33
  %35 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %34, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %36 = extractvalue { <4 x half>, i8 } %35, 0
  %37 = load <2 x float>, ptr addrspace(2) %1, align 8, !tbaa !49
  %38 = fsub fast <2 x float> %4, %37
  %39 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %38, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %40 = extractvalue { <4 x half>, i8 } %39, 0
  %41 = fadd fast <2 x float> %37, %4
  %42 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %41, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %43 = extractvalue { <4 x half>, i8 } %42, 0
  %44 = fadd fast <2 x float> %33, %4
  %45 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %46 = extractvalue { <4 x half>, i8 } %45, 0
  %47 = fadd fast <2 x float> %28, %4
  %48 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %47, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %49 = extractvalue { <4 x half>, i8 } %48, 0
  %50 = fadd fast <2 x float> %23, %4
  %51 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %50, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %52 = extractvalue { <4 x half>, i8 } %51, 0
  %53 = fadd fast <2 x float> %18, %4
  %54 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %53, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %55 = extractvalue { <4 x half>, i8 } %54, 0
  %56 = fadd fast <2 x float> %13, %4
  %57 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %56, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %58 = extractvalue { <4 x half>, i8 } %57, 0
  %59 = fadd fast <2 x float> %8, %4
  %60 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %0, ptr addrspace(2) readonly captures(none) %5, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #11
  %61 = extractvalue { <4 x half>, i8 } %60, 0
  %62 = load <4 x float>, ptr addrspace(2) %2, align 16
  %63 = extractelement <4 x float> %62, i64 0
  %64 = fptrunc float %63 to half
  %65 = insertelement <4 x half> poison, half %64, i64 0
  %66 = shufflevector <4 x half> %65, <4 x half> poison, <4 x i32> zeroinitializer
  %67 = fadd fast <4 x half> %43, %40
  %68 = fmul fast <4 x half> %66, %67
  %69 = extractelement <4 x float> %62, i64 1
  %70 = fptrunc float %69 to half
  %71 = insertelement <4 x half> poison, half %70, i64 0
  %72 = shufflevector <4 x half> %71, <4 x half> poison, <4 x i32> zeroinitializer
  %73 = extractelement <4 x float> %62, i64 2
  %74 = fptrunc float %73 to half
  %75 = insertelement <4 x half> poison, half %74, i64 0
  %76 = shufflevector <4 x half> %75, <4 x half> poison, <4 x i32> zeroinitializer
  %77 = extractelement <4 x float> %62, i64 3
  %78 = fptrunc float %77 to half
  %79 = insertelement <4 x half> poison, half %78, i64 0
  %80 = shufflevector <4 x half> %79, <4 x half> poison, <4 x i32> zeroinitializer
  %81 = getelementptr inbounds <4 x float>, ptr addrspace(2) %2, i64 1
  %82 = load <4 x float>, ptr addrspace(2) %81, align 16
  %83 = extractelement <4 x float> %82, i64 0
  %84 = fptrunc float %83 to half
  %85 = insertelement <4 x half> poison, half %84, i64 0
  %86 = shufflevector <4 x half> %85, <4 x half> poison, <4 x i32> zeroinitializer
  %87 = extractelement <4 x float> %82, i64 1
  %88 = fptrunc float %87 to half
  %89 = insertelement <4 x half> poison, half %88, i64 0
  %90 = shufflevector <4 x half> %89, <4 x half> poison, <4 x i32> zeroinitializer
  %91 = extractelement <4 x float> %82, i64 2
  %92 = fptrunc float %91 to half
  %93 = insertelement <4 x half> poison, half %92, i64 0
  %94 = shufflevector <4 x half> %93, <4 x half> poison, <4 x i32> zeroinitializer
  %95 = fadd fast <4 x half> %61, %11
  %96 = fmul fast <4 x half> %94, %95
  %97 = fadd fast <4 x half> %58, %16
  %98 = fmul fast <4 x half> %90, %97
  %99 = fadd fast <4 x half> %55, %21
  %100 = fmul fast <4 x half> %86, %99
  %101 = fadd fast <4 x half> %52, %26
  %102 = fmul fast <4 x half> %80, %101
  %103 = fadd fast <4 x half> %49, %31
  %104 = fmul fast <4 x half> %76, %103
  %105 = fadd fast <4 x half> %46, %36
  %106 = fmul fast <4 x half> %72, %105
  %107 = fadd fast <4 x half> %102, %68
  %108 = fadd fast <4 x half> %107, %104
  %109 = fadd fast <4 x half> %108, %106
  %110 = fadd fast <4 x half> %109, %96
  %111 = fadd fast <4 x half> %110, %98
  %112 = fadd fast <4 x half> %111, %100
  %113 = extractelement <4 x half> %112, i64 3
  %114 = tail call fast half @air.fmax.f16(half 0xH1419, half %113) #7
  %115 = insertelement <4 x half> poison, half %114, i64 0
  %116 = shufflevector <4 x half> %115, <4 x half> poison, <4 x i32> zeroinitializer
  %117 = fdiv fast <4 x half> %112, %116
  %118 = insertelement <3 x half> poison, half %3, i64 0
  %119 = shufflevector <3 x half> %118, <3 x half> poison, <3 x i32> zeroinitializer
  %120 = shufflevector <4 x half> %117, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %121 = fmul fast <3 x half> %120, %119
  %122 = shufflevector <3 x half> %121, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %123 = shufflevector <4 x half> %122, <4 x half> %117, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  ret <4 x half> %123
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16>) local_unnamed_addr #5

attributes #0 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(read) }
attributes #3 = { convergent mustprogress nounwind willreturn }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #6 = { convergent inlinehint mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #7 = { nounwind willreturn memory(none) }
attributes #8 = { convergent nobuiltin "no-builtins" }
attributes #9 = { nounwind willreturn memory(read) }
attributes #10 = { convergent nounwind willreturn }
attributes #11 = { convergent nounwind willreturn memory(argmem: read) }
attributes #12 = { nounwind willreturn memory(argmem: readwrite) }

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
!15 = !{ptr @narrow_blur_27_compute, !16, !17}
!16 = !{}
!17 = !{!18, !20, !21, !22, !24, !25, !26}
!18 = !{i32 0, !"air.imageblock", !"explicit", !"air.imageblock_data_size", i32 8, !"air.struct_type_info", !19, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"imageblock<ComputeColorData, layout_explicit>", !"air.arg_name", !"block"}
!19 = !{i32 0, i32 8, i32 0, !"half4", !"data"}
!20 = !{i32 1, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"textureIn"}
!21 = !{i32 2, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"textureOut"}
!22 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 192, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !23, !"air.arg_type_size", i32 192, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"CA::OGL::Metal::ComputeBlurUniforms", !"air.arg_name", !"u"}
!23 = !{i32 0, i32 8, i32 8, !"float2", !"offset", i32 64, i32 16, i32 2, !"float4", !"weight", i32 96, i32 4, i32 4, !"int", !"tg_bounds", i32 112, i32 4, i32 0, !"ushort2", !"group_size", i32 116, i32 2, i32 0, !"half", !"divide", i32 118, i32 2, i32 0, !"half", !"edr_scale", i32 120, i32 8, i32 0, !"float2", !"dst_vertex_to_tex_scale", i32 128, i32 8, i32 0, !"float2", !"dst_vertex_to_tex_offset", i32 144, i32 16, i32 0, !"float4", !"tex_mat", i32 160, i32 8, i32 0, !"float2", !"src_size", i32 168, i32 4, i32 0, !"int", !"tg_offset_x", i32 172, i32 4, i32 0, !"int", !"tg_offset_y", i32 176, i32 1, i32 0, !"bool", !"clamp_edges", i32 180, i32 4, i32 0, !"uint", !"blend_function"}
!24 = !{i32 4, !"air.thread_position_in_grid", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"gid"}
!25 = !{i32 5, !"air.thread_position_in_threadgroup", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tid"}
!26 = !{i32 6, !"air.threadgroup_position_in_grid", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tgPos"}
!27 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.5}
!28 = !{!29, !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !{!32}
!32 = distinct !{!32, !33, !"air-alias-scope-arg(3)"}
!33 = distinct !{!33, !"air-alias-scopes(narrow_blur_27_compute)"}
!34 = !{!35}
!35 = distinct !{!35, !33, !"air-alias-scope-textures"}
!36 = !{!37, !41, i64 168}
!37 = !{!"_ZTSN2CA3OGL5Metal19ComputeBlurUniformsE", !29, i64 0, !29, i64 64, !29, i64 96, !38, i64 112, !39, i64 116, !39, i64 118, !40, i64 120, !40, i64 128, !40, i64 144, !40, i64 160, !41, i64 168, !41, i64 172, !42, i64 176, !41, i64 180}
!38 = !{!"short", !29, i64 0}
!39 = !{!"half", !29, i64 0}
!40 = !{!"float", !29, i64 0}
!41 = !{!"int", !29, i64 0}
!42 = !{!"bool", !29, i64 0}
!43 = !{!37, !41, i64 172}
!44 = !{!37, !39, i64 116}
!45 = !{!37, !39, i64 118}
!46 = !{!41, !41, i64 0}
!47 = !{!37, !42, i64 176}
!48 = !{i8 0, i8 2}
!49 = !{!40, !40, i64 0}
