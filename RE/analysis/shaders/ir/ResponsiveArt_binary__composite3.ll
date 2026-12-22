source_filename = "composite3"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%struct.ColorMatrixNodeShaderArgument.32 = type { %"struct.metal::matrix.31", <4 x float> }
%"struct.metal::matrix.31" = type { [4 x <4 x float>] }

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601017929, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @composite3(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(1) %3, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %5, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %6, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %7, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %8, ptr addrspace(2) noundef readonly align 16 captures(none) dereferenceable(80) "air-buffer-no-alias" %9, <2 x i32> noundef %10) local_unnamed_addr #0 {
  %12 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %10) #5
  %13 = fadd fast <2 x float> %12, splat (float 5.000000e-01)
  %14 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !31, !noalias !34
  %15 = tail call fast float @air.convert.f.f32.u.i32(i32 %14) #5
  %16 = insertelement <2 x float> undef, float %15, i64 0
  %17 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #6, !alias.scope !31, !noalias !34
  %18 = tail call fast float @air.convert.f.f32.u.i32(i32 %17) #5
  %19 = insertelement <2 x float> %16, float %18, i64 1
  %20 = fdiv fast <2 x float> %13, %19
  %21 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %20, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %22 = extractvalue { <4 x half>, i8 } %21, 0
  %23 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 0
  %24 = load <4 x float>, ptr addrspace(2) %23, align 16, !tbaa.struct !41, !alias.scope !47, !noalias !48
  %25 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 1
  %26 = load <4 x float>, ptr addrspace(2) %25, align 16, !tbaa.struct !49, !alias.scope !47, !noalias !48
  %27 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 2
  %28 = load <4 x float>, ptr addrspace(2) %27, align 16, !tbaa.struct !50, !alias.scope !47, !noalias !48
  %29 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %6, i64 0, i32 0, i32 0, i64 3
  %30 = load <4 x float>, ptr addrspace(2) %29, align 16, !tbaa.struct !51, !alias.scope !47, !noalias !48
  %31 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %6, i64 0, i32 1
  %32 = load <4 x float>, ptr addrspace(2) %31, align 16, !tbaa.struct !52, !alias.scope !47, !noalias !48
  %33 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %24) #5
  %34 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %26) #5
  %35 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %28) #5
  %36 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %30) #5
  %37 = tail call fast half @air.dot.v4f16(<4 x half> %22, <4 x half> %33) #5
  %38 = insertelement <4 x half> undef, half %37, i64 0
  %39 = tail call fast half @air.dot.v4f16(<4 x half> %22, <4 x half> %34) #5
  %40 = insertelement <4 x half> %38, half %39, i64 1
  %41 = tail call fast half @air.dot.v4f16(<4 x half> %22, <4 x half> %35) #5
  %42 = insertelement <4 x half> %40, half %41, i64 2
  %43 = tail call fast half @air.dot.v4f16(<4 x half> %22, <4 x half> %36) #5
  %44 = insertelement <4 x half> %42, half %43, i64 3
  %45 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %32) #5
  %46 = fadd fast <4 x half> %44, %45
  %47 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %20, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %48 = extractvalue { <4 x half>, i8 } %47, 0
  %49 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %7, i64 0, i32 0, i32 0, i64 0
  %50 = load <4 x float>, ptr addrspace(2) %49, align 16, !tbaa.struct !41, !alias.scope !53, !noalias !54
  %51 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %7, i64 0, i32 0, i32 0, i64 1
  %52 = load <4 x float>, ptr addrspace(2) %51, align 16, !tbaa.struct !49, !alias.scope !53, !noalias !54
  %53 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %7, i64 0, i32 0, i32 0, i64 2
  %54 = load <4 x float>, ptr addrspace(2) %53, align 16, !tbaa.struct !50, !alias.scope !53, !noalias !54
  %55 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %7, i64 0, i32 0, i32 0, i64 3
  %56 = load <4 x float>, ptr addrspace(2) %55, align 16, !tbaa.struct !51, !alias.scope !53, !noalias !54
  %57 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %7, i64 0, i32 1
  %58 = load <4 x float>, ptr addrspace(2) %57, align 16, !tbaa.struct !52, !alias.scope !53, !noalias !54
  %59 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %50) #5
  %60 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %52) #5
  %61 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %54) #5
  %62 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %56) #5
  %63 = tail call fast half @air.dot.v4f16(<4 x half> %48, <4 x half> %59) #5
  %64 = insertelement <4 x half> undef, half %63, i64 0
  %65 = tail call fast half @air.dot.v4f16(<4 x half> %48, <4 x half> %60) #5
  %66 = insertelement <4 x half> %64, half %65, i64 1
  %67 = tail call fast half @air.dot.v4f16(<4 x half> %48, <4 x half> %61) #5
  %68 = insertelement <4 x half> %66, half %67, i64 2
  %69 = tail call fast half @air.dot.v4f16(<4 x half> %48, <4 x half> %62) #5
  %70 = insertelement <4 x half> %68, half %69, i64 3
  %71 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %58) #5
  %72 = fadd fast <4 x half> %70, %71
  %73 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %20, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %74 = extractvalue { <4 x half>, i8 } %73, 0
  %75 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %8, i64 0, i32 0, i32 0, i64 0
  %76 = load <4 x float>, ptr addrspace(2) %75, align 16, !tbaa.struct !41, !alias.scope !55, !noalias !56
  %77 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %8, i64 0, i32 0, i32 0, i64 1
  %78 = load <4 x float>, ptr addrspace(2) %77, align 16, !tbaa.struct !49, !alias.scope !55, !noalias !56
  %79 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %8, i64 0, i32 0, i32 0, i64 2
  %80 = load <4 x float>, ptr addrspace(2) %79, align 16, !tbaa.struct !50, !alias.scope !55, !noalias !56
  %81 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %8, i64 0, i32 0, i32 0, i64 3
  %82 = load <4 x float>, ptr addrspace(2) %81, align 16, !tbaa.struct !51, !alias.scope !55, !noalias !56
  %83 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %8, i64 0, i32 1
  %84 = load <4 x float>, ptr addrspace(2) %83, align 16, !tbaa.struct !52, !alias.scope !55, !noalias !56
  %85 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %76) #5
  %86 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %78) #5
  %87 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %80) #5
  %88 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %82) #5
  %89 = tail call fast half @air.dot.v4f16(<4 x half> %74, <4 x half> %85) #5
  %90 = insertelement <4 x half> undef, half %89, i64 0
  %91 = tail call fast half @air.dot.v4f16(<4 x half> %74, <4 x half> %86) #5
  %92 = insertelement <4 x half> %90, half %91, i64 1
  %93 = tail call fast half @air.dot.v4f16(<4 x half> %74, <4 x half> %87) #5
  %94 = insertelement <4 x half> %92, half %93, i64 2
  %95 = tail call fast half @air.dot.v4f16(<4 x half> %74, <4 x half> %88) #5
  %96 = insertelement <4 x half> %94, half %95, i64 3
  %97 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %84) #5
  %98 = fadd fast <4 x half> %96, %97
  %99 = load i32, ptr addrspace(2) %4, align 4, !tbaa !57, !alias.scope !59, !noalias !60
  switch i32 %99, label %148 [
    i32 0, label %100
    i32 1, label %125
    i32 2, label %139
    i32 3, label %141
    i32 4, label %143
    i32 5, label %146
  ]

