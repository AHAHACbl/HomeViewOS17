
/* WARNING: Removing unreachable block (ram,0x000100061438) */

void FUN_1000613ec(undefined8 param_1,long param_2)

{
  undefined8 *puVar1;
  int iVar2;
  long lVar3;
  HorizontalAlignment HVar4;
  long lVar5;
  undefined8 uVar6;
  Locale LVar7;
  long lVar8;
  long extraout_x8;
  ulong uVar9;
  ulong uVar10;
  long lVar11;
  undefined8 *puVar12;
  
  lVar8 = *(long *)(param_2 + -8);
  lVar11 = *(long *)(lVar8 + 0x40);
  (*(code *)PTR____chkstk_darwin_1000dbe58)();
  lVar3 = FUN_100003d18(&DAT_1000e7e90,&DAT_1000ad148);
  HVar4.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000dbe58)
                 (*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar12 = (undefined8 *)
            (&stack0xffffffffffffffa0 + -(lVar11 + 0xfU & 0xfffffffffffffff0) + -extraout_x8);
  HVar4 = SwiftUI::HorizontalAlignment::get_leading(HVar4);
  *puVar12 = HVar4.unknown;
  puVar12[1] = 0x4000000000000000;
  *(undefined1 *)(puVar12 + 2) = 0;
  lVar5 = FUN_100003d18(&DAT_1000e7e98,&DAT_1000ad150);
  FUN_100060a38((undefined1 *)((long)puVar12 + (long)*(int *)(lVar5 + 0x2c)));
  uVar6 = _swift_getKeyPath(&DAT_1000ad158);
  lVar5 = FUN_100003d18(&DAT_1000e7ea0,&DAT_1000ad188);
  iVar2 = *(int *)(lVar5 + 0x24);
  LVar7.unknown = (undefined *)FUN_100003d18(&DAT_1000e7ea8,&DAT_1000ad190);
  Foundation::Locale::get_autoupdatingCurrent(LVar7);
  *(undefined8 *)((long)puVar12 + (long)iVar2) = uVar6;
  FUN_10006160c();
  uVar9 = (ulong)*(byte *)(lVar8 + 0x50);
  uVar10 = uVar9 + 0x10 & (uVar9 ^ 0xffffffffffffffff);
  lVar5 = _swift_allocObject(&DAT_1000d6c00,uVar10 + lVar11,uVar9 | 7);
  FUN_1000617c4(&stack0xffffffffffffffa0 + -(lVar11 + 0xfU & 0xfffffffffffffff0),lVar5 + uVar10);
  puVar1 = (undefined8 *)((long)puVar12 + (long)*(int *)(lVar3 + 0x24));
  *puVar1 = FUN_100061820;
  puVar1[1] = lVar5;
  FUN_10000e318(puVar12,param_1,&DAT_1000e7e90,&DAT_1000ad148);
  return;
}



