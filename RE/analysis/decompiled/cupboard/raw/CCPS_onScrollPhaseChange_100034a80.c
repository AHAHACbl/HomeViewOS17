
void FUN_100034a80(char param_1)

{
  undefined8 uVar1;
  undefined8 uVar2;
  bool extraout_w1;
  long unaff_x20;
  double dVar3;
  
  FUN_1000351c4();
  if (param_1 == '\x02') {
    if (*(byte *)(unaff_x20 + 0x70) != 2) {
      dVar3 = *(double *)(unaff_x20 + 0x28);
      if (0.0 < dVar3) {
        if (*(char *)(unaff_x20 + 0x61) != '\x01') {
          uVar1 = _swift_getKeyPath(&DAT_1000aab28);
          uVar2 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
          Observation::ObservationRegistrar::_withMutation
                    (&stack0xffffffffffffff98,uVar1,FUN_100036e40,&stack0xffffffffffffffa0,
                     PTR___type_metadata_for____1000dad90 + 8,uVar2);
          _swift_release_x22();
          dVar3 = *(double *)(unaff_x20 + 0x28);
        }
        FUN_100034210(dVar3);
        goto LAB_100034be8;
      }
      goto LAB_100034b54;
    }
  }
  else {
LAB_100034b54:
    if (*(byte *)(unaff_x20 + 0x70) - 3 < 2) goto LAB_100034be8;
  }
  uVar1 = _swift_getKeyPath(&DAT_1000aaa38);
  uVar2 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa0,uVar1,uVar2);
  _swift_release_x22();
  if (*(char *)(unaff_x20 + 0x60) == '\x01') {
    SwiftUI::Transaction::set_disablesAnimations((Transaction *)0x1,extraout_w1);
    SwiftUI::_withTransaction((Transaction_conflict)0x0);
    _swift_release_x20();
  }
LAB_100034be8:
  uVar1 = _swift_getKeyPath(&DAT_1000aa8f8);
  uVar2 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa0,uVar1,uVar2);
  _swift_release_x23();
  if ((*(byte *)(unaff_x20 + 0x71) & 1) == 0) {
    uVar1 = _swift_getKeyPath(&DAT_1000aa998);
    Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa0,uVar1,uVar2);
    _swift_release_x23();
    if (0.0 < *(double *)(unaff_x20 + 0x20)) {
      uVar1 = _swift_getKeyPath(&DAT_1000aa998);
      Observation::ObservationRegistrar::_withMutation
                (&stack0xffffffffffffff98,uVar1,FUN_100036e58,&stack0xffffffffffffffa0,
                 PTR___type_metadata_for____1000dad90 + 8,uVar2);
      _swift_release_x23();
    }
  }
  return;
}