100:                                              ; preds = %11
  %101 = extractelement <4 x half> %46, i64 3
  %102 = extractelement <4 x half> %72, i64 3
  %103 = fsub fast half 0xH3C00, %101
  %104 = fmul fast half %102, %103
  %105 = fadd fast half %104, %101
  %106 = fcmp fast ogt half %105, 0xH0000
  br i1 %106, label %107, label %121

107:                                              ; preds = %100
  %108 = shufflevector <4 x half> %46, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %109 = shufflevector <4 x half> %46, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %110 = fmul fast <3 x half> %108, %109
  %111 = shufflevector <4 x half> %72, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %112 = shufflevector <4 x half> %72, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %113 = insertelement <3 x half> poison, half %103, i64 0
  %114 = shufflevector <3 x half> %113, <3 x half> poison, <3 x i32> zeroinitializer
  %115 = fmul fast <3 x half> %112, %114
  %116 = fmul fast <3 x half> %115, %111
  %117 = fadd fast <3 x half> %116, %110
  %118 = insertelement <3 x half> poison, half %105, i64 0
  %119 = shufflevector <3 x half> %118, <3 x half> poison, <3 x i32> zeroinitializer
  %120 = fdiv fast <3 x half> %117, %119
  br label %121

121:                                              ; preds = %107, %100
  %122 = phi fast <3 x half> [ %120, %107 ], [ zeroinitializer, %100 ]
  %123 = shufflevector <3 x half> %122, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %124 = insertelement <4 x half> %123, half %105, i64 3
  br label %148

125:                                              ; preds = %11
  %126 = extractelement <4 x half> %46, i64 3
  %127 = extractelement <4 x half> %72, i64 3
  %128 = fsub fast half 0xH3C00, %126
  %129 = fmul fast half %127, %128
  %130 = fadd fast half %129, %126
  %131 = shufflevector <4 x half> %46, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %132 = shufflevector <4 x half> %72, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %133 = insertelement <3 x half> poison, half %128, i64 0
  %134 = shufflevector <3 x half> %133, <3 x half> poison, <3 x i32> zeroinitializer
  %135 = fmul fast <3 x half> %132, %134
  %136 = fadd fast <3 x half> %135, %131
  %137 = shufflevector <3 x half> %136, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %138 = insertelement <4 x half> %137, half %130, i64 3
  br label %148

