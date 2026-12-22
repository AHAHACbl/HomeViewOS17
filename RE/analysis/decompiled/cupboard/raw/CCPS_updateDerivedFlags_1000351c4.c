
void FUN_1000351c4(undefined8 param_1,undefined8 param_2,ScrollPhase param_3)

{
  undefined *puVar1;
  bool bVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long unaff_x20;
  double dVar5;
  
  bVar2 = SwiftUI::ScrollPhase::___infix
                    ((ScrollPhase)*(__int8 *)(unaff_x20 + 0x70),(ScrollPhase)0x2,param_3);
  uVar3 = _swift_getKeyPath(&DAT_1000aa8f8);
  uVar4 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff80,uVar3,uVar4);
  _swift_release_x21();
  puVar1 = PTR___type_metadata_for____1000dad90;
  if (bVar2 != (bool)*(char *)(unaff_x20 + 0x71)) {
    uVar3 = _swift_getKeyPath(&DAT_1000aa8f8);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff78,uVar3,FUN_1000357c0,&stack0xffffffffffffff80,puVar1 + 8,
               uVar4);
    _swift_release_x24();
  }
  uVar3 = _swift_getKeyPath(&DAT_1000aa920);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff80,uVar3,uVar4);
  _swift_release_x24();
  dVar5 = *(double *)(unaff_x20 + 0x18);
  uVar3 = _swift_getKeyPath(&DAT_1000aa948);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff80,uVar3,uVar4);
  _swift_release_x24();
  if (0.0 < dVar5 != (bool)*(char *)(unaff_x20 + 0x72)) {
    uVar3 = _swift_getKeyPath(&DAT_1000aa948);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff78,uVar3,FUN_1000357b0,&stack0xffffffffffffff80,puVar1 + 8,
               uVar4);
    _swift_release_x24();
  }
  uVar3 = _swift_getKeyPath(&DAT_1000aa970);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff80,uVar3,uVar4);
  _swift_release_x23();
  if ((bVar2 || 0.0 < dVar5) != (bool)*(char *)(unaff_x20 + 0x73)) {
    uVar3 = _swift_getKeyPath(&DAT_1000aa970);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff78,uVar3,FUN_1000357a0,&stack0xffffffffffffff80,puVar1 + 8,
               uVar4);
    _swift_release_x23();
  }
  return;
}



