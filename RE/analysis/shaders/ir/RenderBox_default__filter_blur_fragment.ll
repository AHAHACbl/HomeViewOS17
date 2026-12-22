source_filename = "filter_blur_fragment"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-tvos27.3.0"

%"struct.RB::Shader::FilterGlobals.25" = type { %"struct.RB::Shader::PlaneGlobals.56.445", %"struct.RB::Shader::Filter::BlurGlobals" }
%"struct.RB::Shader::PlaneGlobals.56.445" = type { [3 x [2 x float]], float }
%"struct.RB::Shader::Filter::BlurGlobals" = type { [2 x float], [2 x float], [2 x float], [2 x float], [8 x [2 x float]], [8 x float], i32 }
%"struct.RB::Shader::RenderState0.52.447" = type { i32 }

@__metal_implicit_fc_pred_0.14 = internal addrspace(2) global i8 0, align 1
@__metal_implicit_fc_pred_1.15 = internal addrspace(2) global i8 0, align 1
@__metal_implicit_fc_pred_2.16 = internal addrspace(2) global i8 0, align 1
@_ZN2RB6Shader8Constant13_shader_stateE.MTL_FC_INIT_0_Dv4_j = internal unnamed_addr addrspace(2) externally_initialized constant <4 x i32> undef, section "air.fc_initializer", align 16
@_ZN2RB6Shader8ConstantL12shader_stateE.3.134 = internal unnamed_addr addrspace(2) global i32 0, align 4
@_ZN2RB6Shader8ConstantL12shader_stateE.2.135 = internal unnamed_addr addrspace(2) global i32 0, align 4
@_ZN2RB6Shader8ConstantL12shader_stateE.1.136 = internal unnamed_addr addrspace(2) global i32 0, align 4
@_ZN2RB6Shader8ConstantL12shader_stateE.0.137 = internal unnamed_addr addrspace(2) global i32 0, align 4
@__air_sampler_state.17 = internal addrspace(2) constant [2 x i64] [i64 34901797601020562, i64 0], align 8
@__air_sampler_state.13 = internal addrspace(2) constant [2 x i64] [i64 34901797601028681, i64 0], align 8
@__air_sampler_state = internal addrspace(2) constant [2 x i64] [i64 34901797601053257, i64 0], align 8
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_shader_filter_blur.metal, ptr null }]
@llvm.compiler.used = appending global [3 x ptr] [ptr addrspacecast (ptr addrspace(2) @__metal_implicit_fc_pred_0.14 to ptr), ptr addrspacecast (ptr addrspace(2) @__metal_implicit_fc_pred_1.15 to ptr), ptr addrspacecast (ptr addrspace(2) @__metal_implicit_fc_pred_2.16 to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i8 @air.normalize_function_constant_predicate.i8(i8) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn
define internal void @_GLOBAL__sub_I_shader_filter_blur.metal() #1 section "air.static_init" {
  %1 = load <4 x i32>, ptr addrspace(2) @_ZN2RB6Shader8Constant13_shader_stateE.MTL_FC_INIT_0_Dv4_j, align 16, !tbaa !35
  %2 = extractelement <4 x i32> %1, i64 0
  %3 = extractelement <4 x i32> %1, i64 1
  %4 = extractelement <4 x i32> %1, i64 2
  %5 = extractelement <4 x i32> %1, i64 3
  store i32 %2, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.0.137, align 4, !tbaa.struct !39
  store i32 %3, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.1.136, align 4, !tbaa.struct !46
  store i32 %4, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.2.135, align 4, !tbaa.struct !47
  store i32 %5, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.3.134, align 4, !tbaa.struct !48
  %6 = trunc i32 %5 to i8
  %7 = lshr i8 %6, 6
  %8 = and i8 %7, 1
  %9 = and i32 %2, 983040
  %10 = icmp eq i32 %9, 589824
  %11 = zext i1 %10 to i8
  %12 = lshr i32 %2, 21
  %13 = trunc i32 %12 to i8
  %14 = and i8 %13, 1
  %15 = tail call i8 @air.normalize_function_constant_predicate.i8(i8 %14) #6
  store i8 %15, ptr addrspace(2) @__metal_implicit_fc_pred_0.14, align 1
  %16 = tail call i8 @air.normalize_function_constant_predicate.i8(i8 %8) #6
  store i8 %16, ptr addrspace(2) @__metal_implicit_fc_pred_1.15, align 1
  %17 = tail call i8 @air.normalize_function_constant_predicate.i8(i8 %11) #6
  store i8 %17, ptr addrspace(2) @__metal_implicit_fc_pred_2.16, align 1
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(read)
define <4 x half> @filter_blur_fragment(<4 x float> %0, ptr addrspace(2) noundef readonly align 4 captures(none) dereferenceable(160) "air-buffer-no-alias" %1, ptr addrspace(1) readonly %2, ptr addrspace(1) readonly captures(none) %3, <2 x float> noundef %4, <4 x half> noundef %5) local_unnamed_addr #2 {
  %7 = load i32, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.0.137, align 4, !tbaa.struct !39
  %8 = load i32, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.1.136, align 4, !tbaa.struct !46
  %9 = load i32, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.2.135, align 4, !tbaa.struct !47
  %10 = load i32, ptr addrspace(2) @_ZN2RB6Shader8ConstantL12shader_stateE.3.134, align 4, !tbaa.struct !48
  %11 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 0, i64 0
  %12 = load float, ptr addrspace(2) %11, align 4, !tbaa.struct !49, !alias.scope !53, !noalias !56
  %13 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 0, i64 1
  %14 = load float, ptr addrspace(2) %13, align 4, !tbaa.struct !58, !alias.scope !53, !noalias !56
  %15 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 1, i64 0
  %16 = load float, ptr addrspace(2) %15, align 4, !tbaa.struct !59, !alias.scope !53, !noalias !56
  %17 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 1, i64 1
  %18 = load float, ptr addrspace(2) %17, align 4, !tbaa.struct !60, !alias.scope !53, !noalias !56
  %19 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 2, i64 0
  %20 = load float, ptr addrspace(2) %19, align 4, !tbaa.struct !61, !alias.scope !53, !noalias !56
  %21 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 2, i64 1
  %22 = load float, ptr addrspace(2) %21, align 4, !tbaa.struct !62, !alias.scope !53, !noalias !56
  %23 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 0, i32 1
  %24 = load float, ptr addrspace(2) %23, align 4, !tbaa.struct !63, !alias.scope !53, !noalias !56
  %25 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 0, i64 0
  %26 = load float, ptr addrspace(2) %25, align 4, !tbaa.struct !64, !alias.scope !53, !noalias !56
  %27 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 0, i64 1
  %28 = load float, ptr addrspace(2) %27, align 4, !tbaa.struct !65, !alias.scope !53, !noalias !56
  %29 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 1, i64 0
  %30 = load float, ptr addrspace(2) %29, align 4, !tbaa.struct !66, !alias.scope !53, !noalias !56
  %31 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 1, i64 1
  %32 = load float, ptr addrspace(2) %31, align 4, !tbaa.struct !67, !alias.scope !53, !noalias !56
  %33 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 2, i64 0
  %34 = load float, ptr addrspace(2) %33, align 4, !tbaa.struct !68, !alias.scope !53, !noalias !56
  %35 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 2, i64 1
  %36 = load float, ptr addrspace(2) %35, align 4, !tbaa.struct !69, !alias.scope !53, !noalias !56
  %37 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 3, i64 0
  %38 = load float, ptr addrspace(2) %37, align 4, !tbaa.struct !70, !alias.scope !53, !noalias !56
  %39 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 3, i64 1
  %40 = load float, ptr addrspace(2) %39, align 4, !tbaa.struct !71, !alias.scope !53, !noalias !56
  %41 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 0, i64 0
  %42 = load float, ptr addrspace(2) %41, align 4, !tbaa.struct !72, !alias.scope !53, !noalias !56
  %43 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 0, i64 1
  %44 = load float, ptr addrspace(2) %43, align 4, !tbaa.struct !73, !alias.scope !53, !noalias !56
  %45 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 1, i64 0
  %46 = load float, ptr addrspace(2) %45, align 4, !tbaa.struct !74, !alias.scope !53, !noalias !56
  %47 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 1, i64 1
  %48 = load float, ptr addrspace(2) %47, align 4, !tbaa.struct !75, !alias.scope !53, !noalias !56
  %49 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 2, i64 0
  %50 = load float, ptr addrspace(2) %49, align 4, !tbaa.struct !76, !alias.scope !53, !noalias !56
  %51 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 2, i64 1
  %52 = load float, ptr addrspace(2) %51, align 4, !tbaa.struct !77, !alias.scope !53, !noalias !56
  %53 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 3, i64 0
  %54 = load float, ptr addrspace(2) %53, align 4, !tbaa.struct !78, !alias.scope !53, !noalias !56
  %55 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 3, i64 1
  %56 = load float, ptr addrspace(2) %55, align 4, !tbaa.struct !79, !alias.scope !53, !noalias !56
  %57 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 4, i64 0
  %58 = load float, ptr addrspace(2) %57, align 4, !tbaa.struct !80, !alias.scope !53, !noalias !56
  %59 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 4, i64 1
  %60 = load float, ptr addrspace(2) %59, align 4, !tbaa.struct !81, !alias.scope !53, !noalias !56
  %61 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 5, i64 0
  %62 = load float, ptr addrspace(2) %61, align 4, !tbaa.struct !82, !alias.scope !53, !noalias !56
  %63 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 5, i64 1
  %64 = load float, ptr addrspace(2) %63, align 4, !tbaa.struct !83, !alias.scope !53, !noalias !56
  %65 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 6, i64 0
  %66 = load float, ptr addrspace(2) %65, align 4, !tbaa.struct !84, !alias.scope !53, !noalias !56
  %67 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 6, i64 1
  %68 = load float, ptr addrspace(2) %67, align 4, !tbaa.struct !85, !alias.scope !53, !noalias !56
  %69 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 7, i64 0
  %70 = load float, ptr addrspace(2) %69, align 4, !tbaa.struct !86, !alias.scope !53, !noalias !56
  %71 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 4, i64 7, i64 1
  %72 = load float, ptr addrspace(2) %71, align 4, !tbaa.struct !87, !alias.scope !53, !noalias !56
  %73 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 0
  %74 = load float, ptr addrspace(2) %73, align 4, !tbaa.struct !88, !alias.scope !53, !noalias !56
  %75 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 1
  %76 = load float, ptr addrspace(2) %75, align 4, !tbaa.struct !89, !alias.scope !53, !noalias !56
  %77 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 2
  %78 = load float, ptr addrspace(2) %77, align 4, !tbaa.struct !90, !alias.scope !53, !noalias !56
  %79 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 3
  %80 = load float, ptr addrspace(2) %79, align 4, !tbaa.struct !91, !alias.scope !53, !noalias !56
  %81 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 4
  %82 = load float, ptr addrspace(2) %81, align 4, !tbaa.struct !92, !alias.scope !53, !noalias !56
  %83 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 5
  %84 = load float, ptr addrspace(2) %83, align 4, !tbaa.struct !93, !alias.scope !53, !noalias !56
  %85 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 6
  %86 = load float, ptr addrspace(2) %85, align 4, !tbaa.struct !94, !alias.scope !53, !noalias !56
  %87 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 5, i64 7
  %88 = load float, ptr addrspace(2) %87, align 4, !tbaa.struct !95, !alias.scope !53, !noalias !56
  %89 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr addrspace(2) %1, i64 0, i32 1, i32 6
  %90 = load i32, ptr addrspace(2) %89, align 4, !tbaa.struct !96, !alias.scope !53, !noalias !56
  %91 = shufflevector <4 x float> %0, <4 x float> poison, <2 x i32> <i32 0, i32 1>
  %92 = extractelement <2 x float> %4, i64 0
  %93 = fptrunc float %92 to half
  %94 = insertvalue %"struct.RB::Shader::RenderState0.52.447" poison, i32 %7, 0
  %95 = insertvalue %"struct.RB::Shader::RenderState0.52.447" poison, i32 %8, 0
  %96 = insertvalue %"struct.RB::Shader::RenderState0.52.447" poison, i32 %9, 0
  %97 = insertvalue %"struct.RB::Shader::RenderState0.52.447" poison, i32 %10, 0
  %98 = insertvalue %"struct.RB::Shader::PlaneGlobals.56.445" poison, float %12, 0, 0, 0
  %99 = insertvalue %"struct.RB::Shader::PlaneGlobals.56.445" %98, float %14, 0, 0, 1
  %100 = insertvalue %"struct.RB::Shader::PlaneGlobals.56.445" %99, float %16, 0, 1, 0
  %101 = insertvalue %"struct.RB::Shader::PlaneGlobals.56.445" %100, float %18, 0, 1, 1
  %102 = insertvalue %"struct.RB::Shader::PlaneGlobals.56.445" %101, float %20, 0, 2, 0
  %103 = insertvalue %"struct.RB::Shader::PlaneGlobals.56.445" %102, float %22, 0, 2, 1
  %104 = insertvalue %"struct.RB::Shader::PlaneGlobals.56.445" %103, float %24, 1
  %105 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" poison, float %26, 0, 0
  %106 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %105, float %28, 0, 1
  %107 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %106, float %30, 1, 0
  %108 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %107, float %32, 1, 1
  %109 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %108, float %34, 2, 0
  %110 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %109, float %36, 2, 1
  %111 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %110, float %38, 3, 0
  %112 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %111, float %40, 3, 1
  %113 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %112, float %42, 4, 0, 0
  %114 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %113, float %44, 4, 0, 1
  %115 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %114, float %46, 4, 1, 0
  %116 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %115, float %48, 4, 1, 1
  %117 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %116, float %50, 4, 2, 0
  %118 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %117, float %52, 4, 2, 1
  %119 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %118, float %54, 4, 3, 0
  %120 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %119, float %56, 4, 3, 1
  %121 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %120, float %58, 4, 4, 0
  %122 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %121, float %60, 4, 4, 1
  %123 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %122, float %62, 4, 5, 0
  %124 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %123, float %64, 4, 5, 1
  %125 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %124, float %66, 4, 6, 0
  %126 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %125, float %68, 4, 6, 1
  %127 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %126, float %70, 4, 7, 0
  %128 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %127, float %72, 4, 7, 1
  %129 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %128, float %74, 5, 0
  %130 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %129, float %76, 5, 1
  %131 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %130, float %78, 5, 2
  %132 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %131, float %80, 5, 3
  %133 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %132, float %82, 5, 4
  %134 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %133, float %84, 5, 5
  %135 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %134, float %86, 5, 6
  %136 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %135, float %88, 5, 7
  %137 = insertvalue %"struct.RB::Shader::Filter::BlurGlobals" %136, i32 %90, 6
  %138 = tail call nnan ninf nsz arcp afn fastcc <4 x half> @_ZN2RB6Shader11filter_blurENS0_11ShaderStateENS0_13FilterGlobalsINS0_6Filter11BlurGlobalsEEEDv2_fN5metal9texture2dIDhLNS7_6accessE0ELNS7_16memory_coherenceE0EvEEDv4_DhDhSB_(%"struct.RB::Shader::RenderState0.52.447" %94, %"struct.RB::Shader::RenderState0.52.447" %95, %"struct.RB::Shader::RenderState0.52.447" %96, %"struct.RB::Shader::RenderState0.52.447" %97, %"struct.RB::Shader::PlaneGlobals.56.445" %104, %"struct.RB::Shader::Filter::BlurGlobals" %137, <2 x float> noundef %91, ptr addrspace(1) %2, <4 x half> noundef %5, half noundef %93, ptr addrspace(1) %3) #7
  ret <4 x half> %138
}

; Function Attrs: convergent nofree nounwind memory(read)
define internal fastcc <4 x half> @_ZN2RB6Shader11filter_blurENS0_11ShaderStateENS0_13FilterGlobalsINS0_6Filter11BlurGlobalsEEEDv2_fN5metal9texture2dIDhLNS7_6accessE0ELNS7_16memory_coherenceE0EvEEDv4_DhDhSB_(%"struct.RB::Shader::RenderState0.52.447" %0, %"struct.RB::Shader::RenderState0.52.447" %1, %"struct.RB::Shader::RenderState0.52.447" %2, %"struct.RB::Shader::RenderState0.52.447" %3, %"struct.RB::Shader::PlaneGlobals.56.445" %4, %"struct.RB::Shader::Filter::BlurGlobals" %5, <2 x float> noundef %6, ptr addrspace(1) %7, <4 x half> noundef %8, half noundef %9, ptr addrspace(1) readonly captures(none) %10) unnamed_addr #3 {
  %12 = alloca %"struct.RB::Shader::FilterGlobals.25", align 4
  %13 = extractvalue %"struct.RB::Shader::RenderState0.52.447" %0, 0
  %14 = extractvalue %"struct.RB::Shader::RenderState0.52.447" %2, 0
  %15 = extractvalue %"struct.RB::Shader::PlaneGlobals.56.445" %4, 0, 0, 0
  %16 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 0, i32 0, i64 0, i64 0
  store float %15, ptr %16, align 4
  %17 = extractvalue %"struct.RB::Shader::PlaneGlobals.56.445" %4, 0, 0, 1
  %18 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 0, i32 0, i64 0, i64 1
  store float %17, ptr %18, align 4
  %19 = extractvalue %"struct.RB::Shader::PlaneGlobals.56.445" %4, 0, 1, 0
  %20 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 0, i32 0, i64 1, i64 0
  store float %19, ptr %20, align 4
  %21 = extractvalue %"struct.RB::Shader::PlaneGlobals.56.445" %4, 0, 1, 1
  %22 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 0, i32 0, i64 1, i64 1
  store float %21, ptr %22, align 4
  %23 = extractvalue %"struct.RB::Shader::PlaneGlobals.56.445" %4, 0, 2, 0
  %24 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 0, i32 0, i64 2, i64 0
  store float %23, ptr %24, align 4
  %25 = extractvalue %"struct.RB::Shader::PlaneGlobals.56.445" %4, 0, 2, 1
  %26 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 0, i32 0, i64 2, i64 1
  store float %25, ptr %26, align 4
  %27 = extractvalue %"struct.RB::Shader::PlaneGlobals.56.445" %4, 1
  %28 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 0, i32 1
  store float %27, ptr %28, align 4
  %29 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 0, 0
  %30 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 0, i64 0
  store float %29, ptr %30, align 4
  %31 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 0, 1
  %32 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 0, i64 1
  store float %31, ptr %32, align 4
  %33 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 1, 0
  %34 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 1, i64 0
  store float %33, ptr %34, align 4
  %35 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 1, 1
  %36 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 1, i64 1
  store float %35, ptr %36, align 4
  %37 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 2, 0
  %38 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 2, i64 0
  store float %37, ptr %38, align 4
  %39 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 2, 1
  %40 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 2, i64 1
  store float %39, ptr %40, align 4
  %41 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 3, 0
  %42 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 3, i64 0
  store float %41, ptr %42, align 4
  %43 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 3, 1
  %44 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 3, i64 1
  store float %43, ptr %44, align 4
  %45 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 0, 0
  %46 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 0, i64 0
  store float %45, ptr %46, align 4
  %47 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 0, 1
  %48 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 0, i64 1
  store float %47, ptr %48, align 4
  %49 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 1, 0
  %50 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 1, i64 0
  store float %49, ptr %50, align 4
  %51 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 1, 1
  %52 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 1, i64 1
  store float %51, ptr %52, align 4
  %53 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 2, 0
  %54 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 2, i64 0
  store float %53, ptr %54, align 4
  %55 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 2, 1
  %56 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 2, i64 1
  store float %55, ptr %56, align 4
  %57 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 3, 0
  %58 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 3, i64 0
  store float %57, ptr %58, align 4
  %59 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 3, 1
  %60 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 3, i64 1
  store float %59, ptr %60, align 4
  %61 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 4, 0
  %62 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 4, i64 0
  store float %61, ptr %62, align 4
  %63 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 4, 1
  %64 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 4, i64 1
  store float %63, ptr %64, align 4
  %65 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 5, 0
  %66 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 5, i64 0
  store float %65, ptr %66, align 4
  %67 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 5, 1
  %68 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 5, i64 1
  store float %67, ptr %68, align 4
  %69 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 6, 0
  %70 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 6, i64 0
  store float %69, ptr %70, align 4
  %71 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 6, 1
  %72 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 6, i64 1
  store float %71, ptr %72, align 4
  %73 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 7, 0
  %74 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 7, i64 0
  store float %73, ptr %74, align 4
  %75 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 4, 7, 1
  %76 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 7, i64 1
  store float %75, ptr %76, align 4
  %77 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 0
  %78 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 0
  store float %77, ptr %78, align 4
  %79 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 1
  %80 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 1
  store float %79, ptr %80, align 4
  %81 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 2
  %82 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 2
  store float %81, ptr %82, align 4
  %83 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 3
  %84 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 3
  store float %83, ptr %84, align 4
  %85 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 4
  %86 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 4
  store float %85, ptr %86, align 4
  %87 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 5
  %88 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 5
  store float %87, ptr %88, align 4
  %89 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 6
  %90 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 6
  store float %89, ptr %90, align 4
  %91 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 5, 7
  %92 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 7
  store float %91, ptr %92, align 4
  %93 = extractvalue %"struct.RB::Shader::Filter::BlurGlobals" %5, 6
  %94 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 6
  store i32 %93, ptr %94, align 4
  %95 = insertelement <2 x float> undef, float %29, i64 0
  %96 = insertelement <2 x float> %95, float %31, i64 1
  %97 = insertelement <2 x float> undef, float %33, i64 0
  %98 = insertelement <2 x float> %97, float %35, i64 1
  %99 = tail call nnan ninf nsz arcp afn <2 x float> @llvm.fmuladd.v2f32(<2 x float> %6, <2 x float> %96, <2 x float> %98)
  %100 = insertelement <2 x float> undef, float %37, i64 0
  %101 = insertelement <2 x float> %100, float %39, i64 1
  %102 = insertelement <2 x float> undef, float %41, i64 0
  %103 = insertelement <2 x float> %102, float %43, i64 1
  %104 = lshr i32 %13, 16
  %105 = and i32 %104, 15
  switch i32 %105, label %382 [
    i32 0, label %106
    i32 1, label %106
    i32 2, label %121
    i32 3, label %121
    i32 9, label %301
    i32 8, label %221
    i32 4, label %184
    i32 5, label %183
    i32 6, label %180
    i32 7, label %180
  ]

106:                                              ; preds = %11, %11
  %107 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %99, <2 x float> %101, <2 x float> %103) #6
  %108 = icmp eq i32 %105, 1
  br i1 %108, label %109, label %112

