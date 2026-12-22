
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x0001000935e4 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_1000932e0(long param_1)

{
  undefined8 *puVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  MainActor *this;
  UnownedSerialExecutor UVar7;
  ulong uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  long extraout_x8_00;
  undefined8 *puVar12;
  long extraout_x8_01;
  long extraout_x8_02;
  long lVar13;
  long lVar14;
  long lVar15;
  long extraout_x12;
  long extraout_x12_00;
  long extraout_x12_01;
  long lVar16;
  undefined8 *local_150 [2];
  long local_140 [2];
  MainActor *local_130;
  long local_128 [19];
  undefined8 local_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined1 local_70;
  
  local_128[2] = param_1;
  lVar5 = FUN_100003d18(&DAT_1000ea058,&DAT_1000b0598);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)
            (*(long *)(*(long *)(lVar5 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar16 = (long)local_150 - extraout_x8;
  local_140[1] = FUN_1000395c4(0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(*(long *)(local_140[1] + -8) + 0x40));
  lVar13 = lVar16 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  local_128[1] = lVar13;
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  puVar12 = (undefined8 *)(lVar13 - extraout_x12);
  local_150[0] = puVar12;
  lVar13 = FUN_10005baec(0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(*(long *)(lVar13 + -8) + 0x40));
  lVar14 = (long)puVar12 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  local_128[0] = lVar14;
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  lVar14 = lVar14 - extraout_x12_00;
  lVar6 = FUN_100088aa0(0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(*(long *)(lVar6 + -8) + 0x40));
  lVar15 = lVar14 - (extraout_x8_02 + 0xfU & 0xfffffffffffffff0);
  local_140[0] = lVar15;
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  puVar12 = (undefined8 *)(lVar15 - extraout_x12_01);
  this = Swift::MainActor::typeMetadataAccessor();
  local_130 = Swift::MainActor::get_shared(this,extraout_x1);
  UVar7 = Swift::Actor::get_unownedExecutor();
  uVar8 = _swift_task_isCurrentExecutor();
  if ((uVar8 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0x86,UVar7.unknown,extraout_x1_00);
  }
  uVar9 = FUN_1000043e0();
  *puVar12 = uVar9;
  puVar12[1] = 0;
  puVar1 = (undefined8 *)((long)puVar12 + (long)*(int *)(lVar6 + 0x14));
  uVar9 = _swift_getKeyPath(&DAT_1000b05a0);
  *puVar1 = uVar9;
  uVar9 = FUN_100003d18(&DAT_1000e7098,&DAT_1000b05d0);
  _swift_storeEnumTagMultiPayload(puVar1,uVar9,0);
  FUN_1000042ec();
  uVar10 = FUN_10005f55c(0);
  local_150[1] = puVar12;
  uVar11 = FUN_100096a18(&DAT_1000e7dd0,FUN_10005f55c,&TargetProtocolConformanceDescriptor_1000ad03c
                        );
  (extension_SwiftUI)::SwiftUI::Bindable::_init(lVar14,uVar11,uVar10,uVar11);
  puVar1 = (undefined8 *)(lVar14 + *(int *)(lVar13 + 0x14));
  local_128[3] = _swift_getKeyPath(&DAT_1000b0390);
  FUN_100008c24(local_128 + 3);
  puVar1[0x11] = uStack_88;
  puVar1[0x10] = local_90;
  puVar1[0x13] = uStack_78;
  puVar1[0x12] = uStack_80;
  *(undefined1 *)(puVar1 + 0x14) = local_70;
  puVar1[9] = local_128[0xc];
  puVar1[8] = local_128[0xb];
  lVar6 = local_128[3];
  puVar1[0xb] = local_128[0xe];
  puVar1[10] = local_128[0xd];
  puVar1[0xd] = local_128[0x10];
  puVar1[0xc] = local_128[0xf];
  puVar1[0xf] = local_128[0x12];
  puVar1[0xe] = local_128[0x11];
  puVar1[1] = local_128[4];
  *puVar1 = lVar6;
  puVar1[3] = local_128[6];
  puVar1[2] = local_128[5];
  puVar1[5] = local_128[8];
  puVar1[4] = local_128[7];
  puVar1[7] = local_128[10];
  puVar1[6] = local_128[9];
  puVar1 = (undefined8 *)(lVar14 + *(int *)(lVar13 + 0x18));
  uVar10 = _swift_getKeyPath(&DAT_1000b05a0);
  *puVar1 = uVar10;
  _swift_storeEnumTagMultiPayload(puVar1,uVar9,0);
  uVar9 = FUN_100004524();
  uVar10 = _swift_getKeyPath(&DAT_1000b0550);
  puVar1 = local_150[0];
  *local_150[0] = uVar10;
  uVar10 = FUN_100003d18(&DAT_1000e66d8,&DAT_1000ad5d0);
  _swift_storeEnumTagMultiPayload(puVar1,uVar10,0);
  lVar13 = local_140[0];
  *(undefined8 *)((long)puVar1 + (long)*(int *)(local_140[1] + 0x14)) = uVar9;
  FUN_100096a88(puVar12,local_140[0],FUN_100088aa0);
  lVar6 = local_128[0];
  FUN_100096a88(lVar14,local_128[0],FUN_10005baec);
  lVar15 = local_128[1];
  FUN_100096a88(puVar1,local_128[1],FUN_1000395c4);
  FUN_100096a88(lVar13,lVar16,FUN_100088aa0);
  iVar2 = *(int *)(lVar5 + 0x30);
  FUN_100096a88(lVar6,lVar16 + iVar2,FUN_10005baec);
  iVar3 = *(int *)(lVar5 + 0x50);
  FUN_100096a88(lVar15,lVar16 + iVar3,FUN_1000395c4);
  lVar4 = local_128[2];
  FUN_100096ae8(lVar16,local_128[2],FUN_100088aa0);
  FUN_100096ae8(lVar16 + iVar2,lVar4 + *(int *)(lVar5 + 0x30),FUN_10005baec);
  FUN_100096ae8(lVar16 + iVar3,lVar4 + *(int *)(lVar5 + 0x50),FUN_1000395c4);
  FUN_100096b48(lVar15,FUN_1000395c4);
  FUN_100096b48(lVar6,FUN_10005baec);
  FUN_100096b48(lVar13,FUN_100088aa0);
  FUN_100096b48(puVar1,FUN_1000395c4);
  FUN_100096b48(lVar14,FUN_10005baec);
  FUN_100096b48(local_150[1],FUN_100088aa0);
  _swift_release_x8(local_130);
  return;
}



