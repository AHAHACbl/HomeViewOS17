
/* WARNING: Removing unreachable block (ram,0x000100047be0) */
/* WARNING: Removing unreachable block (ram,0x000100047c9c) */
/* WARNING: Removing unreachable block (ram,0x000100047b64) */

void FUN_100047b00(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                  void *param_5)

{
  undefined8 *puVar1;
  String packageName;
  ContentMode CVar2;
  ColorSchemeContrast CVar3;
  bool bVar4;
  MainActor *this;
  UnownedSerialExecutor UVar6;
  ulong uVar7;
  Bindable BVar8;
  long lVar9;
  undefined8 uVar10;
  Binding<Array<PebbleMicaAnimationTimelineEntry>> selectedState;
  bool timeline;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  bool isAnimating;
  char *pcVar11;
  long extraout_x8;
  long lVar12;
  long extraout_x8_00;
  long extraout_x8_01;
  long lVar13;
  long lVar14;
  long extraout_x12;
  long extraout_x12_00;
  void *pvVar15;
  char *pcVar16;
  code *pcVar17;
  undefined4 uVar18;
  String SVar19;
  String SVar20;
  String SVar21;
  String SVar22;
  undefined2 uStack_150;
  undefined1 auStack_14e [6];
  long alStack_148 [5];
  NSBundle *local_120;
  char *local_118;
  void *local_110;
  code *local_108;
  undefined4 local_fc;
  long local_f8;
  code *local_f0;
  undefined8 local_e8;
  long local_e0;
  long local_d8;
  ulong local_d0;
  MainActor *local_c8;
  long local_c0;
  long local_b8;
  undefined *puStack_b0;
  char *local_a8;
  long local_a0;
  long local_98;
  long local_90;
  char *local_88;
  void *pvStack_80;
  char *pcVar5;
  
  local_a0 = param_1;
  CVar2 = PebbleUI::PebbleMicaView::ContentMode::typeMetadataAccessor();
  local_d0 = (ulong)(byte)CVar2.value;
  local_e0 = *(long *)(local_d0 - 8);
  (*(code *)PTR____chkstk_darwin_1000dbc18)(*(undefined8 *)(local_e0 + 0x40));
  lVar14 = (long)&local_120 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  local_d8 = lVar14;
  CVar3 = SwiftUI::ColorSchemeContrast::typeMetadataAccessor();
  pcVar5 = (char *)(ulong)(byte)CVar3.value;
  lVar12 = *(long *)(pcVar5 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbc18)(*(undefined8 *)(lVar12 + 0x40));
  lVar14 = lVar14 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  local_c0 = lVar14;
  (*(code *)PTR____chkstk_darwin_1000dbc18)();
  lVar14 = lVar14 - extraout_x12;
  local_98 = lVar14;
  (*(code *)PTR____chkstk_darwin_1000dbc18)();
  lVar14 = lVar14 - extraout_x12_00;
  puStack_b0 = (undefined *)PebbleUI::PebbleAnimatedMicaView::typeMetadataAccessor();
  local_b8 = *(long *)(puStack_b0 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbc18)(*(undefined8 *)(local_b8 + 0x40));
  lVar13 = lVar14 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  local_90 = lVar13;
  this = Swift::MainActor::typeMetadataAccessor();
  local_c8 = Swift::MainActor::get_shared(this,extraout_x1);
  UVar6 = Swift::Actor::get_unownedExecutor();
  uVar7 = _swift_task_isCurrentExecutor();
  if ((uVar7 & 1) == 0) {
    param_5 = (void *)0x17;
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/BrightnessSlider.swift",0x1f,1,0x17,UVar6.unknown,extraout_x1_00);
  }
  BVar8.unknown = (undefined *)FUN_100003d18(&DAT_1000e6fc0,&DAT_1000abee0);
  SwiftUI::Bindable::get_wrappedValue(BVar8);
  lVar9 = FUN_1000473d8(0);
  local_f8 = (long)*(int *)(lVar9 + 0x14);
  local_e8 = param_2;
  FUN_10009feb4(lVar14);
  lVar9 = local_98;
  local_88 = (char *)0x656e746867697242;
  pvStack_80 = (void *)0xea00000000007373;
  local_fc = *(undefined4 *)
              PTR___enum_case_for_SwiftUI_ColorSchemeContrast_increased_SwiftUI_ColorSchemeContrast_Type___>_SwiftUI_ColorSchemeContrast_1000da688
  ;
  local_108 = *(code **)(lVar12 + 0x68);
  pcVar11 = pcVar5;
  (*local_108)(local_98);
  bVar4 = SwiftUI::ColorSchemeContrast::___infix
                    ((ColorSchemeContrast)(__int8)lVar14,(ColorSchemeContrast)(__int8)lVar9,
                     (ColorSchemeContrast)(__int8)pcVar11);
  pcVar17 = *(code **)(lVar12 + 8);
  (*pcVar17)(lVar9,pcVar5);
  local_f0 = pcVar17;
  if (bVar4) {
    SVar19.bridgeObject = (void *)0x80000001000c92a0;
    SVar19.str = (char *)0xd000000000000012;
    SVar21.bridgeObject = param_5;
    SVar21.str = pcVar11;
    Swift::String::append(SVar19,SVar21);
    _swift_release_x24();
    (*pcVar17)(lVar14,pcVar5);
    local_118 = local_88;
    local_110 = pvStack_80;
  }
  else {
    (*pcVar17)(lVar14,pcVar5);
    _swift_release_x24();
    local_110 = (void *)0xea00000000007373;
    local_118 = (char *)0x656e746867697242;
  }
  local_a8 = pcVar5;
  if (DAT_1000e41a8 != -1) {
    _swift_once(&DAT_1000e41a8,FUN_100003820);
  }
  local_120 = (NSBundle *)_objc_retain_x8(DAT_1000f13d0);
  SwiftUI::Bindable::get_wrappedValue(BVar8);
  _swift_release_x8(local_88);
  SwiftUI::Bindable::get_wrappedValue(BVar8);
  pcVar5 = local_88;
  uVar10 = _swift_getKeyPath(&DAT_1000abfa8);
  local_88 = pcVar5;
  CVar2.value = FUN_1000486f8(_TtC8CupBoard15BrightnessModel::__observationRegistrar,&DAT_1000e6fa8,
                              FUN_100046a98,&TargetProtocolConformanceDescriptor_1000abe54);
  Observation::ObservationRegistrar::_access(&local_88,uVar10);
  _swift_release_x23();
  uVar18 = *(undefined4 *)(pcVar5 + 0x10);
  _swift_release_x24();
  selectedState.unknown = (undefined *)FUN_10004708c(uVar18);
  SwiftUI::Bindable::get_wrappedValue(BVar8);
  _swift_release_x8(local_88);
  bVar4 = (bool)FUN_100046eb8();
  lVar14 = local_d8;
  (**(code **)(local_e0 + 0x68))
            (local_d8,*(undefined4 *)
                       PTR___enum_case_for_PebbleUI_PebbleMicaView_ContentMode_scaleToFit_PebbleUI_PebbleMicaView_ContentMode_Type___>_PebbleUI_PebbleMicaView_ContentMode_1000da320
             ,local_d0);
  *(code **)(lVar13 + -0x10) = FUN_100003c28;
  *(undefined8 *)(lVar13 + -8) = 0;
  *(code **)(lVar13 + -0x20) = FUN_100003c28;
  *(undefined8 *)(lVar13 + -0x18) = 0;
  *(long *)(lVar13 + -0x28) = lVar14;
  *(undefined1 *)(lVar13 + -0x2e) = 0;
  *(undefined2 *)(lVar13 + -0x30) = 1;
  packageName.bridgeObject = local_110;
  packageName.str = local_118;
  PebbleUI::PebbleAnimatedMicaView::_init
            (packageName,local_120,selectedState,timeline,bVar4,isAnimating,CVar2);
  SwiftUI::Bindable::get_wrappedValue(BVar8);
  lVar14 = local_c0;
  FUN_10009feb4(local_c0);
  lVar12 = local_98;
  pcVar5 = local_a8;
  pcVar16 = (char *)0x656e746867697242;
  pvVar15 = (void *)0xea00000000007373;
  local_88 = (char *)0x656e746867697242;
  pvStack_80 = (void *)0xea00000000007373;
  pcVar11 = local_a8;
  (*local_108)(local_98,local_fc);
  bVar4 = SwiftUI::ColorSchemeContrast::___infix
                    ((ColorSchemeContrast)(__int8)lVar14,(ColorSchemeContrast)(__int8)lVar12,
                     (ColorSchemeContrast)(__int8)pcVar11);
  pcVar17 = local_f0;
  (*local_f0)(lVar12,pcVar5);
  if (bVar4) {
    SVar20.bridgeObject = (void *)0x80000001000c92a0;
    SVar20.str = (char *)0xd000000000000012;
    SVar22.bridgeObject = selectedState.unknown;
    SVar22.str = pcVar11;
    Swift::String::append(SVar20,SVar22);
    _swift_release_x23();
    (*pcVar17)(lVar14,pcVar5);
    pvVar15 = pvStack_80;
    pcVar16 = local_88;
  }
  else {
    (*pcVar17)(lVar14,pcVar5);
    _swift_release_x23();
  }
  lVar14 = local_a0;
  (**(code **)(local_b8 + 0x20))(local_a0,local_90,puStack_b0);
  _swift_release_x8(local_c8);
  lVar12 = FUN_100003d18(&DAT_1000e70a0,&DAT_1000abfa0);
  puVar1 = (undefined8 *)(lVar14 + *(int *)(lVar12 + 0x34));
  *puVar1 = pcVar16;
  puVar1[1] = pvVar15;
  return;
}