109:                                              ; preds = %106
  %110 = tail call nnan ninf nsz arcp afn float @air.convert.f.f32.s.i32(i32 %93) #6
  %111 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %107, i1 true, <2 x i32> zeroinitializer, i1 true, float %110, float 0.000000e+00, i32 0) #8
  br label %114

112:                                              ; preds = %106
  %113 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %107, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  br label %114

114:                                              ; preds = %112, %109
  %115 = phi { <4 x half>, i8 } [ %111, %109 ], [ %113, %112 ]
  %116 = extractvalue { <4 x half>, i8 } %115, 0
  %117 = and i32 %14, 131072
  %118 = icmp eq i32 %117, 0
  %119 = shufflevector <4 x half> %116, <4 x half> poison, <4 x i32> zeroinitializer
  %120 = select nnan ninf nsz arcp afn i1 %118, <4 x half> %116, <4 x half> %119
  br label %382

121:                                              ; preds = %11, %11
  %122 = insertelement <2 x float> undef, float %45, i64 0
  %123 = insertelement <2 x float> %122, float %47, i64 1
  %124 = fadd nnan ninf nsz arcp afn <2 x float> %123, %99
  %125 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %124, <2 x float> %101, <2 x float> %103) #6
  %126 = insertelement <2 x float> undef, float %49, i64 0
  %127 = insertelement <2 x float> %126, float %51, i64 1
  %128 = fadd nnan ninf nsz arcp afn <2 x float> %127, %99
  %129 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %128, <2 x float> %101, <2 x float> %103) #6
  %130 = insertelement <2 x float> undef, float %53, i64 0
  %131 = insertelement <2 x float> %130, float %55, i64 1
  %132 = fadd nnan ninf nsz arcp afn <2 x float> %131, %99
  %133 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %132, <2 x float> %101, <2 x float> %103) #6
  %134 = insertelement <2 x float> undef, float %57, i64 0
  %135 = insertelement <2 x float> %134, float %59, i64 1
  %136 = fadd nnan ninf nsz arcp afn <2 x float> %135, %99
  %137 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %136, <2 x float> %101, <2 x float> %103) #6
  %138 = icmp eq i32 %105, 3
  br i1 %138, label %139, label %145

