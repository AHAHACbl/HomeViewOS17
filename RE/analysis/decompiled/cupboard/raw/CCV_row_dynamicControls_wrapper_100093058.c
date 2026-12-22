
void FUN_100093058(long param_1,long param_2)

{
  undefined8 *puVar1;
  long lVar2;
  MainActor *this;
  UnownedSerialExecutor UVar3;
  ulong uVar4;
  VerticalAlignment VVar5;
  long lVar6;
  State SVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  undefined8 *puVar11;
  undefined8 uVar12;
  long alStack_1e0 [2];
  undefined8 local_1d0;
  undefined8 uStack_1c8;
  undefined1 auStack_1c0 [8];
  undefined8 local_1b8;
  undefined8 local_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 local_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 local_e0;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 local_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined1 local_80;
  
  lVar2 = FUN_100003d18(&DAT_1000ea040,&DAT_1000b0580);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)
            (*(long *)(*(long *)(lVar2 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar6 = -extraout_x8;
  puVar11 = (undefined8 *)((long)alStack_1e0 + lVar6);
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar3 = Swift::Actor::get_unownedExecutor();
  uVar4 = _swift_task_isCurrentExecutor();
  if ((uVar4 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0x85,UVar3.unknown,extraout_x1_00);
  }
  uStack_a8 = *(undefined8 *)(param_2 + 0x80);
  uStack_b0 = *(undefined8 *)(param_2 + 0x78);
  uStack_98 = *(undefined8 *)(param_2 + 0x90);
  local_a0 = *(undefined8 *)(param_2 + 0x88);
  uStack_88 = *(undefined8 *)(param_2 + 0xa0);
  uStack_90 = *(undefined8 *)(param_2 + 0x98);
  local_80 = *(undefined1 *)(param_2 + 0xa8);
  uStack_e8 = *(undefined8 *)(param_2 + 0x40);
  uStack_f0 = *(undefined8 *)(param_2 + 0x38);
  uStack_d8 = *(undefined8 *)(param_2 + 0x50);
  local_e0 = *(undefined8 *)(param_2 + 0x48);
  uStack_c8 = *(undefined8 *)(param_2 + 0x60);
  uStack_d0 = *(undefined8 *)(param_2 + 0x58);
  uStack_b8 = *(undefined8 *)(param_2 + 0x70);
  local_c0 = *(undefined8 *)(param_2 + 0x68);
  uStack_118 = *(undefined8 *)(param_2 + 0x10);
  local_120 = *(undefined8 *)(param_2 + 8);
  uStack_108 = *(undefined8 *)(param_2 + 0x20);
  uStack_110 = *(undefined8 *)(param_2 + 0x18);
  uStack_f8 = *(undefined8 *)(param_2 + 0x30);
  local_100 = *(undefined8 *)(param_2 + 0x28);
  FUN_10009d7ec(auStack_1c0);
  VVar5.unknown = (undefined *)FUN_10000dbcc(auStack_1c0);
  VVar5 = SwiftUI::VerticalAlignment::get_center(VVar5);
  *puVar11 = VVar5.unknown;
  *(undefined8 *)((long)alStack_1e0 + lVar6 + 8) = local_1b8;
  *(undefined1 *)((long)&local_1d0 + lVar6) = 0;
  lVar6 = FUN_100003d18(&DAT_1000ea048,&DAT_1000b0588);
  FUN_1000932e0((long)puVar11 + (long)*(int *)(lVar6 + 0x2c),param_2);
  puVar1 = (undefined8 *)((long)puVar11 + (long)*(int *)(lVar2 + 0x24));
  *puVar1 = 5;
  *(undefined1 *)(puVar1 + 1) = 0;
  lVar6 = FUN_10008e5d4(0);
  puVar1 = (undefined8 *)(param_2 + *(int *)(lVar6 + 0x28));
  local_1d0 = *puVar1;
  uStack_1c8 = puVar1[1];
  SVar7.generation = FUN_100003d18(&DAT_1000e9f08,&DAT_1000b0250);
  SwiftUI::State::get_wrappedValue(SVar7);
  uVar12 = 0;
  if (2 < *(ulong *)(alStack_1e0[1] + 0x10)) {
    uVar12 = *(undefined8 *)(alStack_1e0[1] + 0x30);
  }
  _swift_bridgeObjectRelease();
  uVar8 = _swift_getKeyPath(&DAT_1000b02f0);
  uVar9 = _swift_getKeyPath(&DAT_1000b0320);
  uVar10 = _swift_getKeyPath(&DAT_1000b0420);
  FUN_10000e318(puVar11,param_1,&DAT_1000ea040,&DAT_1000b0580);
  _swift_release_x23();
  lVar6 = FUN_100003d18(&DAT_1000ea050,&DAT_1000b0590);
  puVar11 = (undefined8 *)(param_1 + *(int *)(lVar6 + 0x24));
  *puVar11 = uVar8;
  *(undefined1 *)(puVar11 + 1) = 0;
  puVar11[2] = uVar9;
  *(undefined1 *)(puVar11 + 3) = 0;
  puVar11[4] = uVar10;
  *(undefined1 *)(puVar11 + 5) = 0;
  puVar11[6] = uVar12;
  return;
}



