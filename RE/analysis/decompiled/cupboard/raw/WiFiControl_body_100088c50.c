
/* WARNING: Removing unreachable block (ram,0x000100088d58) */
/* WARNING: Removing unreachable block (ram,0x000100088cb0) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x0001000891b0 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_100088c50(undefined8 param_1)

{
  long *plVar1;
  undefined8 *puVar2;
  String SVar3;
  undefined *puVar4;
  long lVar5;
  State SVar6;
  Binding<bool> isOn;
  ColorSchemeContrast CVar7;
  bool bVar8;
  MainActor *pMVar9;
  MainActor *this;
  long lVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  AnyShapeStyle AVar14;
  ulong uVar15;
  long lVar16;
  long extraout_x8;
  long lVar17;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x12;
  undefined8 *unaff_x20;
  code *pcVar18;
  undefined *puVar19;
  long lVar20;
  undefined1 auVar21 [16];
  long local_d0 [5];
  State local_a8;
  undefined8 local_a0;
  undefined *puStack_98;
  long local_90;
  undefined8 local_88;
  Binding<bool> local_80;
  undefined8 uStack_78;
  long local_68;
  
  local_88 = param_1;
  CVar7 = SwiftUI::ColorSchemeContrast::typeMetadataAccessor();
  local_d0[4] = (long)(byte)CVar7.value;
  lVar16 = *(long *)(local_d0[4] - 8);
  (*(code *)PTR____chkstk_darwin_1000dc060)(*(undefined8 *)(lVar16 + 0x40));
  lVar17 = (long)local_d0 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  local_d0[3] = lVar17;
  (*(code *)PTR____chkstk_darwin_1000dc060)();
  lVar17 = lVar17 - extraout_x12;
  local_d0[0] = lVar17;
  local_d0[1] = FUN_100003d18(&DAT_1000e99f8,&DAT_1000afa78);
  local_d0[2] = *(long *)(local_d0[1] + -8);
  (*(code *)PTR____chkstk_darwin_1000dc060)
            (*(long *)(local_d0[2] + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar17 = lVar17 - extraout_x8_00;
  local_90 = FUN_100003d18(&DAT_1000e9a00,&DAT_1000afa80);
  (*(code *)PTR____chkstk_darwin_1000dc060)
            (*(long *)(*(long *)(local_90 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar20 = lVar17 - extraout_x8_01;
  puStack_98 = (undefined *)*unaff_x20;
  local_a0 = unaff_x20[1];
  local_80.unknown = puStack_98;
  uStack_78 = local_a0;
  local_a8.generation = FUN_100003d18(&DAT_1000e9a08,&DAT_1000afa88);
  SwiftUI::State::get_wrappedValue(local_a8);
  Swift::MainActor::typeMetadataAccessor();
  auVar21 = _swift_retain_x19();
  pMVar9 = Swift::MainActor::get_shared(auVar21._0_8_,auVar21._8_8_);
  auVar21 = _swift_allocObject(&DAT_1000d79e0,0x28,7);
  puVar4 = PTR___protocol_witness_table_for_Swift_MainActor___Swift_Actor_in_Swift_1000dae28;
  this = auVar21._0_8_;
  *(MainActor **)(this + 0x10) = pMVar9;
  *(undefined **)(this + 0x18) = puVar4;
  *(long *)(this + 0x20) = local_68;
  pMVar9 = Swift::MainActor::get_shared(this,auVar21._8_8_);
  lVar10 = _swift_allocObject(&DAT_1000d7a08,0x20,7);
  *(MainActor **)(lVar10 + 0x10) = pMVar9;
  *(undefined **)(lVar10 + 0x18) = puVar4;
  SwiftUI::Binding::init();
  _swift_release_x19();
  isOn.unknown = local_80.unknown;
  FUN_100003d18(&DAT_1000e9a10,&DAT_1000afa90);
  FUN_1000097a0(&DAT_1000e9a18,&DAT_1000e9a10,&DAT_1000afa90,
                PTR_SwiftUI__SwiftUI__Label<undefined,undefined>_>SwiftUI__View_1000da998);
  SwiftUI::Toggle::_init(isOn);
  local_80.unknown._0_2_ = 0x100;
  uVar11 = FUN_1000097a0(&DAT_1000e9a20,&DAT_1000e99f8,&DAT_1000afa78,
                         PTR_SwiftUI__SwiftUI__Toggle<undefined>_>SwiftUI__View_1000da9e0);
  uVar12 = FUN_10001f1ac();
  lVar10 = local_d0[1];
  (extension_SwiftUI)::SwiftUI::View::_toggleStyle
            (lVar20,&local_80,local_d0[1],&DAT_1000d4840,uVar11,uVar12);
  (**(code **)(local_d0[2] + 8))(lVar17,lVar10);
  FUN_100088aa0(0);
  lVar10 = local_d0[0];
  FUN_10009feb4(local_d0[0]);
  lVar5 = local_d0[4];
  lVar17 = local_d0[3];
  uVar15 = local_d0[4];
  (**(code **)(lVar16 + 0x68))
            (local_d0[3],
             *(undefined4 *)
              PTR___enum_case_for_SwiftUI_ColorSchemeContrast_increased_SwiftUI_ColorSchemeContrast_Type___>_SwiftUI_ColorSchemeContrast_1000da688
            );
  bVar8 = SwiftUI::ColorSchemeContrast::___infix
                    ((ColorSchemeContrast)(__int8)lVar10,(ColorSchemeContrast)(__int8)lVar17,
                     (ColorSchemeContrast)(__int8)uVar15);
  pcVar18 = *(code **)(lVar16 + 8);
  (*pcVar18)(lVar17,lVar5);
  (*pcVar18)(lVar10,lVar5);
  puVar4 = puStack_98;
  uVar11 = local_a0;
  SVar6.generation = local_a8.generation;
  if (bVar8) {
    local_80.unknown = puStack_98;
    uStack_78 = local_a0;
    SwiftUI::State::get_wrappedValue(local_a8);
    uVar12 = _swift_getKeyPath(&DAT_1000afaf0);
    uVar13 = FUN_100089aa4(_TtC8CupBoard14WiFiStateModel::__observationRegistrar,&DAT_1000e9a28,
                           FUN_10008d254,&TargetProtocolConformanceDescriptor_1000afd34);
    Observation::ObservationRegistrar::_access(&local_80,uVar12,uVar13);
    _swift_release_x19();
    plVar1 = (long *)(local_68 + 0x58);
  }
  else {
    local_80.unknown = puStack_98;
    uStack_78 = local_a0;
    SwiftUI::State::get_wrappedValue(local_a8);
    uVar12 = _swift_getKeyPath(&DAT_1000afa98);
    uVar13 = FUN_100089aa4(_TtC8CupBoard14WiFiStateModel::__observationRegistrar,&DAT_1000e9a28,
                           FUN_10008d254,&TargetProtocolConformanceDescriptor_1000afd34);
    Observation::ObservationRegistrar::_access(&local_80,uVar12,uVar13);
    _swift_release_x19();
    plVar1 = (long *)(local_68 + 0x50);
  }
  puVar19 = (undefined *)*plVar1;
  _swift_retain_x20();
  _swift_release_x21();
  uVar12 = _swift_getKeyPath(&DAT_1000afac0);
  if (puVar19 == (undefined *)0x0) {
    AVar14.unknown = (undefined *)0x0;
  }
  else {
    local_80.unknown = puVar19;
    uVar13 = FUN_1000171bc();
    AVar14 = SwiftUI::AnyShapeStyle::_init
                       (uVar13,PTR___type_metadata_for_SwiftUI_Color_1000da960,uVar13);
  }
  puVar2 = (undefined8 *)(lVar20 + *(int *)(local_90 + 0x24));
  *puVar2 = uVar12;
  puVar2[1] = AVar14.unknown;
  local_80.unknown = puVar4;
  uStack_78 = uVar11;
  SwiftUI::State::get_wrappedValue(SVar6);
  uVar11 = *(undefined8 *)(local_68 + 0x28);
  SVar3 = *(String *)(local_68 + 0x20);
  _swift_bridgeObjectRetain(uVar11);
  _swift_release_x20();
  FUN_1000897a4();
  (extension_SwiftUI)::SwiftUI::View::accessibilityIdentifier(SVar3);
  _swift_bridgeObjectRelease(uVar11);
  FUN_1000898e0(lVar20);
  return;
}



