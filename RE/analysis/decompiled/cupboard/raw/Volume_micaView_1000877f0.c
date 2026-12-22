
/* WARNING: Removing unreachable block (ram,0x00010008794c) */
/* WARNING: Removing unreachable block (ram,0x0001000878d0) */
/* WARNING: Removing unreachable block (ram,0x0001000879c8) */
/* WARNING: Removing unreachable block (ram,0x000100087854) */

void FUN_1000877f0(long param_1,long param_2)

{
  ContentMode CVar1;
  ColorSchemeContrast CVar2;
  LayoutDirection LVar3;
  bool shouldAnimate;
  MainActor *this;
  UnownedSerialExecutor UVar4;
  ulong uVar5;
  Bindable BVar6;
  long lVar7;
  undefined8 uVar8;
  bool isAnimating;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  long lVar9;
  long extraout_x8_00;
  long lVar10;
  long lVar11;
  long extraout_x8_01;
  long lVar12;
  long extraout_x8_02;
  long lVar13;
  undefined8 *puVar14;
  undefined4 uVar15;
  undefined1 auVar16 [16];
  String packageName;
  undefined2 uStack_150;
  undefined1 auStack_14e [6];
  long alStack_148 [5];
  undefined8 local_120;
  NSBundle *local_118;
  void *local_110;
  char *pcStack_108;
  ulong local_100;
  code *pcStack_f8;
  ulong local_f0;
  code *pcStack_e8;
  long local_e0;
  long local_d8;
  MainActor *local_d0;
  long local_c8;
  long local_c0;
  long local_b8;
  undefined *local_b0;
  long local_a8;
  ulong local_a0;
  long local_98;
  ulong local_90;
  ulong local_88;
  long local_80 [2];
  
  local_98 = param_1;
  CVar1 = PebbleUI::PebbleMicaView::ContentMode::typeMetadataAccessor();
  local_a0 = (ulong)(byte)CVar1.value;
  local_b8 = *(long *)(local_a0 - 8);
  (*(code *)PTR____chkstk_darwin_1000dc058)(*(undefined8 *)(local_b8 + 0x40));
  lVar10 = (long)&local_120 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  local_a8 = lVar10;
  CVar2 = SwiftUI::ColorSchemeContrast::typeMetadataAccessor();
  local_90 = (ulong)(byte)CVar2.value;
  lVar9 = *(long *)(local_90 - 8);
  (*(code *)PTR____chkstk_darwin_1000dc058)(*(undefined8 *)(lVar9 + 0x40));
  lVar10 = lVar10 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  LVar3 = SwiftUI::LayoutDirection::typeMetadataAccessor();
  local_88 = (ulong)(byte)LVar3.value;
  lVar11 = *(long *)(local_88 - 8);
  (*(code *)PTR____chkstk_darwin_1000dc058)(*(undefined8 *)(lVar11 + 0x40));
  lVar12 = lVar10 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  local_b0 = (undefined *)PebbleUI::PebbleAnimatedMicaView::typeMetadataAccessor();
  local_c0 = *(long *)(local_b0 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc058)(*(undefined8 *)(local_c0 + 0x40));
  lVar13 = lVar12 - (extraout_x8_02 + 0xfU & 0xfffffffffffffff0);
  local_c8 = lVar13;
  this = Swift::MainActor::typeMetadataAccessor();
  local_d0 = Swift::MainActor::get_shared(this,extraout_x1);
  UVar4 = Swift::Actor::get_unownedExecutor();
  uVar5 = _swift_task_isCurrentExecutor();
  if ((uVar5 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/VolumeSlider.swift",0x1b,1,0x16,UVar4.unknown,extraout_x1_00);
  }
  BVar6.unknown = (undefined *)FUN_100003d18(&DAT_1000e9848,&DAT_1000af908);
  SwiftUI::Bindable::get_wrappedValue(BVar6);
  lVar7 = FUN_100086f58(0);
  local_d8 = param_2 + *(int *)(lVar7 + 0x18);
  FUN_1000a0ac0(lVar12);
  local_e0 = param_2 + *(int *)(lVar7 + 0x1c);
  FUN_10009feb4(lVar10);
  auVar16 = FUN_100086960(lVar12,lVar10);
  local_110 = auVar16._8_8_;
  pcStack_108 = auVar16._0_8_;
  _swift_release_x24();
  puVar14 = (undefined8 *)(lVar9 + 8);
  pcStack_e8 = (code *)*puVar14;
  local_f0 = (ulong)puVar14 & 0xffffffffffff | 0x4f8000000000000;
  (*pcStack_e8)(lVar10,local_90);
  puVar14 = (undefined8 *)(lVar11 + 8);
  pcStack_f8 = (code *)*puVar14;
  local_100 = (ulong)puVar14 & 0xffffffffffff | 0x4f8000000000000;
  (*pcStack_f8)(lVar12,local_88);
  if (DAT_1000e41a8 != -1) {
    _swift_once(&DAT_1000e41a8,FUN_100003820);
  }
  local_118 = (NSBundle *)_objc_retain_x8(DAT_1000f13d0);
  SwiftUI::Bindable::get_wrappedValue(BVar6);
  _swift_release_x8(local_80[0]);
  SwiftUI::Bindable::get_wrappedValue(BVar6);
  lVar9 = local_80[0];
  uVar8 = _swift_getKeyPath(&DAT_1000af9b0);
  CVar1.value = FUN_100088860(_TtC8CupBoard11VolumeModel::__observationRegistrar,&DAT_1000e4388,
                              FUN_1000862f0,&TargetProtocolConformanceDescriptor_1000af84c);
  Observation::ObservationRegistrar::_access(local_80,uVar8);
  _swift_release_x25();
  uVar15 = *(undefined4 *)(lVar9 + 0x14);
  _swift_release_x24();
  auVar16 = FUN_10008686c(uVar15);
  local_120 = auVar16._8_8_;
  SwiftUI::Bindable::get_wrappedValue(BVar6);
  _swift_release_x8(local_80[0]);
  shouldAnimate = (bool)FUN_100086674();
  lVar9 = local_a8;
  (**(code **)(local_b8 + 0x68))
            (local_a8,*(undefined4 *)
                       PTR___enum_case_for_PebbleUI_PebbleMicaView_ContentMode_scaleToFit_PebbleUI_PebbleMicaView_ContentMode_Type___>_PebbleUI_PebbleMicaView_ContentMode_1000da320
             ,local_a0);
  *(code **)(lVar13 + -0x10) = FUN_100003c28;
  *(undefined8 *)(lVar13 + -8) = 0;
  *(code **)(lVar13 + -0x20) = FUN_100003c28;
  *(undefined8 *)(lVar13 + -0x18) = 0;
  *(long *)(lVar13 + -0x28) = lVar9;
  *(undefined1 *)(lVar13 + -0x2e) = 0;
  *(undefined2 *)(lVar13 + -0x30) = 1;
  lVar9 = local_c8;
  packageName.bridgeObject = local_110;
  packageName.str = pcStack_108;
  PebbleUI::PebbleAnimatedMicaView::_init
            (packageName,local_118,(Binding<Array<PebbleMicaAnimationTimelineEntry>>)auVar16._0_8_,
             SUB81(local_120,0),shouldAnimate,isAnimating,CVar1);
  SwiftUI::Bindable::get_wrappedValue(BVar6);
  FUN_1000a0ac0(lVar12);
  FUN_10009feb4(lVar10);
  auVar16 = FUN_100086960(lVar12,lVar10);
  _swift_release_x21();
  (*pcStack_e8)(lVar10,local_90);
  (*pcStack_f8)(lVar12,local_88);
  lVar10 = local_98;
  (**(code **)(local_c0 + 0x20))(local_98,lVar9,local_b0);
  _swift_release_x8(local_d0);
  lVar9 = FUN_100003d18(&DAT_1000e70a0,&DAT_1000abfa0);
  *(undefined1 (*) [16])(lVar10 + *(int *)(lVar9 + 0x34)) = auVar16;
  return;
}



