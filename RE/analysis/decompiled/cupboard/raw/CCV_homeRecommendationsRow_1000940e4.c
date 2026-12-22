
void FUN_1000940e4(long param_1,long param_2)

{
  undefined8 *puVar1;
  long lVar2;
  long lVar3;
  MainActor *this;
  UnownedSerialExecutor UVar4;
  ulong uVar5;
  undefined8 uVar6;
  long lVar7;
  State SVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  undefined8 *puVar12;
  long local_130 [21];
  undefined8 local_88;
  undefined8 uStack_80;
  undefined1 local_78;
  
  lVar3 = FUN_100003d18(&DAT_1000ea010,&DAT_1000b04c0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)
            (*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar7 = -extraout_x8;
  puVar12 = (undefined8 *)((long)local_130 + lVar7);
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar4 = Swift::Actor::get_unownedExecutor();
  uVar5 = _swift_task_isCurrentExecutor();
  if ((uVar5 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0xa6,UVar4.unknown,extraout_x1_00);
  }
  uVar6 = FUN_1000044b0();
  *puVar12 = uVar6;
  local_130[3] = _swift_getKeyPath(&DAT_1000b0390);
  FUN_100008c24(local_130 + 3);
  lVar2 = local_130[3];
  *(long *)((long)local_130 + lVar7 + 0x80) = local_130[0x12];
  *(long *)((long)local_130 + lVar7 + 0x78) = local_130[0x11];
  *(long *)((long)local_130 + lVar7 + 0x90) = local_130[0x14];
  *(long *)((long)local_130 + lVar7 + 0x88) = local_130[0x13];
  *(undefined8 *)((long)local_130 + lVar7 + 0xa0) = uStack_80;
  *(undefined8 *)((long)local_130 + lVar7 + 0x98) = local_88;
  *(long *)((long)local_130 + lVar7 + 0x40) = local_130[10];
  *(long *)((long)local_130 + lVar7 + 0x38) = local_130[9];
  *(long *)((long)local_130 + lVar7 + 0x50) = local_130[0xc];
  *(long *)((long)local_130 + lVar7 + 0x48) = local_130[0xb];
  *(long *)((long)local_130 + lVar7 + 0x60) = local_130[0xe];
  *(long *)((long)local_130 + lVar7 + 0x58) = local_130[0xd];
  *(long *)((long)local_130 + lVar7 + 0x70) = local_130[0x10];
  *(long *)((long)local_130 + lVar7 + 0x68) = local_130[0xf];
  *(long *)((long)local_130 + lVar7 + 0x10) = local_130[4];
  *(long *)((long)local_130 + lVar7 + 8) = lVar2;
  *(long *)((long)local_130 + lVar7 + 0x20) = local_130[6];
  *(long *)((long)local_130 + lVar7 + 0x18) = local_130[5];
  *(undefined1 *)((long)&local_88 + lVar7) = local_78;
  *(long *)((long)local_130 + lVar7 + 0x30) = local_130[8];
  *(long *)((long)local_130 + lVar7 + 0x28) = local_130[7];
  lVar7 = FUN_1000492c8(0);
  puVar1 = (undefined8 *)((long)puVar12 + (long)*(int *)(lVar7 + 0x18));
  uVar6 = _swift_getKeyPath(&DAT_1000b04c8);
  *puVar1 = uVar6;
  uVar6 = FUN_100003d18(&DAT_1000e71d0,&DAT_1000ac1c0);
  _swift_storeEnumTagMultiPayload(puVar1,uVar6,0);
  puVar1 = (undefined8 *)((long)puVar12 + (long)*(int *)(lVar3 + 0x24));
  *puVar1 = 5;
  *(undefined1 *)(puVar1 + 1) = 0;
  lVar7 = FUN_10008e5d4(0);
  puVar1 = (undefined8 *)(param_2 + *(int *)(lVar7 + 0x28));
  local_130[1] = *puVar1;
  local_130[2] = puVar1[1];
  SVar8.generation = FUN_100003d18(&DAT_1000e9f08,&DAT_1000b0250);
  SwiftUI::State::get_wrappedValue(SVar8);
  uVar6 = 0;
  if (4 < *(ulong *)(local_130[0] + 0x10)) {
    uVar6 = *(undefined8 *)(local_130[0] + 0x40);
  }
  _swift_bridgeObjectRelease();
  uVar9 = _swift_getKeyPath(&DAT_1000b02f0);
  uVar10 = _swift_getKeyPath(&DAT_1000b0320);
  uVar11 = _swift_getKeyPath(&DAT_1000b0420);
  FUN_10000e318(puVar12,param_1,&DAT_1000ea010,&DAT_1000b04c0);
  _swift_release_x22();
  lVar7 = FUN_100003d18(&DAT_1000ea018,&DAT_1000b0500);
  puVar12 = (undefined8 *)(param_1 + *(int *)(lVar7 + 0x24));
  *puVar12 = uVar9;
  *(undefined1 *)(puVar12 + 1) = 0;
  puVar12[2] = uVar10;
  *(undefined1 *)(puVar12 + 3) = 0;
  puVar12[4] = uVar11;
  *(undefined1 *)(puVar12 + 5) = 0;
  puVar12[6] = uVar6;
  return;
}



