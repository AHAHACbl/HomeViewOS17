
void FUN_1000349b4(double param_1,undefined8 param_2,undefined8 param_3,ScrollPhase param_4)

{
  bool bVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  long unaff_x20;
  undefined1 auStack_60 [16];
  
  *(double *)(unaff_x20 + 0x28) = param_1;
  bVar1 = SwiftUI::ScrollPhase::___infix
                    ((ScrollPhase)*(__int8 *)(unaff_x20 + 0x70),(ScrollPhase)0x2,param_4);
  if (bVar1) {
    if (*(double *)(unaff_x20 + 0x20) == param_1) {
      *(double *)(unaff_x20 + 0x20) = param_1;
    }
    else {
      uVar2 = _swift_getKeyPath(&DAT_1000aa998);
      uVar3 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
      Observation::ObservationRegistrar::_withMutation
                (&stack0xffffffffffffff98,uVar2,FUN_1000357fc,auStack_60,
                 PTR___type_metadata_for____1000dad90 + 8,uVar3);
      _swift_release_x19();
    }
  }
  return;
}



