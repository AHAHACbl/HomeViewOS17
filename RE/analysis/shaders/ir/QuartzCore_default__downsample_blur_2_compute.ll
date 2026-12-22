source_filename = "downsample_blur_2_compute"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::_imageblock_base.260" = type { ptr addrspace(4) }
%"struct.CA::OGL::Metal::ComputeBlurUniforms.262" = type { [8 x <2 x float>], [2 x <4 x float>], [4 x i32], <2 x i16>, half, half, <2 x float>, <2 x float>, <4 x float>, <2 x float>, i32, i32, i8, i32, [8 x i8] }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@__air_sampler_state.5 = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @downsample_blur_2_compute(%"struct.metal::_imageblock_base.260" %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(192) "air-buffer-no-alias" %3, <2 x i16> noundef %4, <2 x i16> noundef %5, <2 x i16> noundef %6) local_unnamed_addr #0 {
  %8 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 3
  %9 = load <2 x i16>, ptr addrspace(2) %8, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %10 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 10
  %11 = load i32, ptr addrspace(2) %10, align 8, !tbaa !36, !alias.scope !31, !noalias !34
  %12 = trunc i32 %11 to i16
  %13 = insertelement <2 x i16> undef, i16 %12, i64 0
  %14 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 11
  %15 = load i32, ptr addrspace(2) %14, align 4, !tbaa !43, !alias.scope !31, !noalias !34
  %16 = trunc i32 %15 to i16
  %17 = insertelement <2 x i16> %13, i16 %16, i64 1
  %18 = mul <2 x i16> %17, %9
  %19 = add <2 x i16> %18, %4
  %20 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i16(<2 x i16> %19) #6
  %21 = fadd fast <2 x float> %20, splat (float 5.000000e-01)
  %22 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 6
  %23 = load <2 x float>, ptr addrspace(2) %22, align 8, !tbaa !28, !alias.scope !31, !noalias !34
  %24 = fmul fast <2 x float> %23, %21
  %25 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 7
  %26 = load <2 x float>, ptr addrspace(2) %25, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %27 = fadd fast <2 x float> %24, %26
  %28 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 8
  %29 = load <4 x float>, ptr addrspace(2) %28, align 16, !alias.scope !31, !noalias !34
  %30 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %31 = fmul fast <2 x float> %30, %27
  %32 = shufflevector <4 x float> %29, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %33 = fadd fast <2 x float> %31, %32
  %34 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 9
  %35 = load <2 x float>, ptr addrspace(2) %34, align 16, !tbaa !28, !alias.scope !31, !noalias !34
  %36 = fmul fast <2 x float> %33, %35
  %37 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 0, i64 2
  %38 = load <2 x float>, ptr addrspace(2) %37, align 16, !tbaa !44, !alias.scope !31, !noalias !34
  %39 = fsub fast <2 x float> %36, %38
  %40 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %39, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %41 = extractvalue { <4 x half>, i8 } %40, 0
  %42 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 0, i64 1
  %43 = load <2 x float>, ptr addrspace(2) %42, align 8, !tbaa !44, !alias.scope !31, !noalias !34
  %44 = fsub fast <2 x float> %36, %43
  %45 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %44, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %46 = extractvalue { <4 x half>, i8 } %45, 0
  %47 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 0, i64 0
  %48 = load <2 x float>, ptr addrspace(2) %47, align 16, !tbaa !44, !alias.scope !31, !noalias !34
  %49 = fsub fast <2 x float> %36, %48
  %50 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %49, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %51 = extractvalue { <4 x half>, i8 } %50, 0
  %52 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %36, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %53 = extractvalue { <4 x half>, i8 } %52, 0
  %54 = fadd fast <2 x float> %48, %36
  %55 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %54, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %56 = extractvalue { <4 x half>, i8 } %55, 0
  %57 = fadd fast <2 x float> %36, %43
  %58 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %57, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %59 = extractvalue { <4 x half>, i8 } %58, 0
  %60 = fadd fast <2 x float> %36, %38
  %61 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %60, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %62 = extractvalue { <4 x half>, i8 } %61, 0
  %63 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 1, i64 0
  %64 = load <4 x float>, ptr addrspace(2) %63, align 16, !alias.scope !31, !noalias !34
  %65 = extractelement <4 x float> %64, i64 0
  %66 = fptrunc float %65 to half
  %67 = insertelement <4 x half> poison, half %66, i64 0
  %68 = shufflevector <4 x half> %67, <4 x half> poison, <4 x i32> zeroinitializer
  %69 = fmul fast <4 x half> %68, %53
  %70 = extractelement <4 x float> %64, i64 1
  %71 = fptrunc float %70 to half
  %72 = insertelement <4 x half> poison, half %71, i64 0
  %73 = shufflevector <4 x half> %72, <4 x half> poison, <4 x i32> zeroinitializer
  %74 = extractelement <4 x float> %64, i64 2
  %75 = fptrunc float %74 to half
  %76 = insertelement <4 x half> poison, half %75, i64 0
  %77 = shufflevector <4 x half> %76, <4 x half> poison, <4 x i32> zeroinitializer
  %78 = extractelement <4 x float> %64, i64 3
  %79 = fptrunc float %78 to half
  %80 = insertelement <4 x half> poison, half %79, i64 0
  %81 = shufflevector <4 x half> %80, <4 x half> poison, <4 x i32> zeroinitializer
  %82 = fadd fast <4 x half> %62, %41
  %83 = fmul fast <4 x half> %81, %82
  %84 = fadd fast <4 x half> %59, %46
  %85 = fmul fast <4 x half> %77, %84
  %86 = fadd fast <4 x half> %56, %51
  %87 = fmul fast <4 x half> %73, %86
  %88 = fadd fast <4 x half> %83, %69
  %89 = fadd fast <4 x half> %88, %85
  %90 = fadd fast <4 x half> %89, %87
  %91 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 5
  %92 = load half, ptr addrspace(2) %91, align 2, !tbaa !45, !alias.scope !31, !noalias !34
  %93 = insertelement <3 x half> poison, half %92, i64 0
  %94 = shufflevector <3 x half> %93, <3 x half> poison, <3 x i32> zeroinitializer
  %95 = shufflevector <4 x half> %90, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %96 = fmul fast <3 x half> %95, %94
  %97 = shufflevector <3 x half> %96, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %98 = shufflevector <4 x half> %97, <4 x half> %90, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %99 = add <2 x i16> %17, %6
  %100 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 2, i64 0
  %101 = extractelement <2 x i16> %99, i64 0
  %102 = zext i16 %101 to i32
  %103 = extractelement <2 x i16> %9, i64 0
  %104 = zext i16 %103 to i32
  %105 = mul nuw nsw i32 %102, %104
  %106 = load i32, ptr addrspace(2) %100, align 16, !tbaa !46, !alias.scope !31, !noalias !34
  %107 = icmp slt i32 %105, %106
  br i1 %107, label %108, label %111