139:                                              ; preds = %11
  %140 = fadd fast <4 x half> %72, %46
  br label %148

141:                                              ; preds = %11
  %142 = fsub fast <4 x half> %46, %72
  br label %148

143:                                              ; preds = %11
  %144 = fadd fast <4 x half> %72, %46
  %145 = fmul fast <4 x half> %144, splat (half 0xH3800)
  br label %148

146:                                              ; preds = %11
  %147 = fmul fast <4 x half> %72, %46
  br label %148

148:                                              ; preds = %146, %143, %141, %139, %125, %121, %11
  %149 = phi <4 x half> [ undef, %11 ], [ %147, %146 ], [ %145, %143 ], [ %142, %141 ], [ %140, %139 ], [ %138, %125 ], [ %124, %121 ]
  %150 = load i32, ptr addrspace(2) %5, align 4, !tbaa !57, !alias.scope !61, !noalias !62
  switch i32 %150, label %199 [
    i32 0, label %151
    i32 1, label %176
    i32 2, label %190
    i32 3, label %192
    i32 4, label %194
    i32 5, label %197
  ]

151:                                              ; preds = %148
  %152 = extractelement <4 x half> %149, i64 3
  %153 = extractelement <4 x half> %98, i64 3
  %154 = fsub fast half 0xH3C00, %152
  %155 = fmul fast half %154, %153
  %156 = fadd fast half %155, %152
  %157 = fcmp fast ogt half %156, 0xH0000
  br i1 %157, label %158, label %172

158:                                              ; preds = %151
  %159 = shufflevector <4 x half> %149, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %160 = shufflevector <4 x half> %149, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %161 = fmul fast <3 x half> %159, %160
  %162 = shufflevector <4 x half> %98, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %163 = shufflevector <4 x half> %98, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %164 = fmul fast <3 x half> %162, %163
  %165 = insertelement <3 x half> poison, half %154, i64 0
  %166 = shufflevector <3 x half> %165, <3 x half> poison, <3 x i32> zeroinitializer
  %167 = fmul fast <3 x half> %164, %166
  %168 = fadd fast <3 x half> %167, %161
  %169 = insertelement <3 x half> poison, half %156, i64 0
  %170 = shufflevector <3 x half> %169, <3 x half> poison, <3 x i32> zeroinitializer
  %171 = fdiv fast <3 x half> %168, %170
  br label %172

172:                                              ; preds = %158, %151
  %173 = phi fast <3 x half> [ %171, %158 ], [ zeroinitializer, %151 ]
  %174 = shufflevector <3 x half> %173, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %175 = insertelement <4 x half> %174, half %156, i64 3
  br label %199

176:                                              ; preds = %148
  %177 = extractelement <4 x half> %149, i64 3
  %178 = extractelement <4 x half> %98, i64 3
  %179 = fsub fast half 0xH3C00, %177
  %180 = fmul fast half %179, %178
  %181 = fadd fast half %180, %177
  %182 = shufflevector <4 x half> %149, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %183 = shufflevector <4 x half> %98, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %184 = insertelement <3 x half> poison, half %179, i64 0
  %185 = shufflevector <3 x half> %184, <3 x half> poison, <3 x i32> zeroinitializer
  %186 = fmul fast <3 x half> %185, %183
  %187 = fadd fast <3 x half> %186, %182
  %188 = shufflevector <3 x half> %187, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %189 = insertelement <4 x half> %188, half %181, i64 3
  br label %199

190:                                              ; preds = %148
  %191 = fadd fast <4 x half> %149, %98
  br label %199

192:                                              ; preds = %148
  %193 = fsub fast <4 x half> %149, %98
  br label %199

194:                                              ; preds = %148
  %195 = fadd fast <4 x half> %149, %98
  %196 = fmul fast <4 x half> %195, splat (half 0xH3800)
  br label %199

197:                                              ; preds = %148
  %198 = fmul fast <4 x half> %149, %98
  br label %199

