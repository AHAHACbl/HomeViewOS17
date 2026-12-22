
void FUN_10004ad14(void)

{
  code *pcVar1;
  MainActor *pMVar2;
  UnownedSerialExecutor UVar3;
  ulong uVar4;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  ulong unaff_x30;
  
  pMVar2 = Swift::MainActor::typeMetadataAccessor();
  pMVar2 = Swift::MainActor::get_shared(pMVar2,extraout_x1);
  UVar3 = Swift::Actor::get_unownedExecutor();
  uVar4 = _swift_task_isCurrentExecutor();
  if ((uVar4 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/IntercomControl.swift",0x1e,1,0xc,UVar3.unknown,extraout_x1_00);
  }
  FUN_1000313b4(0xd000000000000012,0x80000001000c9390);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10004adc0);
    (*pcVar1)();
  }
  _swift_release(pMVar2);
  return;
}



