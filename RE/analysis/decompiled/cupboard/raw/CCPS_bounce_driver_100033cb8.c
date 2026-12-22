
void FUN_100033cb8(double param_1,double param_2,long param_3)

{
  undefined *puVar1;
  MainActor *this;
  UnownedSerialExecutor UVar2;
  ulong uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  undefined1 auStack_80 [16];
  long local_70;
  double local_68;
  long local_48;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar2 = Swift::Actor::get_unownedExecutor();
  uVar3 = _swift_task_isCurrentExecutor();
  if ((uVar3 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/CCPresentationState.swift",0x22,1,0xd6,UVar2.unknown,extraout_x1_00);
  }
  puVar1 = PTR___type_metadata_for____1000dad90;
  if (*(char *)(param_3 + 0x61) != '\0') {
    uVar4 = _swift_getKeyPath(&DAT_1000aab28);
    local_68 = (double)((ulong)local_68 & 0xffffffffffffff00);
    local_70 = param_3;
    local_48 = param_3;
    uVar5 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
    Observation::ObservationRegistrar::_withMutation
              (&local_48,uVar4,FUN_1000368f0,auStack_80,puVar1 + 8,uVar5);
    _swift_release_x24();
  }
  if (*(double *)(param_3 + 0x38) == param_1) {
    *(double *)(param_3 + 0x38) = param_1;
  }
  else {
    uVar4 = _swift_getKeyPath(&DAT_1000aaad8);
    local_70 = param_3;
    local_68 = param_1;
    local_48 = param_3;
    uVar5 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
    Observation::ObservationRegistrar::_withMutation
              (&local_48,uVar4,FUN_100036e10,auStack_80,puVar1 + 8,uVar5);
    _swift_release_x24();
  }
  if (*(double *)(param_3 + 0x40) == param_2) {
    *(double *)(param_3 + 0x40) = param_2;
    _swift_release_x22();
  }
  else {
    uVar4 = _swift_getKeyPath(&DAT_1000aab00);
    local_70 = param_3;
    local_68 = param_2;
    local_48 = param_3;
    uVar5 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
    Observation::ObservationRegistrar::_withMutation
              (&local_48,uVar4,FUN_100036e28,auStack_80,puVar1 + 8,uVar5);
    _swift_release_x22();
    _swift_release_x24();
  }
  return;
}



