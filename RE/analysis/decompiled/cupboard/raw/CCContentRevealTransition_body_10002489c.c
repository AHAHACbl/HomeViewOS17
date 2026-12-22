
void FUN_10002489c(Animation param_1,undefined1 param_2)

{
  Animation AVar1;
  undefined *puVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  EmptyVisualEffect EVar5;
  char *unaff_x20;
  undefined *local_a0;
  undefined8 uStack_98;
  undefined8 local_90;
  undefined8 uStack_88;
  undefined1 local_70;
  
  if (*unaff_x20 == '\x01') {
    SwiftUI::Animation::linear(0.2,param_1);
  }
  else {
    AVar1 = SwiftUI::Animation::spring(0.4,0.9,0.0,param_1);
    SwiftUI::Animation::speed(1.0,AVar1);
    _swift_release_x20();
  }
  local_70 = param_2;
  FUN_100003d18(&DAT_1000e5488,&DAT_1000a8f98);
  FUN_100003d18(&DAT_1000e5490,&DAT_1000a8fa0);
  FUN_100024a84(&DAT_1000e5498,&DAT_1000e5488,&DAT_1000a8f98);
  puVar2 = (undefined *)FUN_100008ff4(&DAT_1000e54a0,&DAT_1000a8fa8);
  uVar3 = FUN_100008ff4(&DAT_1000e54a8,&DAT_1000a8fb0);
  uVar4 = FUN_100024a84(&DAT_1000e54b0,&DAT_1000e54a0,&DAT_1000a8fa8);
  EVar5 = SwiftUI::EmptyVisualEffect::typeMetadataAccessor();
  uStack_98 = FUN_100024ad8();
  local_a0 = EVar5.unknown;
  uStack_88 = _swift_getOpaqueTypeConformance2
                        (&local_a0,
                         PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_VisualEffect_opacity(Swift_Double)__>_some>>_1000da448
                         ,1);
  local_a0 = puVar2;
  uStack_98 = uVar3;
  local_90 = uVar4;
  _swift_getOpaqueTypeConformance2
            (&local_a0,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_visualEffect<A_where_A1:_SwiftUI_VisualEffect>(_Sendable_(SwiftUI_EmptyVisualEffect,SwiftUI_GeometryProxy)__>_A1)__>_some>>_1000da8b8
             ,1);
  (extension_SwiftUI)::SwiftUI::View::_animation();
  _swift_release_x21();
  return;
}



