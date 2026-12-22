
/* WARNING: Removing unreachable block (ram,0x000100060dec) */
/* WARNING: Removing unreachable block (ram,0x000100060afc) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x000100060f18 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_100060a38(long param_1,undefined8 param_2)

{
  undefined8 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  long lVar5;
  Case CVar6;
  long lVar7;
  long lVar8;
  long lVar9;
  MainActor *this;
  UnownedSerialExecutor UVar10;
  ulong uVar11;
  Weight WVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long lVar16;
  long lVar17;
  long extraout_x12;
  long extraout_x12_00;
  long extraout_x12_01;
  code *pcVar18;
  long lVar19;
  long alStack_f0 [2];
  MainActor *local_e0;
  long local_d8;
  long local_d0;
  long local_c8;
  long local_c0;
  long local_b8;
  long local_b0;
  long local_a8;
  long local_a0;
  long local_98;
  long local_90;
  long local_88;
  undefined1 auStack_80 [16];
  undefined8 local_70;
  
  local_a8 = param_1;
  local_b8 = FUN_100003d18(&DAT_1000e7eb0,&DAT_1000ad1a0);
  (*(code *)PTR____chkstk_darwin_1000dbe58)
            (*(long *)(*(long *)(local_b8 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  local_c0 = (long)alStack_f0 - extraout_x8;
  local_b0 = FUN_100003d18(&DAT_1000e7eb8,&DAT_1000ad1a8);
  local_d0 = *(long *)(local_b0 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbe58)(*(undefined8 *)(local_d0 + 0x40));
  lVar16 = ((long)alStack_f0 - extraout_x8) - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  local_c8 = lVar16;
  (*(code *)PTR____chkstk_darwin_1000dbe58)();
  lVar16 = lVar16 - extraout_x12;
  local_90 = lVar16;
  lVar7 = FUN_100003d18(&DAT_1000e7ec0,&DAT_1000ad1b0);
  (*(code *)PTR____chkstk_darwin_1000dbe58)(*(undefined8 *)(*(long *)(lVar7 + -8) + 0x40));
  lVar16 = lVar16 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  local_d8 = lVar16;
  (*(code *)PTR____chkstk_darwin_1000dbe58)();
  lVar16 = lVar16 - extraout_x12_00;
  lVar8 = FUN_100003d18(&DAT_1000e7ec8,&DAT_1000ad1b8);
  (*(code *)PTR____chkstk_darwin_1000dbe58)
            (*(long *)(*(long *)(lVar8 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar19 = lVar16 - extraout_x8_02;
  lVar9 = FUN_100003d18(&DAT_1000e7ed0,&DAT_1000ad1c0);
  (*(code *)PTR____chkstk_darwin_1000dbe58)(*(undefined8 *)(*(long *)(lVar9 + -8) + 0x40));
  lVar17 = lVar19 - (extraout_x8_03 + 0xfU & 0xfffffffffffffff0);
  local_88 = lVar17;
  (*(code *)PTR____chkstk_darwin_1000dbe58)();
  lVar17 = lVar17 - extraout_x12_01;
  this = Swift::MainActor::typeMetadataAccessor();
  local_e0 = Swift::MainActor::get_shared(this,extraout_x1);
  UVar10 = Swift::Actor::get_unownedExecutor();
  uVar11 = _swift_task_isCurrentExecutor();
  if ((uVar11 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/DateTimeView.swift",0x1b,1,0x37,UVar10.unknown,extraout_x1_00);
  }
  local_98 = lVar16;
  WVar12.unknown = (undefined *)FUN_10005ffd8(lVar19);
  SwiftUI::Font::Weight::get_medium(WVar12);
  FUN_100061880();
  (extension_SwiftUI)::SwiftUI::View::_fontWeight();
  FUN_10000e934(lVar19,&DAT_1000e7ec8,&DAT_1000ad1b8);
  alStack_f0[1] = lVar8;
  if (DAT_1000e7ef0 != -1) {
    _swift_once(&DAT_1000e7ef0,FUN_10005f920);
  }
  *(undefined8 *)(lVar17 + *(int *)(lVar7 + 0x24)) = DAT_1000e7ef8;
  puVar1 = (undefined8 *)(lVar17 + *(int *)(lVar9 + 0x24));
  local_a0 = lVar17;
  lVar8 = FUN_100003d18(&DAT_1000e7f00,&DAT_1000ad1d0);
  iVar3 = *(int *)(lVar8 + 0x1c);
  uVar2 = *(undefined4 *)
           PTR___enum_case_for_SwiftUI_Text_Case_uppercase_SwiftUI_Text_Case_Type___>_SwiftUI_Text_Case_1000da840
  ;
  CVar6 = SwiftUI::Text::Case::typeMetadataAccessor();
  uVar11 = (ulong)(byte)CVar6.value;
  lVar8 = *(long *)(uVar11 - 8);
  (**(code **)(lVar8 + 0x68))((long)puVar1 + (long)iVar3,uVar2,uVar11);
  (**(code **)(lVar8 + 0x38))((long)puVar1 + (long)iVar3,0,1,uVar11);
  uVar13 = _swift_getKeyPath(&DAT_1000ad1d8);
  *puVar1 = uVar13;
  _swift_retain_x21();
  WVar12.unknown = (undefined *)FUN_100060508(lVar19);
  SwiftUI::Font::Weight::get_semibold(WVar12);
  lVar8 = local_98;
  (extension_SwiftUI)::SwiftUI::View::_fontWeight();
  FUN_10000e934(lVar19,&DAT_1000e7ec8,&DAT_1000ad1b8);
  if (DAT_1000e7f08 != -1) {
    _swift_once(&DAT_1000e7f08,FUN_10005f938);
  }
  *(undefined8 *)(lVar8 + *(int *)(lVar7 + 0x24)) = DAT_1000e7f10;
  local_70 = param_2;
  _swift_retain_x8();
  uVar13 = FUN_100003d18(&DAT_1000e7f18,&DAT_1000ad208);
  uVar14 = FUN_100062a74();
  uVar15 = FUN_100062ac8();
  lVar16 = local_90;
  (extension_SwiftUI)::SwiftUI::StaticIf::_init
            (local_90,uVar15,FUN_100062a6c,auStack_80,&DAT_1000d6cc8,uVar13,uVar14,uVar15);
  lVar17 = local_88;
  FUN_10000e830(local_a0,local_88,&DAT_1000e7ed0,&DAT_1000ad1c0);
  lVar7 = local_d8;
  FUN_10000e830(lVar8,local_d8,&DAT_1000e7ec0,&DAT_1000ad1b0);
  lVar19 = local_b0;
  lVar9 = local_c8;
  lVar8 = local_d0;
  pcVar18 = *(code **)(local_d0 + 0x10);
  (*pcVar18)(local_c8,lVar16,local_b0);
  lVar16 = local_c0;
  FUN_10000e830(lVar17,local_c0,&DAT_1000e7ed0,&DAT_1000ad1c0);
  lVar17 = local_b8;
  iVar3 = *(int *)(local_b8 + 0x30);
  FUN_10000e830(lVar7,lVar16 + iVar3,&DAT_1000e7ec0,&DAT_1000ad1b0);
  iVar4 = *(int *)(lVar17 + 0x40);
  (*pcVar18)(lVar16 + iVar4,lVar9,lVar19);
  lVar5 = local_a8;
  FUN_10000e318(lVar16,local_a8,&DAT_1000e7ed0,&DAT_1000ad1c0);
  FUN_10000e318(lVar16 + iVar3,lVar5 + *(int *)(lVar17 + 0x30),&DAT_1000e7ec0,&DAT_1000ad1b0);
  (**(code **)(lVar8 + 0x20))(lVar5 + *(int *)(lVar17 + 0x40),lVar16 + iVar4,lVar19);
  pcVar18 = *(code **)(lVar8 + 8);
  (*pcVar18)(lVar9,lVar19);
  FUN_10000e934(lVar7,&DAT_1000e7ec0,&DAT_1000ad1b0);
  FUN_10000e934(local_88,&DAT_1000e7ed0,&DAT_1000ad1c0);
  (*pcVar18)(local_90,lVar19);
  FUN_10000e934(local_98,&DAT_1000e7ec0,&DAT_1000ad1b0);
  FUN_10000e934(local_a0,&DAT_1000e7ed0,&DAT_1000ad1c0);
  _swift_release_x8(local_e0);
  return;
}



