
void FUN_100094e70(undefined8 param_1,undefined8 *param_2,long param_3)

{
  code *pcVar1;
  MainActor *this;
  UnownedSerialExecutor UVar2;
  ulong uVar3;
  undefined8 uVar4;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  ulong unaff_x30;
  undefined8 uVar5;
  
  uVar5 = *param_2;
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar2 = Swift::Actor::get_unownedExecutor();
  uVar3 = _swift_task_isCurrentExecutor();
  if ((uVar3 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0xd7,UVar2.unknown,extraout_x1_00);
  }
  uVar4 = FUN_10009e618(*(undefined8 *)(param_3 + 0xb0),*(undefined1 *)(param_3 + 0xb8));
  FUN_1000349b4(uVar5);
  _swift_release_x19();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100094f38);
    (*pcVar1)();
  }
  _swift_release(uVar4);
  return;
}