139:                                              ; preds = %121
  %140 = tail call nnan ninf nsz arcp afn float @air.convert.f.f32.s.i32(i32 %93) #6
  %141 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %125, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #8
  %142 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %129, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #8
  %143 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %133, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #8
  %144 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %137, i1 true, <2 x i32> zeroinitializer, i1 true, float %140, float 0.000000e+00, i32 0) #8
  br label %150

145:                                              ; preds = %121
  %146 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %125, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %147 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %129, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %148 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %133, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %149 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %137, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  br label %150

150:                                              ; preds = %145, %139
  %151 = phi { <4 x half>, i8 } [ %144, %139 ], [ %149, %145 ]
  %152 = phi { <4 x half>, i8 } [ %143, %139 ], [ %148, %145 ]
  %153 = phi { <4 x half>, i8 } [ %142, %139 ], [ %147, %145 ]
  %154 = phi { <4 x half>, i8 } [ %141, %139 ], [ %146, %145 ]
  %155 = extractvalue { <4 x half>, i8 } %154, 0
  %156 = extractvalue { <4 x half>, i8 } %153, 0
  %157 = extractvalue { <4 x half>, i8 } %152, 0
  %158 = extractvalue { <4 x half>, i8 } %151, 0
  %159 = tail call nnan ninf nsz arcp afn <4 x float> @air.convert.f.v4f32.f.v4f16(<4 x half> %155) #6
  %160 = insertelement <4 x float> poison, float %77, i64 0
  %161 = shufflevector <4 x float> %160, <4 x float> poison, <4 x i32> zeroinitializer
  %162 = fmul nnan ninf nsz arcp afn <4 x float> %161, %159
  %163 = tail call nnan ninf nsz arcp afn <4 x float> @air.convert.f.v4f32.f.v4f16(<4 x half> %156) #6
  %164 = insertelement <4 x float> poison, float %79, i64 0
  %165 = shufflevector <4 x float> %164, <4 x float> poison, <4 x i32> zeroinitializer
  %166 = tail call nnan ninf nsz arcp afn <4 x float> @llvm.fmuladd.v4f32(<4 x float> %163, <4 x float> %165, <4 x float> %162)
  %167 = tail call nnan ninf nsz arcp afn <4 x float> @air.convert.f.v4f32.f.v4f16(<4 x half> %157) #6
  %168 = insertelement <4 x float> poison, float %81, i64 0
  %169 = shufflevector <4 x float> %168, <4 x float> poison, <4 x i32> zeroinitializer
  %170 = tail call nnan ninf nsz arcp afn <4 x float> @llvm.fmuladd.v4f32(<4 x float> %167, <4 x float> %169, <4 x float> %166)
  %171 = tail call nnan ninf nsz arcp afn <4 x float> @air.convert.f.v4f32.f.v4f16(<4 x half> %158) #6
  %172 = insertelement <4 x float> poison, float %83, i64 0
  %173 = shufflevector <4 x float> %172, <4 x float> poison, <4 x i32> zeroinitializer
  %174 = tail call nnan ninf nsz arcp afn <4 x float> @llvm.fmuladd.v4f32(<4 x float> %171, <4 x float> %173, <4 x float> %170)
  %175 = tail call nnan ninf nsz arcp afn <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %174) #6
  %176 = and i32 %14, 131072
  %177 = icmp eq i32 %176, 0
  %178 = shufflevector <4 x half> %175, <4 x half> poison, <4 x i32> zeroinitializer
  %179 = select nnan ninf nsz arcp afn i1 %177, <4 x half> %175, <4 x half> %178
  br label %382

