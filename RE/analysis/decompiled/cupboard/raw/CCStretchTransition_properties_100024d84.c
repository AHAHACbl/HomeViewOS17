
void FUN_100024d84(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                  char param_5)

{
  undefined8 *puVar1;
  code *pcVar2;
  MainActor *pMVar3;
  UnownedSerialExecutor UVar4;
  ulong uVar5;
  long lVar6;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  ulong unaff_x30;
  undefined8 uVar7;
  undefined8 uVar8;
  
  pMVar3 = Swift::MainActor::typeMetadataAccessor();
  pMVar3 = Swift::MainActor::get_shared(pMVar3,extraout_x1);
  UVar4 = Swift::Actor::get_unownedExecutor();
  uVar5 = _swift_task_isCurrentExecutor();
  if ((uVar5 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/CCStretchTransition.swift",0x22,1,0x18,UVar4.unknown,extraout_x1_00);
  }
  uVar7 = 0x3feccccccccccccd;
  if (param_5 != '\0') {
    uVar7 = 0x3ff0000000000000;
  }
  uVar8 = 0x3ff03d70a3d70a3d;
  if (param_5 != '\0') {
    uVar8 = 0x3ff0000000000000;
  }
  lVar6 = FUN_100003d18(&DAT_1000e54c8,&DAT_1000a9048);
  puVar1 = (undefined8 *)(param_1 + *(int *)(lVar6 + 0x24));
  *puVar1 = uVar7;
  puVar1[1] = uVar8;
  puVar1[2] = param_2;
  puVar1[3] = param_3;
  lVar6 = FUN_100003d18(&DAT_1000e54e8,&DAT_1000a9050);
  (**(code **)(*(long *)(lVar6 + -8) + 0x10))(param_1,param_4,lVar6);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x100024ecc);
    (*pcVar2)();
  }
  _swift_release(pMVar3);
  return;
}



