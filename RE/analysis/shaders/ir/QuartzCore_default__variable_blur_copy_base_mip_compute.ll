source_filename = "variable_blur_copy_base_mip_compute"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.metal::_imageblock_base.355" = type { ptr addrspace(4) }
%"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms" = type { <2 x i16>, <4 x i16>, <2 x i16>, <2 x i16>, i16, i8, i8 }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer
@_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache = internal unnamed_addr addrspace(3) global [400 x <4 x half>] undef, align 8

; Function Attrs: convergent mustprogress nounwind willreturn
define void @variable_blur_copy_base_mip_compute(%"struct.metal::_imageblock_base.355" %0, <2 x i16> noundef %1, <2 x i16> noundef %2, ptr addrspace(1) %3, ptr addrspace(1) %4, ptr addrspace(2) noundef readonly align 8 captures(none) dereferenceable(32) "air-buffer-no-alias" %5) local_unnamed_addr #0 {
  %7 = extractelement <2 x i16> %1, i64 0
  %8 = shl i16 %7, 1
  %9 = insertelement <2 x i16> undef, i16 %8, i64 0
  %10 = extractelement <2 x i16> %1, i64 1
  %11 = shl i16 %10, 1
  %12 = insertelement <2 x i16> %9, i16 %11, i64 1
  %13 = add <2 x i16> %12, splat (i16 -4)
  %14 = getelementptr inbounds %"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms", ptr addrspace(2) %5, i64 0, i32 0
  %15 = load <2 x i16>, ptr addrspace(2) %14, align 8, !alias.scope !26, !noalias !29
  %16 = shl <2 x i16> %2, splat (i16 5)
  %17 = extractelement <2 x i16> %13, i64 0
  %18 = extractelement <2 x i16> %13, i64 1
  %19 = add <2 x i16> %13, %16
  %20 = add <2 x i16> %19, %15
  %21 = add <2 x i16> %20, <i16 1, i16 0>
  %22 = add <2 x i16> %20, <i16 0, i16 1>
  %23 = add <2 x i16> %20, splat (i16 1)
  %24 = getelementptr inbounds %"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms", ptr addrspace(2) %5, i64 0, i32 1
  %25 = load <4 x i16>, ptr addrspace(2) %24, align 8, !alias.scope !26, !noalias !29
  %26 = shufflevector <4 x i16> %25, <4 x i16> undef, <2 x i32> <i32 0, i32 1>
  %27 = shufflevector <4 x i16> %25, <4 x i16> undef, <2 x i32> <i32 2, i32 3>
  %28 = getelementptr inbounds %"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms", ptr addrspace(2) %5, i64 0, i32 6
  %29 = load i8, ptr addrspace(2) %28, align 1, !tbaa !31, !alias.scope !26, !noalias !29
  switch i8 %29, label %116 [
    i8 0, label %30
    i8 2, label %76
  ]

30:                                               ; preds = %6
  %31 = icmp sge <2 x i16> %20, %26
  %32 = tail call i1 @air.all.v2i1(<2 x i1> %31) #7
  br i1 %32, label %33, label %36

33:                                               ; preds = %30
  %34 = icmp sle <2 x i16> %20, %27
  %35 = tail call i1 @air.all.v2i1(<2 x i1> %34) #7
  br label %36

36:                                               ; preds = %33, %30
  %37 = phi i1 [ false, %30 ], [ %35, %33 ]
  %38 = icmp sge <2 x i16> %21, %26
  %39 = tail call i1 @air.all.v2i1(<2 x i1> %38) #7
  br i1 %39, label %40, label %43

40:                                               ; preds = %36
  %41 = icmp sle <2 x i16> %21, %27
  %42 = tail call i1 @air.all.v2i1(<2 x i1> %41) #7
  br label %43

43:                                               ; preds = %40, %36
  %44 = phi i1 [ false, %36 ], [ %42, %40 ]
  %45 = icmp sge <2 x i16> %22, %26
  %46 = tail call i1 @air.all.v2i1(<2 x i1> %45) #7
  br i1 %46, label %47, label %50