108:                                              ; preds = %7
  %109 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %110 = load i32, ptr addrspace(2) %109, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  br label %135

111:                                              ; preds = %7
  %112 = extractelement <2 x i16> %99, i64 1
  %113 = zext i16 %112 to i32
  %114 = extractelement <2 x i16> %9, i64 1
  %115 = zext i16 %114 to i32
  %116 = mul nuw nsw i32 %113, %115
  %117 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 2, i64 1
  %118 = load i32, ptr addrspace(2) %117, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  %119 = icmp slt i32 %116, %118
  br i1 %119, label %135, label %120

120:                                              ; preds = %111
  %121 = add nuw nsw i32 %102, 1
  %122 = mul nuw nsw i32 %121, %104
  %123 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %124 = load i32, ptr addrspace(2) %123, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %125 = icmp sle i32 %122, %124
  %126 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %127 = add nuw nsw i32 %113, 1
  %128 = mul nuw nsw i32 %127, %115
  %129 = load i32, ptr addrspace(2) %126, align 4
  %130 = icmp sle i32 %128, %129
  %131 = select i1 %125, i1 %130, i1 false
  br i1 %131, label %132, label %135

132:                                              ; preds = %120
  %133 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %134 = bitcast ptr addrspace(4) %133 to ptr addrspace(4)
  store <4 x half> %98, ptr addrspace(4) %134, align 8, !tbaa !28
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #9
  br label %196

