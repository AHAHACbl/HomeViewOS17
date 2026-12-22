
undefined1  [16] FUN_1000271e4(undefined8 param_1,undefined8 param_2)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined1 auVar4 [16];
  double dVar5;
  double dVar6;
  long local_68;
  
  lVar1 = FUN_10009e618();
  uVar2 = _swift_getKeyPath(&DAT_1000a9648);
  local_68 = lVar1;
  uVar3 = FUN_100027380(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                        FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(&local_68,uVar2,uVar3);
  _swift_release_x24();
  dVar6 = *(double *)(lVar1 + 0x50);
  _swift_release_x23();
  dVar5 = 0.0;
  if (0.0 < dVar6) {
    dVar5 = (double)_exp(dVar6 / -70.0);
    dVar5 = (1.0 - dVar5) * 70.0;
  }
  lVar1 = FUN_10009e618(param_1,param_2);
  uVar2 = _swift_getKeyPath(&DAT_1000a9618);
  local_68 = lVar1;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,&local_68,uVar2,uVar3);
  _swift_release_x21();
  dVar6 = *(double *)(lVar1 + 0x58);
  _swift_release_x19();
  auVar4._0_8_ = dVar5 * dVar6;
  auVar4._8_8_ = 0;
  return auVar4;
}



