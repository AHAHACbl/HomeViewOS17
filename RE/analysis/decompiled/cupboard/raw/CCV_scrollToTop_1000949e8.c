
/* WARNING: Removing unreachable block (ram,0x000100094a40) */

void FUN_1000949e8(long param_1)

{
  code *pcVar1;
  ScrollPosition SVar2;
  MainActor *this;
  UnownedSerialExecutor UVar3;
  ulong uVar4;
  LazyState LVar5;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  ScrollPosition extraout_x1_01;
  long lVar6;
  long extraout_x8;
  long extraout_x12;
  LazyState *pLVar7;
  ulong unaff_x30;
  LazyState LStack_60;
  MainActor *local_58;
  
  SVar2 = SwiftUI::ScrollPosition::typeMetadataAccessor();
  lVar6 = *(long *)(SVar2.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(lVar6 + 0x40));
  pLVar7 = (LazyState *)((long)&LStack_60 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  this = Swift::MainActor::typeMetadataAccessor();
  local_58 = Swift::MainActor::get_shared(this,extraout_x1);
  UVar3 = Swift::Actor::get_unownedExecutor();
  uVar4 = _swift_task_isCurrentExecutor();
  if ((uVar4 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,200,UVar3.unknown,extraout_x1_00);
  }
  uVar4 = FUN_10009da9c(*(undefined8 *)(param_1 + 0xc0),*(undefined1 *)(param_1 + 200));
  if ((uVar4 & 1) == 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
      _swift_release(local_58);
      return;
    }
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100094be4);
    (*pcVar1)();
  }
  FUN_10008e5d4(0);
  LVar5.unknown = (undefined *)FUN_100003d18(&DAT_1000e9d10,&DAT_1000b00c0);
  SwiftUI::LazyState::get_wrappedValue(LVar5);
  SwiftUI::ScrollPosition::scrollTo((Edge)0x0,extraout_x1_01);
  (**(code **)(lVar6 + 0x10))(pLVar7,(long)pLVar7 - extraout_x12,SVar2.unknown);
  SwiftUI::LazyState::set_wrappedValue(pLVar7,LVar5.unknown);
  (**(code **)(lVar6 + 8))((long)pLVar7 - extraout_x12,SVar2.unknown);
  _swift_release(local_58);
  return;
}



