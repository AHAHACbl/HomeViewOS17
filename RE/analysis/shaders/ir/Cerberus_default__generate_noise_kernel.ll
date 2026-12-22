source_filename = "generate_noise_kernel"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: convergent mustprogress nounwind
define void @generate_noise_kernel(<3 x i32> noundef %0, <3 x i32> noundef %1, ptr addrspace(1) %2) local_unnamed_addr #0 {
  %4 = tail call i32 @air.get_width_texture_3d(ptr addrspace(1) readonly captures(none) %2, i32 0) #8, !alias.scope !21
  %5 = insertelement <3 x i32> undef, i32 %4, i64 0
  %6 = tail call i32 @air.get_height_texture_3d(ptr addrspace(1) readonly captures(none) %2, i32 0) #8, !alias.scope !21
  %7 = insertelement <3 x i32> %5, i32 %6, i64 1
  %8 = tail call i32 @air.get_depth_texture_3d(ptr addrspace(1) readonly captures(none) %2, i32 0) #8, !alias.scope !21
  %9 = insertelement <3 x i32> %7, i32 %8, i64 2
  %10 = tail call fast <3 x float> @air.convert.f.v3f32.u.v3i32(<3 x i32> %0) #6
  %11 = fadd fast <3 x float> %10, splat (float 5.000000e-01)
  %12 = tail call fast <3 x float> @air.convert.f.v3f32.s.v3i32(<3 x i32> %9) #6
  %13 = fdiv fast <3 x float> %11, %12
  %14 = shufflevector <3 x float> %13, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %15 = fmul fast <2 x float> %14, splat (float 0x3FD99999A0000000)
  %16 = shufflevector <2 x float> %15, <2 x float> poison, <3 x i32> <i32 0, i32 1, i32 poison>
  %17 = extractelement <3 x float> %13, i64 2
  %18 = fmul fast float %17, 0x401921FB60000000
  %19 = tail call fast float @air.fast_sin.f32(float %18) #6
  %20 = insertelement <3 x float> %16, float %19, i64 2
  %21 = tail call fast float @air.fast_cos.f32(float %18) #6
  %22 = tail call fast fastcc float @_Z22genThreeComponentNoiseDv3_ff(<3 x float> noundef %20, float noundef %21) #9
  %23 = fptrunc float %22 to half
  %24 = insertelement <4 x half> poison, half %23, i64 0
  %25 = shufflevector <4 x half> %24, <4 x half> poison, <4 x i32> zeroinitializer
  tail call void @air.write_texture_3d.v4f16(ptr addrspace(1) captures(none) %2, <3 x i32> %0, <4 x half> %25, i32 0, i32 2) #10, !alias.scope !21
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_texture_3d.v4f16(ptr addrspace(1) captures(none), <3 x i32>, <4 x half>, i32, i32) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nounwind
define internal fastcc float @_Z22genThreeComponentNoiseDv3_ff(<3 x float> noundef %0, float noundef %1) unnamed_addr #2 {
  %3 = shufflevector <3 x float> %0, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %4 = insertelement <4 x float> %3, float %1, i64 3
  %5 = tail call fast fastcc float @_Z6snoiseDv4_f(<4 x float> noundef %4) #11
  %6 = fmul fast <3 x float> %0, splat (float 2.000000e+00)
  %7 = shufflevector <3 x float> %6, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %8 = fmul fast float %1, 0x3FF6666660000000
  %9 = insertelement <4 x float> %7, float %8, i64 3
  %10 = tail call fast fastcc float @_Z6snoiseDv4_f(<4 x float> noundef %9) #11
  %11 = fmul fast float %10, 5.000000e-01
  %12 = fadd fast float %11, %5
  %13 = fmul fast <3 x float> %0, splat (float 4.000000e+00)
  %14 = shufflevector <3 x float> %13, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %15 = fmul fast float %1, 2.000000e+00
  %16 = insertelement <4 x float> %14, float %15, i64 3
  %17 = tail call fast fastcc float @_Z6snoiseDv4_f(<4 x float> noundef %16) #11
  %18 = fmul fast float %17, 2.500000e-01
  %19 = fadd fast float %12, %18
  %20 = fmul fast float %19, 0x3FE6666660000000
  ret float %20
}

