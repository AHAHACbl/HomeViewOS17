
/* WARNING: Removing unreachable block (ram,0x00010005b168) */

void FUN_10005b0a8(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  long *plVar2;
  undefined4 uVar3;
  int iVar4;
  RoundedCornerStyle RVar5;
  long lVar6;
  long lVar7;
  RoundedRectangle RVar8;
  undefined8 uVar10;
  undefined8 uVar11;
  long extraout_x8;
  long extraout_x8_00;
  long lVar12;
  code *pcVar13;
  long local_b0 [5];
  undefined8 local_88;
  long local_80;
  undefined *puStack_78;
  undefined8 local_70;
  undefined8 uStack_68;
  ulong uVar9;
  
  local_88 = param_1;
  lVar6 = FUN_100003d18(&DAT_1000e7af0,&DAT_1000acde8);
  (*(code *)PTR____chkstk_darwin_1000dbdb8)
            (*(long *)(*(long *)(lVar6 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar12 = (long)local_b0 - extraout_x8;
  local_b0[3] = FUN_100003d18(&DAT_1000e7af8,&DAT_1000acdf0);
  local_b0[4] = *(long *)(local_b0[3] + -8);
  (*(code *)PTR____chkstk_darwin_1000dbdb8)
            (*(long *)(local_b0[4] + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar7 = _swift_allocObject(&DAT_1000d69a8,0x19,7);
  *(undefined8 *)(lVar7 + 0x10) = param_2;
  *(char *)(lVar7 + 0x18) = (char)param_3;
  FUN_10003d980(param_2,param_3);
  NowPlaying::ControlCenterMediaPlatter::init();
  lVar7 = FUN_100003d18(&DAT_1000e7b00,&DAT_1000acdf8);
  puVar1 = (undefined8 *)(lVar12 + *(int *)(lVar7 + 0x24));
  RVar8 = SwiftUI::RoundedRectangle::typeMetadataAccessor();
  iVar4 = *(int *)(RVar8.unknown + 0x14);
  uVar3 = *(undefined4 *)
           PTR___enum_case_for_SwiftUI_RoundedCornerStyle_continuous_SwiftUI_RoundedCornerStyle_Type___>_SwiftUI_RoundedCornerStyle_1000da670
  ;
  RVar5 = SwiftUI::RoundedCornerStyle::typeMetadataAccessor();
  uVar9 = (ulong)(byte)RVar5.value;
  pcVar13 = *(code **)(*(long *)(uVar9 - 8) + 0x68);
  (*pcVar13)((long)puVar1 + (long)iVar4,uVar3,uVar9);
  local_b0[1] = 0x4041000000000000;
  local_b0[0] = 0x4041000000000000;
  puVar1[1] = 0x4041000000000000;
  *puVar1 = 0x4041000000000000;
  lVar7 = FUN_100003d18(&DAT_1000e5390,&DAT_1000a8df0);
  *(undefined2 *)((long)puVar1 + (long)*(int *)(lVar7 + 0x24)) = 0x100;
  plVar2 = (long *)(lVar12 + *(int *)(lVar6 + 0x24));
  (*pcVar13)((long)plVar2 + (long)*(int *)(RVar8.unknown + 0x14),uVar3,uVar9);
  plVar2[1] = local_b0[1];
  *plVar2 = local_b0[0];
  lVar7 = FUN_100003d18(&DAT_1000e7208,&DAT_1000ac1e0);
  *(undefined1 *)((long)plVar2 + (long)*(int *)(lVar7 + 0x24)) = 1;
  puVar1 = (undefined8 *)((long)plVar2 + (long)*(int *)(lVar7 + 0x28));
  uVar10 = _swift_getKeyPath(&DAT_1000ace00);
  *puVar1 = uVar10;
  *(undefined1 *)(puVar1 + 1) = 0;
  puVar1 = (undefined8 *)((long)plVar2 + (long)*(int *)(lVar7 + 0x2c));
  uVar10 = _swift_getKeyPath(&DAT_1000ace30);
  *puVar1 = uVar10;
  *(undefined1 *)(puVar1 + 1) = 0;
  puVar1 = (undefined8 *)((long)plVar2 + (long)*(int *)(lVar7 + 0x30));
  uVar10 = _swift_getKeyPath(&DAT_1000ace58);
  *puVar1 = uVar10;
  *(undefined1 *)(puVar1 + 1) = 0;
  local_80 = CONCAT62(local_80._2_6_,0x101);
  uVar10 = FUN_10005b570();
  uVar11 = FUN_10001f1ac();
  (extension_SwiftUI)::SwiftUI::View::_toggleStyle
            (lVar12 - extraout_x8_00,&local_80,lVar6,&DAT_1000d4840,uVar10,uVar11);
  FUN_10005b738(lVar12);
  puStack_78 = &DAT_1000d4840;
  local_80 = lVar6;
  local_70 = uVar10;
  uStack_68 = uVar11;
  uVar10 = _swift_getOpaqueTypeConformance2
                     (&local_80,
                      PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_toggleStyle<A_where_A1:_SwiftUI_ToggleStyle>(A1)__>_some>>_1000da8a0
                      ,1);
  uVar11 = FUN_10005b798();
  lVar6 = local_b0[3];
  (extension_SwiftUI)::SwiftUI::View::_labelStyle
            (local_88,uVar11,local_b0[3],&DAT_1000d4fc8,uVar10,uVar11);
  (**(code **)(local_b0[4] + 8))(lVar12 - extraout_x8_00,lVar6);
  return;
}



