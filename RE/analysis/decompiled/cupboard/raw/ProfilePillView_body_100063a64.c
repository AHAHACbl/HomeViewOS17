
/* WARNING: Removing unreachable block (ram,0x000100063b48) */
/* WARNING: Removing unreachable block (ram,0x000100063acc) */

void FUN_100063a64(long param_1,undefined1 param_2 [16],undefined8 param_3)

{
  undefined8 *puVar1;
  long *plVar2;
  byte bVar3;
  undefined4 uVar4;
  undefined1 uVar5;
  undefined1 uVar6;
  undefined1 uVar7;
  char cVar8;
  int iVar9;
  SystemProfilePillKind isPanelOpen;
  SystemProfilePillKind SVar10;
  ColorScheme CVar11;
  byte bVar12;
  long lVar13;
  long lVar14;
  _Glass _Var15;
  undefined8 uVar16;
  undefined8 uVar17;
  undefined8 uVar18;
  UnitPoint UVar19;
  Animation AVar20;
  long lVar21;
  long lVar22;
  long lVar23;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  ulong uVar24;
  long extraout_x12;
  long lVar25;
  undefined8 *unaff_x20;
  ulong uVar26;
  SystemProfilePillViewModel *model;
  Binding<bool> userSession;
  double dVar27;
  double dVar28;
  undefined8 extraout_d0;
  double dVar29;
  double dampingFraction;
  double dStack_f0;
  undefined8 local_e8;
  LazyState local_e0;
  long local_d8 [6];
  long local_98;
  long lStack_90;
  byte local_88;
  
  lVar13 = FUN_100063854(0);
  local_d8[3] = *(long *)(lVar13 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbe90)();
  lVar25 = (long)&dStack_f0 - (extraout_x12 + 0xfU & 0xfffffffffffffff0);
  local_d8[4] = extraout_x12;
  local_d8[5] = lVar25;
  SVar10 = MultiUserUIServices::SystemProfilePillKind::typeMetadataAccessor();
  lVar23 = *(long *)((ulong)(byte)SVar10.value - 8);
  (*(code *)PTR____chkstk_darwin_1000dbe90)(*(undefined8 *)(lVar23 + 0x40));
  lVar25 = lVar25 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  lVar14 = FUN_100003d18(&DAT_1000e6520,&DAT_1000ab0b0);
  (*(code *)PTR____chkstk_darwin_1000dbe90)
            (*(long *)(*(long *)(lVar14 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar14 = FUN_100003d18(&DAT_1000e8140,&DAT_1000ad4a8);
  (*(code *)PTR____chkstk_darwin_1000dbe90)
            (*(long *)(*(long *)(lVar14 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  userSession.unknown = (undefined *)((lVar25 - extraout_x8_00) - extraout_x8_01);
  local_d8[1] = FUN_100003d18(&DAT_1000e8148,&DAT_1000ad4b0);
  (*(code *)PTR____chkstk_darwin_1000dbe90)
            (*(long *)(*(long *)(local_d8[1] + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar14 = (long)userSession.unknown - extraout_x8_02;
  model = (SystemProfilePillViewModel *)*unaff_x20;
  _swift_retain_x22();
  FUN_10009fcb4(lVar25 - extraout_x8_00);
  MultiUserUIServices::MUUISUserSession::_init();
  iVar9 = *(int *)(lVar13 + 0x24);
  local_e0.unknown = (undefined *)FUN_100003d18(&DAT_1000e4918,&DAT_1000a9d80);
  local_d8[0] = (long)iVar9;
  SwiftUI::LazyState::get_projectedValue(local_e0);
  isPanelOpen.value = local_98._0_1_;
  local_d8[2] = lStack_90;
  local_e8 = CONCAT44(local_e8._4_4_,(uint)local_88);
  if (DAT_1000e4108 != -1) {
    _swift_once(&DAT_1000e4108,FUN_1000036b8);
  }
  _Var15 = SwiftUI::_Glass::typeMetadataAccessor();
  uVar16 = FUN_1000037b4(_Var15.unknown,&DAT_1000f13b8);
  (**(code **)(*(long *)(_Var15.unknown + -8) + 0x10))(lVar25,uVar16,_Var15.unknown);
  (**(code **)(lVar23 + 0x68))
            (lVar25,*(undefined4 *)
                     PTR___enum_case_for_MultiUserUIServices_SystemProfilePillKind_capsule_MultiUserUIServices_SystemProfilePillKind_Type___>__SwiftUI__Glass___>_MultiUserUIServices_SystemProfilePillKind_1000da2b0
             ,(ulong)(byte)SVar10.value);
  puVar1 = (undefined8 *)((long)unaff_x20 + (long)*(int *)(lVar13 + 0x18));
  lVar25 = FUN_10009f084(*puVar1,*(undefined1 *)(puVar1 + 1));
  uVar16 = _swift_getKeyPath(&DAT_1000ad4b8);
  local_98 = lVar25;
  uVar17 = FUN_100064e58(_TtC8CupBoard22ExpandedMenuStateModel::__observationRegistrar,
                         &DAT_1000e4530,FUN_10000ac78,&TargetProtocolConformanceDescriptor_1000a72e8
                        );
  Observation::ObservationRegistrar::_access(&local_98,uVar16,uVar17);
  _swift_release_x27();
  _swift_release_x26();
  MultiUserUIServices::SystemProfilePillView::_init
            (model,userSession,isPanelOpen,SUB81(local_d8[2],0));
  uVar16 = _swift_getKeyPath(&DAT_1000ad4e0);
  lVar25 = FUN_100003d18(&DAT_1000e8150,&DAT_1000ad510);
  puVar1 = (undefined8 *)(lVar14 + *(int *)(lVar25 + 0x24));
  lVar25 = FUN_100003d18(&DAT_1000e49a0,&DAT_1000a7c08);
  iVar9 = *(int *)(lVar25 + 0x1c);
  uVar4 = *(undefined4 *)
           PTR___enum_case_for_SwiftUI_ColorScheme_dark_SwiftUI_ColorScheme_Type___>_SwiftUI_ColorScheme_1000da3a0
  ;
  CVar11 = SwiftUI::ColorScheme::typeMetadataAccessor();
  (**(code **)(*(long *)((ulong)(byte)CVar11.value - 8) + 0x68))
            ((long)puVar1 + (long)iVar9,uVar4,(ulong)(byte)CVar11.value);
  *puVar1 = uVar16;
  puVar1 = (undefined8 *)((long)unaff_x20 + (long)*(int *)(lVar13 + 0x1c));
  uVar16 = *puVar1;
  uVar5 = *(undefined1 *)(puVar1 + 1);
  lVar25 = FUN_10009e618(uVar16,uVar5);
  dVar27 = (double)FUN_100032fec();
  dVar28 = (double)FUN_1000330f8();
  if (dVar28 < dVar27) {
    dVar28 = dVar27;
  }
  uVar17 = _swift_getKeyPath(&DAT_1000ad520);
  local_98 = lVar25;
  uVar18 = FUN_100064e58(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                         FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(&local_98,uVar17,uVar18);
  _swift_release_x23();
  dVar27 = *(double *)(lVar25 + 0x38);
  _swift_release_x21();
  if (dVar27 < dVar28) {
    dVar27 = dVar28;
  }
  lVar25 = FUN_100003d18(&DAT_1000e8158,&DAT_1000ad548);
  *(double *)(lVar14 + *(int *)(lVar25 + 0x24)) = dVar27;
  puVar1 = (undefined8 *)((long)unaff_x20 + (long)*(int *)(lVar13 + 0x20));
  local_e8 = *puVar1;
  uVar6 = *(undefined1 *)(puVar1 + 1);
  bVar12 = FUN_10009da9c(local_e8,uVar6);
  lVar13 = FUN_10009e618(uVar16,uVar5);
  uVar17 = _swift_getKeyPath(&DAT_1000ad550);
  local_98 = lVar13;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_98,uVar17,uVar18);
  _swift_release_x22();
  uVar7 = *(undefined1 *)(lVar13 + 0x73);
  UVar19.unknown = (undefined *)_swift_release_x25();
  SwiftUI::UnitPoint::get_center(UVar19);
  uVar17 = _swift_getKeyPath(&DAT_1000ad578);
  lVar13 = FUN_100003d18(&DAT_1000e8160,&DAT_1000ad5a0);
  puVar1 = (undefined8 *)(lVar14 + *(int *)(lVar13 + 0x24));
  local_d8[2] = lVar14;
  *puVar1 = uVar17;
  *(undefined1 *)(puVar1 + 1) = 0;
  *(byte *)(puVar1 + 2) = bVar12 & 1;
  puVar1[3] = extraout_d0;
  puVar1[4] = param_3;
  *(undefined1 *)(puVar1 + 5) = uVar7;
  lVar13 = FUN_10009e618(uVar16,uVar5);
  lVar14 = FUN_10009e618(uVar16,uVar5);
  dVar29 = (double)FUN_100032fec();
  dVar27 = (double)FUN_1000330f8();
  uVar17 = _swift_getKeyPath(&DAT_1000ad520);
  local_98 = lVar14;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_98,uVar17,uVar18);
  _swift_release_x25();
  dVar28 = *(double *)(lVar14 + 0x38);
  _swift_release_x22();
  uVar17 = _swift_getKeyPath(&DAT_1000ad550);
  local_98 = lVar13;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_98,uVar17,uVar18);
  _swift_release_x21();
  bVar12 = *(byte *)(lVar13 + 0x73);
  _swift_release_x23();
  lVar13 = FUN_10009e618(uVar16,uVar5);
  uVar17 = _swift_getKeyPath(&DAT_1000ad5a8);
  local_98 = lVar13;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_98,uVar17,uVar18);
  _swift_release_x22();
  cVar8 = *(char *)(lVar13 + 0x61);
  _swift_release_x21();
  dampingFraction = 0.5;
  if (cVar8 != '\x01') {
    dampingFraction = 0.35;
  }
  AVar20.unknown = (undefined *)FUN_10009da9c(local_e8,uVar6);
  if (((ulong)AVar20.unknown & 1) == 0) {
    if (dVar27 < dVar29) {
      dVar27 = dVar29;
    }
    if (dVar28 < dVar27) {
      dVar28 = dVar27;
    }
    bVar3 = 0;
    if (0.0 < dVar28) {
      bVar3 = bVar12;
    }
    if ((bVar3 & 1) == 0) {
      AVar20 = SwiftUI::Animation::spring(0.5,dampingFraction,0.0,AVar20);
      AVar20 = SwiftUI::Animation::speed(1.0,AVar20);
      _swift_release_x20();
    }
    else {
      AVar20 = SwiftUI::Animation::spring(0.15,0.85,0.25,AVar20);
    }
  }
  else {
    AVar20 = SwiftUI::Animation::linear(0.2,AVar20);
  }
  lVar13 = local_d8[2];
  lVar14 = FUN_10009e618(uVar16,uVar5);
  dVar27 = (double)FUN_100032fec();
  dVar28 = (double)FUN_1000330f8();
  if (dVar28 < dVar27) {
    dVar28 = dVar27;
  }
  uVar16 = _swift_getKeyPath(&DAT_1000ad520);
  local_98 = lVar14;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_98,uVar16,uVar18);
  _swift_release_x22();
  dVar27 = *(double *)(lVar14 + 0x38);
  _swift_release_x19();
  if (dVar27 < dVar28) {
    dVar27 = dVar28;
  }
  puVar1 = (undefined8 *)(lVar13 + *(int *)(local_d8[1] + 0x24));
  *puVar1 = AVar20.unknown;
  puVar1[1] = dVar27;
  SwiftUI::LazyState::get_projectedValue(local_e0);
  lVar25 = local_98;
  lVar14 = local_d8[5];
  FUN_100064734(unaff_x20,local_d8[5]);
  uVar24 = (ulong)*(byte *)(local_d8[3] + 0x50);
  uVar26 = uVar24 + 0x10 & (uVar24 ^ 0xffffffffffffffff);
  lVar23 = _swift_allocObject(&DAT_1000d6d10,uVar26 + local_d8[4],uVar24 | 7);
  FUN_100064990(lVar14,lVar23 + uVar26);
  lVar14 = _swift_getKeyPath(&DAT_1000ad5e0);
  lVar21 = _swift_getKeyPath(&DAT_1000ad610);
  lVar22 = _swift_getKeyPath(&DAT_1000ad638);
  FUN_100064a64(lVar13,param_1);
  lVar13 = FUN_100003d18(&DAT_1000e8168,&DAT_1000ad660);
  plVar2 = (long *)(param_1 + *(int *)(lVar13 + 0x24));
  *plVar2 = lVar25;
  plVar2[1] = lStack_90;
  *(byte *)(plVar2 + 2) = local_88;
  plVar2[3] = (long)FUN_1000649ec;
  plVar2[4] = lVar23;
  plVar2[5] = lVar14;
  *(undefined1 *)(plVar2 + 6) = 0;
  plVar2[7] = lVar21;
  *(undefined1 *)(plVar2 + 8) = 0;
  plVar2[9] = lVar22;
  *(undefined1 *)(plVar2 + 10) = 0;
  return;
}