47:                                               ; preds = %43
  %48 = icmp sle <2 x i16> %22, %27
  %49 = tail call i1 @air.all.v2i1(<2 x i1> %48) #7
  br label %50

50:                                               ; preds = %47, %43
  %51 = phi i1 [ false, %43 ], [ %49, %47 ]
  %52 = icmp sge <2 x i16> %23, %26
  %53 = tail call i1 @air.all.v2i1(<2 x i1> %52) #7
  br i1 %53, label %54, label %57

54:                                               ; preds = %50
  %55 = icmp sle <2 x i16> %23, %27
  %56 = tail call i1 @air.all.v2i1(<2 x i1> %55) #7
  br label %57

57:                                               ; preds = %54, %50
  %58 = phi i1 [ false, %50 ], [ %56, %54 ]
  %59 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %20, <2 x i16> %26, <2 x i16> %27) #7
  %60 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %21, <2 x i16> %26, <2 x i16> %27) #7
  %61 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %22, <2 x i16> %26, <2 x i16> %27) #7
  %62 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %23, <2 x i16> %26, <2 x i16> %27) #7
  %63 = tail call ptr addrspace(2) @air.get_read_sampler() #8
  %64 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %63, <2 x i16> %59, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %65 = extractvalue { <4 x half>, i8 } %64, 0
  %66 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %63, <2 x i16> %60, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %67 = extractvalue { <4 x half>, i8 } %66, 0
  %68 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %63, <2 x i16> %61, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %69 = extractvalue { <4 x half>, i8 } %68, 0
  %70 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %63, <2 x i16> %62, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %71 = extractvalue { <4 x half>, i8 } %70, 0
  %72 = select i1 %37, <4 x half> %65, <4 x half> zeroinitializer
  %73 = select i1 %44, <4 x half> %67, <4 x half> zeroinitializer
  %74 = select i1 %51, <4 x half> %69, <4 x half> zeroinitializer
  %75 = select i1 %58, <4 x half> %71, <4 x half> zeroinitializer
  br label %130

76:                                               ; preds = %6
  %77 = shl <2 x i16> %26, splat (i16 1)
  %78 = sub <2 x i16> %77, %20
  %79 = icmp slt <2 x i16> %20, %26
  %80 = select <2 x i1> %79, <2 x i16> %78, <2 x i16> %20
  %81 = shl <2 x i16> %27, splat (i16 1)
  %82 = sub <2 x i16> %81, %80
  %83 = icmp sgt <2 x i16> %80, %27
  %84 = select <2 x i1> %83, <2 x i16> %82, <2 x i16> %80
  %85 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %84, <2 x i16> %26, <2 x i16> %27) #7
  %86 = sub <2 x i16> %77, %21
  %87 = icmp slt <2 x i16> %21, %26
  %88 = select <2 x i1> %87, <2 x i16> %86, <2 x i16> %21
  %89 = sub <2 x i16> %81, %88
  %90 = icmp sgt <2 x i16> %88, %27
  %91 = select <2 x i1> %90, <2 x i16> %89, <2 x i16> %88
  %92 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %91, <2 x i16> %26, <2 x i16> %27) #7
  %93 = sub <2 x i16> %77, %22
  %94 = icmp slt <2 x i16> %22, %26
  %95 = select <2 x i1> %94, <2 x i16> %93, <2 x i16> %22
  %96 = sub <2 x i16> %81, %95
  %97 = icmp sgt <2 x i16> %95, %27
  %98 = select <2 x i1> %97, <2 x i16> %96, <2 x i16> %95
  %99 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %98, <2 x i16> %26, <2 x i16> %27) #7
  %100 = sub <2 x i16> %77, %23
  %101 = icmp slt <2 x i16> %23, %26
  %102 = select <2 x i1> %101, <2 x i16> %100, <2 x i16> %23
  %103 = sub <2 x i16> %81, %102
  %104 = icmp sgt <2 x i16> %102, %27
  %105 = select <2 x i1> %104, <2 x i16> %103, <2 x i16> %102
  %106 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %105, <2 x i16> %26, <2 x i16> %27) #7
  %107 = tail call ptr addrspace(2) @air.get_read_sampler() #8
  %108 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %107, <2 x i16> %85, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %109 = extractvalue { <4 x half>, i8 } %108, 0
  %110 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %107, <2 x i16> %92, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %111 = extractvalue { <4 x half>, i8 } %110, 0
  %112 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %107, <2 x i16> %99, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %113 = extractvalue { <4 x half>, i8 } %112, 0
  %114 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %107, <2 x i16> %106, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %115 = extractvalue { <4 x half>, i8 } %114, 0
  br label %130

