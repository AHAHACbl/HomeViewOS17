
void FUN_100094f3c(double *param_1,long param_2)

{
  code *pcVar1;
  MainActor *this;
  UnownedSerialExecutor UVar2;
  ulong uVar3;
  long lVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  ulong unaff_x30;
  double dVar7;
  long local_68;
  undefined1 auStack_60 [16];
  long local_50;
  double local_48;
  
  dVar7 = *param_1;
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar2 = Swift::Actor::get_unownedExecutor();
  uVar3 = _swift_task_isCurrentExecutor();
  if ((uVar3 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0xdc,UVar2.unknown,extraout_x1_00);
  }
  lVar4 = FUN_10009e618(*(undefined8 *)(param_2 + 0xb0),*(undefined1 *)(param_2 + 0xb8));
  if (*(double *)(lVar4 + 0x68) == dVar7) {
    *(double *)(lVar4 + 0x68) = dVar7;
    _swift_release_x19();
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100095008);
      (*pcVar1)();
    }
    _swift_release(lVar4);
    return;
  }
  uVar5 = _swift_getKeyPath(&DAT_1000b0268);
  local_68 = lVar4;
  local_50 = lVar4;
  local_48 = dVar7;
  uVar6 = FUN_100096a18(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                        FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_withMutation
            (&local_68,uVar5,FUN_100096460,auStack_60,PTR___type_metadata_for____1000dad90 + 8,uVar6
            );
  _swift_release_x19();
  _swift_release(lVar4);
  _swift_release_x22();
  return;
}



