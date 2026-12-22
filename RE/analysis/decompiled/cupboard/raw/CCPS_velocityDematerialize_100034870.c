
void FUN_100034870(double param_1)

{
  undefined *puVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  long unaff_x20;
  undefined1 auStack_60 [16];
  
  puVar1 = PTR___type_metadata_for____1000dad90;
  if (param_1 <= -100.0) {
    if ((*(byte *)(unaff_x20 + 0x62) & 1) == 0) {
      uVar2 = _swift_getKeyPath(&DAT_1000aa9c0);
      uVar3 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
      Observation::ObservationRegistrar::_withMutation
                (&stack0xffffffffffffff98,uVar2,FUN_100035838,auStack_60,puVar1 + 8,uVar3);
      _swift_release_x19();
    }
    else {
      *(undefined1 *)(unaff_x20 + 0x62) = 1;
    }
    if (*(char *)(unaff_x20 + 99) == '\x01') {
      uVar2 = _swift_getKeyPath(&DAT_1000aa9e8);
      uVar3 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
      Observation::ObservationRegistrar::_withMutation
                (&stack0xffffffffffffff98,uVar2,FUN_100035874,auStack_60,puVar1 + 8,uVar3);
      _swift_release_x19();
    }
    else {
      *(undefined1 *)(unaff_x20 + 99) = 0;
    }
  }
  return;
}



