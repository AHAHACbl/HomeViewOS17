source_filename = "fluidSimAdvect"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601020489, i64 0], align 8
@__air_sampler_state.1 = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @fluidSimAdvect(ptr addrspace(1) %0, ptr addrspace(1) %1, ptr addrspace(1) %2, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %3, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(4) "air-buffer-no-alias" %4, ptr addrspace(2) noundef readonly align 1 captures(none) dereferenceable(1) "air-buffer-no-alias" %5, <2 x i32> noundef %6) local_unnamed_addr #0 {
  %8 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !27, !noalias !30
  %9 = tail call fast float @air.convert.f.f32.u.i32(i32 %8) #6
  %10 = insertelement <2 x float> undef, float %9, i64 0
  %11 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %0, i32 0) #5, !alias.scope !27, !noalias !30
  %12 = tail call fast float @air.convert.f.f32.u.i32(i32 %11) #6
  %13 = insertelement <2 x float> %10, float %12, i64 1
  %14 = tail call fast <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32> %6) #6
  %15 = fadd fast <2 x float> %14, splat (float 5.000000e-01)
  %16 = fdiv fast <2 x float> %15, %13
  %17 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %1, i32 0) #5, !alias.scope !27, !noalias !30
  %18 = tail call fast float @air.convert.f.f32.u.i32(i32 %17) #6
  %19 = insertelement <2 x float> undef, float %18, i64 0
  %20 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %1, i32 0) #5, !alias.scope !27, !noalias !30
  %21 = tail call fast float @air.convert.f.f32.u.i32(i32 %20) #6
  %22 = insertelement <2 x float> %19, float %21, i64 1
  %23 = load i8, ptr addrspace(2) %5, align 1, !tbaa !34, !range !38, !alias.scope !39, !noalias !40
  %24 = icmp eq i8 %23, 0
  %25 = fmul fast <2 x float> %22, %16
  br i1 %24, label %208, label %26

