
undefined1  [16] FUN_100032fec(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long unaff_x20;
  double dVar3;
  undefined1 auVar4 [16];
  double dVar5;
  
  uVar1 = _swift_getKeyPath(&DAT_1000aaba0);
  uVar2 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffb8,uVar1,uVar2);
  _swift_release_x22();
  dVar3 = *(double *)(unaff_x20 + 0x68);
  if (dVar3 <= 0.0) {
    dVar5 = 70.0;
  }
  else {
    uVar1 = _swift_getKeyPath(&DAT_1000aaba0);
    Observation::ObservationRegistrar::_access(&stack0xffffffffffffffb8,uVar1,uVar2);
    _swift_release_x22();
    dVar5 = *(double *)(unaff_x20 + 0x68) * 0.3548387096774194;
    dVar3 = 0.0;
    if (dVar5 <= 0.0) goto LAB_1000330e0;
  }
  uVar1 = _swift_getKeyPath(dVar3,&DAT_1000aa998);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffb8,uVar1,uVar2);
  _swift_release_x22();
  dVar3 = dVar5;
  if (*(double *)(unaff_x20 + 0x20) <= dVar5) {
    dVar3 = *(double *)(unaff_x20 + 0x20);
  }
  dVar3 = dVar3 / dVar5;
LAB_1000330e0:
  auVar4._8_8_ = 0;
  auVar4._0_8_ = dVar3;
  return auVar4;
}