135:                                              ; preds = %120, %111, %108
  %136 = phi i32 [ %110, %108 ], [ %118, %111 ], [ %118, %120 ]
  %137 = extractelement <2 x float> %20, i64 0
  %138 = tail call fast float @air.convert.f.f32.s.i32(i32 %106) #6
  %139 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 2, i64 2
  %140 = load i32, ptr addrspace(2) %139, align 8, !tbaa !46, !alias.scope !31, !noalias !34
  %141 = tail call fast float @air.convert.f.f32.s.i32(i32 %140) #6
  %142 = fadd fast float %141, -1.000000e+00
  %143 = tail call fast float @air.fast_clamp.f32(float %137, float %138, float %142) #6
  %144 = insertelement <2 x float> undef, float %143, i64 0
  %145 = extractelement <2 x float> %20, i64 1
  %146 = tail call fast float @air.convert.f.f32.s.i32(i32 %136) #6
  %147 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 2, i64 3
  %148 = load i32, ptr addrspace(2) %147, align 4, !tbaa !46, !alias.scope !31, !noalias !34
  %149 = tail call fast float @air.convert.f.f32.s.i32(i32 %148) #6
  %150 = fadd fast float %149, -1.000000e+00
  %151 = tail call fast float @air.fast_clamp.f32(float %145, float %146, float %150) #6
  %152 = insertelement <2 x float> %144, float %151, i64 1
  %153 = fadd fast <2 x float> %152, splat (float 5.000000e-01)
  %154 = fmul fast <2 x float> %153, %23
  %155 = fadd fast <2 x float> %154, %26
  %156 = fmul fast <2 x float> %155, %30
  %157 = fadd fast <2 x float> %156, %32
  %158 = fmul fast <2 x float> %157, %35
  %159 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.5, <2 x float> %158, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %160 = extractvalue { <4 x half>, i8 } %159, 0
  %161 = getelementptr inbounds %"struct.CA::OGL::Metal::ComputeBlurUniforms.262", ptr addrspace(2) %3, i64 0, i32 12
  %162 = load i8, ptr addrspace(2) %161, align 16, !tbaa !47, !range !48, !alias.scope !31, !noalias !34
  %163 = icmp eq i8 %162, 0
  %164 = extractelement <2 x i16> %19, i64 0
  %165 = zext i16 %164 to i32
  %166 = icmp sgt i32 %106, %165
  br i1 %163, label %181, label %167

167:                                              ; preds = %135
  br i1 %166, label %177, label %168

168:                                              ; preds = %167
  %169 = extractelement <2 x i16> %19, i64 1
  %170 = zext i16 %169 to i32
  %171 = icmp sgt i32 %136, %170
  br i1 %171, label %177, label %172

172:                                              ; preds = %168
  %173 = icmp sgt i32 %140, %165
  %174 = icmp sgt i32 %148, %170
  %175 = select i1 %173, i1 %174, i1 false
  %176 = select i1 %175, <4 x half> %98, <4 x half> %160
  br label %177

177:                                              ; preds = %172, %168, %167
  %178 = phi <4 x half> [ %160, %168 ], [ %160, %167 ], [ %176, %172 ]
  %179 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %180 = bitcast ptr addrspace(4) %179 to ptr addrspace(4)
  store <4 x half> %178, ptr addrspace(4) %180, align 8, !tbaa !28
  br label %195

181:                                              ; preds = %135
  br i1 %166, label %191, label %182

182:                                              ; preds = %181
  %183 = extractelement <2 x i16> %19, i64 1
  %184 = zext i16 %183 to i32
  %185 = icmp sgt i32 %136, %184
  br i1 %185, label %191, label %186

186:                                              ; preds = %182
  %187 = icmp sgt i32 %140, %165
  %188 = icmp sgt i32 %148, %184
  %189 = select i1 %187, i1 %188, i1 false
  %190 = select i1 %189, <4 x half> %98, <4 x half> zeroinitializer
  br label %191

191:                                              ; preds = %186, %182, %181
  %192 = phi <4 x half> [ zeroinitializer, %182 ], [ zeroinitializer, %181 ], [ %190, %186 ]
  %193 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %5, i32 0, i16 0) #8
  %194 = bitcast ptr addrspace(4) %193 to ptr addrspace(4)
  store <4 x half> %192, ptr addrspace(4) %194, align 8, !tbaa !28
  br label %195

195:                                              ; preds = %191, %177
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #9
  br label %196

196:                                              ; preds = %195, %132
  %197 = extractelement <2 x i16> %5, i64 0
  %198 = extractelement <2 x i16> %5, i64 1
  %199 = or i16 %197, %198
  %200 = icmp eq i16 %199, 0
  br i1 %200, label %201, label %204

201:                                              ; preds = %196
  %202 = mul <2 x i16> %99, %9
  %203 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #8
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %2, ptr addrspace(4) captures(none) %203, i1 true, <2 x i16> zeroinitializer, <2 x i16> %9, <2 x i16> %202, i16 0, i1 false, i32 2) #10
  br label %204

204:                                              ; preds = %201, %196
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
!15 = !{ptr @downsample_blur_2_compute, !16, !17}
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
!33 = distinct !{!33, !"air-alias-scopes(downsample_blur_2_compute)"}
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