116:                                              ; preds = %6
  %117 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %20, <2 x i16> %26, <2 x i16> %27) #7
  %118 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %21, <2 x i16> %26, <2 x i16> %27) #7
  %119 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %22, <2 x i16> %26, <2 x i16> %27) #7
  %120 = tail call <2 x i16> @air.clamp.s.v2i16(<2 x i16> %23, <2 x i16> %26, <2 x i16> %27) #7
  %121 = tail call ptr addrspace(2) @air.get_read_sampler() #8
  %122 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %121, <2 x i16> %117, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %123 = extractvalue { <4 x half>, i8 } %122, 0
  %124 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %121, <2 x i16> %118, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %125 = extractvalue { <4 x half>, i8 } %124, 0
  %126 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %121, <2 x i16> %119, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %127 = extractvalue { <4 x half>, i8 } %126, 0
  %128 = tail call { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none) %3, ptr addrspace(2) %121, <2 x i16> %120, <2 x i16> zeroinitializer, i16 0, i32 0) #9
  %129 = extractvalue { <4 x half>, i8 } %128, 0
  br label %130

130:                                              ; preds = %116, %76, %57
  %131 = phi <4 x half> [ %75, %57 ], [ %115, %76 ], [ %129, %116 ]
  %132 = phi <4 x half> [ %74, %57 ], [ %113, %76 ], [ %127, %116 ]
  %133 = phi <4 x half> [ %73, %57 ], [ %111, %76 ], [ %125, %116 ]
  %134 = phi <4 x half> [ %72, %57 ], [ %109, %76 ], [ %123, %116 ]
  %135 = mul i16 %10, 20
  %136 = add i16 %135, %7
  %137 = fadd fast <4 x half> %132, %131
  %138 = fadd fast <4 x half> %137, %133
  %139 = fadd fast <4 x half> %138, %134
  %140 = fmul fast <4 x half> %139, splat (half 0xH3400)
  %141 = zext i16 %136 to i64
  %142 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %141
  store <4 x half> %140, ptr addrspace(3) %142, align 8, !tbaa !38
  %143 = getelementptr inbounds %"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms", ptr addrspace(2) %5, i64 0, i32 2
  %144 = load <2 x i16>, ptr addrspace(2) %143, align 8, !tbaa !40, !alias.scope !26, !noalias !29
  %145 = sub <2 x i16> %144, %16
  %146 = tail call <2 x i16> @air.min.u.v2i16(<2 x i16> splat (i16 32), <2 x i16> %145) #7
  %147 = getelementptr inbounds %"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms", ptr addrspace(2) %5, i64 0, i32 5
  %148 = load i8, ptr addrspace(2) %147, align 2, !tbaa !41, !range !42, !alias.scope !26, !noalias !29
  %149 = icmp eq i8 %148, 0
  br i1 %149, label %150, label %179

150:                                              ; preds = %130
  %151 = extractelement <2 x i16> %146, i64 0
  %152 = icmp ult i16 %17, %151
  %153 = extractelement <2 x i16> %146, i64 1
  %154 = icmp ult i16 %18, %153
  %155 = select i1 %152, i1 %154, i1 false
  br i1 %155, label %156, label %171