180:                                              ; preds = %11, %11
  %181 = icmp eq i32 %105, 6
  %182 = select i1 %181, i32 6, i32 8
  br label %184

183:                                              ; preds = %11
  br label %184

184:                                              ; preds = %183, %180, %11
  %185 = phi i32 [ %182, %180 ], [ 2, %11 ], [ 4, %183 ]
  br label %192

186:                                              ; preds = %192
  %187 = tail call nnan ninf nsz arcp afn <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %217) #6
  %188 = and i32 %14, 131072
  %189 = icmp eq i32 %188, 0
  %190 = shufflevector <4 x half> %187, <4 x half> poison, <4 x i32> zeroinitializer
  %191 = select nnan ninf nsz arcp afn i1 %189, <4 x half> %187, <4 x half> %190
  br label %382

192:                                              ; preds = %192, %184
  %193 = phi <4 x float> [ zeroinitializer, %184 ], [ %217, %192 ]
  %194 = phi i16 [ 0, %184 ], [ %218, %192 ]
  %195 = sext i16 %194 to i64
  %196 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 %195, i64 0
  %197 = load float, ptr %196, align 4
  %198 = insertelement <2 x float> undef, float %197, i64 0
  %199 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 4, i64 %195, i64 1
  %200 = load float, ptr %199, align 4
  %201 = insertelement <2 x float> %198, float %200, i64 1
  %202 = fsub nnan ninf nsz arcp afn <2 x float> %99, %201
  %203 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %202, <2 x float> %101, <2 x float> %103) #6
  %204 = fadd nnan ninf nsz arcp afn <2 x float> %99, %201
  %205 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %204, <2 x float> %101, <2 x float> %103) #6
  %206 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %203, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %207 = extractvalue { <4 x half>, i8 } %206, 0
  %208 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state, <2 x float> %205, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %209 = extractvalue { <4 x half>, i8 } %208, 0
  %210 = tail call nnan ninf nsz arcp afn <4 x float> @air.convert.f.v4f32.f.v4f16(<4 x half> %207) #6
  %211 = getelementptr inbounds %"struct.RB::Shader::FilterGlobals.25", ptr %12, i64 0, i32 1, i32 5, i64 %195
  %212 = load float, ptr %211, align 4, !tbaa !51
  %213 = insertelement <4 x float> poison, float %212, i64 0
  %214 = shufflevector <4 x float> %213, <4 x float> poison, <4 x i32> zeroinitializer
  %215 = tail call nnan ninf nsz arcp afn <4 x float> @llvm.fmuladd.v4f32(<4 x float> %210, <4 x float> %214, <4 x float> %193)
  %216 = tail call nnan ninf nsz arcp afn <4 x float> @air.convert.f.v4f32.f.v4f16(<4 x half> %209) #6
  %217 = tail call nnan ninf nsz arcp afn <4 x float> @llvm.fmuladd.v4f32(<4 x float> %216, <4 x float> %214, <4 x float> %215)
  %218 = add i16 %194, 1
  %219 = sext i16 %218 to i32
  %220 = icmp sgt i32 %185, %219
  br i1 %220, label %192, label %186, !llvm.loop !97

