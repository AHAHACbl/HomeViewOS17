
void FUN_100034778(double param_1)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long unaff_x20;
  double dVar3;
  
  uVar1 = _swift_getKeyPath(&DAT_1000aa9c0);
  uVar2 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffb8,uVar1,uVar2);
  _swift_release_x22();
  if (*(char *)(unaff_x20 + 0x62) == '\x01') {
    uVar1 = _swift_getKeyPath(&DAT_1000aa9e8);
    Observation::ObservationRegistrar::_access(&stack0xffffffffffffffb8,uVar1,uVar2);
    _swift_release_x22();
    if ((*(byte *)(unaff_x20 + 99) & 1) == 0) {
      dVar3 = 1.0;
      if (ABS(param_1) / 3000.0 <= 1.0) {
        dVar3 = ABS(param_1) / 3000.0;
      }
      FUN_1000339a4(dVar3 * 0.19999999999999996 + 0.4,0x4020000000000000);
    }
  }
  return;
}



