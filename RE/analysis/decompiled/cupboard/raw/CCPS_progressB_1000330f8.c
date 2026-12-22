
undefined1  [16] FUN_1000330f8(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long unaff_x20;
  double dVar3;
  double dVar4;
  undefined1 auVar5 [16];
  double dVar6;
  
  uVar1 = _swift_getKeyPath(&DAT_1000aaba0);
  uVar2 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffb8,uVar1,uVar2);
  _swift_release_x22();
  dVar3 = *(double *)(unaff_x20 + 0x68);
  if (dVar3 <= 0.0) {
    dVar6 = 70.0;
  }
  else {
    uVar1 = _swift_getKeyPath(&DAT_1000aaba0);
    Observation::ObservationRegistrar::_access(&stack0xffffffffffffffb8,uVar1,uVar2);
    _swift_release_x22();
    dVar6 = *(double *)(unaff_x20 + 0x68) * 0.3548387096774194;
    dVar3 = 0.0;
    if (dVar6 <= 0.0) goto LAB_1000331c8;
  }
  dVar4 = (double)FUN_1000331e0(dVar3);
  dVar3 = dVar6;
  if (dVar4 <= dVar6) {
    dVar3 = dVar4;
  }
  dVar3 = dVar3 / dVar6;
LAB_1000331c8:
  auVar5._8_8_ = 0;
  auVar5._0_8_ = dVar3;
  return auVar5;
}



