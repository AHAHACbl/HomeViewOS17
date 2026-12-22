
/* WARNING: Removing unreachable block (ram,0x00010005c414) */
/* WARNING: Removing unreachable block (ram,0x00010005c358) */
/* WARNING: Removing unreachable block (ram,0x00010005c75c) */
/* WARNING: Removing unreachable block (ram,0x00010005c2dc) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x00010005c858 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_10005c27c(long param_1,long param_2,undefined8 param_3,undefined8 param_4,void *param_5)

{
  undefined8 *puVar1;
  char *pcVar2;
  undefined *puVar3;
  Bindable BVar4;
  ContentMode CVar5;
  ColorSchemeContrast CVar6;
  bool bVar7;
  MainActor *pMVar8;
  UnownedSerialExecutor UVar9;
  ulong uVar10;
  long lVar11;
  Binding BVar12;
  PebbleMicaAnimationTimelineEntry PVar13;
  undefined8 uVar14;
  Duration DVar15;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  Binding<Array<PebbleMicaAnimationTimelineEntry>> selectedState;
  long extraout_x8;
  long lVar16;
  long extraout_x8_00;
  long extraout_x8_01;
  long lVar17;
  long lVar18;
  long extraout_x12;
  long extraout_x12_00;
  code *pcVar19;
  void *pvVar20;
  ulong uVar21;
  char *pcVar22;
  ulong uVar23;
  char *pcVar24;
  String SVar25;
  undefined1 auVar26 [16];
  String packageName;
  String SVar27;
  String SVar28;
  String SVar29;
  undefined2 uStack_160;
  undefined1 auStack_15e [6];
  long alStack_158 [5];
  void *local_130;
  NSBundle *local_128;
  code *local_120;
  undefined4 local_114;
  undefined8 *local_110;
  long local_108;
  ulong local_100;
  code *local_f8;
  long local_f0;
  long local_e8;
  ulong local_e0;
  MainActor *local_d8;
  long local_d0;
  long local_c8;
  long local_c0;
  long local_b8;
  undefined *puStack_b0;
  char *local_a8;
  long local_a0;
  Bindable local_98;
  long local_90;
  undefined *local_88;
  char *local_80;
  void *pvStack_78;
  ContentMode local_70;
  
  local_a0 = param_1;
  CVar5 = PebbleUI::PebbleMicaView::ContentMode::typeMetadataAccessor();
  local_e0 = (ulong)(byte)CVar5.value;
  local_f0 = *(long *)(local_e0 - 8);
  (*(code *)PTR____chkstk_darwin_1000dbdc0)(*(undefined8 *)(local_f0 + 0x40));
  lVar18 = (long)&local_130 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  local_e8 = lVar18;
  CVar6 = SwiftUI::ColorSchemeContrast::typeMetadataAccessor();
  pcVar2 = (char *)(ulong)(byte)CVar6.value;
  lVar16 = *(long *)(pcVar2 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbdc0)(*(undefined8 *)(lVar16 + 0x40));
  lVar18 = lVar18 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  local_c0 = lVar18;
  (*(code *)PTR____chkstk_darwin_1000dbdc0)();
  lVar18 = lVar18 - extraout_x12;
  local_90 = lVar18;
  (*(code *)PTR____chkstk_darwin_1000dbdc0)();
  lVar18 = lVar18 - extraout_x12_00;
  puStack_b0 = (undefined *)PebbleUI::PebbleAnimatedMicaView::typeMetadataAccessor();
  local_b8 = *(long *)(puStack_b0 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbdc0)(*(undefined8 *)(local_b8 + 0x40));
  lVar17 = lVar18 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  local_d0 = lVar17;
  pMVar8 = Swift::MainActor::typeMetadataAccessor();
  local_d8 = Swift::MainActor::get_shared(pMVar8,extraout_x1);
  UVar9 = Swift::Actor::get_unownedExecutor();
  uVar10 = _swift_task_isCurrentExecutor();
  if ((uVar10 & 1) == 0) {
    param_5 = (void *)0x19;
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/SilentModeControl.swift",0x20,1,0x19,UVar9.unknown,extraout_x1_00);
  }
  local_98.unknown = (undefined *)FUN_100003d18(&DAT_1000e7b28,&DAT_1000ace80);
  SwiftUI::Bindable::get_wrappedValue(local_98);
  lVar11 = FUN_10005baec(0);
  local_108 = param_2 + *(int *)(lVar11 + 0x18);
  FUN_10009feb4(lVar18);
  lVar11 = local_90;
  local_80 = (char *)0x6574754d;
  pvStack_78 = (void *)0xe400000000000000;
  local_114 = *(undefined4 *)
               PTR___enum_case_for_SwiftUI_ColorSchemeContrast_increased_SwiftUI_ColorSchemeContrast_Type___>_SwiftUI_ColorSchemeContrast_1000da688
  ;
  local_110 = (undefined8 *)(lVar16 + 0x68);
  local_120 = (code *)*local_110;
  pcVar24 = pcVar2;
  (*local_120)(local_90);
  bVar7 = SwiftUI::ColorSchemeContrast::___infix
                    ((ColorSchemeContrast)(__int8)lVar18,(ColorSchemeContrast)(__int8)lVar11,
                     (ColorSchemeContrast)(__int8)pcVar24);
  pcVar19 = *(code **)(lVar16 + 8);
  uVar10 = (ulong)(lVar16 + 8) & 0xffffffffffff | 0x4f8000000000000;
  (*pcVar19)(lVar11,pcVar2);
  local_f8 = pcVar19;
  if (bVar7) {
    SVar25.bridgeObject = (void *)0x80000001000c92a0;
    SVar25.str = (char *)0xd000000000000012;
    SVar28.bridgeObject = param_5;
    SVar28.str = pcVar24;
    Swift::String::append(SVar25,SVar28);
    _swift_release_x23();
    (*pcVar19)(lVar18,pcVar2);
    pvVar20 = pvStack_78;
    pcVar24 = local_80;
  }
  else {
    (*pcVar19)(lVar18,pcVar2);
    _swift_release_x23();
    pvVar20 = (void *)0xe400000000000000;
    pcVar24 = (char *)0x6574754d;
  }
  BVar4.unknown = local_98.unknown;
  local_100 = uVar10;
  local_a8 = pcVar2;
  if (DAT_1000e41a8 != -1) {
    _swift_once(&DAT_1000e41a8,FUN_100003820);
  }
  local_128 = (NSBundle *)_objc_retain_x8(DAT_1000f13d0);
  SwiftUI::Bindable::get_wrappedValue(BVar4);
  _swift_release_x8(local_80);
  SwiftUI::Bindable::get_wrappedValue(BVar4);
  pcVar2 = local_80;
  auVar26 = _swift_retain_x21();
  pMVar8 = Swift::MainActor::get_shared(auVar26._0_8_,auVar26._8_8_);
  lVar18 = _swift_allocObject(&DAT_1000d6a20,0x28,7);
  *(MainActor **)(lVar18 + 0x10) = pMVar8;
  puVar3 = PTR___protocol_witness_table_for_Swift_MainActor___Swift_Actor_in_Swift_1000dae28;
  *(undefined **)(lVar18 + 0x18) =
       PTR___protocol_witness_table_for_Swift_MainActor___Swift_Actor_in_Swift_1000dae28;
  *(char **)(lVar18 + 0x20) = pcVar2;
  auVar26 = _swift_retain_x21();
  pMVar8 = Swift::MainActor::get_shared(auVar26._0_8_,auVar26._8_8_);
  lVar18 = _swift_allocObject(&DAT_1000d6a48,0x28,7);
  *(MainActor **)(lVar18 + 0x10) = pMVar8;
  *(undefined **)(lVar18 + 0x18) = puVar3;
  *(char **)(lVar18 + 0x20) = pcVar2;
  SwiftUI::Binding::init();
  _swift_release_x21();
  BVar12.unknown = (undefined *)FUN_100003d18(&DAT_1000e5750,&DAT_1000a9bf0);
  SwiftUI::Binding::get_wrappedValue(BVar12);
  _swift_release_x22();
  _swift_release_x21();
  local_c8 = param_2;
  SwiftUI::Bindable::get_wrappedValue(BVar4);
  _swift_release_x8(local_80);
  PVar13 = PebbleUI::PebbleMicaAnimationTimelineEntry::typeMetadataAccessor();
  lVar18 = *(long *)(*(long *)(PVar13.unknown + -8) + 0x48);
  uVar23 = (ulong)*(byte *)(*(long *)(PVar13.unknown + -8) + 0x50);
  uVar21 = uVar23 + 0x20 & (uVar23 ^ 0xffffffffffffffff);
  uVar10 = lVar18 * 2;
  if ((-1 < lVar18) && (!CARRY8(uVar21,uVar10))) {
    selectedState.unknown = (undefined *)0x746e656c6973;
    if ((char)local_88 == '\0') {
      selectedState.unknown = (undefined *)0x7265676e6972;
    }
    local_130 = pvVar20;
    uVar14 = FUN_100003d18(&DAT_1000e6fb0,&DAT_1000acf10);
    DVar15.unknown = (undefined *)_swift_allocObject(uVar14,uVar21 + uVar10,uVar23 | 7);
    *(undefined8 *)(DVar15.unknown + 0x18) = 4;
    *(undefined8 *)(DVar15.unknown + 0x10) = 2;
    Swift::Duration::get_zero(DVar15);
    PVar13 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x746e656c6973);
    Swift::Duration::get_zero((Duration)PVar13.unknown);
    PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x7265676e6972);
    local_88 = DVar15.unknown;
    uVar14 = FUN_100003d18(&DAT_1000e6fb8,&DAT_1000abec8);
    SwiftUI::Binding::constant(&local_80,uVar14,uVar14);
    _swift_release_x22();
    pvVar20 = pvStack_78;
    pcVar2 = local_80;
    lVar18 = local_e8;
    (**(code **)(local_f0 + 0x68))
              (local_e8,*(undefined4 *)
                         PTR___enum_case_for_PebbleUI_PebbleMicaView_ContentMode_scaleToFit_PebbleUI_PebbleMicaView_ContentMode_Type___>_PebbleUI_PebbleMicaView_ContentMode_1000da320
               ,local_e0);
    *(code **)(lVar17 + -0x10) = FUN_100003c28;
    *(undefined8 *)(lVar17 + -8) = 0;
    *(code **)(lVar17 + -0x20) = FUN_100003c28;
    *(undefined8 *)(lVar17 + -0x18) = 0;
    *(long *)(lVar17 + -0x28) = lVar18;
    *(undefined1 *)(lVar17 + -0x2e) = 0;
    *(undefined2 *)(lVar17 + -0x30) = 1;
    lVar18 = local_d0;
    packageName.bridgeObject = local_130;
    packageName.str = pcVar24;
    PebbleUI::PebbleAnimatedMicaView::_init
              (packageName,local_128,selectedState,false,SUB81(pcVar2,0),SUB81(pvVar20,0),local_70);
    SwiftUI::Bindable::get_wrappedValue(BVar4);
    lVar16 = local_c0;
    FUN_10009feb4(local_c0);
    lVar17 = local_90;
    pcVar2 = local_a8;
    pcVar22 = (char *)0x6574754d;
    local_80 = (char *)0x6574754d;
    pvStack_78 = (void *)0xe400000000000000;
    pcVar24 = local_a8;
    (*local_120)(local_90,local_114);
    bVar7 = SwiftUI::ColorSchemeContrast::___infix
                      ((ColorSchemeContrast)(__int8)lVar16,(ColorSchemeContrast)(__int8)lVar17,
                       (ColorSchemeContrast)(__int8)pcVar24);
    pcVar19 = local_f8;
    (*local_f8)(lVar17,pcVar2);
    if (bVar7) {
      SVar27.bridgeObject = (void *)0x80000001000c92a0;
      SVar27.str = (char *)0xd000000000000012;
      SVar29.bridgeObject = selectedState.unknown;
      SVar29.str = pcVar24;
      Swift::String::append(SVar27,SVar29);
      _swift_release_x21();
      (*pcVar19)(lVar16,pcVar2);
      pvVar20 = pvStack_78;
      pcVar22 = local_80;
    }
    else {
      (*pcVar19)(lVar16,pcVar2);
      _swift_release_x21();
      pvVar20 = (void *)0xe400000000000000;
    }
    lVar16 = local_a0;
    (**(code **)(local_b8 + 0x20))(local_a0,lVar18,puStack_b0);
    _swift_release_x8(local_d8);
    lVar18 = FUN_100003d18(&DAT_1000e70a0,&DAT_1000abfa0);
    puVar1 = (undefined8 *)(lVar16 + *(int *)(lVar18 + 0x34));
    *puVar1 = pcVar22;
    puVar1[1] = pvVar20;
    return;
  }
                    /* WARNING: Does not return */
  pcVar19 = (code *)SoftwareBreakpoint(1,0x10005ca58);
  (*pcVar19)();
}



