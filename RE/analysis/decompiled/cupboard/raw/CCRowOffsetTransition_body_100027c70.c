
void FUN_100027c70(Animation param_1,undefined1 param_2)

{
  char cVar1;
  undefined *puVar2;
  Animation AVar3;
  undefined *puVar4;
  undefined8 uVar5;
  EmptyVisualEffect EVar6;
  char *unaff_x20;
  undefined8 uVar7;
  undefined *local_c0;
  undefined8 uStack_b8;
  undefined8 local_b0;
  undefined8 uStack_a8;
  char local_90;
  undefined8 local_88;
  undefined1 local_80;
  
  cVar1 = *unaff_x20;
  uVar7 = *(undefined8 *)(unaff_x20 + 8);
  if (cVar1 == '\x01') {
    SwiftUI::Animation::linear(0.2,param_1);
  }
  else {
    AVar3 = SwiftUI::Animation::spring(0.6,0.6,0.0,param_1);
    AVar3 = SwiftUI::Animation::delay(0.25,AVar3);
    _swift_release_x20();
    SwiftUI::Animation::speed(1.0,AVar3);
    _swift_release_x23();
  }
  local_90 = cVar1;
  local_88 = uVar7;
  local_80 = param_2;
  FUN_100003d18(&DAT_1000e5720,&DAT_1000a9a38);
  FUN_100003d18(&DAT_1000e5728,&DAT_1000a9a40);
  puVar2 = PTR_SwiftUI__SwiftUI__PlaceholderContentView<undefined>_>SwiftUI__View_1000da6f0;
  FUN_1000097a0(&DAT_1000e5730,&DAT_1000e5720,&DAT_1000a9a38,
                PTR_SwiftUI__SwiftUI__PlaceholderContentView<undefined>_>SwiftUI__View_1000da6f0);
  puVar4 = (undefined *)FUN_100008ff4(&DAT_1000e5738,&DAT_1000a9a48);
  uVar7 = FUN_100008ff4(&DAT_1000e5640,&DAT_1000a9730);
  uVar5 = FUN_1000097a0(&DAT_1000e5740,&DAT_1000e5738,&DAT_1000a9a48,puVar2);
  EVar6 = SwiftUI::EmptyVisualEffect::typeMetadataAccessor();
  uStack_b8 = FUN_1000286a8(&DAT_1000e54b8,PTR_typeMetadataAccessor_1000da5b0,
                            PTR_SwiftUI__SwiftUI__EmptyVisualEffect_>SwiftUI__VisualEffect_1000da5a8
                           );
  local_c0 = EVar6.unknown;
  uStack_a8 = _swift_getOpaqueTypeConformance2
                        (&local_c0,
                         PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_VisualEffect_offset(x:_CoreGraphics_CGFloat,y:_CoreGraphics_CGFloat)__>_some>>_1000da440
                         ,1);
  local_c0 = puVar4;
  uStack_b8 = uVar7;
  local_b0 = uVar5;
  _swift_getOpaqueTypeConformance2
            (&local_c0,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_visualEffect<A_where_A1:_SwiftUI_VisualEffect>(_Sendable_(SwiftUI_EmptyVisualEffect,SwiftUI_GeometryProxy)__>_A1)__>_some>>_1000da8b8
             ,1);
  (extension_SwiftUI)::SwiftUI::View::_animation();
  _swift_release_x21();
  return;
}



