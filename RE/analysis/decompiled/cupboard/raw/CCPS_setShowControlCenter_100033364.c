
void FUN_100033364(byte param_1)

{
  byte bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  bool extraout_w1;
  long unaff_x20;
  
  uVar4 = _swift_getKeyPath(&DAT_1000aab78);
  uVar5 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff70,uVar4,uVar5);
  _swift_release_x21();
  bVar1 = *(byte *)(unaff_x20 + 0x10);
  if ((param_1 & 1) == bVar1) {
    *(byte *)(unaff_x20 + 0x10) = param_1 & 1;
    puVar3 = PTR___type_metadata_for____1000dad90;
  }
  else {
    uVar4 = _swift_getKeyPath(&DAT_1000aab78);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff98,uVar4,FUN_100036994,&stack0xffffffffffffff70,
               PTR___type_metadata_for____1000dad90 + 8,uVar5);
    _swift_release_x25();
    puVar3 = PTR___type_metadata_for____1000dad90;
  }
  PTR___type_metadata_for____1000dad90 = puVar3;
  if ((param_1 & 1) == 0) {
    if (bVar1 != 0) {
      if ((*(byte *)(unaff_x20 + 0x30) & 1) == 0) {
        uVar4 = _swift_getKeyPath(&DAT_1000aab50);
        Observation::ObservationRegistrar::_withMutation
                  (&stack0xffffffffffffff98,uVar4,FUN_100036968,&stack0xffffffffffffff70,puVar3 + 8,
                   uVar5);
        _swift_release_x24();
        bVar1 = *(byte *)(unaff_x20 + 0x62);
      }
      else {
        *(undefined1 *)(unaff_x20 + 0x30) = 1;
        bVar1 = *(byte *)(unaff_x20 + 0x62);
      }
      if ((bVar1 & 1) == 0) {
        uVar4 = _swift_getKeyPath(&DAT_1000aa9c0);
        Observation::ObservationRegistrar::_withMutation
                  (&stack0xffffffffffffff98,uVar4,FUN_100036f00,&stack0xffffffffffffff70,puVar3 + 8,
                   uVar5);
        _swift_release_x24();
      }
      else {
        *(undefined1 *)(unaff_x20 + 0x62) = 1;
      }
      if (*(char *)(unaff_x20 + 99) == '\x01') {
        uVar4 = _swift_getKeyPath(&DAT_1000aa9e8);
        Observation::ObservationRegistrar::_withMutation
                  (&stack0xffffffffffffff98,uVar4,FUN_100036ee8,&stack0xffffffffffffff70,puVar3 + 8,
                   uVar5);
        _swift_release_x24();
      }
      else {
        *(undefined1 *)(unaff_x20 + 99) = 0;
      }
      return;
    }
    return;
  }
  if (*(char *)(unaff_x20 + 0x30) == '\x01') {
    uVar4 = _swift_getKeyPath(&DAT_1000aab50);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff98,uVar4,FUN_100036f18,&stack0xffffffffffffff70,
               PTR___type_metadata_for____1000dad90 + 8,uVar5);
    _swift_release_x24();
  }
  else {
    *(undefined1 *)(unaff_x20 + 0x30) = 0;
  }
  *(undefined8 *)(unaff_x20 + 0x28) = 0;
  if (*(double *)(unaff_x20 + 0x20) == 0.0) {
    *(undefined8 *)(unaff_x20 + 0x20) = 0;
  }
  else {
    uVar4 = _swift_getKeyPath(&DAT_1000aa998);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff98,uVar4,FUN_100036e58,&stack0xffffffffffffff70,
               PTR___type_metadata_for____1000dad90 + 8,uVar5);
    _swift_release_x24();
  }
  uVar2 = *(undefined1 *)(unaff_x20 + 0x70);
  *(undefined1 *)(unaff_x20 + 0x70) = 0;
  FUN_100034a80(uVar2);
  uVar4 = _swift_getKeyPath(&DAT_1000aaa38);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff70,uVar4,uVar5);
  _swift_release_x24();
  if (*(char *)(unaff_x20 + 0x60) == '\x01') {
    SwiftUI::Transaction::set_disablesAnimations((Transaction *)0x1,extraout_w1);
    SwiftUI::_withTransaction((Transaction_conflict)0x0);
    _swift_release_x20();
    return;
  }
  return;
}



