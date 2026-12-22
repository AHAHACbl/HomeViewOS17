
Animation FUN_10002a0e8(long param_1)

{
  undefined8 *puVar1;
  byte bVar2;
  undefined1 uVar3;
  byte bVar4;
  char cVar5;
  long lVar6;
  long lVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  Animation AVar10;
  long unaff_x20;
  undefined8 uVar11;
  double dVar12;
  double dVar13;
  double dampingFraction;
  double dVar14;
  long local_88;
  
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(param_1 + 0x2c));
  uVar11 = *puVar1;
  uVar3 = *(undefined1 *)(puVar1 + 1);
  lVar6 = FUN_10009e618(uVar11,uVar3);
  lVar7 = FUN_10009e618(uVar11,uVar3);
  dVar12 = (double)FUN_100032fec();
  dVar13 = (double)FUN_1000330f8();
  uVar8 = _swift_getKeyPath(&DAT_1000a9fd0);
  local_88 = lVar7;
  uVar9 = FUN_10002d724(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                        FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(&local_88,uVar8,uVar9);
  _swift_release_x27();
  dVar14 = *(double *)(lVar7 + 0x38);
  _swift_release_x26();
  uVar8 = _swift_getKeyPath(&DAT_1000aa020);
  local_88 = lVar6;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_88,uVar8,uVar9);
  _swift_release_x26();
  bVar4 = *(byte *)(lVar6 + 0x73);
  _swift_release_x24();
  lVar6 = FUN_10009e618(uVar11,uVar3);
  uVar8 = _swift_getKeyPath(&DAT_1000aa048);
  local_88 = lVar6;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_88,uVar8,uVar9);
  _swift_release_x23();
  cVar5 = *(char *)(lVar6 + 0x61);
  _swift_release_x22();
  dampingFraction = 0.5;
  if (cVar5 != '\x01') {
    dampingFraction = 0.35;
  }
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(param_1 + 0x28));
  AVar10.unknown = (undefined *)FUN_10009da9c(*puVar1,*(undefined1 *)(puVar1 + 1));
  if (((ulong)AVar10.unknown & 1) == 0) {
    if (dVar13 < dVar12) {
      dVar13 = dVar12;
    }
    if (dVar14 < dVar13) {
      dVar14 = dVar13;
    }
    bVar2 = 0;
    if (0.0 < dVar14) {
      bVar2 = bVar4;
    }
    if ((bVar2 & 1) == 0) {
      AVar10 = SwiftUI::Animation::spring(0.5,dampingFraction,0.0,AVar10);
      AVar10 = SwiftUI::Animation::speed(1.0,AVar10);
      _swift_release_x19();
    }
    else {
      AVar10 = SwiftUI::Animation::spring(0.15,0.85,0.25,AVar10);
    }
  }
  else {
    AVar10 = SwiftUI::Animation::linear(0.2,AVar10);
  }
  return (Animation)AVar10.unknown;
}



