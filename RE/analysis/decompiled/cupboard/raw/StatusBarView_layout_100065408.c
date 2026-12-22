
/* WARNING: Type propagation algorithm not settling */

void FUN_100065408(long param_1,undefined8 *param_2)

{
  undefined8 *puVar1;
  undefined1 uVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  MainActor *this;
  UnownedSerialExecutor UVar7;
  ulong uVar8;
  undefined8 uVar9;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x12;
  long extraout_x12_00;
  long lVar10;
  undefined8 *puVar11;
  long lVar12;
  undefined8 *puVar13;
  MainActor *apMStack_150 [4];
  long local_130;
  undefined8 auStack_128 [3];
  undefined8 local_110 [18];
  undefined8 local_80;
  undefined8 uStack_78;
  undefined1 local_70;
  
  apMStack_150[2] = (MainActor *)param_2;
  local_130 = param_1;
  lVar4 = FUN_100003d18(&DAT_1000e8210,&DAT_1000ad8b0);
  (*(code *)PTR____chkstk_darwin_1000dbeb8)
            (*(long *)(*(long *)(lVar4 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar10 = (long)apMStack_150 - extraout_x8;
  lVar5 = FUN_100063854(0);
  (*(code *)PTR____chkstk_darwin_1000dbeb8)(*(undefined8 *)(*(long *)(lVar5 + -8) + 0x40));
  lVar12 = lVar10 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_1000dbeb8)();
  puVar11 = (undefined8 *)(lVar12 - extraout_x12);
  lVar6 = FUN_10005fb9c(0);
  (*(code *)PTR____chkstk_darwin_1000dbeb8)(*(undefined8 *)(*(long *)(lVar6 + -8) + 0x40));
  puVar13 = (undefined8 *)((long)puVar11 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0));
  (*(code *)PTR____chkstk_darwin_1000dbeb8)();
  lVar6 = (long)puVar13 - extraout_x12_00;
  this = Swift::MainActor::typeMetadataAccessor();
  apMStack_150[3] = Swift::MainActor::get_shared(this,extraout_x1);
  UVar7 = Swift::Actor::get_unownedExecutor();
  uVar8 = _swift_task_isCurrentExecutor();
  if ((uVar8 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/StatusBarView.swift",0x1c,1,0x11,UVar7.unknown,extraout_x1_00);
  }
  local_110[0] = _swift_getKeyPath(&DAT_1000ad8b8);
  FUN_100008c24(local_110);
  puVar13[0x11] = local_110[0x11];
  puVar13[0x10] = local_110[0x10];
  puVar13[0x13] = uStack_78;
  puVar13[0x12] = local_80;
  *(undefined1 *)(puVar13 + 0x14) = local_70;
  puVar13[9] = local_110[9];
  puVar13[8] = local_110[8];
  uVar9 = local_110[0];
  puVar13[0xb] = local_110[0xb];
  puVar13[10] = local_110[10];
  puVar13[0xd] = local_110[0xd];
  puVar13[0xc] = local_110[0xc];
  puVar13[0xf] = local_110[0xf];
  puVar13[0xe] = local_110[0xe];
  puVar13[1] = local_110[1];
  *puVar13 = uVar9;
  puVar13[3] = local_110[3];
  puVar13[2] = local_110[2];
  puVar13[5] = local_110[5];
  puVar13[4] = local_110[4];
  puVar13[7] = local_110[7];
  puVar13[6] = local_110[6];
  uVar9 = _swift_getKeyPath(&DAT_1000ad8e0);
  puVar13[0x15] = uVar9;
  *(undefined1 *)(puVar13 + 0x16) = 0;
  _swift_beginAccess(puVar13,auStack_128,0x21,0);
  SwiftUI::LazyState::_init();
  _swift_endAccess(auStack_128);
  FUN_100065b64(puVar13,lVar6,FUN_10005fb9c);
  *puVar11 = *(undefined8 *)apMStack_150[2];
  puVar1 = (undefined8 *)((long)puVar11 + (long)*(int *)(lVar5 + 0x14));
  uVar9 = _swift_getKeyPath(&DAT_1000ad910);
  *puVar1 = uVar9;
  uVar9 = FUN_100003d18(&DAT_1000e66d8,&DAT_1000ad5d0);
  _swift_storeEnumTagMultiPayload(puVar1,uVar9,0);
  puVar1 = (undefined8 *)((long)puVar11 + (long)*(int *)(lVar5 + 0x18));
  uVar9 = _swift_getKeyPath(&DAT_1000ad938);
  *puVar1 = uVar9;
  *(undefined1 *)(puVar1 + 1) = 0;
  puVar1 = (undefined8 *)((long)puVar11 + (long)*(int *)(lVar5 + 0x1c));
  uVar9 = _swift_getKeyPath(&DAT_1000ad960);
  *puVar1 = uVar9;
  *(undefined1 *)(puVar1 + 1) = 0;
  puVar1 = (undefined8 *)((long)puVar11 + (long)*(int *)(lVar5 + 0x20));
  uVar9 = _swift_getKeyPath(&DAT_1000ad988);
  *puVar1 = uVar9;
  *(undefined1 *)(puVar1 + 1) = 0;
  _swift_retain_x20();
  SwiftUI::LazyState::_init();
  FUN_100065b04(lVar6,puVar13,FUN_10005fb9c);
  FUN_100065b04(puVar11,lVar12,FUN_100063854);
  FUN_100065b04(puVar13,lVar10,FUN_10005fb9c);
  puVar1 = (undefined8 *)(lVar10 + *(int *)(lVar4 + 0x30));
  *puVar1 = 0;
  *(undefined1 *)(puVar1 + 1) = 1;
  iVar3 = *(int *)(lVar4 + 0x40);
  FUN_100065b04(lVar12,lVar10 + iVar3,FUN_100063854);
  lVar5 = local_130;
  apMStack_150[1] = (MainActor *)puVar11;
  uVar9 = *puVar1;
  uVar2 = *(undefined1 *)(puVar1 + 1);
  apMStack_150[2] = (MainActor *)lVar6;
  FUN_100065b64(lVar10,local_130,FUN_10005fb9c);
  puVar11 = (undefined8 *)(lVar5 + *(int *)(lVar4 + 0x30));
  *puVar11 = uVar9;
  *(undefined1 *)(puVar11 + 1) = uVar2;
  FUN_100065b64(lVar10 + iVar3,lVar5 + *(int *)(lVar4 + 0x40),FUN_100063854);
  FUN_100065bc4(lVar12,FUN_100063854);
  FUN_100065bc4(puVar13,FUN_10005fb9c);
  FUN_100065bc4(apMStack_150[1],FUN_100063854);
  FUN_100065bc4(apMStack_150[2],FUN_10005fb9c);
  _swift_release_x8(apMStack_150[3]);
  return;
}



