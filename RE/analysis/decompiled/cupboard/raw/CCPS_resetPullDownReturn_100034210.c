
void FUN_100034210(undefined8 param_1,bool param_2)

{
  undefined *puVar1;
  Transaction_conflict TVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long unaff_x20;
  undefined1 auStack_80 [16];
  
  SwiftUI::Transaction::set_disablesAnimations((Transaction *)0x1,param_2);
  puVar1 = PTR___type_metadata_for____1000dad90;
  TVar2.unknown = (undefined *)SwiftUI::_withTransaction((Transaction_conflict)0x0);
  SwiftUI::Transaction::barrier(TVar2);
  if (*(double *)(unaff_x20 + 0x58) == 0.0) {
    *(undefined8 *)(unaff_x20 + 0x58) = 0;
  }
  else {
    uVar3 = _swift_getKeyPath(&DAT_1000aaa10);
    uVar4 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
    Observation::ObservationRegistrar::_withMutation
              (&stack0xffffffffffffff70,uVar3,FUN_1000358d0,auStack_80,puVar1 + 8,uVar4);
    _swift_release_x23();
  }
  _swift_release_x19();
  return;
}



