
/* WARNING: Removing unreachable block (ram,0x0001000224dc) */

void FUN_1000223a4(long param_1,undefined8 param_2)

{
  undefined8 *puVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  ModulesClearBackgroundView MVar6;
  MainActor *this;
  UnownedSerialExecutor UVar7;
  CGFloat cornerRadius;
  ModulesClearBackgroundView cornerRadius_00;
  LazyState LVar8;
  SliderStyleConfiguration SVar9;
  Alignment extraout_x0;
  long lVar10;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  long extraout_x8_00;
  long lVar11;
  long extraout_x8_01;
  long lVar12;
  long extraout_x12;
  long extraout_x12_00;
  long lVar13;
  code *pcVar14;
  long lVar15;
  double dVar16;
  double dVar17;
  long local_f0;
  double local_e8;
  MainActor *local_e0 [2];
  long local_d0 [3];
  double local_b8;
  undefined8 local_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 local_90;
  undefined8 uStack_88;
  
  local_e0[1] = (MainActor *)param_2;
  local_d0[2] = param_1;
  local_d0[1] = FUN_100003d18(&DAT_1000e5458,&DAT_1000a8ed0);
  (*(code *)PTR____chkstk_darwin_1000db6d0)
            (*(long *)(*(long *)(local_d0[1] + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar15 = (long)&local_f0 - extraout_x8;
  local_e8 = (double)FUN_100003d18(&DAT_1000e5460,&DAT_1000a8ed8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(undefined8 *)(*(long *)((long)local_e8 + -8) + 0x40));
  lVar12 = lVar15 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  local_d0[0] = lVar12;
  (*(code *)PTR____chkstk_darwin_1000db6d0)();
  lVar12 = lVar12 - extraout_x12;
  MVar6 = PebbleUI::ModulesClearBackgroundView::typeMetadataAccessor();
  lVar11 = *(long *)(MVar6.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(undefined8 *)(lVar11 + 0x40));
  lVar13 = lVar12 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_1000db6d0)();
  this = Swift::MainActor::typeMetadataAccessor();
  local_e0[0] = Swift::MainActor::get_shared(this,extraout_x1);
  UVar7 = Swift::Actor::get_unownedExecutor();
  cornerRadius.unknown = (undefined *)_swift_task_isCurrentExecutor();
  if (((ulong)cornerRadius.unknown & 1) == 0) {
    cornerRadius.unknown =
         (undefined *)
         _swift_task_reportUnexpectedExecutor
                   ("CupBoard/PebbleCCVerticalSlider.swift",0x25,1,0x26,UVar7.unknown,extraout_x1_00
                   );
  }
  cornerRadius_00 = PebbleUI::ModulesClearBackgroundView::init(cornerRadius);
  PebbleUI::ModulesSelectedBackgroundView::init((CGFloat)cornerRadius_00.unknown);
  FUN_100020f2c(0);
  local_f0 = lVar13 - extraout_x12_00;
  LVar8.unknown = (undefined *)FUN_100003d18(&DAT_1000e4578,&DAT_1000a7b50);
  SVar9.unknown = (undefined *)SwiftUI::LazyState::get_wrappedValue(LVar8);
  dVar16 = SwiftUI::SliderStyleConfiguration::get_value(SVar9);
  NEON_fminnm(dVar16,0x3ff0000000000000);
  SwiftUI::Alignment::get_center(extraout_x0);
  SwiftUI::_FrameLayout::_init((Alignment)0x0);
  lVar10 = FUN_100003d18(&DAT_1000e5468,&DAT_1000a8ee0);
  puVar1 = (undefined8 *)(lVar12 + *(int *)(lVar10 + 0x24));
  puVar1[1] = uStack_a8;
  *puVar1 = local_b0;
  puVar1[3] = uStack_98;
  puVar1[2] = uStack_a0;
  puVar1[5] = uStack_88;
  puVar1[4] = local_90;
  lVar10 = FUN_100003d18(&DAT_1000e5470,&DAT_1000a8ee8);
  *(undefined8 *)(lVar12 + *(int *)(lVar10 + 0x24)) = 0xbff0000000000000;
  SVar9.unknown = (undefined *)SwiftUI::LazyState::get_wrappedValue(LVar8);
  dVar16 = SwiftUI::SliderStyleConfiguration::get_value(SVar9);
  lVar10 = local_f0;
  dVar17 = (double)NEON_fminnm(dVar16,0x3ff0000000000000);
  if (dVar16 < 0.0) {
    dVar17 = 0.0;
  }
  puVar1 = (undefined8 *)(lVar12 + *(int *)((long)local_e8 + 0x24));
  *puVar1 = 0;
  puVar1[1] = local_b8 * dVar17;
  pcVar14 = *(code **)(lVar11 + 0x10);
  (*pcVar14)(lVar13,lVar10,MVar6.unknown);
  lVar3 = local_d0[0];
  FUN_100024064(lVar12,local_d0[0]);
  (*pcVar14)(lVar15,lVar13,MVar6.unknown);
  lVar4 = local_d0[1];
  iVar2 = *(int *)(local_d0[1] + 0x30);
  FUN_100024064(lVar3,lVar15 + iVar2);
  lVar5 = local_d0[2];
  (**(code **)(lVar11 + 0x20))(local_d0[2],lVar15,MVar6.unknown);
  FUN_1000240cc(lVar15 + iVar2,lVar5 + *(int *)(lVar4 + 0x30));
  FUN_10000e934(lVar3,&DAT_1000e5460,&DAT_1000a8ed8);
  pcVar14 = *(code **)(lVar11 + 8);
  (*pcVar14)(lVar13,MVar6.unknown);
  FUN_10000e934(lVar12,&DAT_1000e5460,&DAT_1000a8ed8);
  (*pcVar14)(lVar10,MVar6.unknown);
  _swift_release_x8(local_e0[0]);
  return;
}



