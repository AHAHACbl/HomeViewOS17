
undefined1  [16] FUN_1000331e0(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  long unaff_x20;
  double dVar4;
  undefined1 auVar5 [16];
  double dVar6;
  
  uVar1 = _swift_getKeyPath(&DAT_1000aa920);
  uVar2 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa8,uVar1,uVar2);
  _swift_release_x22();
  dVar6 = 0.0;
  uVar1 = 0;
  if (0.0 < *(double *)(unaff_x20 + 0x18)) {
    uVar3 = _swift_getKeyPath(&DAT_1000aa920);
    Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa8,uVar3,uVar2);
    _swift_release_x22();
    dVar4 = *(double *)(unaff_x20 + 0x18) / 35.0 + -0.1;
    if (0.0 < dVar4) {
      uVar1 = _swift_getKeyPath(&DAT_1000aaba0);
      Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa8,uVar1,uVar2);
      _swift_release_x22();
      if (*(double *)(unaff_x20 + 0x68) <= 0.0) {
        dVar6 = 70.0;
      }
      else {
        uVar1 = _swift_getKeyPath(&DAT_1000aaba0);
        Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa8,uVar1,uVar2);
        _swift_release_x22();
        dVar6 = *(double *)(unaff_x20 + 0x68) * 0.3548387096774194;
      }
      dVar6 = ((1.0 - 1.0 / (dVar4 * 0.55 + 1.0)) * dVar6) / 0.3548387096774194;
      uVar1 = 0;
    }
  }
  auVar5._8_8_ = uVar1;
  auVar5._0_8_ = dVar6;
  return auVar5;
}



