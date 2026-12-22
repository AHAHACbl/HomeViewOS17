
/* WARNING: Removing unreachable block (ram,0x000100061ea4) */
/* WARNING: Removing unreachable block (ram,0x000100061e20) */

void FUN_100061dbc(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  LongPressGesture LVar1;
  long lVar2;
  MainActor *this;
  UnownedSerialExecutor UVar3;
  ulong uVar4;
  long lVar5;
  GestureMask GVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long lVar10;
  long extraout_x8;
  long lVar11;
  long extraout_x8_00;
  long lVar12;
  undefined1 auStack_80 [8];
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  
  local_78 = param_3;
  local_70 = param_1;
  local_68 = param_2;
  LVar1 = SwiftUI::LongPressGesture::typeMetadataAccessor();
  lVar10 = *(long *)(LVar1.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dbe58)(*(undefined8 *)(lVar10 + 0x40));
  lVar2 = FUN_100003d18(&DAT_1000e8018,&DAT_1000ad3b0);
  lVar11 = *(long *)(lVar2 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbe58)(*(long *)(lVar11 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar12 = (long)(auStack_80 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0)) - extraout_x8_00;
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar3 = Swift::Actor::get_unownedExecutor();
  uVar4 = _swift_task_isCurrentExecutor();
  if ((uVar4 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/DateTimeView.swift",0x1b,1,0x6d,UVar3.unknown,extraout_x1_00);
  }
  SwiftUI::LongPressGesture::init(1.0);
  lVar5 = _swift_allocObject(&DAT_1000d6ce8,0x20,7);
  *(undefined8 *)(lVar5 + 0x10) = local_78;
  *(undefined8 *)(lVar5 + 0x18) = param_4;
  FUN_1000633a0(&DAT_1000e8028,PTR_typeMetadataAccessor_1000da560,
                PTR_SwiftUI__SwiftUI__LongPressGesture_>SwiftUI__Gesture_1000da558);
  _swift_retain_x28();
  (extension_SwiftUI)::SwiftUI::Gesture::_onEnded();
  _swift_release_x21();
  GVar6.unknown =
       (undefined *)
       (**(code **)(lVar10 + 8))
                 (auStack_80 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),LVar1.unknown);
  GVar6 = SwiftUI::GestureMask::get_all(GVar6);
  uVar7 = FUN_100003d18(&DAT_1000e8000,&DAT_1000ad3a0);
  uVar8 = FUN_1000097a0(&DAT_1000e8010,&DAT_1000e8000,&DAT_1000ad3a0,
                        PTR_SwiftUI__SwiftUI___ViewModifier_Content<undefined>_>SwiftUI__View_1000da6e8
                       );
  uVar9 = FUN_1000097a0(&DAT_1000e8020,&DAT_1000e8018,&DAT_1000ad3b0,
                        PTR_SwiftUI__SwiftUI___EndedGesture<undefined>_>SwiftUI__Gesture_1000da478);
  (extension_SwiftUI)::SwiftUI::View::_gesture
            (local_70,lVar12,GVar6.unknown,uVar7,lVar2,uVar8,uVar9);
  (**(code **)(lVar11 + 8))(lVar12,lVar2);
  _swift_release_x26();
  return;
}