199:                                              ; preds = %197, %194, %192, %190, %176, %172, %148
  %200 = phi <4 x half> [ undef, %148 ], [ %198, %197 ], [ %196, %194 ], [ %193, %192 ], [ %191, %190 ], [ %189, %176 ], [ %175, %172 ]
  %201 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %9, i64 0, i32 0, i32 0, i64 0
  %202 = load <4 x float>, ptr addrspace(2) %201, align 16, !tbaa.struct !41, !alias.scope !63, !noalias !64
  %203 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %9, i64 0, i32 0, i32 0, i64 1
  %204 = load <4 x float>, ptr addrspace(2) %203, align 16, !tbaa.struct !49, !alias.scope !63, !noalias !64
  %205 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %9, i64 0, i32 0, i32 0, i64 2
  %206 = load <4 x float>, ptr addrspace(2) %205, align 16, !tbaa.struct !50, !alias.scope !63, !noalias !64
  %207 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %9, i64 0, i32 0, i32 0, i64 3
  %208 = load <4 x float>, ptr addrspace(2) %207, align 16, !tbaa.struct !51, !alias.scope !63, !noalias !64
  %209 = getelementptr inbounds %struct.ColorMatrixNodeShaderArgument.32, ptr addrspace(2) %9, i64 0, i32 1
  %210 = load <4 x float>, ptr addrspace(2) %209, align 16, !tbaa.struct !52, !alias.scope !63, !noalias !64
  %211 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %202) #5
  %212 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %204) #5
  %213 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %206) #5
  %214 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %208) #5
  %215 = tail call fast half @air.dot.v4f16(<4 x half> %200, <4 x half> %211) #5
  %216 = insertelement <4 x half> undef, half %215, i64 0
  %217 = tail call fast half @air.dot.v4f16(<4 x half> %200, <4 x half> %212) #5
  %218 = insertelement <4 x half> %216, half %217, i64 1
  %219 = tail call fast half @air.dot.v4f16(<4 x half> %200, <4 x half> %213) #5
  %220 = insertelement <4 x half> %218, half %219, i64 2
  %221 = tail call fast half @air.dot.v4f16(<4 x half> %200, <4 x half> %214) #5
  %222 = insertelement <4 x half> %220, half %221, i64 3
  %223 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %210) #5
  %224 = fadd fast <4 x half> %222, %223
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %10, <4 x half> %224, i32 0, i32 2) #8, !alias.scope !31, !noalias !34
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.dot.v4f16(<4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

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
!air.sampler_states = !{!30}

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
!15 = !{ptr @composite3, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23, !24, !26, !27, !28, !29}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"input0"}
!20 = !{i32 2, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"input1"}
!21 = !{i32 3, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"input2"}
!22 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"int", !"air.arg_name", !"operation0"}
!23 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"int", !"air.arg_name", !"operation1"}
!24 = !{i32 6, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 2, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"input0PreCompositeColorMatrix"}
!25 = !{i32 0, i32 64, i32 0, !"float4x4", !"col1To4", i32 64, i32 16, i32 0, !"float4", !"col5"}
!26 = !{i32 7, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 3, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"input1PreCompositeColorMatrix"}
!27 = !{i32 8, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 4, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"input2PreCompositeColorMatrix"}
!28 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 5, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"ColorMatrixNodeShaderArgument", !"air.arg_name", !"postCompositeColorMatrix"}
!29 = !{i32 10, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!30 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!31 = !{!32}
!32 = distinct !{!32, !33, !"air-alias-scope-textures"}
!33 = distinct !{!33, !"air-alias-scopes(composite3)"}
!34 = !{!35, !36, !37, !38, !39, !40}
!35 = distinct !{!35, !33, !"air-alias-scope-arg(4)"}
!36 = distinct !{!36, !33, !"air-alias-scope-arg(5)"}
!37 = distinct !{!37, !33, !"air-alias-scope-arg(6)"}
!38 = distinct !{!38, !33, !"air-alias-scope-arg(7)"}
!39 = distinct !{!39, !33, !"air-alias-scope-arg(8)"}
!40 = distinct !{!40, !33, !"air-alias-scope-arg(9)"}
!41 = !{i64 0, i64 64, !42, i64 64, i64 16, !45}
!42 = !{!43, !43, i64 0}
!43 = !{!"omnipotent char", !44, i64 0}
!44 = !{!"Simple C++ TBAA"}
!45 = !{!46, !46, i64 0}
!46 = !{!"float", !43, i64 0}
!47 = !{!37}
!48 = !{!32, !35, !36, !38, !39, !40}
!49 = !{i64 0, i64 48, !42, i64 48, i64 16, !45}
!50 = !{i64 0, i64 32, !42, i64 32, i64 16, !45}
!51 = !{i64 0, i64 16, !42, i64 16, i64 16, !45}
!52 = !{i64 0, i64 16, !45}
!53 = !{!38}
!54 = !{!32, !35, !36, !37, !39, !40}
!55 = !{!39}
!56 = !{!32, !35, !36, !37, !38, !40}
!57 = !{!58, !58, i64 0}
!58 = !{!"_ZTS24CompositeKernelOperation", !43, i64 0}
!59 = !{!35}
!60 = !{!32, !36, !37, !38, !39, !40}
!61 = !{!36}
!62 = !{!32, !35, !37, !38, !39, !40}
!63 = !{!40}
!64 = !{!32, !35, !36, !37, !38, !39}
