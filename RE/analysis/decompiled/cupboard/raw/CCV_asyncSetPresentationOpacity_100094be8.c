
void FUN_100094be8(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  MainActor *pMVar2;
  UnownedSerialExecutor UVar3;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long unaff_x22;
  ulong unaff_x30;
  
  *(undefined8 *)(unaff_x22 + 0x38) = param_3;
  pMVar2 = Swift::MainActor::typeMetadataAccessor();
  pMVar2 = Swift::MainActor::get_shared(pMVar2,extraout_x1);
  *(MainActor **)(unaff_x22 + 0x40) = pMVar2;
  UVar3 = Swift::Actor::get_unownedExecutor();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100094c7c);
    (*pcVar1)();
  }
  _swift_task_switch(FUN_100094c80,UVar3.unknown,extraout_x1_00);
  return;
}



