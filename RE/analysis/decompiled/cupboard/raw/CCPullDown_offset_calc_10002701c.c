
undefined1  [16] FUN_10002701c(undefined8 param_1,undefined8 param_2)

{
  byte bVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  double dVar5;
  undefined1 auVar6 [16];
  double dVar7;
  long local_68;
  
  lVar2 = FUN_10009e618();
  uVar3 = _swift_getKeyPath(&DAT_1000a9670);
  local_68 = lVar2;
  uVar4 = FUN_100027380(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                        FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(&local_68,uVar3,uVar4);
  _swift_release_x24();
  bVar1 = *(byte *)(lVar2 + 0x72);
  _swift_release_x23();
  lVar2 = FUN_10009e618(param_1,param_2);
  if ((bVar1 & 1) == 0) {
    uVar3 = _swift_getKeyPath(&DAT_1000a9698);
    local_68 = lVar2;
    Observation::ObservationRegistrar::_access
              (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_68,uVar3,uVar4);
    _swift_release_x21();
    dVar7 = *(double *)(lVar2 + 0x40);
    uVar3 = 0;
    _swift_release_x23();
  }
  else {
    dVar5 = (double)FUN_1000331e0();
    _swift_release_x23();
    dVar7 = 0.0;
    if (0.0 < dVar5) {
      dVar7 = (double)_exp(dVar5 / -70.0);
      dVar7 = (1.0 - dVar7) * 70.0;
    }
    lVar2 = FUN_10009e618(param_1,param_2);
    uVar3 = _swift_getKeyPath(&DAT_1000a9698);
    local_68 = lVar2;
    Observation::ObservationRegistrar::_access
              (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_68,uVar3,uVar4);
    _swift_release_x22();
    dVar5 = *(double *)(lVar2 + 0x40);
    _swift_release_x21();
    dVar7 = dVar7 + dVar5;
    uVar3 = 0;
  }
  auVar6._8_8_ = uVar3;
  auVar6._0_8_ = dVar7;
  return auVar6;
}



