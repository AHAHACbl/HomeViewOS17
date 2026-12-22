
void FUN_100033718(double param_1)

{
  bool bVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  long unaff_x20;
  double dVar4;
  double dVar5;
  
  uVar2 = _swift_getKeyPath(&DAT_1000aa920);
  uVar3 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff70,uVar2,uVar3);
  _swift_release_x21();
  if (0.0 < param_1) {
    if ((*(byte *)(unaff_x20 + 99) & 1) == 0) {
      uVar2 = _swift_getKeyPath(&DAT_1000aa9e8);
      Observation::ObservationRegistrar::_withMutation
                (&stack0xffffffffffffff68,uVar2,FUN_100036ee8,&stack0xffffffffffffff70,
                 PTR___type_metadata_for____1000dad90 + 8,uVar3);
      _swift_release_x24();
    }
    else {
      *(undefined1 *)(unaff_x20 + 99) = 1;
    }
    dVar4 = (double)FUN_1000330f8();
    bVar1 = false;
  }
  else {
    dVar5 = *(double *)(unaff_x20 + 0x18);
    dVar4 = (double)FUN_1000330f8();
    if (dVar5 <= 0.0) {
      bVar1 = false;
    }
    else {
      if (*(char *)(unaff_x20 + 0x61) != '\0') {
        uVar2 = _swift_getKeyPath(&DAT_1000aab28);
        Observation::ObservationRegistrar::_withMutation
                  (&stack0xffffffffffffff68,uVar2,FUN_100036e40,&stack0xffffffffffffff70,
                   PTR___type_metadata_for____1000dad90 + 8,uVar3);
        _swift_release_x24();
      }
      bVar1 = true;
    }
  }
  if (*(double *)(unaff_x20 + 0x18) == param_1) {
    *(double *)(unaff_x20 + 0x18) = param_1;
  }
  else {
    uVar2 = _swift_getKeyPath(&DAT_1000aa920);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff68,uVar2,FUN_100036900,&stack0xffffffffffffff70,
               PTR___type_metadata_for____1000dad90 + 8,uVar3);
    _swift_release_x24();
  }
  FUN_1000351c4();
  if (bVar1) {
    uVar2 = _swift_getKeyPath(&DAT_1000aab50);
    Observation::ObservationRegistrar::_access(&stack0xffffffffffffff70,uVar2,uVar3);
    _swift_release_x21();
    if (((*(byte *)(unaff_x20 + 0x30) & 1) == 0) && (dVar4 < 0.6)) {
      FUN_1000339a4(0x3fe3333333333333,0);
    }
  }
  return;
}