156:                                              ; preds = %150
  %157 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %13, i32 0, i16 0) #10
  %158 = bitcast ptr addrspace(4) %157 to ptr addrspace(4)
  store <4 x half> %134, ptr addrspace(4) %158, align 8, !tbaa !40
  %159 = or i16 %17, 1
  %160 = insertelement <2 x i16> undef, i16 %159, i64 0
  %161 = insertelement <2 x i16> %13, i16 %159, i64 0
  %162 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %161, i32 0, i16 0) #10
  %163 = bitcast ptr addrspace(4) %162 to ptr addrspace(4)
  store <4 x half> %133, ptr addrspace(4) %163, align 8, !tbaa !40
  %164 = or i16 %18, 1
  %165 = insertelement <2 x i16> %13, i16 %164, i64 1
  %166 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %165, i32 0, i16 0) #10
  %167 = bitcast ptr addrspace(4) %166 to ptr addrspace(4)
  store <4 x half> %132, ptr addrspace(4) %167, align 8, !tbaa !40
  %168 = insertelement <2 x i16> %160, i16 %164, i64 1
  %169 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %168, i32 0, i16 0) #10
  %170 = bitcast ptr addrspace(4) %169 to ptr addrspace(4)
  store <4 x half> %131, ptr addrspace(4) %170, align 8, !tbaa !40
  br label %171

171:                                              ; preds = %156, %150
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #11
  %172 = icmp eq i16 %136, 0
  br i1 %172, label %173, label %178

173:                                              ; preds = %171
  %174 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #10
  %175 = getelementptr inbounds %"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms", ptr addrspace(2) %5, i64 0, i32 4
  %176 = load i16, ptr addrspace(2) %175, align 8, !tbaa !43, !alias.scope !26, !noalias !29
  %177 = add i16 %176, -1
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %4, ptr addrspace(4) captures(none) %174, i1 true, <2 x i16> zeroinitializer, <2 x i16> splat (i16 32), <2 x i16> %16, i16 %177, i1 false, i32 2) #12
  br label %178

178:                                              ; preds = %173, %171
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #11
  br label %179

179:                                              ; preds = %178, %130
  tail call void @air.wg.barrier(i32 2, i32 5, i32 1) #11
  %180 = lshr <2 x i16> %146, splat (i16 1)
  %181 = extractelement <2 x i16> %180, i64 0
  %182 = icmp ult i16 %7, %181
  %183 = extractelement <2 x i16> %180, i64 1
  %184 = icmp ult i16 %10, %183
  %185 = select i1 %182, i1 %184, i1 false
  br i1 %185, label %186, label %264

