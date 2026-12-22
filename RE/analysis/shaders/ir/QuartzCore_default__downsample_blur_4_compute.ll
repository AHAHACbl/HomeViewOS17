source_filename = "downsample_blur_4_compute"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::_imageblock_base.265" = type { ptr addrspace(4) }
%"struct.CA::OGL::Metal::ComputeBlurUniforms.267" = type { [8 x <2 x float>], [2 x <4 x float>], [4 x i32], <2 x i16>, half, half, <2 x float>, <2 x float>, <4 x float>, <2 x float>, i32, i32, i8, i32, [8 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.5 = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @downsample_blur_4_compute(%"struct.metal::_imageblock_base.265" %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(192) "air-buffer-no-alias" %3, <2 x i16> noundef %4, <2 x i16> noundef %5, <2 x i16> noundef %6) local_unnamed_addr #0 {
  %8 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 3
  %9 = load <2 x i16>, ptr addrspace(2) %8, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %10 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 10
  %11 = load i32, ptr addrspace(2) %10, align 8, !tbaa !36, !alias.scope !31, !noalias !34
  %12 = trunc i32 %11 to i16
  %13 = insertelement <2 x i16> undef, i16 %12, i64 0
  %14 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 11
  %15 = load i32, ptr addrspace(2) %14, align 4, !tbaa !43, !alias.scope !31, !noalias !34
  %16 = trunc i32 %15 to i16
  %17 = insertelement <2 x i16> %13, i16 %16, i64 1
  %18 = mul <2 x i16> %17, %9
  %19 = add <2 x i16> %18, %4
  %20 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16> %19) #6
  %21 = fadd fast <2 x float> %20, splat (float 5.000000e-01)
  %22 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 6
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !28, !alias.scope !31, !noalias !34
  %24 = fmul fast <2 x float> %23, %21
  %25 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 7
  %26 = load <2 x float>, ptr addrspace(2) %25, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %27 = fadd fast <2 x float> %24, %26
  %28 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 8
  %29 = load <4 x float>, ptr addrspace(2) %28, align 16, !alias.scope !31, !noalias !34
  %30 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %31 = fmul fast <2 x float> %30, %27
  %32 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %33 = fadd fast <2 x float> %31, %32
  %34 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 9
  %35 = load <2 x float>, ptr addrspace(2) %34, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %36 = fmul fast <2 x float> %33, %35
  %37 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 0, i64 5
  %38 = load <2 x float>, ptr addrspace(2) %37, align 8, !tbaa !44, !alias.scope !31, !noalias !34
  %39 = fsub fast <2 x float> %36, %38
  %40 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %39, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %41 = extractvalue { <4 x half>, i8 } %40, 0
  %42 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 0, i64 4
  %43 = load <2 x float>, ptr addrspace(2) %42, align 16, !tbaa !44, !alias.scope !31, !noalias !34
  %44 = fsub fast <2 x float> %36, %43
  %45 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %46 = extractvalue { <4 x half>, i8 } %45, 0
  %47 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 0, i64 3
  %48 = load <2 x float>, ptr addrspace(2) %47, align 8, !tbaa !44, !alias.scope !31, !noalias !34
  %49 = fsub fast <2 x float> %36, %48
  %50 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %49, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %51 = extractvalue { <4 x half>, i8 } %50, 0
  %52 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 0, i64 2
  %53 = load <2 x float>, ptr addrspace(2) %52, align 16, !tbaa !44, !alias.scope !31, !noalias !34
  %54 = fsub fast <2 x float> %36, %53
  %55 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %54, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %56 = extractvalue { <4 x half>, i8 } %55, 0
  %57 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 0, i64 1
  %58 = load <2 x float>, ptr addrspace(2) %57, align 8, !tbaa !44, !alias.scope !31, !noalias !34
  %59 = fsub fast <2 x float> %36, %58
  %60 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %61 = extractvalue { <4 x half>, i8 } %60, 0
  %62 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 0, i64 0
  %63 = load <2 x float>, ptr addrspace(2) %62, align 16, !tbaa !44, !alias.scope !31, !noalias !34
  %64 = fsub fast <2 x float> %36, %63
  %65 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %64, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %66 = extractvalue { <4 x half>, i8 } %65, 0
  %67 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %36, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %68 = extractvalue { <4 x half>, i8 } %67, 0
  %69 = fadd fast <2 x float> %63, %36
  %70 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %69, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %71 = extractvalue { <4 x half>, i8 } %70, 0
  %72 = fadd fast <2 x float> %58, %36
  %73 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %72, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %74 = extractvalue { <4 x half>, i8 } %73, 0
  %75 = fadd fast <2 x float> %53, %36
  %76 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %75, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %77 = extractvalue { <4 x half>, i8 } %76, 0
  %78 = fadd fast <2 x float> %48, %36
  %79 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %78, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %80 = extractvalue { <4 x half>, i8 } %79, 0
  %81 = fadd fast <2 x float> %36, %43
  %82 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %81, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %83 = extractvalue { <4 x half>, i8 } %82, 0
  %84 = fadd fast <2 x float> %36, %38
  %85 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %84, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %86 = extractvalue { <4 x half>, i8 } %85, 0
  %87 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 1, i64 0
  %88 = load <4 x float>, ptr addrspace(2) %87, align 16, !alias.scope !31, !noalias !34
  %89 = extractelement <4 x float> %88, i64 0
  %90 = fptrunc float %89 to half
  %91 = insertelement <4 x half> poison, half %90, i64 0
  %92 = shufflevector <4 x half> %91, <4 x half> poison, <4 x i32> zeroinitializer
  %93 = fmul fast <4 x half> %92, %68
  %94 = extractelement <4 x float> %88, i64 1
  %95 = fptrunc float %94 to half
  %96 = insertelement <4 x half> poison, half %95, i64 0
  %97 = shufflevector <4 x half> %96, <4 x half> poison, <4 x i32> zeroinitializer
  %98 = extractelement <4 x float> %88, i64 2
  %99 = fptrunc float %98 to half
  %100 = insertelement <4 x half> poison, half %99, i64 0
  %101 = shufflevector <4 x half> %100, <4 x half> poison, <4 x i32> zeroinitializer
  %102 = extractelement <4 x float> %88, i64 3
  %103 = fptrunc float %102 to half
  %104 = insertelement <4 x half> poison, half %103, i64 0
  %105 = shufflevector <4 x half> %104, <4 x half> poison, <4 x i32> zeroinitializer
  %106 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 1, i64 1
  %107 = load <4 x float>, ptr addrspace(2) %106, align 16, !alias.scope !31, !noalias !34
  %108 = extractelement <4 x float> %107, i64 0
  %109 = fptrunc float %108 to half
  %110 = insertelement <4 x half> poison, half %109, i64 0
  %111 = shufflevector <4 x half> %110, <4 x half> poison, <4 x i32> zeroinitializer
  %112 = extractelement <4 x float> %107, i64 1
  %113 = fptrunc float %112 to half
  %114 = insertelement <4 x half> poison, half %113, i64 0
  %115 = shufflevector <4 x half> %114, <4 x half> poison, <4 x i32> zeroinitializer
  %116 = extractelement <4 x float> %107, i64 2
  %117 = fptrunc float %116 to half
  %118 = insertelement <4 x half> poison, half %117, i64 0
  %119 = shufflevector <4 x half> %118, <4 x half> poison, <4 x i32> zeroinitializer
  %120 = fadd fast <4 x half> %86, %41
  %121 = fmul fast <4 x half> %119, %120
  %122 = fadd fast <4 x half> %83, %46
  %123 = fmul fast <4 x half> %115, %122
  %124 = fadd fast <4 x half> %80, %51
  %125 = fmul fast <4 x half> %111, %124
  %126 = fadd fast <4 x half> %77, %56
  %127 = fmul fast <4 x half> %105, %126
  %128 = fadd fast <4 x half> %74, %61
  %129 = fmul fast <4 x half> %101, %128
  %130 = fadd fast <4 x half> %71, %66
  %131 = fmul fast <4 x half> %97, %130
  %132 = fadd fast <4 x half> %127, %93
  %133 = fadd fast <4 x half> %132, %129
  %134 = fadd fast <4 x half> %133, %131
  %135 = fadd fast <4 x half> %134, %121
  %136 = fadd fast <4 x half> %135, %123
  %137 = fadd fast <4 x half> %136, %125
  %138 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 5
  %139 = load half, ptr addrspace(2) %138, align 2, !tbaa !45, !alias.scope !31, !noalias !34
  %140 = insertelement <3 x half> poison, half %139, i64 0
  %141 = shufflevector <3 x half> %140, <3 x half> poison, <3 x i32> zeroinitializer
  %142 = shufflevector <4 x half> %137, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %143 = fmul fast <3 x half> %142, %141
  %144 = shufflevector <3 x half> %143, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %145 = shufflevector <4 x half> %144, <4 x half> %137, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %146 = add <2 x i16> %17, %6
  %147 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 2, i64 0
  %148 = extractelement <2 x i16> %146, i64 0
  %149 = zext i16 %148 to i32
  %150 = extractelement <2 x i16> %9, i64 0
  %151 = zext i16 %150 to i32
  %152 = mul nuw nsw i32 %149, %151
  %153 = load i32, ptr addrspace(2) %147, align 16, !tbaa !46, !alias.scope !31, !noalias !34
  %154 = icmp slt i32 %152, %153
  br i1 %154, label %155, label %158

155:                                              ; preds = %7
  %156 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %157 = load i32, ptr addrspace(2) %156, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  br label %182

158:                                              ; preds = %7
  %159 = extractelement <2 x i16> %146, i64 1
  %160 = zext i16 %159 to i32
  %161 = extractelement <2 x i16> %9, i64 1
  %162 = zext i16 %161 to i32
  %163 = mul nuw nsw i32 %160, %162
  %164 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %165 = load i32, ptr addrspace(2) %164, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  %166 = icmp slt i32 %163, %165
  br i1 %166, label %182, label %167

167:                                              ; preds = %158
  %168 = add nuw nsw i32 %149, 1
  %169 = mul nuw nsw i32 %168, %151
  %170 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %171 = load i32, ptr addrspace(2) %170, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %172 = icmp sle i32 %169, %171
  %173 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %174 = add nuw nsw i32 %160, 1
  %175 = mul nuw nsw i32 %174, %162
  %176 = load i32, ptr addrspace(2) %173, align 4
  %177 = icmp sle i32 %175, %176
  %178 = select i1 %172, i1 %177, i1 false
  br i1 %178, label %179, label %182

179:                                              ; preds = %167
  %180 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %181 = bitcast ptr addrspace(4) %180 to ptr addrspace(4)
  store <4 x half> %145, ptr addrspace(4) %181, align 8, !tbaa !28
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #9
  br label %243

182:                                              ; preds = %167, %158, %155
  %183 = phi i32 [ %157, %155 ], [ %165, %158 ], [ %165, %167 ]
  %184 = extractelement <2 x float> %20, i64 0
  %185 = tail call fast float @air.convert.f.f32.s.i32(i32 %153) #6
  %186 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %187 = load i32, ptr addrspace(2) %186, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %188 = tail call fast float @air.convert.f.f32.s.i32(i32 %187) #6
  %189 = fadd fast float %188, -1.000000e+00
  %190 = tail call fast float @air.fast_clamp.f32(float %184, float %185, float %189) #6
  %191 = insertelement <2 x float> undef, float %190, i64 0
  %192 = extractelement <2 x float> %20, i64 1
  %193 = tail call fast float @air.convert.f.f32.s.i32(i32 %183) #6
  %194 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %195 = load i32, ptr addrspace(2) %194, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  %196 = tail call fast float @air.convert.f.f32.s.i32(i32 %195) #6
  %197 = fadd fast float %196, -1.000000e+00
  %198 = tail call fast float @air.fast_clamp.f32(float %192, float %193, float %197) #6
  %199 = insertelement <2 x float> %191, float %198, i64 1
  %200 = fadd fast <2 x float> %199, splat (float 5.000000e-01)
  %201 = fmul fast <2 x float> %200, %23
  %202 = fadd fast <2 x float> %201, %26
  %203 = fmul fast <2 x float> %202, %30
  %204 = fadd fast <2 x float> %203, %32
  %205 = fmul fast <2 x float> %204, %35
  %206 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %205, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %207 = extractvalue { <4 x half>, i8 } %206, 0
  %208 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.267", ptr addrspace(2) %3, i64 0, i32 12
  %209 = load i8, ptr addrspace(2) %208, align 16, !tbaa !47, !range !48, !alias.scope !31, !noalias !34
  %210 = icmp eq i8 %209, 0
  %211 = extractelement <2 x i16> %19, i64 0
  %212 = zext i16 %211 to i32
  %213 = icmp sgt i32 %153, %212
  br i1 %210, label %228, label %214

214:                                              ; preds = %182
  br i1 %213, label %224, label %215

215:                                              ; preds = %214
  %216 = extractelement <2 x i16> %19, i64 1
  %217 = zext i16 %216 to i32
  %218 = icmp sgt i32 %183, %217
  br i1 %218, label %224, label %219

219:                                              ; preds = %215
  %220 = icmp sgt i32 %187, %212
  %221 = icmp sgt i32 %195, %217
  %222 = select i1 %220, i1 %221, i1 false
  %223 = select i1 %222, <4 x half> %145, <4 x half> %207
  br label %224

224:                                              ; preds = %219, %215, %214
  %225 = phi <4 x half> [ %207, %215 ], [ %207, %214 ], [ %223, %219 ]
  %226 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %227 = bitcast ptr addrspace(4) %226 to ptr addrspace(4)
  store <4 x half> %225, ptr addrspace(4) %227, align 8, !tbaa !28
  br label %242

228:                                              ; preds = %182
  br i1 %213, label %238, label %229

229:                                              ; preds = %228
  %230 = extractelement <2 x i16> %19, i64 1
  %231 = zext i16 %230 to i32
  %232 = icmp sgt i32 %183, %231
  br i1 %232, label %238, label %233

233:                                              ; preds = %229
  %234 = icmp sgt i32 %187, %212
  %235 = icmp sgt i32 %195, %231
  %236 = select i1 %234, i1 %235, i1 false
  %237 = select i1 %236, <4 x half> %145, <4 x half> zeroinitializer
  br label %238

238:                                              ; preds = %233, %229, %228
  %239 = phi <4 x half> [ zeroinitializer, %229 ], [ zeroinitializer, %228 ], [ %237, %233 ]
  %240 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %241 = bitcast ptr addrspace(4) %240 to ptr addrspace(4)
  store <4 x half> %239, ptr addrspace(4) %241, align 8, !tbaa !28
  br label %242

242:                                              ; preds = %238, %224
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #9
  br label %243

243:                                              ; preds = %242, %179
  %244 = extractelement <2 x i16> %5, i64 0
  %245 = extractelement <2 x i16> %5, i64 1
  %246 = or i16 %244, %245
  %247 = icmp eq i16 %246, 0
  br i1 %247, label %248, label %251

248:                                              ; preds = %243
  %249 = mul <2 x i16> %146, %9
  %250 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #8
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %2, ptr addrspace(4) captures(none) %250, i1 true, <2 x i16> zeroinitializer, <2 x i16> %9, <2 x i16> %249, i16 0, i1 false, i32 2) #10
  br label %251

251:                                              ; preds = %248, %243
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

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16>) local_unnamed_addr #5

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(read) }
attributes #3 = { convergent mustprogress nounwind willreturn }
attributes #4 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { nounwind willreturn memory(read) }
attributes #9 = { convergent nounwind willreturn }
attributes #10 = { nounwind willreturn memory(argmem: readwrite) }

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
!15 = !{ptr @downsample_blur_4_compute, !16, !17}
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
!33 = distinct !{!33, !"air-alias-scopes(downsample_blur_4_compute)"}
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
!44 = !{!40, !40, i64 0}
!45 = !{!37, !39, i64 118}
!46 = !{!41, !41, i64 0}
!47 = !{!37, !42, i64 176}
!48 = !{i8 0, i8 2}
