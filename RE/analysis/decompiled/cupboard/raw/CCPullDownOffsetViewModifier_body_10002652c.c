
void FUN_10002652c(long param_1,undefined8 param_2,undefined8 param_3,undefined4 param_4,
                  undefined8 param_5,undefined8 param_6)

{
  undefined8 *puVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  uint uVar4;
  long lVar5;
  long lVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  Animation AVar10;
  long extraout_x8;
  undefined1 uVar11;
  long lVar12;
  undefined8 uVar13;
  double dVar14;
  double dVar15;
  undefined8 local_a0;
  undefined4 local_94;
  long local_90;
  long local_88;
  
  local_a0 = param_3;
  local_94 = param_4;
  local_90 = param_1;
  lVar5 = FUN_100003d18(&DAT_1000e55f0,&DAT_1000a9580);
  (*(code *)PTR____chkstk_darwin_1000db7b8)
            (*(long *)(*(long *)(lVar5 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar12 = (long)&local_a0 - extraout_x8;
  uVar13 = FUN_10002701c(param_5,param_6);
  lVar6 = FUN_100003d18(&DAT_1000e55f8,&DAT_1000a9588);
  puVar1 = (undefined8 *)(lVar12 + *(int *)(lVar6 + 0x24));
  *puVar1 = 0;
  puVar1[1] = uVar13;
  lVar6 = FUN_100003d18(&DAT_1000e5600,&DAT_1000a9590);
  (**(code **)(*(long *)(lVar6 + -8) + 0x10))(lVar12,param_2,lVar6);
  lVar6 = FUN_10009e618(param_5,param_6);
  FUN_10009e618(param_5,param_6);
  dVar14 = (double)FUN_100032fec();
  dVar15 = (double)FUN_1000330f8();
  _swift_release_x20();
  if (dVar15 < dVar14) {
    dVar15 = dVar14;
  }
  uVar7 = _swift_getKeyPath(&DAT_1000a9598);
  local_88 = lVar6;
  uVar8 = FUN_100027380(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                        FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(&local_88,uVar7,uVar8);
  _swift_release_x19();
  uVar11 = *(undefined1 *)(lVar6 + 0x73);
  _swift_release_x28();
  uVar2 = 0;
  if (0.0 < dVar15) {
    uVar2 = uVar11;
  }
  lVar6 = FUN_10009e618(param_5,param_6);
  uVar7 = _swift_getKeyPath(&DAT_1000a95c0);
  local_88 = lVar6;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_88,uVar7,uVar8);
  _swift_release_x24();
  if ((*(byte *)(lVar6 + 0x31) & 1) == 0) {
    uVar7 = _swift_getKeyPath(&DAT_1000a95e8);
    local_88 = lVar6;
    Observation::ObservationRegistrar::_access(&local_88,uVar7,uVar8);
    _swift_release_x24();
    uVar11 = *(undefined1 *)(lVar6 + 0x30);
  }
  else {
    uVar11 = 1;
  }
  _swift_release_x19();
  uVar3 = local_94;
  uVar7 = local_a0;
  uVar4 = FUN_10009da9c(local_a0,local_94);
  uVar9 = FUN_1000244c8(uVar2,uVar11,uVar4 & 1);
  lVar6 = FUN_100003d18(&DAT_1000e5610,&DAT_1000a9610);
  puVar1 = (undefined8 *)(lVar12 + *(int *)(lVar6 + 0x24));
  *puVar1 = uVar9;
  puVar1[1] = uVar13;
  uVar13 = FUN_1000271e4(param_5,param_6);
  puVar1 = (undefined8 *)(lVar12 + *(int *)(lVar5 + 0x24));
  *puVar1 = 0;
  puVar1[1] = uVar13;
  AVar10.unknown = (undefined *)FUN_10009da9c(uVar7,uVar3);
  if (((ulong)AVar10.unknown & 1) == 0) {
    AVar10 = SwiftUI::Animation::spring(0.5,0.55,0.0,AVar10);
    AVar10 = SwiftUI::Animation::speed(1.0,AVar10);
    _swift_release_x20();
  }
  else {
    AVar10 = SwiftUI::Animation::linear(0.2,AVar10);
  }
  AVar10 = SwiftUI::Animation::delay(0.0,AVar10);
  _swift_release_x19();
  lVar5 = FUN_10009e618(param_5,param_6);
  uVar13 = _swift_getKeyPath(&DAT_1000a9618);
  local_88 = lVar5;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_88,uVar13,uVar8);
  _swift_release_x22();
  uVar13 = *(undefined8 *)(lVar5 + 0x58);
  _swift_release_x19();
  lVar5 = local_90;
  FUN_10000e318(lVar12,local_90,&DAT_1000e55f0,&DAT_1000a9580);
  lVar6 = FUN_100003d18(&DAT_1000e5618,&DAT_1000a9640);
  puVar1 = (undefined8 *)(lVar5 + *(int *)(lVar6 + 0x24));
  *puVar1 = AVar10.unknown;
  puVar1[1] = uVar13;
  return;
}



