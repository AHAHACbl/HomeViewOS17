
void FUN_100091b54(void *param_1,long param_2)

{
  undefined8 *puVar1;
  MainActor *this;
  UnownedSerialExecutor UVar2;
  ulong uVar3;
  VerticalAlignment VVar4;
  long lVar5;
  State SVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 uVar10;
  undefined1 auStack_ab0 [392];
  long local_928 [47];
  undefined8 local_7b0;
  undefined1 local_7a8;
  undefined8 local_7a0;
  undefined8 local_798;
  undefined8 local_628;
  undefined1 local_620;
  undefined *local_618;
  undefined8 local_610;
  undefined1 local_608;
  undefined1 auStack_600 [352];
  undefined1 auStack_4a0 [8];
  undefined8 local_498;
  undefined1 auStack_400 [376];
  undefined1 auStack_288 [376];
  undefined8 local_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 local_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  undefined8 local_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 local_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 local_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined1 local_70;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar2 = Swift::Actor::get_unownedExecutor();
  uVar3 = _swift_task_isCurrentExecutor();
  if ((uVar3 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0x5f,UVar2.unknown,extraout_x1_00);
  }
  uStack_98 = *(undefined8 *)(param_2 + 0x80);
  uStack_a0 = *(undefined8 *)(param_2 + 0x78);
  uStack_88 = *(undefined8 *)(param_2 + 0x90);
  local_90 = *(undefined8 *)(param_2 + 0x88);
  uStack_78 = *(undefined8 *)(param_2 + 0xa0);
  uStack_80 = *(undefined8 *)(param_2 + 0x98);
  local_70 = *(undefined1 *)(param_2 + 0xa8);
  uStack_d8 = *(undefined8 *)(param_2 + 0x40);
  uStack_e0 = *(undefined8 *)(param_2 + 0x38);
  uStack_c8 = *(undefined8 *)(param_2 + 0x50);
  local_d0 = *(undefined8 *)(param_2 + 0x48);
  uStack_b8 = *(undefined8 *)(param_2 + 0x60);
  uStack_c0 = *(undefined8 *)(param_2 + 0x58);
  uStack_a8 = *(undefined8 *)(param_2 + 0x70);
  local_b0 = *(undefined8 *)(param_2 + 0x68);
  uStack_108 = *(undefined8 *)(param_2 + 0x10);
  local_110 = *(undefined8 *)(param_2 + 8);
  uStack_f8 = *(undefined8 *)(param_2 + 0x20);
  uStack_100 = *(undefined8 *)(param_2 + 0x18);
  uStack_e8 = *(undefined8 *)(param_2 + 0x30);
  local_f0 = *(undefined8 *)(param_2 + 0x28);
  FUN_10009d7ec(auStack_4a0);
  VVar4.unknown = (undefined *)FUN_10000dbcc(auStack_4a0);
  local_618 = (undefined *)SwiftUI::VerticalAlignment::get_center(VVar4);
  local_610 = local_498;
  local_608 = 0;
  FUN_100091dec(auStack_600,param_2);
  _memcpy(auStack_400,&local_618,0x178);
  _memcpy(auStack_288,&local_618,0x178);
  FUN_10000e830(auStack_400,&local_7a0,&DAT_1000e9fe0,&DAT_1000b0418);
  FUN_10000e934(auStack_288,&DAT_1000e9fe0,&DAT_1000b0418);
  lVar5 = FUN_10008e5d4(0);
  puVar1 = (undefined8 *)(param_2 + *(int *)(lVar5 + 0x28));
  local_7a0 = *puVar1;
  local_798 = puVar1[1];
  SVar6.generation = FUN_100003d18(&DAT_1000e9f08,&DAT_1000b0250);
  SwiftUI::State::get_wrappedValue(SVar6);
  if (*(long *)(local_928[0] + 0x10) == 0) {
    uVar10 = 0;
  }
  else {
    uVar10 = *(undefined8 *)(local_928[0] + 0x20);
  }
  _swift_bridgeObjectRelease();
  _memcpy(local_928,&local_618,0x178);
  local_7b0 = 5;
  local_7a8 = 0;
  uVar7 = _swift_getKeyPath(&DAT_1000b02f0);
  uVar8 = _swift_getKeyPath(&DAT_1000b0320);
  uVar9 = _swift_getKeyPath(&DAT_1000b0420);
  _memcpy(param_1,local_928,0x181);
  *(undefined8 *)((long)param_1 + 0x188) = uVar7;
  *(undefined1 *)((long)param_1 + 400) = 0;
  *(undefined8 *)((long)param_1 + 0x198) = uVar8;
  *(undefined1 *)((long)param_1 + 0x1a0) = 0;
  *(undefined8 *)((long)param_1 + 0x1a8) = uVar9;
  *(undefined1 *)((long)param_1 + 0x1b0) = 0;
  *(undefined8 *)((long)param_1 + 0x1b8) = uVar10;
  _memcpy(&local_7a0,&local_618,0x178);
  local_628 = 5;
  local_620 = 0;
  FUN_10000e830(local_928,auStack_ab0,&DAT_1000e9fe8,&DAT_1000b0448);
  FUN_10000e934(&local_7a0,&DAT_1000e9fe8,&DAT_1000b0448);
  _swift_release_x19();
  return;
}