; Function Attrs: convergent mustprogress nounwind
define internal fastcc float @_Z6snoiseDv4_f(<4 x float> noundef %0) unnamed_addr #2 {
  %2 = tail call fast float @air.dot.v4f32(<4 x float> %0, <4 x float> splat (float 0x3FD3C6EF40000000)) #6
  %3 = insertelement <4 x float> poison, float %2, i64 0
  %4 = shufflevector <4 x float> %3, <4 x float> poison, <4 x i32> zeroinitializer
  %5 = fadd fast <4 x float> %4, %0
  %6 = tail call fast <4 x float> @air.fast_floor.v4f32(<4 x float> %5) #6
  %7 = fsub fast <4 x float> %0, %6
  %8 = tail call fast float @air.dot.v4f32(<4 x float> %6, <4 x float> splat (float 0x3FC1B06D20000000)) #6
  %9 = insertelement <4 x float> poison, float %8, i64 0
  %10 = shufflevector <4 x float> %9, <4 x float> poison, <4 x i32> zeroinitializer
  %11 = fadd fast <4 x float> %10, %7
  %12 = shufflevector <4 x float> %11, <4 x float> poison, <3 x i32> <i32 1, i32 2, i32 3>
  %13 = shufflevector <4 x float> %11, <4 x float> poison, <3 x i32> zeroinitializer
  %14 = fcmp fast oge <3 x float> %13, %12
  %15 = tail call fast <3 x float> @air.convert.f.v3f32.u.v3i1(<3 x i1> %14) #6
  %16 = shufflevector <4 x float> %11, <4 x float> poison, <3 x i32> <i32 2, i32 3, i32 3>
  %17 = shufflevector <4 x float> %11, <4 x float> poison, <3 x i32> <i32 1, i32 1, i32 2>
  %18 = fcmp fast oge <3 x float> %17, %16
  %19 = tail call fast <3 x float> @air.convert.f.v3f32.u.v3i1(<3 x i1> %18) #6
  %20 = extractelement <3 x float> %15, i64 0
  %21 = extractelement <3 x float> %15, i64 1
  %22 = fadd fast float %20, %21
  %23 = extractelement <3 x float> %15, i64 2
  %24 = fadd fast float %22, %23
  %25 = insertelement <4 x float> undef, float %24, i64 0
  %26 = fsub fast <3 x float> splat (float 1.000000e+00), %15
  %27 = shufflevector <3 x float> %26, <3 x float> poison, <4 x i32> <i32 poison, i32 1, i32 2, i32 poison>
  %28 = shufflevector <4 x float> %25, <4 x float> %27, <4 x i32> <i32 0, i32 poison, i32 5, i32 6>
  %29 = extractelement <3 x float> %19, i64 0
  %30 = extractelement <3 x float> %19, i64 1
  %31 = fadd fast float %29, %30
  %32 = extractelement <3 x float> %26, i64 0
  %33 = fadd fast float %31, %32
  %34 = insertelement <4 x float> %28, float %33, i64 1
  %35 = shufflevector <3 x float> %19, <3 x float> poison, <2 x i32> <i32 0, i32 1>
  %36 = fsub fast <2 x float> splat (float 1.000000e+00), %35
  %37 = shufflevector <4 x float> %28, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  %38 = fadd fast <2 x float> %37, %36
  %39 = extractelement <3 x float> %19, i64 2
  %40 = extractelement <2 x float> %38, i64 0
  %41 = fadd fast float %40, %39
  %42 = insertelement <4 x float> %34, float %41, i64 2
  %43 = fsub fast float 1.000000e+00, %39
  %44 = extractelement <2 x float> %38, i64 1
  %45 = fadd fast float %43, %44
  %46 = insertelement <4 x float> %42, float %45, i64 3
  %47 = tail call fast <4 x float> @air.fast_clamp.v4f32(<4 x float> %46, <4 x float> zeroinitializer, <4 x float> splat (float 1.000000e+00)) #6
  %48 = fadd fast <4 x float> %46, splat (float -1.000000e+00)
  %49 = tail call fast <4 x float> @air.fast_clamp.v4f32(<4 x float> %48, <4 x float> zeroinitializer, <4 x float> splat (float 1.000000e+00)) #6
  %50 = fadd fast <4 x float> %46, splat (float -2.000000e+00)
  %51 = tail call fast <4 x float> @air.fast_clamp.v4f32(<4 x float> %50, <4 x float> zeroinitializer, <4 x float> splat (float 1.000000e+00)) #6
  %52 = fsub fast <4 x float> %11, %51
  %53 = fadd fast <4 x float> %52, splat (float 0x3FC1B06D20000000)
  %54 = fsub fast <4 x float> %11, %49
  %55 = fadd fast <4 x float> %54, splat (float 0x3FD1B06D20000000)
  %56 = fsub fast <4 x float> %11, %47
  %57 = fadd fast <4 x float> %56, splat (float 0x3FDA88A3A0000000)
  %58 = fadd fast <4 x float> %11, splat (float 0xBFDC9F25C0000000)
  %59 = fmul fast <4 x float> %6, splat (float 0x3F6C5894E0000000)
  %60 = tail call fast <4 x float> @air.fast_floor.v4f32(<4 x float> %59) #6
  %61 = fmul fast <4 x float> %60, splat (float 2.890000e+02)
  %62 = fsub fast <4 x float> %6, %61
  %63 = extractelement <4 x float> %62, i64 3
  %64 = fmul fast float %63, 3.400000e+01
  %65 = fadd fast float %64, 1.000000e+00
  %66 = fmul fast float %65, %63
  %67 = fmul fast float %66, 0x3F6C5894E0000000
  %68 = tail call fast float @air.fast_floor.f32(float %67) #6
  %69 = fmul fast float %68, 2.890000e+02
  %70 = fsub fast float %66, %69
  %71 = extractelement <4 x float> %62, i64 2
  %72 = fadd fast float %70, %71
  %73 = fmul fast float %72, 3.400000e+01
  %74 = fadd fast float %73, 1.000000e+00
  %75 = fmul fast float %74, %72
  %76 = fmul fast float %75, 0x3F6C5894E0000000
  %77 = tail call fast float @air.fast_floor.f32(float %76) #6
  %78 = fmul fast float %77, 2.890000e+02
  %79 = fsub fast float %75, %78
  %80 = extractelement <4 x float> %62, i64 1
  %81 = fadd fast float %79, %80
  %82 = fmul fast float %81, 3.400000e+01
  %83 = fadd fast float %82, 1.000000e+00
  %84 = fmul fast float %83, %81
  %85 = fmul fast float %84, 0x3F6C5894E0000000
  %86 = tail call fast float @air.fast_floor.f32(float %85) #6
  %87 = fmul fast float %86, 2.890000e+02
  %88 = fsub fast float %84, %87
  %89 = extractelement <4 x float> %62, i64 0
  %90 = fadd fast float %88, %89
  %91 = fmul fast float %90, 3.400000e+01
  %92 = fadd fast float %91, 1.000000e+00
  %93 = fmul fast float %92, %90
  %94 = fmul fast float %93, 0x3F6C5894E0000000
  %95 = tail call fast float @air.fast_floor.f32(float %94) #6
  %96 = fmul fast float %95, 2.890000e+02
  %97 = fsub fast float %93, %96
  %98 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %99 = shufflevector <4 x float> <float poison, float poison, float poison, float 1.000000e+00>, <4 x float> %51, <4 x i32> <i32 7, i32 poison, i32 poison, i32 3>
  %100 = shufflevector <4 x float> %99, <4 x float> %49, <4 x i32> <i32 0, i32 7, i32 poison, i32 3>
  %101 = shufflevector <4 x float> %100, <4 x float> %47, <4 x i32> <i32 0, i32 1, i32 7, i32 3>
  %102 = fadd fast <4 x float> %98, %101
  %103 = fmul fast <4 x float> %102, splat (float 3.400000e+01)
  %104 = fadd fast <4 x float> %103, splat (float 1.000000e+00)
  %105 = fmul fast <4 x float> %104, %102
  %106 = fmul fast <4 x float> %105, splat (float 0x3F6C5894E0000000)
  %107 = tail call fast <4 x float> @air.fast_floor.v4f32(<4 x float> %106) #6
  %108 = fmul fast <4 x float> %107, splat (float -2.890000e+02)
  %109 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %110 = shufflevector <4 x float> <float poison, float poison, float poison, float 1.000000e+00>, <4 x float> %51, <4 x i32> <i32 6, i32 poison, i32 poison, i32 3>
  %111 = shufflevector <4 x float> %110, <4 x float> %49, <4 x i32> <i32 0, i32 6, i32 poison, i32 3>
  %112 = shufflevector <4 x float> %111, <4 x float> %47, <4 x i32> <i32 0, i32 1, i32 6, i32 3>
  %113 = fadd fast <4 x float> %109, %112
  %114 = fadd fast <4 x float> %113, %108
  %115 = fadd fast <4 x float> %114, %105
  %116 = fmul fast <4 x float> %115, splat (float 3.400000e+01)
  %117 = fadd fast <4 x float> %116, splat (float 1.000000e+00)
  %118 = fmul fast <4 x float> %117, %115
  %119 = fmul fast <4 x float> %118, splat (float 0x3F6C5894E0000000)
  %120 = tail call fast <4 x float> @air.fast_floor.v4f32(<4 x float> %119) #6
  %121 = fmul fast <4 x float> %120, splat (float -2.890000e+02)
  %122 = shufflevector <4 x float> %62, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %123 = shufflevector <4 x float> <float poison, float poison, float poison, float 1.000000e+00>, <4 x float> %51, <4 x i32> <i32 5, i32 poison, i32 poison, i32 3>
  %124 = shufflevector <4 x float> %123, <4 x float> %49, <4 x i32> <i32 0, i32 5, i32 poison, i32 3>
  %125 = shufflevector <4 x float> %124, <4 x float> %47, <4 x i32> <i32 0, i32 1, i32 5, i32 3>
  %126 = fadd fast <4 x float> %122, %125
  %127 = fadd fast <4 x float> %126, %121
  %128 = fadd fast <4 x float> %127, %118
  %129 = fmul fast <4 x float> %128, splat (float 3.400000e+01)
  %130 = fadd fast <4 x float> %129, splat (float 1.000000e+00)
  %131 = fmul fast <4 x float> %130, %128
  %132 = fmul fast <4 x float> %131, splat (float 0x3F6C5894E0000000)
  %133 = tail call fast <4 x float> @air.fast_floor.v4f32(<4 x float> %132) #6
  %134 = fmul fast <4 x float> %133, splat (float -2.890000e+02)
  %135 = shufflevector <4 x float> %62, <4 x float> poison, <4 x i32> zeroinitializer
  %136 = insertelement <4 x float> %51, float 1.000000e+00, i64 3
  %137 = shufflevector <4 x float> %136, <4 x float> %49, <4 x i32> <i32 0, i32 4, i32 poison, i32 3>
  %138 = shufflevector <4 x float> %137, <4 x float> %47, <4 x i32> <i32 0, i32 1, i32 4, i32 3>
  %139 = fadd fast <4 x float> %135, %138
  %140 = fadd fast <4 x float> %139, %134
  %141 = fadd fast <4 x float> %140, %131
  %142 = fmul fast <4 x float> %141, splat (float 3.400000e+01)
  %143 = fadd fast <4 x float> %142, splat (float 1.000000e+00)
  %144 = fmul fast <4 x float> %143, %141
  %145 = fmul fast <4 x float> %144, splat (float 0x3F6C5894E0000000)
  %146 = tail call fast <4 x float> @air.fast_floor.v4f32(<4 x float> %145) #6
  %147 = fmul fast <4 x float> %146, splat (float 2.890000e+02)
  %148 = fsub fast <4 x float> %144, %147
  %149 = insertelement <3 x float> poison, float %97, i64 0
  %150 = shufflevector <3 x float> %149, <3 x float> poison, <3 x i32> zeroinitializer
  %151 = fmul fast <3 x float> %150, <float 0x3F6BDD2B80000000, float 0x3F94E5E0A0000000, float 0x3FC24924A0000000>
  %152 = tail call fast fastcc <3 x float> @___metal_fract_v3float(<3 x float> %151, i32 0) #12
  %153 = fmul fast <3 x float> %152, splat (float 7.000000e+00)
  %154 = tail call fast <3 x float> @air.fast_floor.v3f32(<3 x float> %153) #6
  %155 = fmul fast <3 x float> %154, splat (float 0x3FC24924A0000000)
  %156 = fadd fast <3 x float> %155, splat (float -1.000000e+00)
  %157 = shufflevector <3 x float> %156, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %158 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %156) #6
  %159 = tail call fast float @air.dot.v3f32(<3 x float> %158, <3 x float> splat (float 1.000000e+00)) #6
  %160 = fsub fast float 1.500000e+00, %159
  %161 = insertelement <4 x float> %157, float %160, i64 3
  %162 = fcmp fast olt <4 x float> %161, zeroinitializer
  %163 = tail call fast <4 x float> @air.convert.f.v4f32.u.v4i1(<4 x i1> %162) #6
  %164 = shufflevector <4 x float> %163, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %165 = fmul fast <3 x float> %164, splat (float 2.000000e+00)
  %166 = fadd fast <3 x float> %165, splat (float -1.000000e+00)
  %167 = shufflevector <4 x float> %163, <4 x float> poison, <3 x i32> <i32 3, i32 3, i32 3>
  %168 = fmul fast <3 x float> %166, %167
  %169 = fadd fast <3 x float> %168, %156
  %170 = shufflevector <3 x float> %169, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %171 = insertelement <4 x float> %170, float %160, i64 3
  %172 = shufflevector <4 x float> %148, <4 x float> undef, <3 x i32> zeroinitializer
  %173 = fmul fast <3 x float> %172, <float 0x3F6BDD2B80000000, float 0x3F94E5E0A0000000, float 0x3FC24924A0000000>
  %174 = tail call fast fastcc <3 x float> @___metal_fract_v3float(<3 x float> %173, i32 0) #12
  %175 = fmul fast <3 x float> %174, splat (float 7.000000e+00)
  %176 = tail call fast <3 x float> @air.fast_floor.v3f32(<3 x float> %175) #6
  %177 = fmul fast <3 x float> %176, splat (float 0x3FC24924A0000000)
  %178 = fadd fast <3 x float> %177, splat (float -1.000000e+00)
  %179 = shufflevector <3 x float> %178, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %180 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %178) #6
  %181 = tail call fast float @air.dot.v3f32(<3 x float> %180, <3 x float> splat (float 1.000000e+00)) #6
  %182 = fsub fast float 1.500000e+00, %181
  %183 = insertelement <4 x float> %179, float %182, i64 3
  %184 = fcmp fast olt <4 x float> %183, zeroinitializer
  %185 = tail call fast <4 x float> @air.convert.f.v4f32.u.v4i1(<4 x i1> %184) #6
  %186 = shufflevector <4 x float> %185, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %187 = fmul fast <3 x float> %186, splat (float 2.000000e+00)
  %188 = fadd fast <3 x float> %187, splat (float -1.000000e+00)
  %189 = shufflevector <4 x float> %185, <4 x float> poison, <3 x i32> <i32 3, i32 3, i32 3>
  %190 = fmul fast <3 x float> %188, %189
  %191 = fadd fast <3 x float> %190, %178
  %192 = shufflevector <3 x float> %191, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %193 = insertelement <4 x float> %192, float %182, i64 3
  %194 = shufflevector <4 x float> %148, <4 x float> undef, <3 x i32> <i32 1, i32 1, i32 1>
  %195 = fmul fast <3 x float> %194, <float 0x3F6BDD2B80000000, float 0x3F94E5E0A0000000, float 0x3FC24924A0000000>
  %196 = tail call fast fastcc <3 x float> @___metal_fract_v3float(<3 x float> %195, i32 0) #12
  %197 = fmul fast <3 x float> %196, splat (float 7.000000e+00)
  %198 = tail call fast <3 x float> @air.fast_floor.v3f32(<3 x float> %197) #6
  %199 = fmul fast <3 x float> %198, splat (float 0x3FC24924A0000000)
  %200 = fadd fast <3 x float> %199, splat (float -1.000000e+00)
  %201 = shufflevector <3 x float> %200, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %202 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %200) #6
  %203 = tail call fast float @air.dot.v3f32(<3 x float> %202, <3 x float> splat (float 1.000000e+00)) #6
  %204 = fsub fast float 1.500000e+00, %203
  %205 = insertelement <4 x float> %201, float %204, i64 3
  %206 = fcmp fast olt <4 x float> %205, zeroinitializer
  %207 = tail call fast <4 x float> @air.convert.f.v4f32.u.v4i1(<4 x i1> %206) #6
  %208 = shufflevector <4 x float> %207, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %209 = fmul fast <3 x float> %208, splat (float 2.000000e+00)
  %210 = fadd fast <3 x float> %209, splat (float -1.000000e+00)
  %211 = shufflevector <4 x float> %207, <4 x float> poison, <3 x i32> <i32 3, i32 3, i32 3>
  %212 = fmul fast <3 x float> %210, %211
  %213 = fadd fast <3 x float> %212, %200
  %214 = shufflevector <3 x float> %213, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %215 = insertelement <4 x float> %214, float %204, i64 3
  %216 = shufflevector <4 x float> %148, <4 x float> undef, <3 x i32> <i32 2, i32 2, i32 2>
  %217 = fmul fast <3 x float> %216, <float 0x3F6BDD2B80000000, float 0x3F94E5E0A0000000, float 0x3FC24924A0000000>
  %218 = tail call fast fastcc <3 x float> @___metal_fract_v3float(<3 x float> %217, i32 0) #12
  %219 = fmul fast <3 x float> %218, splat (float 7.000000e+00)
  %220 = tail call fast <3 x float> @air.fast_floor.v3f32(<3 x float> %219) #6
  %221 = fmul fast <3 x float> %220, splat (float 0x3FC24924A0000000)
  %222 = fadd fast <3 x float> %221, splat (float -1.000000e+00)
  %223 = shufflevector <3 x float> %222, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %224 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %222) #6
  %225 = tail call fast float @air.dot.v3f32(<3 x float> %224, <3 x float> splat (float 1.000000e+00)) #6
  %226 = fsub fast float 1.500000e+00, %225
  %227 = insertelement <4 x float> %223, float %226, i64 3
  %228 = fcmp fast olt <4 x float> %227, zeroinitializer
  %229 = tail call fast <4 x float> @air.convert.f.v4f32.u.v4i1(<4 x i1> %228) #6
  %230 = shufflevector <4 x float> %229, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %231 = fmul fast <3 x float> %230, splat (float 2.000000e+00)
  %232 = fadd fast <3 x float> %231, splat (float -1.000000e+00)
  %233 = shufflevector <4 x float> %229, <4 x float> poison, <3 x i32> <i32 3, i32 3, i32 3>
  %234 = fmul fast <3 x float> %232, %233
  %235 = fadd fast <3 x float> %234, %222
  %236 = shufflevector <3 x float> %235, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %237 = insertelement <4 x float> %236, float %226, i64 3
  %238 = shufflevector <4 x float> %148, <4 x float> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %239 = fmul fast <3 x float> %238, <float 0x3F6BDD2B80000000, float 0x3F94E5E0A0000000, float 0x3FC24924A0000000>
  %240 = tail call fast fastcc <3 x float> @___metal_fract_v3float(<3 x float> %239, i32 0) #12
  %241 = fmul fast <3 x float> %240, splat (float 7.000000e+00)
  %242 = tail call fast <3 x float> @air.fast_floor.v3f32(<3 x float> %241) #6
  %243 = fmul fast <3 x float> %242, splat (float 0x3FC24924A0000000)
  %244 = fadd fast <3 x float> %243, splat (float -1.000000e+00)
  %245 = shufflevector <3 x float> %244, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %246 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %244) #6
  %247 = tail call fast float @air.dot.v3f32(<3 x float> %246, <3 x float> splat (float 1.000000e+00)) #6
  %248 = fsub fast float 1.500000e+00, %247
  %249 = insertelement <4 x float> %245, float %248, i64 3
  %250 = fcmp fast olt <4 x float> %249, zeroinitializer
  %251 = tail call fast <4 x float> @air.convert.f.v4f32.u.v4i1(<4 x i1> %250) #6
  %252 = shufflevector <4 x float> %251, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %253 = fmul fast <3 x float> %252, splat (float 2.000000e+00)
  %254 = fadd fast <3 x float> %253, splat (float -1.000000e+00)
  %255 = shufflevector <4 x float> %251, <4 x float> poison, <3 x i32> <i32 3, i32 3, i32 3>
  %256 = fmul fast <3 x float> %254, %255
  %257 = fadd fast <3 x float> %256, %244
  %258 = shufflevector <3 x float> %257, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %259 = insertelement <4 x float> %258, float %248, i64 3
  %260 = tail call fast float @air.dot.v4f32(<4 x float> %171, <4 x float> %171) #6
  %261 = insertelement <4 x float> undef, float %260, i64 0
  %262 = tail call fast float @air.dot.v4f32(<4 x float> %193, <4 x float> %193) #6
  %263 = insertelement <4 x float> %261, float %262, i64 1
  %264 = tail call fast float @air.dot.v4f32(<4 x float> %215, <4 x float> %215) #6
  %265 = insertelement <4 x float> %263, float %264, i64 2
  %266 = tail call fast float @air.dot.v4f32(<4 x float> %237, <4 x float> %237) #6
  %267 = insertelement <4 x float> %265, float %266, i64 3
  %268 = fmul fast <4 x float> %267, splat (float 0x3FEB51CB80000000)
  %269 = fsub fast <4 x float> splat (float 0x3FFCAF7C00000000), %268
  %270 = shufflevector <4 x float> %269, <4 x float> poison, <4 x i32> zeroinitializer
  %271 = fmul fast <4 x float> %270, %171
  %272 = shufflevector <4 x float> %269, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %273 = fmul fast <4 x float> %272, %193
  %274 = shufflevector <4 x float> %269, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %275 = fmul fast <4 x float> %274, %215
  %276 = shufflevector <4 x float> %269, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %277 = fmul fast <4 x float> %276, %237
  %278 = tail call fast float @air.dot.v4f32(<4 x float> %259, <4 x float> %259) #6
  %279 = fmul fast float %278, 0x3FEB51CB80000000
  %280 = fsub fast float 0x3FFCAF7C00000000, %279
  %281 = insertelement <4 x float> poison, float %280, i64 0
  %282 = shufflevector <4 x float> %281, <4 x float> poison, <4 x i32> zeroinitializer
  %283 = fmul fast <4 x float> %282, %259
  %284 = tail call fast float @air.dot.v4f32(<4 x float> %11, <4 x float> %11) #6
  %285 = insertelement <3 x float> undef, float %284, i64 0
  %286 = tail call fast float @air.dot.v4f32(<4 x float> %53, <4 x float> %53) #6
  %287 = insertelement <3 x float> %285, float %286, i64 1
  %288 = tail call fast float @air.dot.v4f32(<4 x float> %55, <4 x float> %55) #6
  %289 = insertelement <3 x float> %287, float %288, i64 2
  %290 = fsub fast <3 x float> splat (float 0x3FE3333340000000), %289
  %291 = tail call fast <3 x float> @air.fast_fmax.v3f32(<3 x float> %290, <3 x float> zeroinitializer) #6
  %292 = tail call fast float @air.dot.v4f32(<4 x float> %57, <4 x float> %57) #6
  %293 = insertelement <2 x float> undef, float %292, i64 0
  %294 = tail call fast float @air.dot.v4f32(<4 x float> %58, <4 x float> %58) #6
  %295 = insertelement <2 x float> %293, float %294, i64 1
  %296 = fsub fast <2 x float> splat (float 0x3FE3333340000000), %295
  %297 = tail call fast <2 x float> @air.fast_fmax.v2f32(<2 x float> %296, <2 x float> zeroinitializer) #6
  %298 = fmul fast <3 x float> %291, %291
  %299 = fmul fast <2 x float> %297, %297
  %300 = fmul fast <3 x float> %298, %298
  %301 = tail call fast float @air.dot.v4f32(<4 x float> %271, <4 x float> %11) #6
  %302 = insertelement <3 x float> undef, float %301, i64 0
  %303 = tail call fast float @air.dot.v4f32(<4 x float> %273, <4 x float> %53) #6
  %304 = insertelement <3 x float> %302, float %303, i64 1
  %305 = tail call fast float @air.dot.v4f32(<4 x float> %275, <4 x float> %55) #6
  %306 = insertelement <3 x float> %304, float %305, i64 2
  %307 = tail call fast float @air.dot.v3f32(<3 x float> %300, <3 x float> %306) #6
  %308 = fmul fast <2 x float> %299, %299
  %309 = tail call fast float @air.dot.v4f32(<4 x float> %277, <4 x float> %57) #6
  %310 = insertelement <2 x float> undef, float %309, i64 0
  %311 = tail call fast float @air.dot.v4f32(<4 x float> %283, <4 x float> %58) #6
  %312 = insertelement <2 x float> %310, float %311, i64 1
  %313 = tail call fast float @air.dot.v2f32(<2 x float> %308, <2 x float> %312) #6
  %314 = fadd fast float %313, %307
  %315 = fmul fast float %314, 4.900000e+01
  ret float %315
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v4f32(<4 x float>, <4 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_fmax.v2f32(<2 x float>, <2 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fmax.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.convert.f.v4f32.u.v4i1(<4 x i1>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_floor.v3f32(<3 x float>) local_unnamed_addr #3

define internal fastcc <3 x float> @___metal_fract_v3float(<3 x float> %0, i32 %1) unnamed_addr #4 {
  %3 = tail call fastcc <3 x float> @_ZN11_fract_implIDv3_fvE4implIJLi0ELi1ELi2EEEES0_S0_i17_integer_sequenceIiJXspT_EEE(<3 x float> %0, i32 %1)
  ret <3 x float> %3
}

define internal fastcc <3 x float> @_ZN11_fract_implIDv3_fvE4implIJLi0ELi1ELi2EEEES0_S0_i17_integer_sequenceIiJXspT_EEE(<3 x float> %0, i32 %1) unnamed_addr #4 align 2 {
  %3 = extractelement <3 x float> %0, i64 0
  %4 = icmp eq i32 %1, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call fastcc float @_Z18_target_fast_fractf(float %3)
  br label %20

7:                                                ; preds = %2
  %8 = bitcast float %3 to i32
  %9 = and i32 %8, 2147483647
  %10 = icmp eq i32 %9, 2139095040
  br i1 %10, label %11, label %14

11:                                               ; preds = %7
  %12 = and i32 %8, -2147483648
  %13 = bitcast i32 %12 to float
  br label %20

14:                                               ; preds = %7
  %15 = icmp ugt i32 %9, 2139095040
  br i1 %15, label %20, label %16

16:                                               ; preds = %14
  %17 = tail call fastcc float @_Z13_target_floorf(float %3)
  %18 = fsub float %3, %17
  %19 = tail call fastcc float @_Z11_target_minff(float %18, float 0x3FEFFFFFE0000000)
  br label %20

20:                                               ; preds = %16, %14, %11, %5
  %21 = phi float [ %6, %5 ], [ %13, %11 ], [ %19, %16 ], [ %3, %14 ]
  %22 = extractelement <3 x float> %0, i64 1
  br i1 %4, label %23, label %25

23:                                               ; preds = %20
  %24 = tail call fastcc float @_Z18_target_fast_fractf(float %22)
  br label %38

25:                                               ; preds = %20
  %26 = bitcast float %22 to i32
  %27 = and i32 %26, 2147483647
  %28 = icmp eq i32 %27, 2139095040
  br i1 %28, label %29, label %32

29:                                               ; preds = %25
  %30 = and i32 %26, -2147483648
  %31 = bitcast i32 %30 to float
  br label %38

32:                                               ; preds = %25
  %33 = icmp ugt i32 %27, 2139095040
  br i1 %33, label %38, label %34

34:                                               ; preds = %32
  %35 = tail call fastcc float @_Z13_target_floorf(float %22)
  %36 = fsub float %22, %35
  %37 = tail call fastcc float @_Z11_target_minff(float %36, float 0x3FEFFFFFE0000000)
  br label %38

38:                                               ; preds = %34, %32, %29, %23
  %39 = phi float [ %24, %23 ], [ %31, %29 ], [ %37, %34 ], [ %22, %32 ]
  %40 = extractelement <3 x float> %0, i64 2
  br i1 %4, label %41, label %43

41:                                               ; preds = %38
  %42 = tail call fastcc float @_Z18_target_fast_fractf(float %40)
  br label %56

43:                                               ; preds = %38
  %44 = bitcast float %40 to i32
  %45 = and i32 %44, 2147483647
  %46 = icmp eq i32 %45, 2139095040
  br i1 %46, label %47, label %50

47:                                               ; preds = %43
  %48 = and i32 %44, -2147483648
  %49 = bitcast i32 %48 to float
  br label %56

50:                                               ; preds = %43
  %51 = icmp ugt i32 %45, 2139095040
  br i1 %51, label %56, label %52

52:                                               ; preds = %50
  %53 = tail call fastcc float @_Z13_target_floorf(float %40)
  %54 = fsub float %40, %53
  %55 = tail call fastcc float @_Z11_target_minff(float %54, float 0x3FEFFFFFE0000000)
  br label %56

56:                                               ; preds = %52, %50, %47, %41
  %57 = phi float [ %42, %41 ], [ %49, %47 ], [ %55, %52 ], [ %40, %50 ]
  %58 = insertelement <3 x float> undef, float %21, i64 0
  %59 = insertelement <3 x float> %58, float %39, i64 1
  %60 = insertelement <3 x float> %59, float %57, i64 2
  ret <3 x float> %60
}

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z11_target_minff(float %0, float %1) unnamed_addr #5 {
  %3 = tail call float @air.fmin.f32(float %0, float %1) #13
  ret float %3
}

