source_filename = "narrow_blur_11_compute"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::_imageblock_base.305" = type { ptr addrspace(4) }
%"struct.CA::OGL::Metal::ComputeBlurUniforms.307" = type { [8 x <2 x float>], [2 x <4 x float>], [4 x i32], <2 x i16>, half, half, <2 x float>, <2 x float>, <4 x float>, <2 x float>, i32, i32, i8, i32, [8 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.5 = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @narrow_blur_11_compute(%"struct.metal::_imageblock_base.305" %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(192) "air-buffer-no-alias" %3, <2 x i16> noundef %4, <2 x i16> noundef %5, <2 x i16> noundef %6) local_unnamed_addr #0 {
  %8 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 3
  %9 = load <2 x i16>, ptr addrspace(2) %8, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %10 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 10
  %11 = load i32, ptr addrspace(2) %10, align 8, !tbaa !36, !alias.scope !31, !noalias !34
  %12 = trunc i32 %11 to i16
  %13 = insertelement <2 x i16> undef, i16 %12, i64 0
  %14 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 11
  %15 = load i32, ptr addrspace(2) %14, align 4, !tbaa !43, !alias.scope !31, !noalias !34
  %16 = trunc i32 %15 to i16
  %17 = insertelement <2 x i16> %13, i16 %16, i64 1
  %18 = mul <2 x i16> %17, %9
  %19 = add <2 x i16> %18, %4
  %20 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16> %19) #6
  %21 = fadd fast <2 x float> %20, splat (float 5.000000e-01)
  %22 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 6
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !28, !alias.scope !31, !noalias !34
  %24 = fmul fast <2 x float> %23, %21
  %25 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 7
  %26 = load <2 x float>, ptr addrspace(2) %25, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %27 = fadd fast <2 x float> %24, %26
  %28 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 8
  %29 = load <4 x float>, ptr addrspace(2) %28, align 16, !alias.scope !31, !noalias !34
  %30 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %31 = fmul fast <2 x float> %30, %27
  %32 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %33 = fadd fast <2 x float> %31, %32
  %34 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 9
  %35 = load <2 x float>, ptr addrspace(2) %34, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %36 = fmul fast <2 x float> %33, %35
  %37 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 4
  %38 = load half, ptr addrspace(2) %37, align 4, !tbaa !44, !alias.scope !31, !noalias !34
  %39 = fcmp fast une half %38, 0xH0000
  %40 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 0, i64 0
  %41 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 1, i64 0
  %42 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 5
  %43 = load half, ptr addrspace(2) %42, align 2, !tbaa !45
  %44 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 0, i64 2
  %45 = load <2 x float>, ptr addrspace(2) %44, align 16, !tbaa !46
  %46 = fsub fast <2 x float> %36, %45
  br i1 %39, label %47, label %100

47:                                               ; preds = %7
  %48 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %46, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %49 = extractvalue { <4 x half>, i8 } %48, 0
  %50 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 0, i64 1
  %51 = load <2 x float>, ptr addrspace(2) %50, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %52 = fsub fast <2 x float> %36, %51
  %53 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %52, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %54 = extractvalue { <4 x half>, i8 } %53, 0
  %55 = load <2 x float>, ptr addrspace(2) %40, align 16, !tbaa !46, !alias.scope !31, !noalias !34
  %56 = fsub fast <2 x float> %36, %55
  %57 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %56, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %58 = extractvalue { <4 x half>, i8 } %57, 0
  %59 = fadd fast <2 x float> %55, %36
  %60 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %59, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %61 = extractvalue { <4 x half>, i8 } %60, 0
  %62 = fadd fast <2 x float> %51, %36
  %63 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %62, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %64 = extractvalue { <4 x half>, i8 } %63, 0
  %65 = fadd fast <2 x float> %45, %36
  %66 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %65, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %67 = extractvalue { <4 x half>, i8 } %66, 0
  %68 = load <4 x float>, ptr addrspace(2) %41, align 16, !alias.scope !31, !noalias !34
  %69 = extractelement <4 x float> %68, i64 0
  %70 = fptrunc float %69 to half
  %71 = insertelement <4 x half> poison, half %70, i64 0
  %72 = shufflevector <4 x half> %71, <4 x half> poison, <4 x i32> zeroinitializer
  %73 = fadd fast <4 x half> %61, %58
  %74 = fmul fast <4 x half> %72, %73
  %75 = extractelement <4 x float> %68, i64 1
  %76 = fptrunc float %75 to half
  %77 = insertelement <4 x half> poison, half %76, i64 0
  %78 = shufflevector <4 x half> %77, <4 x half> poison, <4 x i32> zeroinitializer
  %79 = extractelement <4 x float> %68, i64 2
  %80 = fptrunc float %79 to half
  %81 = insertelement <4 x half> poison, half %80, i64 0
  %82 = shufflevector <4 x half> %81, <4 x half> poison, <4 x i32> zeroinitializer
  %83 = fadd fast <4 x half> %67, %49
  %84 = fmul fast <4 x half> %82, %83
  %85 = fadd fast <4 x half> %64, %54
  %86 = fmul fast <4 x half> %78, %85
  %87 = fadd fast <4 x half> %84, %74
  %88 = fadd fast <4 x half> %87, %86
  %89 = extractelement <4 x half> %88, i64 3
  %90 = tail call fast half @air.fmax.f16(half 0xH1419, half %89) #6
  %91 = insertelement <4 x half> poison, half %90, i64 0
  %92 = shufflevector <4 x half> %91, <4 x half> poison, <4 x i32> zeroinitializer
  %93 = fdiv fast <4 x half> %88, %92
  %94 = insertelement <3 x half> poison, half %43, i64 0
  %95 = shufflevector <3 x half> %94, <3 x half> poison, <3 x i32> zeroinitializer
  %96 = shufflevector <4 x half> %93, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %97 = fmul fast <3 x half> %96, %95
  %98 = shufflevector <3 x half> %97, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %99 = shufflevector <4 x half> %98, <4 x half> %93, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %148

100:                                              ; preds = %7
  %101 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %46, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %102 = extractvalue { <4 x half>, i8 } %101, 0
  %103 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 0, i64 1
  %104 = load <2 x float>, ptr addrspace(2) %103, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %105 = fsub fast <2 x float> %36, %104
  %106 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %105, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %107 = extractvalue { <4 x half>, i8 } %106, 0
  %108 = load <2 x float>, ptr addrspace(2) %40, align 16, !tbaa !46, !alias.scope !31, !noalias !34
  %109 = fsub fast <2 x float> %36, %108
  %110 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %109, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %111 = extractvalue { <4 x half>, i8 } %110, 0
  %112 = fadd fast <2 x float> %108, %36
  %113 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %112, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %114 = extractvalue { <4 x half>, i8 } %113, 0
  %115 = fadd fast <2 x float> %104, %36
  %116 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %115, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %117 = extractvalue { <4 x half>, i8 } %116, 0
  %118 = fadd fast <2 x float> %45, %36
  %119 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %118, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %120 = extractvalue { <4 x half>, i8 } %119, 0
  %121 = load <4 x float>, ptr addrspace(2) %41, align 16, !alias.scope !31, !noalias !34
  %122 = extractelement <4 x float> %121, i64 0
  %123 = fptrunc float %122 to half
  %124 = insertelement <4 x half> poison, half %123, i64 0
  %125 = shufflevector <4 x half> %124, <4 x half> poison, <4 x i32> zeroinitializer
  %126 = fadd fast <4 x half> %114, %111
  %127 = fmul fast <4 x half> %125, %126
  %128 = extractelement <4 x float> %121, i64 1
  %129 = fptrunc float %128 to half
  %130 = insertelement <4 x half> poison, half %129, i64 0
  %131 = shufflevector <4 x half> %130, <4 x half> poison, <4 x i32> zeroinitializer
  %132 = extractelement <4 x float> %121, i64 2
  %133 = fptrunc float %132 to half
  %134 = insertelement <4 x half> poison, half %133, i64 0
  %135 = shufflevector <4 x half> %134, <4 x half> poison, <4 x i32> zeroinitializer
  %136 = fadd fast <4 x half> %120, %102
  %137 = fmul fast <4 x half> %135, %136
  %138 = fadd fast <4 x half> %117, %107
  %139 = fmul fast <4 x half> %131, %138
  %140 = fadd fast <4 x half> %137, %127
  %141 = fadd fast <4 x half> %140, %139
  %142 = insertelement <3 x half> poison, half %43, i64 0
  %143 = shufflevector <3 x half> %142, <3 x half> poison, <3 x i32> zeroinitializer
  %144 = shufflevector <4 x half> %141, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %145 = fmul fast <3 x half> %144, %143
  %146 = shufflevector <3 x half> %145, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %147 = shufflevector <4 x half> %146, <4 x half> %141, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %148

148:                                              ; preds = %100, %47
  %149 = phi <4 x half> [ %99, %47 ], [ %147, %100 ]
  %150 = add <2 x i16> %17, %6
  %151 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 2, i64 0
  %152 = extractelement <2 x i16> %150, i64 0
  %153 = zext i16 %152 to i32
  %154 = extractelement <2 x i16> %9, i64 0
  %155 = zext i16 %154 to i32
  %156 = mul nuw nsw i32 %153, %155
  %157 = load i32, ptr addrspace(2) %151, align 16, !tbaa !47, !alias.scope !31, !noalias !34
  %158 = icmp slt i32 %156, %157
  br i1 %158, label %159, label %162

159:                                              ; preds = %148
  %160 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %161 = load i32, ptr addrspace(2) %160, align 4, !tbaa !47, !alias.scope !31, !noalias !34
  br label %186

162:                                              ; preds = %148
  %163 = extractelement <2 x i16> %150, i64 1
  %164 = zext i16 %163 to i32
  %165 = extractelement <2 x i16> %9, i64 1
  %166 = zext i16 %165 to i32
  %167 = mul nuw nsw i32 %164, %166
  %168 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %169 = load i32, ptr addrspace(2) %168, align 4, !tbaa !47, !alias.scope !31, !noalias !34
  %170 = icmp slt i32 %167, %169
  br i1 %170, label %186, label %171

171:                                              ; preds = %162
  %172 = add nuw nsw i32 %153, 1
  %173 = mul nuw nsw i32 %172, %155
  %174 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %175 = load i32, ptr addrspace(2) %174, align 8, !tbaa !47, !alias.scope !31, !noalias !34
  %176 = icmp sle i32 %173, %175
  %177 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %178 = add nuw nsw i32 %164, 1
  %179 = mul nuw nsw i32 %178, %166
  %180 = load i32, ptr addrspace(2) %177, align 4
  %181 = icmp sle i32 %179, %180
  %182 = select i1 %176, i1 %181, i1 false
  br i1 %182, label %183, label %186

183:                                              ; preds = %171
  %184 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %185 = bitcast ptr addrspace(4) %184 to ptr addrspace(4)
  store <4 x half> %149, ptr addrspace(4) %185, align 8, !tbaa !28
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #9
  br label %247

186:                                              ; preds = %171, %162, %159
  %187 = phi i32 [ %161, %159 ], [ %169, %162 ], [ %169, %171 ]
  %188 = extractelement <2 x float> %20, i64 0
  %189 = tail call fast float @air.convert.f.f32.s.i32(i32 %157) #6
  %190 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %191 = load i32, ptr addrspace(2) %190, align 8, !tbaa !47, !alias.scope !31, !noalias !34
  %192 = tail call fast float @air.convert.f.f32.s.i32(i32 %191) #6
  %193 = fadd fast float %192, -1.000000e+00
  %194 = tail call fast float @air.fast_clamp.f32(float %188, float %189, float %193) #6
  %195 = insertelement <2 x float> undef, float %194, i64 0
  %196 = extractelement <2 x float> %20, i64 1
  %197 = tail call fast float @air.convert.f.f32.s.i32(i32 %187) #6
  %198 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %199 = load i32, ptr addrspace(2) %198, align 4, !tbaa !47, !alias.scope !31, !noalias !34
  %200 = tail call fast float @air.convert.f.f32.s.i32(i32 %199) #6
  %201 = fadd fast float %200, -1.000000e+00
  %202 = tail call fast float @air.fast_clamp.f32(float %196, float %197, float %201) #6
  %203 = insertelement <2 x float> %195, float %202, i64 1
  %204 = fadd fast <2 x float> %203, splat (float 5.000000e-01)
  %205 = fmul fast <2 x float> %204, %23
  %206 = fadd fast <2 x float> %205, %26
  %207 = fmul fast <2 x float> %206, %30
  %208 = fadd fast <2 x float> %207, %32
  %209 = fmul fast <2 x float> %208, %35
  %210 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %209, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %211 = extractvalue { <4 x half>, i8 } %210, 0
  %212 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.307", ptr addrspace(2) %3, i64 0, i32 12
  %213 = load i8, ptr addrspace(2) %212, align 16, !tbaa !48, !range !49, !alias.scope !31, !noalias !34
  %214 = icmp eq i8 %213, 0
  %215 = extractelement <2 x i16> %19, i64 0
  %216 = zext i16 %215 to i32
  %217 = icmp sgt i32 %157, %216
  br i1 %214, label %232, label %218

218:                                              ; preds = %186
  br i1 %217, label %228, label %219

219:                                              ; preds = %218
  %220 = extractelement <2 x i16> %19, i64 1
  %221 = zext i16 %220 to i32
  %222 = icmp sgt i32 %187, %221
  br i1 %222, label %228, label %223

223:                                              ; preds = %219
  %224 = icmp sgt i32 %191, %216
  %225 = icmp sgt i32 %199, %221
  %226 = select i1 %224, i1 %225, i1 false
  %227 = select i1 %226, <4 x half> %149, <4 x half> %211
  br label %228

228:                                              ; preds = %223, %219, %218
  %229 = phi <4 x half> [ %211, %219 ], [ %211, %218 ], [ %227, %223 ]
  %230 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %231 = bitcast ptr addrspace(4) %230 to ptr addrspace(4)
  store <4 x half> %229, ptr addrspace(4) %231, align 8, !tbaa !28
  br label %246

232:                                              ; preds = %186
  br i1 %217, label %242, label %233

233:                                              ; preds = %232
  %234 = extractelement <2 x i16> %19, i64 1
  %235 = zext i16 %234 to i32
  %236 = icmp sgt i32 %187, %235
  br i1 %236, label %242, label %237

237:                                              ; preds = %233
  %238 = icmp sgt i32 %191, %216
  %239 = icmp sgt i32 %199, %235
  %240 = select i1 %238, i1 %239, i1 false
  %241 = select i1 %240, <4 x half> %149, <4 x half> zeroinitializer
  br label %242

242:                                              ; preds = %237, %233, %232
  %243 = phi <4 x half> [ zeroinitializer, %233 ], [ zeroinitializer, %232 ], [ %241, %237 ]
  %244 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %245 = bitcast ptr addrspace(4) %244 to ptr addrspace(4)
  store <4 x half> %243, ptr addrspace(4) %245, align 8, !tbaa !28
  br label %246

246:                                              ; preds = %242, %228
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #9
  br label %247

247:                                              ; preds = %246, %183
  %248 = extractelement <2 x i16> %5, i64 0
  %249 = extractelement <2 x i16> %5, i64 1
  %250 = or i16 %248, %249
  %251 = icmp eq i16 %250, 0
  br i1 %251, label %252, label %255

252:                                              ; preds = %247
  %253 = mul <2 x i16> %150, %9
  %254 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #8
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %2, ptr addrspace(4) captures(none) %254, i1 true, <2 x i16> zeroinitializer, <2 x i16> %9, <2 x i16> %253, i16 0, i1 false, i32 2) #10
  br label %255

255:                                              ; preds = %252, %247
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
declare half @air.fmax.f16(half, half) local_unnamed_addr #5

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
!15 = !{ptr @narrow_blur_11_compute, !16, !17}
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
!33 = distinct !{!33, !"air-alias-scopes(narrow_blur_11_compute)"}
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
!46 = !{!40, !40, i64 0}
!47 = !{!41, !41, i64 0}
!48 = !{!37, !42, i64 176}
!49 = !{i8 0, i8 2}