26:                                               ; preds = %7
  %27 = fadd fast <2 x float> %25, splat (float 5.000000e-01)
  %28 = load float, ptr addrspace(2) %3, align 4, !tbaa !41, !alias.scope !43, !noalias !44
  %29 = insertelement <2 x float> poison, float %28, i64 0
  %30 = tail call fast <2 x float> @air.fast_trunc.v2f32(<2 x float> %25) #6
  %31 = fsub <2 x float> %25, %30
  %32 = bitcast <2 x float> %25 to <2 x i32>
  %33 = and <2 x i32> %32, splat (i32 2147483647)
  %34 = icmp eq <2 x i32> %33, splat (i32 2139095040)
  %35 = and <2 x i32> %32, splat (i32 -2147483648)
  %36 = bitcast <2 x float> %31 to <2 x i32>
  %37 = and <2 x i32> %36, splat (i32 2147483647)
  %38 = select <2 x i1> %34, <2 x i32> zeroinitializer, <2 x i32> %37
  %39 = or <2 x i32> %38, %35
  %40 = bitcast <2 x i32> %39 to <2 x float>
  %41 = fadd fast <2 x float> %30, splat (float 5.000000e-01)
  %42 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %40) #6
  %43 = fmul fast <2 x half> %42, %42
  %44 = fmul fast <2 x half> %43, %42
  %45 = fmul fast <2 x half> %42, splat (half 0xH4200)
  %46 = fmul fast <2 x half> %43, splat (half 0xH4200)
  %47 = fadd fast <2 x half> %45, %44
  %48 = fsub fast <2 x half> splat (half 0xH3C00), %47
  %49 = fadd fast <2 x half> %48, %46
  %50 = fmul fast <2 x half> %49, splat (half 0xH3155)
  %51 = fmul fast <2 x half> %44, splat (half 0xHC200)
  %52 = fadd fast <2 x half> %45, splat (half 0xH3C00)
  %53 = fadd fast <2 x half> %52, %46
  %54 = fadd fast <2 x half> %53, %51
  %55 = fmul fast <2 x half> %54, splat (half 0xH3155)
  %56 = fmul fast <2 x half> %44, splat (half 0xH3155)
  %57 = fadd fast <2 x half> %56, %55
  %58 = fadd fast <2 x half> %57, %50
  %59 = fsub fast <2 x half> splat (half 0xH3C00), %58
  %60 = fadd fast <2 x half> %59, %50
  %61 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %41) #6
  %62 = fadd fast <2 x half> %61, splat (half 0xHBC00)
  %63 = fdiv fast <2 x half> %59, %60
  %64 = fadd fast <2 x half> %62, %63
  %65 = fadd fast <2 x half> %55, %56
  %66 = fadd fast <2 x half> %61, splat (half 0xH3C00)
  %67 = fdiv fast <2 x half> %56, %65
  %68 = fadd fast <2 x half> %66, %67
  %69 = extractelement <2 x half> %60, i64 0
  %70 = extractelement <2 x half> %60, i64 1
  %71 = fmul fast half %69, %70
  %72 = insertelement <4 x half> poison, half %71, i64 0
  %73 = shufflevector <4 x half> %72, <4 x half> poison, <4 x i32> zeroinitializer
  %74 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %64) #6
  %75 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %74, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %76 = extractvalue { <4 x half>, i8 } %75, 0
  %77 = fmul fast <4 x half> %73, %76
  %78 = extractelement <2 x half> %65, i64 0
  %79 = fmul fast half %70, %78
  %80 = insertelement <4 x half> poison, half %79, i64 0
  %81 = shufflevector <4 x half> %80, <4 x half> poison, <4 x i32> zeroinitializer
  %82 = extractelement <2 x half> %68, i64 0
  %83 = fpext half %82 to float
  %84 = insertelement <2 x float> undef, float %83, i64 0
  %85 = extractelement <2 x half> %64, i64 1
  %86 = fpext half %85 to float
  %87 = insertelement <2 x float> %84, float %86, i64 1
  %88 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %87, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %89 = extractvalue { <4 x half>, i8 } %88, 0
  %90 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %81, <4 x half> %89, <4 x half> %77) #6
  %91 = extractelement <2 x half> %65, i64 1
  %92 = fmul fast half %69, %91
  %93 = insertelement <4 x half> poison, half %92, i64 0
  %94 = shufflevector <4 x half> %93, <4 x half> poison, <4 x i32> zeroinitializer
  %95 = extractelement <2 x half> %64, i64 0
  %96 = fpext half %95 to float
  %97 = insertelement <2 x float> undef, float %96, i64 0
  %98 = extractelement <2 x half> %68, i64 1
  %99 = fpext half %98 to float
  %100 = insertelement <2 x float> %97, float %99, i64 1
  %101 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %100, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %102 = extractvalue { <4 x half>, i8 } %101, 0
  %103 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %94, <4 x half> %102, <4 x half> %90) #6
  %104 = fmul fast half %78, %91
  %105 = insertelement <4 x half> poison, half %104, i64 0
  %106 = shufflevector <4 x half> %105, <4 x half> poison, <4 x i32> zeroinitializer
  %107 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %68) #6
  %108 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %107, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %109 = extractvalue { <4 x half>, i8 } %108, 0
  %110 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %106, <4 x half> %109, <4 x half> %103) #6
  %111 = shufflevector <4 x half> %110, <4 x half> poison, <2 x i32> <i32 0, i32 1>
  %112 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %111) #6
  %113 = fmul fast <2 x float> %29, <float -1.000000e+00, float poison>
  %114 = shufflevector <2 x float> %113, <2 x float> poison, <2 x i32> zeroinitializer
  %115 = fmul fast <2 x float> %114, %112
  %116 = fadd fast <2 x float> %27, %115
  %117 = tail call i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none) %2, i32 0) #5, !alias.scope !27, !noalias !30
  %118 = tail call fast float @air.convert.f.f32.u.i32(i32 %117) #6
  %119 = insertelement <2 x float> undef, float %118, i64 0
  %120 = tail call i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none) %2, i32 0) #5, !alias.scope !27, !noalias !30
  %121 = tail call fast float @air.convert.f.f32.u.i32(i32 %120) #6
  %122 = insertelement <2 x float> %119, float %121, i64 1
  %123 = fmul fast <2 x float> %122, %116
  %124 = fdiv fast <2 x float> %123, %22
  %125 = fadd fast <2 x float> %124, splat (float -1.000000e+00)
  %126 = tail call fast <2 x float> @air.fast_trunc.v2f32(<2 x float> %125) #6
  %127 = fsub <2 x float> %125, %126
  %128 = bitcast <2 x float> %125 to <2 x i32>
  %129 = and <2 x i32> %128, splat (i32 2147483647)
  %130 = icmp eq <2 x i32> %129, splat (i32 2139095040)
  %131 = and <2 x i32> %128, splat (i32 -2147483648)
  %132 = bitcast <2 x float> %127 to <2 x i32>
  %133 = and <2 x i32> %132, splat (i32 2147483647)
  %134 = select <2 x i1> %130, <2 x i32> zeroinitializer, <2 x i32> %133
  %135 = or <2 x i32> %134, %131
  %136 = bitcast <2 x i32> %135 to <2 x float>
  %137 = fadd fast <2 x float> %126, splat (float 5.000000e-01)
  %138 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %136) #6
  %139 = fmul fast <2 x half> %138, %138
  %140 = fmul fast <2 x half> %139, %138
  %141 = fmul fast <2 x half> %138, splat (half 0xH4200)
  %142 = fmul fast <2 x half> %139, splat (half 0xH4200)
  %143 = fadd fast <2 x half> %141, %140
  %144 = fsub fast <2 x half> splat (half 0xH3C00), %143
  %145 = fadd fast <2 x half> %144, %142
  %146 = fmul fast <2 x half> %145, splat (half 0xH3155)
  %147 = fmul fast <2 x half> %140, splat (half 0xHC200)
  %148 = fadd fast <2 x half> %141, splat (half 0xH3C00)
  %149 = fadd fast <2 x half> %148, %142
  %150 = fadd fast <2 x half> %149, %147
  %151 = fmul fast <2 x half> %150, splat (half 0xH3155)
  %152 = fmul fast <2 x half> %140, splat (half 0xH3155)
  %153 = fadd fast <2 x half> %152, %151
  %154 = fadd fast <2 x half> %153, %146
  %155 = fsub fast <2 x half> splat (half 0xH3C00), %154
  %156 = fadd fast <2 x half> %155, %146
  %157 = tail call fast <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %137) #6
  %158 = fadd fast <2 x half> %157, splat (half 0xHBC00)
  %159 = fdiv fast <2 x half> %155, %156
  %160 = fadd fast <2 x half> %158, %159
  %161 = fadd fast <2 x half> %151, %152
  %162 = fadd fast <2 x half> %157, splat (half 0xH3C00)
  %163 = fdiv fast <2 x half> %152, %161
  %164 = fadd fast <2 x half> %162, %163
  %165 = extractelement <2 x half> %156, i64 0
  %166 = extractelement <2 x half> %156, i64 1
  %167 = fmul fast half %165, %166
  %168 = insertelement <4 x half> poison, half %167, i64 0
  %169 = shufflevector <4 x half> %168, <4 x half> poison, <4 x i32> zeroinitializer
  %170 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %160) #6
  %171 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %170, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %172 = extractvalue { <4 x half>, i8 } %171, 0
  %173 = fmul fast <4 x half> %169, %172
  %174 = extractelement <2 x half> %161, i64 0
  %175 = fmul fast half %166, %174
  %176 = insertelement <4 x half> poison, half %175, i64 0
  %177 = shufflevector <4 x half> %176, <4 x half> poison, <4 x i32> zeroinitializer
  %178 = extractelement <2 x half> %164, i64 0
  %179 = fpext half %178 to float
  %180 = insertelement <2 x float> undef, float %179, i64 0
  %181 = extractelement <2 x half> %160, i64 1
  %182 = fpext half %181 to float
  %183 = insertelement <2 x float> %180, float %182, i64 1
  %184 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %183, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %185 = extractvalue { <4 x half>, i8 } %184, 0
  %186 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %177, <4 x half> %185, <4 x half> %173) #6
  %187 = extractelement <2 x half> %161, i64 1
  %188 = fmul fast half %165, %187
  %189 = insertelement <4 x half> poison, half %188, i64 0
  %190 = shufflevector <4 x half> %189, <4 x half> poison, <4 x i32> zeroinitializer
  %191 = extractelement <2 x half> %160, i64 0
  %192 = fpext half %191 to float
  %193 = insertelement <2 x float> undef, float %192, i64 0
  %194 = extractelement <2 x half> %164, i64 1
  %195 = fpext half %194 to float
  %196 = insertelement <2 x float> %193, float %195, i64 1
  %197 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %196, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %198 = extractvalue { <4 x half>, i8 } %197, 0
  %199 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %190, <4 x half> %198, <4 x half> %186) #6
  %200 = fmul fast half %174, %187
  %201 = insertelement <4 x half> poison, half %200, i64 0
  %202 = shufflevector <4 x half> %201, <4 x half> poison, <4 x i32> zeroinitializer
  %203 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %164) #6
  %204 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state.1, <2 x float> %203, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %205 = extractvalue { <4 x half>, i8 } %204, 0
  %206 = tail call fast <4 x half> @air.fma.v4f16(<4 x half> %202, <4 x half> %205, <4 x half> %199) #6
  %207 = load float, ptr addrspace(2) %3, align 4, !tbaa !41, !alias.scope !43, !noalias !44
  br label %221

