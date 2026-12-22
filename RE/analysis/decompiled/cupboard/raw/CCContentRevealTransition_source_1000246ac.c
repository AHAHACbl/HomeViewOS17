
void FUN_1000246ac(undefined8 param_1,undefined1 param_2)

{
  MainActor *this;
  UnownedSerialExecutor UVar1;
  ulong uVar2;
  long lVar3;
  EmptyVisualEffect EVar4;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  undefined *local_60;
  undefined8 uStack_58;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar1 = Swift::Actor::get_unownedExecutor();
  uVar2 = _swift_task_isCurrentExecutor();
  if ((uVar2 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/CCContentRevealTransition.swift",0x28,1,0x12,UVar1.unknown,extraout_x1_00);
  }
  lVar3 = _swift_allocObject(&DAT_1000d5228,0x11,7);
  *(undefined1 *)(lVar3 + 0x10) = param_2;
  FUN_100003d18(&DAT_1000e54a0,&DAT_1000a8fa8);
  FUN_100003d18(&DAT_1000e54a8,&DAT_1000a8fb0);
  FUN_100024a84(&DAT_1000e54b0,&DAT_1000e54a0,&DAT_1000a8fa8);
  EVar4 = SwiftUI::EmptyVisualEffect::typeMetadataAccessor();
  uStack_58 = FUN_100024ad8();
  local_60 = EVar4.unknown;
  _swift_getOpaqueTypeConformance2
            (&local_60,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_VisualEffect_opacity(Swift_Double)__>_some>>_1000da448
             ,1);
  (extension_SwiftUI)::SwiftUI::View::_visualEffect();
  _swift_release_x22();
  _swift_release_x23();
  return;
}