221:                                              ; preds = %11
  %222 = insertelement <2 x float> undef, float %45, i64 0
  %223 = insertelement <2 x float> %222, float %47, i64 1
  %224 = fsub nnan ninf nsz arcp afn <2 x float> %99, %223
  %225 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %224, <2 x float> %101, <2 x float> %103) #6
  %226 = insertelement <2 x float> undef, float %49, i64 0
  %227 = insertelement <2 x float> %226, float %51, i64 1
  %228 = fsub nnan ninf nsz arcp afn <2 x float> %99, %227
  %229 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %228, <2 x float> %101, <2 x float> %103) #6
  %230 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %99, <2 x float> %101, <2 x float> %103) #6
  %231 = fadd nnan ninf nsz arcp afn <2 x float> %227, %99
  %232 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %231, <2 x float> %101, <2 x float> %103) #6
  %233 = fadd nnan ninf nsz arcp afn <2 x float> %223, %99
  %234 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %233, <2 x float> %101, <2 x float> %103) #6
  %235 = fptrunc float %77 to half
  %236 = fptrunc float %79 to half
  %237 = fptrunc float %81 to half
  %238 = fptrunc float %83 to half
  %239 = shufflevector <2 x float> %225, <2 x float> %230, <2 x i32> <i32 0, i32 3>
  %240 = tail call nnan ninf nsz arcp afn float @air.convert.f.f32.s.i32(i32 %93) #6
  %241 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %239, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %242 = extractvalue { <4 x half>, i8 } %241, 0
  %243 = insertelement <4 x half> poison, half %235, i64 0
  %244 = shufflevector <4 x half> %243, <4 x half> poison, <4 x i32> zeroinitializer
  %245 = fmul nnan ninf nsz arcp afn <4 x half> %244, %242
  %246 = shufflevector <2 x float> %230, <2 x float> %225, <2 x i32> <i32 0, i32 3>
  %247 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %246, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %248 = extractvalue { <4 x half>, i8 } %247, 0
  %249 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %248, <4 x half> %244, <4 x half> %245)
  %250 = shufflevector <2 x float> %230, <2 x float> %234, <2 x i32> <i32 0, i32 3>
  %251 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %250, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %252 = extractvalue { <4 x half>, i8 } %251, 0
  %253 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %252, <4 x half> %244, <4 x half> %249)
  %254 = shufflevector <2 x float> %234, <2 x float> %230, <2 x i32> <i32 0, i32 3>
  %255 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %254, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %256 = extractvalue { <4 x half>, i8 } %255, 0
  %257 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %256, <4 x half> %244, <4 x half> %253)
  %258 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %229, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %259 = extractvalue { <4 x half>, i8 } %258, 0
  %260 = insertelement <4 x half> poison, half %236, i64 0
  %261 = shufflevector <4 x half> %260, <4 x half> poison, <4 x i32> zeroinitializer
  %262 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %259, <4 x half> %261, <4 x half> %257)
  %263 = shufflevector <2 x float> %229, <2 x float> %232, <2 x i32> <i32 0, i32 3>
  %264 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %263, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %265 = extractvalue { <4 x half>, i8 } %264, 0
  %266 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %265, <4 x half> %261, <4 x half> %262)
  %267 = shufflevector <2 x float> %232, <2 x float> %229, <2 x i32> <i32 0, i32 3>
  %268 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %267, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %269 = extractvalue { <4 x half>, i8 } %268, 0
  %270 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %269, <4 x half> %261, <4 x half> %266)
  %271 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %232, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %272 = extractvalue { <4 x half>, i8 } %271, 0
  %273 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %272, <4 x half> %261, <4 x half> %270)
  %274 = shufflevector <2 x float> %229, <2 x float> %230, <2 x i32> <i32 0, i32 3>
  %275 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %274, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %276 = extractvalue { <4 x half>, i8 } %275, 0
  %277 = insertelement <4 x half> poison, half %237, i64 0
  %278 = shufflevector <4 x half> %277, <4 x half> poison, <4 x i32> zeroinitializer
  %279 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %276, <4 x half> %278, <4 x half> %273)
  %280 = shufflevector <2 x float> %230, <2 x float> %229, <2 x i32> <i32 0, i32 3>
  %281 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %280, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %282 = extractvalue { <4 x half>, i8 } %281, 0
  %283 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %282, <4 x half> %278, <4 x half> %279)
  %284 = shufflevector <2 x float> %230, <2 x float> %232, <2 x i32> <i32 0, i32 3>
  %285 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %284, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %286 = extractvalue { <4 x half>, i8 } %285, 0
  %287 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %286, <4 x half> %278, <4 x half> %283)
  %288 = shufflevector <2 x float> %232, <2 x float> %230, <2 x i32> <i32 0, i32 3>
  %289 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %288, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %290 = extractvalue { <4 x half>, i8 } %289, 0
  %291 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %290, <4 x half> %278, <4 x half> %287)
  %292 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %230, i1 true, <2 x i32> zeroinitializer, i1 true, float %240, float 0.000000e+00, i32 0) #8
  %293 = extractvalue { <4 x half>, i8 } %292, 0
  %294 = insertelement <4 x half> poison, half %238, i64 0
  %295 = shufflevector <4 x half> %294, <4 x half> poison, <4 x i32> zeroinitializer
  %296 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %293, <4 x half> %295, <4 x half> %291)
  %297 = and i32 %14, 131072
  %298 = icmp eq i32 %297, 0
  %299 = shufflevector <4 x half> %296, <4 x half> poison, <4 x i32> zeroinitializer
  %300 = select nnan ninf nsz arcp afn i1 %298, <4 x half> %296, <4 x half> %299
  br label %382

301:                                              ; preds = %11
  %302 = insertelement <2 x float> undef, float %45, i64 0
  %303 = insertelement <2 x float> %302, float %47, i64 1
  %304 = tail call nnan ninf nsz arcp afn half @air.saturate.f16(half %9) #6
  %305 = fptrunc float %49 to half
  %306 = fmul nnan ninf nsz arcp afn half %304, %305
  %307 = tail call nnan ninf nsz arcp afn half @air.fmax.f16(half 0xH1419, half %306) #6
  %308 = tail call nnan ninf nsz arcp afn half @air.log2.f16(half %307) #6
  %309 = tail call nnan ninf nsz arcp afn half @air.floor.f16(half %308) #6
  %310 = fadd nnan ninf nsz arcp afn half %309, 0xH3C00
  %311 = fsub nnan ninf nsz arcp afn half %308, %309
  %312 = and i32 %14, 131072
  %313 = icmp eq i32 %312, 0
  %314 = and i32 %14, 1048576
  %315 = icmp eq i32 %314, 0
  %316 = shufflevector <4 x half> %8, <4 x half> poison, <4 x i32> zeroinitializer
  %317 = select nnan ninf nsz arcp afn i1 %315, <4 x half> %8, <4 x half> %316
  %318 = insertelement <4 x half> poison, half %311, i64 0
  %319 = shufflevector <4 x half> %318, <4 x half> poison, <4 x i32> zeroinitializer
  %320 = fsub nnan ninf nsz arcp afn half 0xH3C00, %311
  %321 = insertelement <4 x half> poison, half %320, i64 0
  %322 = shufflevector <4 x half> %321, <4 x half> poison, <4 x i32> zeroinitializer
  br label %323

323:                                              ; preds = %377, %301
  %324 = phi <4 x half> [ zeroinitializer, %301 ], [ %379, %377 ]
  %325 = phi i1 [ true, %301 ], [ false, %377 ]
  %326 = select nnan ninf nsz arcp afn i1 %325, half %309, half %310
  %327 = fcmp nnan ninf nsz arcp afn olt half %326, 0xHB800
  br i1 %327, label %377, label %328

