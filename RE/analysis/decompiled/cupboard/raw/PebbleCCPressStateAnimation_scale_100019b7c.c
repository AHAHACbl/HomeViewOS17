
void FUN_100019b7c(long param_1,undefined1 param_2 [16],undefined8 param_3,undefined8 param_4,
                  ulong param_5,undefined1 *param_6)

{
  undefined8 *puVar1;
  undefined1 uVar2;
  int iVar3;
  bool bVar4;
  long lVar5;
  Alignment AVar6;
  long lVar7;
  Animation AVar8;
  UnitPoint UVar9;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  undefined1 *puVar10;
  undefined8 extraout_d0;
  undefined8 uVar11;
  
  lVar5 = FUN_100003d18(&DAT_1000e4b68,&DAT_1000a8248);
  AVar6.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000db500)
                 (*(long *)(*(long *)(lVar5 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar10 = &stack0xffffffffffffffa0 + -extraout_x8;
  AVar6 = SwiftUI::Alignment::get_center(AVar6);
  lVar7 = FUN_100003d18(&DAT_1000e4b70,&DAT_1000a8250);
  puVar1 = (undefined8 *)(puVar10 + *(int *)(lVar7 + 0x24));
  *puVar1 = AVar6.unknown;
  puVar1[1] = extraout_x1;
  lVar7 = FUN_100003d18(&DAT_1000e4b78,&DAT_1000a8258);
  AVar6.unknown =
       (undefined *)
       FUN_100019d88((undefined1 *)((long)puVar1 + (long)*(int *)(lVar7 + 0x2c)),param_6,param_5);
  AVar6 = SwiftUI::Alignment::get_center(AVar6);
  lVar7 = FUN_100003d18(&DAT_1000e4b80,&DAT_1000a8260);
  puVar1 = (undefined8 *)((long)puVar1 + (long)*(int *)(lVar7 + 0x24));
  *puVar1 = AVar6.unknown;
  puVar1[1] = extraout_x1_00;
  lVar7 = FUN_100003d18(&DAT_1000e4b50,&DAT_1000a8238);
  AVar8.unknown = (undefined *)(**(code **)(*(long *)(lVar7 + -8) + 0x10))(puVar10,param_4,lVar7);
  AVar8 = SwiftUI::Animation::get_default(AVar8);
  uVar2 = *param_6;
  UVar9.unknown = (undefined *)FUN_100003d18(&DAT_1000e4b88,&DAT_1000a8268);
  iVar3 = *(int *)(UVar9.unknown + 0x24);
  *(undefined **)(puVar10 + iVar3) = AVar8.unknown;
  *(undefined1 *)((long)(puVar10 + iVar3) + 8) = uVar2;
  SwiftUI::UnitPoint::get_center(UVar9);
  bVar4 = (param_5 & 1) == 0;
  uVar11 = 0x3ff07ae147ae147b;
  if (bVar4) {
    uVar11 = 0x3ff0000000000000;
  }
  puVar1 = (undefined8 *)(puVar10 + *(int *)(lVar5 + 0x24));
  *puVar1 = uVar11;
  puVar1[1] = uVar11;
  puVar1[2] = extraout_d0;
  puVar1[3] = param_3;
  lVar5 = 200;
  if (bVar4) {
    lVar5 = 0xd0;
  }
  uVar11 = *(undefined8 *)(param_6 + lVar5);
  FUN_10000e318(puVar10,param_1,&DAT_1000e4b68,&DAT_1000a8248);
  lVar5 = FUN_100003d18(&DAT_1000e4b90,&DAT_1000a8270);
  puVar1 = (undefined8 *)(param_1 + *(int *)(lVar5 + 0x24));
  *puVar1 = uVar11;
  *(char *)(puVar1 + 1) = (char)param_5;
  _swift_retain_x21();
  return;
}



