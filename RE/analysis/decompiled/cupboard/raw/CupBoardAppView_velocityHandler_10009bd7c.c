
void FUN_10009bd7c(double param_1)

{
  undefined8 *puVar1;
  byte bVar2;
  char cVar3;
  undefined1 uVar4;
  LazyState LVar5;
  LazyState LVar6;
  long lVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  long lVar10;
  undefined8 uVar11;
  long unaff_x20;
  long local_88;
  long local_80 [2];
  long local_70;
  double local_68;
  
  LVar5.unknown = (undefined *)FUN_100003d18(&DAT_1000ea200,&DAT_1000b08b0);
  SwiftUI::LazyState::get_wrappedValue(LVar5);
  bVar2 = *(byte *)(local_80[0] + 200);
  _swift_release_x8();
  if ((bVar2 & 1) != 0) {
    return;
  }
  if (param_1 <= -100.0) {
    FUN_100099024(0);
    LVar6.unknown = (undefined *)FUN_100003d18(&DAT_1000ea208,&DAT_1000b08b8);
    SwiftUI::LazyState::get_wrappedValue(LVar6);
    FUN_100038010();
    _swift_release_x20();
  }
  if (param_1 < 0.0) {
    lVar7 = FUN_100099024(0);
    puVar1 = (undefined8 *)(unaff_x20 + *(int *)(lVar7 + 0x20));
    lVar7 = FUN_10009e618(*puVar1,*(undefined1 *)(puVar1 + 1));
    uVar8 = _swift_getKeyPath(&DAT_1000b0ba0);
    local_80[0] = lVar7;
    uVar9 = FUN_1000a15fc(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                          FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
    Observation::ObservationRegistrar::_access(local_80,uVar8,uVar9);
    _swift_release_x23();
    cVar3 = *(char *)(lVar7 + 0x10);
    _swift_release_x22();
    if (cVar3 != '\x01') {
      return;
    }
  }
  lVar7 = FUN_100099024(0);
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(lVar7 + 0x18));
  lVar10 = FUN_10009f084(*puVar1,*(undefined1 *)(puVar1 + 1));
  uVar8 = _swift_getKeyPath(&DAT_1000b0a70);
  local_80[0] = lVar10;
  uVar9 = FUN_1000a15fc(_TtC8CupBoard22ExpandedMenuStateModel::__observationRegistrar,&DAT_1000e4530
                        ,FUN_10000ac78,&TargetProtocolConformanceDescriptor_1000a72e8);
  Observation::ObservationRegistrar::_access(local_80,uVar8,uVar9);
  _swift_release_x24();
  bVar2 = *(byte *)(lVar10 + 0x11);
  _swift_release_x23();
  if ((param_1 <= -100.0) || ((bVar2 & 1) == 0)) {
    SwiftUI::LazyState::get_wrappedValue(LVar5);
    lVar10 = local_80[0];
    if (*(double *)(local_80[0] + 0xc0) == param_1) {
      *(double *)(local_80[0] + 0xc0) = param_1;
      _swift_release_x24();
    }
    else {
      uVar8 = _swift_getKeyPath(&DAT_1000b0b78);
      local_70 = lVar10;
      local_88 = lVar10;
      local_68 = param_1;
      uVar9 = FUN_1000a15fc(_TtC8CupBoard18ControlCenterModel::__observationRegistrar,&DAT_1000e43a0
                            ,FUN_1000089e4,&TargetProtocolConformanceDescriptor_1000a6fd4);
      Observation::ObservationRegistrar::_withMutation
                (&local_88,uVar8,FUN_1000a1714,local_80,PTR___type_metadata_for____1000dad90 + 8,
                 uVar9);
      _swift_release_x24();
      _swift_release_x23();
    }
  }
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(lVar7 + 0x20));
  uVar8 = *puVar1;
  uVar4 = *(undefined1 *)(puVar1 + 1);
  FUN_10009e618(uVar8,uVar4);
  FUN_100034870(param_1);
  _swift_release_x20();
  if (param_1 < 0.0) {
    lVar7 = FUN_10009e618(uVar8,uVar4);
    uVar9 = _swift_getKeyPath(&DAT_1000b0990);
    local_80[0] = lVar7;
    uVar11 = FUN_1000a15fc(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608
                           ,FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
    Observation::ObservationRegistrar::_access(local_80,uVar9,uVar11);
    _swift_release_x25();
    bVar2 = *(byte *)(lVar7 + 0x30);
    _swift_release_x24();
    if ((bVar2 & 1) == 0) {
      lVar7 = FUN_10009e618(uVar8,uVar4);
      if (*(char *)(lVar7 + 0x30) == '\x01') {
        *(undefined1 *)(lVar7 + 0x30) = 1;
        goto LAB_10009c278;
      }
      uVar8 = _swift_getKeyPath(&DAT_1000b0990);
      local_68 = (double)CONCAT71(local_68._1_7_,1);
      local_70 = lVar7;
      goto LAB_10009c24c;
    }
  }
  if (param_1 < 0.0) {
    return;
  }
  lVar7 = FUN_10009e618(uVar8,uVar4);
  uVar9 = _swift_getKeyPath(&DAT_1000b0990);
  local_80[0] = lVar7;
  uVar11 = FUN_1000a15fc(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                         FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(local_80,uVar9,uVar11);
  _swift_release_x25();
  cVar3 = *(char *)(lVar7 + 0x30);
  _swift_release_x24();
  if (cVar3 != '\x01') {
    return;
  }
  lVar7 = FUN_10009e618(uVar8,uVar4);
  if (*(char *)(lVar7 + 0x30) != '\x01') {
    *(undefined1 *)(lVar7 + 0x30) = 0;
LAB_10009c278:
    _swift_release_x19();
    return;
  }
  uVar8 = _swift_getKeyPath(&DAT_1000b0990);
  local_68 = (double)((ulong)local_68 & 0xffffffffffffff00);
  local_70 = lVar7;
LAB_10009c24c:
  local_88 = local_70;
  Observation::ObservationRegistrar::_withMutation
            (&local_88,uVar8,FUN_1000a172c,local_80,PTR___type_metadata_for____1000dad90 + 8,uVar11)
  ;
  _swift_release_x19();
  _swift_release_x22();
  return;
}