328:                                              ; preds = %323
  %329 = fpext half %326 to float
  %330 = fneg nnan ninf nsz arcp afn float %329
  %331 = tail call nnan ninf nsz arcp afn float @air.fast_exp2.f32(float %330) #6
  %332 = insertelement <2 x float> poison, float %331, i64 0
  %333 = shufflevector <2 x float> %332, <2 x float> poison, <2 x i32> zeroinitializer
  %334 = fmul nnan ninf nsz arcp afn <2 x float> %99, %333
  %335 = tail call nnan ninf nsz arcp afn <2 x float> @llvm.fmuladd.v2f32(<2 x float> %101, <2 x float> %333, <2 x float> splat (float 5.000000e-01))
  %336 = tail call nnan ninf nsz arcp afn <2 x float> @llvm.fmuladd.v2f32(<2 x float> %103, <2 x float> %333, <2 x float> splat (float -5.000000e-01))
  %337 = fdiv nnan ninf nsz arcp afn <2 x float> %303, %333
  %338 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_floor.v2f32(<2 x float> %334) #6
  %339 = fsub nnan ninf nsz arcp afn <2 x float> %334, %338
  %340 = tail call nnan ninf nsz arcp afn <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float> %339) #6
  %341 = fmul nnan ninf nsz arcp afn <2 x half> %340, %340
  %342 = fsub nnan ninf nsz arcp afn <2 x half> %340, %341
  %343 = fadd nnan ninf nsz arcp afn <2 x half> %342, splat (half 0xH3800)
  %344 = tail call nnan ninf nsz arcp afn <2 x half> @llvm.fmuladd.v2f16(<2 x half> %341, <2 x half> splat (half 0xHB800), <2 x half> splat (half 0xH3C00)) #9
  %345 = fdiv nnan ninf nsz arcp afn <2 x half> %343, %344
  %346 = tail call nnan ninf nsz arcp afn <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half> %345) #6
  %347 = fadd nnan ninf nsz arcp afn <2 x float> %338, splat (float -5.000000e-01)
  %348 = fadd nnan ninf nsz arcp afn <2 x float> %347, %346
  %349 = fadd nnan ninf nsz arcp afn <2 x float> %338, splat (float 1.500000e+00)
  %350 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %348, <2 x float> %335, <2 x float> %336) #6
  %351 = tail call nnan ninf nsz arcp afn <2 x float> @air.fast_clamp.v2f32(<2 x float> %349, <2 x float> %335, <2 x float> %336) #6
  %352 = fmul nnan ninf nsz arcp afn <2 x float> %337, %350
  %353 = fmul nnan ninf nsz arcp afn <2 x float> %337, %351
  %354 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %352, i1 true, <2 x i32> zeroinitializer, i1 true, float %329, float 0.000000e+00, i32 0) #8
  %355 = extractvalue { <4 x half>, i8 } %354, 0
  %356 = shufflevector <2 x float> %353, <2 x float> %352, <2 x i32> <i32 0, i32 3>
  %357 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %356, i1 true, <2 x i32> zeroinitializer, i1 true, float %329, float 0.000000e+00, i32 0) #8
  %358 = extractvalue { <4 x half>, i8 } %357, 0
  %359 = shufflevector <2 x float> %352, <2 x float> %353, <2 x i32> <i32 0, i32 3>
  %360 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %359, i1 true, <2 x i32> zeroinitializer, i1 true, float %329, float 0.000000e+00, i32 0) #8
  %361 = extractvalue { <4 x half>, i8 } %360, 0
  %362 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %7, ptr addrspace(2) readonly captures(none) @__air_sampler_state.13, <2 x float> %353, i1 true, <2 x i32> zeroinitializer, i1 true, float %329, float 0.000000e+00, i32 0) #8
  %363 = extractvalue { <4 x half>, i8 } %362, 0
  %364 = shufflevector <2 x half> %344, <2 x half> undef, <4 x i32> zeroinitializer
  %365 = fneg nnan ninf nsz arcp afn <4 x half> %358
  %366 = tail call nnan ninf nsz arcp afn <4 x half> @air.fma.v4f16(<4 x half> %364, <4 x half> %365, <4 x half> %358) #6
  %367 = tail call nnan ninf nsz arcp afn <4 x half> @air.fma.v4f16(<4 x half> %364, <4 x half> %355, <4 x half> %366) #6
  %368 = fneg nnan ninf nsz arcp afn <4 x half> %363
  %369 = tail call nnan ninf nsz arcp afn <4 x half> @air.fma.v4f16(<4 x half> %364, <4 x half> %368, <4 x half> %363) #6
  %370 = tail call nnan ninf nsz arcp afn <4 x half> @air.fma.v4f16(<4 x half> %364, <4 x half> %361, <4 x half> %369) #6
  %371 = shufflevector <2 x half> %344, <2 x half> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %372 = fneg nnan ninf nsz arcp afn <4 x half> %370
  %373 = tail call nnan ninf nsz arcp afn <4 x half> @air.fma.v4f16(<4 x half> %371, <4 x half> %372, <4 x half> %370) #6
  %374 = tail call nnan ninf nsz arcp afn <4 x half> @air.fma.v4f16(<4 x half> %371, <4 x half> %367, <4 x half> %373) #6
  %375 = shufflevector <4 x half> %374, <4 x half> poison, <4 x i32> zeroinitializer
  %376 = select nnan ninf nsz arcp afn i1 %313, <4 x half> %374, <4 x half> %375
  br label %377

377:                                              ; preds = %328, %323
  %378 = phi <4 x half> [ %376, %328 ], [ %317, %323 ]
  %379 = fmul nnan ninf nsz arcp afn <4 x half> %322, %378
  br i1 %325, label %323, label %380, !llvm.loop !99

380:                                              ; preds = %377
  %381 = tail call nnan ninf nsz arcp afn <4 x half> @llvm.fmuladd.v4f16(<4 x half> %378, <4 x half> %319, <4 x half> %324)
  br label %382

382:                                              ; preds = %380, %221, %186, %150, %114, %11
  %383 = phi <4 x half> [ zeroinitializer, %11 ], [ %300, %221 ], [ %191, %186 ], [ %179, %150 ], [ %120, %114 ], [ %381, %380 ]
  %384 = and i32 %13, 1048576
  %385 = icmp eq i32 %384, 0
  br i1 %385, label %398, label %386

386:                                              ; preds = %382
  %387 = and i32 %14, 1048576
  %388 = icmp eq i32 %387, 0
  br i1 %388, label %389, label %398

389:                                              ; preds = %386
  %390 = shufflevector <4 x half> %383, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %391 = extractelement <4 x half> %383, i64 3
  %392 = tail call nnan ninf nsz arcp afn half @air.fmax.f16(half %391, half 0xH1D1F) #6
  %393 = insertelement <3 x half> poison, half %392, i64 0
  %394 = shufflevector <3 x half> %393, <3 x half> poison, <3 x i32> zeroinitializer
  %395 = fdiv nnan ninf nsz arcp afn <3 x half> %390, %394
  %396 = shufflevector <3 x half> %395, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %397 = insertelement <4 x half> %396, half 0xH3C00, i64 3
  br label %398

398:                                              ; preds = %389, %386, %382
  %399 = phi <4 x half> [ %397, %389 ], [ %383, %382 ], [ splat (half 0xH3C00), %386 ]
  %400 = and i32 %13, 2097152
  %401 = icmp eq i32 %400, 0
  br i1 %401, label %413, label %402

402:                                              ; preds = %398
  %403 = fmul nnan ninf nsz arcp afn <2 x float> %6, splat (float 3.125000e-02)
  %404 = tail call { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none) %10, ptr addrspace(2) readonly captures(none) @__air_sampler_state.17, <2 x float> %403, i1 true, <2 x i32> zeroinitializer, i1 false, float 0.000000e+00, float 0.000000e+00, i32 0) #8
  %405 = extractvalue { <4 x half>, i8 } %404, 0
  %406 = shufflevector <4 x half> %405, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %407 = tail call nnan ninf nsz arcp afn <3 x half> @llvm.fmuladd.v3f16(<3 x half> %406, <3 x half> splat (half 0xH2004), <3 x half> splat (half 0xH9C04)) #9
  %408 = shufflevector <4 x half> %399, <4 x half> undef, <3 x i32> <i32 3, i32 3, i32 3>
  %409 = shufflevector <4 x half> %399, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %410 = tail call nnan ninf nsz arcp afn <3 x half> @llvm.fmuladd.v3f16(<3 x half> %407, <3 x half> %408, <3 x half> %409) #9
  %411 = shufflevector <3 x half> %410, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %412 = shufflevector <4 x half> %411, <4 x half> %399, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %413