186:                                              ; preds = %179
  %187 = zext i16 %136 to i32
  %188 = add nuw nsw i32 %187, 2
  %189 = zext i32 %188 to i64
  %190 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %189
  %191 = load <4 x half>, ptr addrspace(3) %190, align 8, !tbaa !38
  %192 = add nuw nsw i32 %187, 21
  %193 = zext i32 %192 to i64
  %194 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %193
  %195 = load <4 x half>, ptr addrspace(3) %194, align 8, !tbaa !38
  %196 = add nuw nsw i32 %187, 23
  %197 = zext i32 %196 to i64
  %198 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %197
  %199 = load <4 x half>, ptr addrspace(3) %198, align 8, !tbaa !38
  %200 = add nuw nsw i32 %187, 22
  %201 = zext i32 %200 to i64
  %202 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %201
  %203 = load <4 x half>, ptr addrspace(3) %202, align 8, !tbaa !38
  %204 = add nuw nsw i32 %187, 40
  %205 = zext i32 %204 to i64
  %206 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %205
  %207 = load <4 x half>, ptr addrspace(3) %206, align 8, !tbaa !38
  %208 = add nuw nsw i32 %187, 44
  %209 = zext i32 %208 to i64
  %210 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %209
  %211 = load <4 x half>, ptr addrspace(3) %210, align 8, !tbaa !38
  %212 = add nuw nsw i32 %187, 41
  %213 = zext i32 %212 to i64
  %214 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %213
  %215 = load <4 x half>, ptr addrspace(3) %214, align 8, !tbaa !38
  %216 = add nuw nsw i32 %187, 43
  %217 = zext i32 %216 to i64
  %218 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %217
  %219 = load <4 x half>, ptr addrspace(3) %218, align 8, !tbaa !38
  %220 = add nuw nsw i32 %187, 42
  %221 = zext i32 %220 to i64
  %222 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %221
  %223 = load <4 x half>, ptr addrspace(3) %222, align 8, !tbaa !38
  %224 = add nuw nsw i32 %187, 61
  %225 = zext i32 %224 to i64
  %226 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %225
  %227 = load <4 x half>, ptr addrspace(3) %226, align 8, !tbaa !38
  %228 = add nuw nsw i32 %187, 63
  %229 = zext i32 %228 to i64
  %230 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %229
  %231 = load <4 x half>, ptr addrspace(3) %230, align 8, !tbaa !38
  %232 = fadd fast <4 x half> %199, %195
  %233 = fadd fast <4 x half> %232, %227
  %234 = fadd fast <4 x half> %233, %231
  %235 = add nuw nsw i32 %187, 62
  %236 = zext i32 %235 to i64
  %237 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %236
  %238 = load <4 x half>, ptr addrspace(3) %237, align 8, !tbaa !38
  %239 = fadd fast <4 x half> %215, %203
  %240 = fadd fast <4 x half> %239, %219
  %241 = fadd fast <4 x half> %240, %238
  %242 = add nuw nsw i32 %187, 82
  %243 = zext i32 %242 to i64
  %244 = getelementptr inbounds [400 x <4 x half>], ptr addrspace(3) @_ZZ35variable_blur_copy_base_mip_computeN5metal10imageblockI18VarBlurTextureDataNS_26imageblock_layout_explicitEvEEDv2_tS4_NS_9texture2dIDhLNS_6accessE0ELNS_16memory_coherenceE0EvEENS5_IDhLS6_2ELS7_0EvEERU11MTLconstantKN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsEE12sample_cache, i64 0, i64 %243
  %245 = load <4 x half>, ptr addrspace(3) %244, align 8, !tbaa !38
  %246 = fadd fast <4 x half> %207, %191
  %247 = fadd fast <4 x half> %246, %211
  %248 = fadd fast <4 x half> %247, %245
  %249 = fmul fast <4 x half> %248, splat (half 0xH2B36)
  %250 = fmul fast <4 x half> %234, splat (half 0xH2CEF)
  %251 = fmul fast <4 x half> %241, splat (half 0xH2DC6)
  %252 = fmul fast <4 x half> %223, splat (half 0xH2EC0)
  %253 = fadd fast <4 x half> %250, %252
  %254 = fadd fast <4 x half> %253, %251
  %255 = fadd fast <4 x half> %254, %249
  %256 = shufflevector <4 x half> %255, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %257 = tail call fast <3 x half> @air.fabs.v3f16(<3 x half> %256) #7
  %258 = fcmp fast olt <3 x half> %257, splat (half 0xH068E)
  %259 = select fast <3 x i1> %258, <3 x half> zeroinitializer, <3 x half> %256
  %260 = shufflevector <3 x half> %259, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %261 = shufflevector <4 x half> %260, <4 x half> %255, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  %262 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> %1, i32 0, i16 0) #10
  %263 = bitcast ptr addrspace(4) %262 to ptr addrspace(4)
  store <4 x half> %261, ptr addrspace(4) %263, align 8, !tbaa !40
  br label %264

264:                                              ; preds = %186, %179
  tail call void @air.wg.barrier(i32 8, i32 5, i32 1) #11
  %265 = icmp eq i16 %136, 0
  br i1 %265, label %266, label %271

266:                                              ; preds = %264
  %267 = getelementptr inbounds %"struct.CA::OGL::Metal::VarBlurCopyBaseMipUniforms", ptr addrspace(2) %5, i64 0, i32 4
  %268 = shl <2 x i16> %2, splat (i16 4)
  %269 = tail call ptr addrspace(4) @air.imageblock_data(<2 x i16> zeroinitializer, i32 0, i16 0) #10
  %270 = load i16, ptr addrspace(2) %267, align 8, !tbaa !43, !alias.scope !26, !noalias !29
  tail call void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none) %4, ptr addrspace(4) captures(none) %269, i1 true, <2 x i16> zeroinitializer, <2 x i16> splat (i16 16), <2 x i16> %268, i16 %270, i1 false, i32 2) #12
  br label %271