208:                                              ; preds = %7
  %209 = load float, ptr addrspace(2) %3, align 4, !tbaa !41, !alias.scope !43, !noalias !44
  %210 = insertelement <2 x float> poison, float %209, i64 0
  %211 = shufflevector <2 x float> %210, <2 x float> poison, <2 x i32> zeroinitializer
  %212 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %1, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %16, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %213 = extractvalue { <4 x half>, i8 } %212, 0
  %214 = shufflevector <4 x half> %213, <4 x half> poison, <2 x i32> <i32 0, i32 1>
  %215 = tail call fast <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %214) #6
  %216 = fmul fast <2 x float> %211, %215
  %217 = fsub fast <2 x float> %25, %216
  %218 = fdiv fast <2 x float> %217, %22
  %219 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %2, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %218, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #7
  %220 = extractvalue { <4 x half>, i8 } %219, 0
  br label %221

221:                                              ; preds = %208, %26
  %222 = phi float [ %207, %26 ], [ %209, %208 ]
  %223 = phi <4 x half> [ %206, %26 ], [ %220, %208 ]
  %224 = load float, ptr addrspace(2) %4, align 4, !tbaa !41, !alias.scope !45, !noalias !46
  %225 = fneg fast float %222
  %226 = fmul fast float %224, %225
  %227 = tail call fast float @air.fast_exp.f32(float %226) #6
  %228 = fptrunc float %227 to half
  %229 = insertelement <4 x half> poison, half %228, i64 0
  %230 = shufflevector <4 x half> %229, <4 x half> poison, <4 x i32> zeroinitializer
  %231 = fmul fast <4 x half> %230, %223
  tail call void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none) %0, <2 x i32> %6, <4 x half> %231, i32 0, i32 2) #8, !alias.scope !27, !noalias !30
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_2d.v4f16(ptr addrspace(1) captures(none), <2 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_exp.f32(float) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.fma.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_trunc.v2f32(<2 x float>) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_2d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.u.v2i32(<2 x i32>) local_unnamed_addr #2

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #3 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #5 = { nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { convergent nounwind willreturn memory(argmem: read) }
attributes #8 = { nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}
!air.sampler_states = !{!25, !26}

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
!15 = !{ptr @fluidSimAdvect, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23, !24}
!18 = !{i32 0, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"output"}
!19 = !{i32 1, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"u"}
!20 = !{i32 2, !"air.texture", !"air.location_index", i32 2, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"x"}
!21 = !{i32 3, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"timestep"}
!22 = !{i32 4, !"air.buffer", !"air.buffer_size", i32 4, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"numericalDiffusion"}
!23 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 1, !"air.location_index", i32 2, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"bool", !"air.arg_name", !"cubicInterp"}
!24 = !{i32 6, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
!25 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!26 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.1}
!27 = !{!28}
!28 = distinct !{!28, !29, !"air-alias-scope-textures"}
!29 = distinct !{!29, !"air-alias-scopes(fluidSimAdvect)"}
!30 = !{!31, !32, !33}
!31 = distinct !{!31, !29, !"air-alias-scope-arg(3)"}
!32 = distinct !{!32, !29, !"air-alias-scope-arg(4)"}
!33 = distinct !{!33, !29, !"air-alias-scope-arg(5)"}
!34 = !{!35, !35, i64 0}
!35 = !{!"bool", !36, i64 0}
!36 = !{!"omnipotent char", !37, i64 0}
!37 = !{!"Simple C++ TBAA"}
!38 = !{i8 0, i8 2}
!39 = !{!33}
!40 = !{!28, !31, !32}
!41 = !{!42, !42, i64 0}
!42 = !{!"float", !36, i64 0}
!43 = !{!31}
!44 = !{!28, !32, !33}
!45 = !{!32}
!46 = !{!28, !31, !33}