413:                                              ; preds = %402, %398
  %414 = phi <4 x half> [ %412, %402 ], [ %399, %398 ]
  ret <4 x half> %414
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <3 x half> @llvm.fmuladd.v3f16(<3 x half>, <3 x half>, <3 x half>) #4

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(argmem: read)
declare { <4 x half>, i8 } @air.sample_texture_2d.v4f16(ptr addrspace(1) readonly captures(none), ptr addrspace(2) readonly captures(none), <2 x float>, i1, <2 x i32>, i1, float, float, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.fmax.f16(half, half) local_unnamed_addr #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x half> @llvm.fmuladd.v4f16(<4 x half>, <4 x half>, <4 x half>) #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.fma.v4f16(<4 x half>, <4 x half>, <4 x half>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_clamp.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.convert.f.v2f32.f.v2f16(<2 x half>) local_unnamed_addr #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x half> @llvm.fmuladd.v2f16(<2 x half>, <2 x half>, <2 x half>) #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x half> @air.convert.f.v2f16.f.v2f32(<2 x float>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <2 x float> @air.fast_floor.v2f32(<2 x float>) local_unnamed_addr #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x float> @llvm.fmuladd.v2f32(<2 x float>, <2 x float>, <2 x float>) #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_exp2.f32(float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.floor.f16(half) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.log2.f16(half) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.saturate.f16(half) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.s.i32(i32) local_unnamed_addr #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #4

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.convert.f.v4f32.f.v4f16(<4 x half>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float>) local_unnamed_addr #0

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #1 = { mustprogress nofree nosync nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "invariance-late-contract" "invariance-late-reassoc" "invariance-late-unsafe-fp-math" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { convergent mustprogress nofree nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "invariance-late-contract" "invariance-late-reassoc" "invariance-late-unsafe-fp-math" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { convergent nofree nounwind memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "invariance-late-contract" "invariance-late-reassoc" "invariance-late-unsafe-fp-math" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { convergent mustprogress nofree nounwind willreturn memory(argmem: read) }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { convergent nobuiltin "no-builtins" }
attributes #8 = { convergent nounwind willreturn memory(argmem: read) }
attributes #9 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.function_constants = !{!31}
!air.sampler_states = !{!32, !33, !34}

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
!13 = !{!"air.compile.fast_math_disable"}
!14 = !{!"air.compile.framebuffer_fetch_enable"}
!15 = !{ptr @filter_blur_fragment, !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4"}
!18 = !{!19, !20, !24, !25, !27, !29}
!19 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!20 = !{i32 1, !"air.buffer", !"air.buffer_size", i32 160, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !21, !"air.arg_type_size", i32 160, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"RB::Shader::FilterGlobals", !"air.arg_name", !"g"}
!21 = !{!"air.struct_type_info", !22, i32 0, i32 28, i32 0, !"RB::Shader::PlaneGlobals", !"coverage", !"air.struct_type_info", !23, i32 28, i32 132, i32 0, !"RB::Shader::Filter::BlurGlobals", !"filter"}
!22 = !{i32 0, i32 8, i32 3, !"packed_float2", !"view_matrix", i32 24, i32 4, i32 0, !"float", !"depth"}
!23 = !{i32 0, i32 8, i32 0, !"packed_float2", !"tex_scale", i32 8, i32 8, i32 0, !"packed_float2", !"tex_offset", i32 16, i32 8, i32 0, !"packed_float2", !"tex_min", i32 24, i32 8, i32 0, !"packed_float2", !"tex_max", i32 32, i32 8, i32 8, !"packed_float2", !"offset", i32 96, i32 4, i32 8, !"float", !"weight", i32 128, i32 4, i32 0, !"int", !"tex_level"}
!24 = !{i32 2, !"air.texture", !"air.location_index", i32 0, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"tex"}
!25 = !{i32 3, !"air.function_constant", !26, !"air.texture", !"air.location_index", i32 3, i32 1, !"air.sample", !"air.arg_type_name", !"texture2d<half, sample>", !"air.arg_name", !"noise_tex"}
!26 = !{ptr addrspace(2) @__metal_implicit_fc_pred_0.14, !"bool", !"RB::Shader::Constant::filter_blur_dither"}
!27 = !{i32 4, !"air.function_constant", !28, !"air.render_target", i32 1, !"air.arg_type_name", !"float2", !"air.arg_name", !"coverage"}
!28 = !{ptr addrspace(2) @__metal_implicit_fc_pred_1.15, !"bool", !"RB::Shader::Constant::reads_coverage"}
!29 = !{i32 5, !"air.function_constant", !30, !"air.render_target", i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!30 = !{ptr addrspace(2) @__metal_implicit_fc_pred_2.16, !"bool", !"RB::Shader::Constant::filter_blur_reads_dest"}
!31 = !{ptr addrspace(2) @_ZN2RB6Shader8Constant13_shader_stateE.MTL_FC_INIT_0_Dv4_j, !"uint4", !"RB::Shader::Constant::_shader_state", i32 0, i1 true}
!32 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.17}
!33 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state.13}
!34 = !{!"air.sampler_state", ptr addrspace(2) @__air_sampler_state}
!35 = !{!36, !36, i64 0}
!36 = !{!"int", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{i64 0, i64 4, !40, i64 0, i64 4, !35, i64 2, i64 4, !35, i64 4, i64 4, !35, i64 5, i64 4, !35, i64 5, i64 4, !35, i64 6, i64 4, !35, i64 7, i64 4, !35, i64 7, i64 4, !35, i64 8, i64 4, !35, i64 9, i64 4, !42, i64 9, i64 4, !44, i64 9, i64 4, !35, i64 9, i64 4, !35, i64 10, i64 4, !35, i64 10, i64 4, !35, i64 10, i64 4, !35, i64 10, i64 4, !35, i64 10, i64 4, !35, i64 10, i64 4, !35, i64 12, i64 4, !35, i64 12, i64 4, !35, i64 12, i64 4, !35, i64 12, i64 4, !35, i64 12, i64 4, !35, i64 12, i64 4, !35, i64 12, i64 4, !35, i64 12, i64 4, !35, i64 13, i64 4, !35}
!40 = !{!41, !41, i64 0}
!41 = !{!"_ZTSN2RB12FunctionTypeE", !37, i64 0}
!42 = !{!43, !43, i64 0}
!43 = !{!"_ZTSN2RB14CoverageFormatE", !37, i64 0}
!44 = !{!45, !45, i64 0}
!45 = !{!"_ZTSN2RB18DepthStencilFormatE", !37, i64 0}
!46 = !{i64 0, i64 2, !35, i64 0, i64 4, !35, i64 1, i64 4, !35, i64 1, i64 4, !35, i64 2, i64 4, !35, i64 3, i64 4, !35, i64 3, i64 4, !35, i64 4, i64 4, !35, i64 5, i64 4, !42, i64 5, i64 4, !44, i64 5, i64 4, !35, i64 5, i64 4, !35, i64 6, i64 4, !35, i64 6, i64 4, !35, i64 6, i64 4, !35, i64 6, i64 4, !35, i64 6, i64 4, !35, i64 6, i64 4, !35, i64 8, i64 4, !35, i64 8, i64 4, !35, i64 8, i64 4, !35, i64 8, i64 4, !35, i64 8, i64 4, !35, i64 8, i64 4, !35, i64 8, i64 4, !35, i64 8, i64 4, !35, i64 9, i64 4, !35}
!47 = !{i64 0, i64 1, !35, i64 0, i64 1, !35, i64 0, i64 2, !35, i64 0, i64 3, !35, i64 0, i64 3, !35, i64 0, i64 4, !35, i64 1, i64 4, !42, i64 1, i64 4, !44, i64 1, i64 4, !35, i64 1, i64 4, !35, i64 2, i64 4, !35, i64 2, i64 4, !35, i64 2, i64 4, !35, i64 2, i64 4, !35, i64 2, i64 4, !35, i64 2, i64 4, !35, i64 4, i64 4, !35, i64 4, i64 4, !35, i64 4, i64 4, !35, i64 4, i64 4, !35, i64 4, i64 4, !35, i64 4, i64 4, !35, i64 4, i64 4, !35, i64 4, i64 4, !35, i64 5, i64 4, !35}
!48 = !{i64 0, i64 1, !42, i64 0, i64 1, !44, i64 0, i64 1, !35, i64 0, i64 1, !35, i64 0, i64 2, !35, i64 0, i64 2, !35, i64 0, i64 2, !35, i64 0, i64 2, !35, i64 0, i64 2, !35, i64 0, i64 2, !35, i64 0, i64 4, !35, i64 0, i64 4, !35, i64 0, i64 4, !35, i64 0, i64 4, !35, i64 0, i64 4, !35, i64 0, i64 4, !35, i64 0, i64 4, !35, i64 0, i64 4, !35, i64 1, i64 4, !35}
!49 = !{i64 0, i64 24, !50, i64 24, i64 4, !51, i64 28, i64 8, !51, i64 36, i64 8, !51, i64 44, i64 8, !51, i64 52, i64 8, !51, i64 60, i64 64, !50, i64 124, i64 32, !50, i64 156, i64 4, !35}
!50 = !{!37, !37, i64 0}
!51 = !{!52, !52, i64 0}
!52 = !{!"float", !37, i64 0}
!53 = !{!54}
!54 = distinct !{!54, !55, !"air-alias-scope-arg(1)"}
!55 = distinct !{!55, !"air-alias-scopes(filter_blur_fragment)"}
!56 = !{!57}
!57 = distinct !{!57, !55, !"air-alias-scope-textures"}
!58 = !{i64 0, i64 20, !50, i64 20, i64 4, !51, i64 24, i64 8, !51, i64 32, i64 8, !51, i64 40, i64 8, !51, i64 48, i64 8, !51, i64 56, i64 64, !50, i64 120, i64 32, !50, i64 152, i64 4, !35}
!59 = !{i64 0, i64 16, !50, i64 16, i64 4, !51, i64 20, i64 8, !51, i64 28, i64 8, !51, i64 36, i64 8, !51, i64 44, i64 8, !51, i64 52, i64 64, !50, i64 116, i64 32, !50, i64 148, i64 4, !35}
!60 = !{i64 0, i64 12, !50, i64 12, i64 4, !51, i64 16, i64 8, !51, i64 24, i64 8, !51, i64 32, i64 8, !51, i64 40, i64 8, !51, i64 48, i64 64, !50, i64 112, i64 32, !50, i64 144, i64 4, !35}
!61 = !{i64 0, i64 8, !50, i64 8, i64 4, !51, i64 12, i64 8, !51, i64 20, i64 8, !51, i64 28, i64 8, !51, i64 36, i64 8, !51, i64 44, i64 64, !50, i64 108, i64 32, !50, i64 140, i64 4, !35}
!62 = !{i64 0, i64 4, !50, i64 4, i64 4, !51, i64 8, i64 8, !51, i64 16, i64 8, !51, i64 24, i64 8, !51, i64 32, i64 8, !51, i64 40, i64 64, !50, i64 104, i64 32, !50, i64 136, i64 4, !35}
!63 = !{i64 0, i64 4, !51, i64 4, i64 8, !51, i64 12, i64 8, !51, i64 20, i64 8, !51, i64 28, i64 8, !51, i64 36, i64 64, !50, i64 100, i64 32, !50, i64 132, i64 4, !35}
!64 = !{i64 0, i64 8, !51, i64 8, i64 8, !51, i64 16, i64 8, !51, i64 24, i64 8, !51, i64 32, i64 64, !50, i64 96, i64 32, !50, i64 128, i64 4, !35}
!65 = !{i64 0, i64 4, !51, i64 4, i64 8, !51, i64 12, i64 8, !51, i64 20, i64 8, !51, i64 28, i64 64, !50, i64 92, i64 32, !50, i64 124, i64 4, !35}
!66 = !{i64 0, i64 8, !51, i64 8, i64 8, !51, i64 16, i64 8, !51, i64 24, i64 64, !50, i64 88, i64 32, !50, i64 120, i64 4, !35}
!67 = !{i64 0, i64 4, !51, i64 4, i64 8, !51, i64 12, i64 8, !51, i64 20, i64 64, !50, i64 84, i64 32, !50, i64 116, i64 4, !35}
!68 = !{i64 0, i64 8, !51, i64 8, i64 8, !51, i64 16, i64 64, !50, i64 80, i64 32, !50, i64 112, i64 4, !35}
!69 = !{i64 0, i64 4, !51, i64 4, i64 8, !51, i64 12, i64 64, !50, i64 76, i64 32, !50, i64 108, i64 4, !35}
!70 = !{i64 0, i64 8, !51, i64 8, i64 64, !50, i64 72, i64 32, !50, i64 104, i64 4, !35}
!71 = !{i64 0, i64 4, !51, i64 4, i64 64, !50, i64 68, i64 32, !50, i64 100, i64 4, !35}
!72 = !{i64 0, i64 64, !50, i64 64, i64 32, !50, i64 96, i64 4, !35}
!73 = !{i64 0, i64 60, !50, i64 60, i64 32, !50, i64 92, i64 4, !35}
!74 = !{i64 0, i64 56, !50, i64 56, i64 32, !50, i64 88, i64 4, !35}
!75 = !{i64 0, i64 52, !50, i64 52, i64 32, !50, i64 84, i64 4, !35}
!76 = !{i64 0, i64 48, !50, i64 48, i64 32, !50, i64 80, i64 4, !35}
!77 = !{i64 0, i64 44, !50, i64 44, i64 32, !50, i64 76, i64 4, !35}
!78 = !{i64 0, i64 40, !50, i64 40, i64 32, !50, i64 72, i64 4, !35}
!79 = !{i64 0, i64 36, !50, i64 36, i64 32, !50, i64 68, i64 4, !35}
!80 = !{i64 0, i64 32, !50, i64 32, i64 32, !50, i64 64, i64 4, !35}
!81 = !{i64 0, i64 28, !50, i64 28, i64 32, !50, i64 60, i64 4, !35}
!82 = !{i64 0, i64 24, !50, i64 24, i64 32, !50, i64 56, i64 4, !35}
!83 = !{i64 0, i64 20, !50, i64 20, i64 32, !50, i64 52, i64 4, !35}
!84 = !{i64 0, i64 16, !50, i64 16, i64 32, !50, i64 48, i64 4, !35}
!85 = !{i64 0, i64 12, !50, i64 12, i64 32, !50, i64 44, i64 4, !35}
!86 = !{i64 0, i64 8, !50, i64 8, i64 32, !50, i64 40, i64 4, !35}
!87 = !{i64 0, i64 4, !50, i64 4, i64 32, !50, i64 36, i64 4, !35}
!88 = !{i64 0, i64 32, !50, i64 32, i64 4, !35}
!89 = !{i64 0, i64 28, !50, i64 28, i64 4, !35}
!90 = !{i64 0, i64 24, !50, i64 24, i64 4, !35}
!91 = !{i64 0, i64 20, !50, i64 20, i64 4, !35}
!92 = !{i64 0, i64 16, !50, i64 16, i64 4, !35}
!93 = !{i64 0, i64 12, !50, i64 12, i64 4, !35}
!94 = !{i64 0, i64 8, !50, i64 8, i64 4, !35}
!95 = !{i64 0, i64 4, !50, i64 4, i64 4, !35}
!96 = !{i64 0, i64 4, !35}
!97 = distinct !{!97, !98}
!98 = !{!"llvm.loop.mustprogress"}
!99 = distinct !{!99, !98}