; Function Attrs: nounwind willreturn memory(none)
declare float @air.fmin.f32(float, float) local_unnamed_addr #6

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z13_target_floorf(float %0) unnamed_addr #5 {
  %2 = tail call float @air.floor.f32(float %0) #13
  ret float %2
}

; Function Attrs: nounwind willreturn memory(none)
declare float @air.floor.f32(float) local_unnamed_addr #6

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z18_target_fast_fractf(float %0) unnamed_addr #5 {
  %2 = tail call float @air.fast_fract.f32(float %0) #13
  ret float %2
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.fast_floor.v4f32(<4 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_floor.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.fast_clamp.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.u.v3i1(<3 x i1>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_cos.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_sin.f32(float) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.s.v3i32(<3 x i32>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.u.v3i32(<3 x i32>) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_depth_texture_3d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_height_texture_3d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i32 @air.get_width_texture_3d(ptr addrspace(1) readonly captures(none), i32) local_unnamed_addr #7

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #4 = { "frame-pointer"="all" "min-legal-vector-width"="96" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nounwind memory(none) "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #8 = { nounwind willreturn memory(argmem: read) }
attributes #9 = { convergent nobuiltin nounwind "no-builtins" }
attributes #10 = { nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { convergent nobuiltin "no-builtins" }
attributes #12 = { nounwind }
attributes #13 = { nounwind memory(none) }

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
!15 = !{ptr @generate_noise_kernel, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20}
!18 = !{i32 0, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint3", !"air.arg_name", !"thread_id"}
!19 = !{i32 1, !"air.threads_per_grid", !"air.arg_type_name", !"uint3", !"air.arg_name", !"thread_count", !"air.arg_unused"}
!20 = !{i32 2, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.write", !"air.arg_type_name", !"texture3d<half, write>", !"air.arg_name", !"tex"}
!21 = !{!22}
!22 = distinct !{!22, !23, !"air-alias-scope-textures"}
!23 = distinct !{!23, !"air-alias-scopes(generate_noise_kernel)"}
