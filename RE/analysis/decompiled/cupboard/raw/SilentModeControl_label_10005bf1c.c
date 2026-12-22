
/* WARNING: Removing unreachable block (ram,0x00010005bf90) */

void FUN_10005bf1c(long param_1,undefined1 param_2 [16],undefined8 param_3,undefined8 param_4,
                  undefined8 param_5,undefined8 param_6)

{
  undefined1 *puVar1;
  long lVar2;
  MainActor *this;
  UnownedSerialExecutor UVar3;
  ulong uVar4;
  Bindable BVar5;
  Set SVar6;
  long lVar7;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long lVar8;
  long extraout_x8;
  undefined8 extraout_d0;
  undefined8 local_a0 [2];
  undefined8 local_90;
  
  lVar2 = FUN_100003d18(&DAT_1000e7bf0,&DAT_1000acf08);
  lVar8 = *(long *)(lVar2 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbdc0)(*(long *)(lVar8 + 0x40) + 0xfU & 0xfffffffffffffff0);
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar3 = Swift::Actor::get_unownedExecutor();
  uVar4 = _swift_task_isCurrentExecutor();
  if ((uVar4 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/SilentModeControl.swift",0x20,1,0x16,UVar3.unknown,extraout_x1_00);
  }
  local_90 = param_6;
  FUN_100003d18(&DAT_1000e70a0,&DAT_1000abfa0);
  FUN_10003b4f0();
  FUN_1000097a0(&DAT_1000e70a8,&DAT_1000e70a0,&DAT_1000abfa0,
                PTR_SwiftUI__SwiftUI__IDView<undefined,undefined>_>SwiftUI__View_1000da9b8);
  SwiftUI::Label::_init();
  BVar5.unknown = (undefined *)FUN_100003d18(&DAT_1000e7b28,&DAT_1000ace80);
  SwiftUI::Bindable::get_wrappedValue(BVar5);
  SVar6.unknown = (undefined *)_swift_release_x8(local_a0[0]);
  SVar6 = SwiftUI::Edge::Set::get_all(SVar6);
  SwiftUI::EdgeInsets::init((CGFloat)SVar6.unknown);
  lVar7 = FUN_100003d18(&DAT_1000e7bd8,&DAT_1000acf00);
  puVar1 = (undefined1 *)(param_1 + *(int *)(lVar7 + 0x24));
  *puVar1 = (char)SVar6.unknown;
  *(undefined8 *)(puVar1 + 8) = extraout_d0;
  *(undefined8 *)(puVar1 + 0x10) = param_3;
  *(undefined8 *)(puVar1 + 0x18) = param_4;
  *(undefined8 *)(puVar1 + 0x20) = param_5;
  puVar1[0x28] = 0;
  (**(code **)(lVar8 + 0x20))(param_1,(long)local_a0 - extraout_x8,lVar2);
  _swift_release_x24();
  return;
}



