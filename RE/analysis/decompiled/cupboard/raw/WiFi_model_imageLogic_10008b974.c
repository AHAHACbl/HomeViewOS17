
void FUN_10008b974(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  char cVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  long unaff_x20;
  
  uVar5 = _swift_getKeyPath(&DAT_1000afe08);
  uVar6 = FUN_10008d428(_TtC8CupBoard14WiFiStateModel::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa0,uVar5,uVar6);
  _swift_release_x21();
  if ((bool)*(char *)(unaff_x20 + 0x30) == (*(char *)(unaff_x20 + 0x60) != '\0')) {
    *(bool *)(unaff_x20 + 0x30) = *(char *)(unaff_x20 + 0x60) != '\0';
  }
  else {
    uVar5 = _swift_getKeyPath(&DAT_1000afe30);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff98,uVar5,FUN_100036968,&stack0xffffffffffffffa0,
               PTR___type_metadata_for____1000dad90 + 8,uVar6);
    _swift_release_x24();
  }
  uVar5 = _swift_getKeyPath(&DAT_1000afe08);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa0,uVar5,uVar6);
  _swift_release_x21();
  cVar3 = *(char *)(unaff_x20 + 0x60);
  uVar5 = 0x69666977;
  if (cVar3 != '\x01') {
    uVar5 = 0xd000000000000014;
  }
  uVar1 = 0xe400000000000000;
  if (cVar3 != '\x01') {
    uVar1 = 0x80000001000c9ef0;
  }
  uVar2 = 0xea00000000006873;
  uVar4 = 0x616c732e69666977;
  if (cVar3 != '\0') {
    uVar2 = uVar1;
    uVar4 = uVar5;
  }
  FUN_10008b530(uVar4,uVar2);
  uVar5 = _swift_getKeyPath(&DAT_1000afe08);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa0,uVar5,uVar6);
  _swift_release_x21();
  if (*(byte *)(unaff_x20 + 0x60) - 1 < 2) {
    uVar5 = *(undefined8 *)(unaff_x20 + 0x10);
    _swift_retain_x20();
  }
  else {
    uVar5 = 0;
  }
  FUN_10008b6d4(uVar5);
  uVar5 = _swift_getKeyPath(&DAT_1000afe08);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffffa0,uVar5,uVar6);
  _swift_release_x21();
  if (*(byte *)(unaff_x20 + 0x60) - 1 < 2) {
    uVar5 = *(undefined8 *)(unaff_x20 + 0x18);
    _swift_retain_x20();
  }
  else {
    uVar5 = 0;
  }
  FUN_10008b878(uVar5);
  return;
}