271:                                              ; preds = %266, %264
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(argmem: readwrite)
declare void @air.write_imageblock_slice_to_texture_2d.i16.v4f16(ptr addrspace(1) captures(none), ptr addrspace(4) captures(none), i1, <2 x i16>, <2 x i16>, <2 x i16>, i16, i1, i32) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare ptr addrspace(4) @air.imageblock_data(<2 x i16>, i32, i16) local_unnamed_addr #2

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.wg.barrier(i32, i32, i32) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.fabs.v3f16(<3 x half>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x i16> @air.min.u.v2i16(<2 x i16>, <2 x i16>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.read_texture_2d.i16.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2), <2 x i16>, <2 x i16>, i16, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nounwind willreturn memory(inaccessiblemem: read)
declare ptr addrspace(2) @air.get_read_sampler() local_unnamed_addr #6

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x i16> @air.clamp.s.v2i16(<2 x i16>, <2 x i16>, <2 x i16>) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i1 @air.all.v2i1(<2 x i1>) local_unnamed_addr #4

attributes #0 = { convergent mustprogress nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(read) }
attributes #3 = { convergent mustprogress nounwind willreturn }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #5 = { mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { mustprogress nofree nounwind willreturn memory(inaccessiblemem: read) }
attributes #7 = { nounwind willreturn memory(none) }
attributes #8 = { nounwind willreturn memory(inaccessiblemem: read) }
attributes #9 = { nounwind willreturn memory(argmem: read) }
attributes #10 = { nounwind willreturn memory(read) }
attributes #11 = { convergent nounwind willreturn }
attributes #12 = { nounwind willreturn memory(argmem: readwrite) }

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
!15 = !{ptr @variable_blur_copy_base_mip_compute, !16, !17}
!16 = !{}
!17 = !{!18, !20, !21, !22, !23, !24}
!18 = !{i32 0, !"air.imageblock", !"explicit", !"air.imageblock_data_size", i32 8, !"air.struct_type_info", !19, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"imageblock<VarBlurTextureData, layout_explicit>", !"air.arg_name", !"block"}
!19 = !{i32 0, i32 8, i32 0, !"half4", !"data"}
!20 = !{i32 1, !"air.thread_position_in_threadgroup", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tid"}
!21 = !{i32 2, !"air.threadgroup_position_in_grid", !"air.arg_type_name", !"ushort2", !"air.arg_name", !"tgPos"}
!22 = !{i32 3, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"textureIn"}
!23 = !{i32 4, !"air.texture", !"air.location_index", i32 1, i32 1, !"air.write", !"air.arg_type_name", !"texture2d<half, write>", !"air.arg_name", !"textureOut"}
!24 = !{i32 5, !"air.buffer", !"air.buffer_size", i32 32, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 32, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"CA::OGL::Metal::VarBlurCopyBaseMipUniforms", !"air.arg_name", !"u"}
!25 = !{i32 0, i32 4, i32 0, !"short2", !"tex_coord_base", i32 8, i32 8, i32 0, !"short4", !"tex_coord_clamp", i32 16, i32 4, i32 0, !"ushort2", !"dst_0_size", i32 20, i32 4, i32 0, !"ushort2", !"dst_1_size", i32 24, i32 2, i32 0, !"ushort", !"dst_1_level", i32 26, i32 1, i32 0, !"bool", !"no_base_mip", i32 27, i32 1, i32 0, !"uchar", !"edge_mode"}
!26 = !{!27}
!27 = distinct !{!27, !28, !"air-alias-scope-arg(5)"}
!28 = distinct !{!28, !"air-alias-scopes(variable_blur_copy_base_mip_compute)"}
!29 = !{!30}
!30 = distinct !{!30, !28, !"air-alias-scope-textures"}
!31 = !{!32, !37, i64 27}
!32 = !{!"_ZTSN2CA3OGL5Metal26VarBlurCopyBaseMipUniformsE", !33, i64 0, !33, i64 8, !33, i64 16, !33, i64 20, !33, i64 24, !36, i64 26, !37, i64 27}
!33 = !{!"short", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !{!"bool", !34, i64 0}
!37 = !{!"_ZTSN2CA3OGL15VarBlurEdgeModeE", !34, i64 0}
!38 = !{!39, !39, i64 0}
!39 = !{!"half", !34, i64 0}
!40 = !{!34, !34, i64 0}
!41 = !{!32, !36, i64 26}
!42 = !{i8 0, i8 2}
!43 = !{!32, !33, i64 24}
