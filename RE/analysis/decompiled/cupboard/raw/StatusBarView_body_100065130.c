
/* WARNING: Removing unreachable block (ram,0x000100065268) */
/* WARNING: Removing unreachable block (ram,0x000100065190) */

void FUN_100065130(undefined8 param_1)

{
  long lVar1;
  long lVar2;
  VerticalAlignment VVar3;
  long lVar4;
  AccessibilityChildBehavior AVar5;
  undefined8 uVar6;
  long extraout_x8;
  long extraout_x8_00;
  long lVar7;
  long extraout_x8_01;
  long unaff_x20;
  undefined8 *puVar8;
  AccessibilityChildBehavior children;
  String SVar9;
  long alStack_1e0 [2];
  undefined *apuStack_1d0 [2];
  long local_1c0;
  undefined8 uStack_1b8;
  undefined8 local_1b0;
  undefined8 uStack_1a8;
  undefined8 uStack_1a0;
  undefined8 uStack_198;
  undefined8 local_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined8 local_170;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined8 local_150;
  undefined8 uStack_148;
  undefined8 uStack_140;
  undefined8 uStack_138;
  undefined8 local_130;
  undefined8 uStack_128;
  undefined8 uStack_120;
  undefined8 uStack_118;
  undefined1 local_110;
  undefined8 local_108 [21];
  
  apuStack_1d0[1] = (undefined *)param_1;
  apuStack_1d0[0] = (undefined *)SwiftUI::AccessibilityChildBehavior::typeMetadataAccessor();
  alStack_1e0[1] = *(long *)(apuStack_1d0[0] + -8);
  (*(code *)PTR____chkstk_darwin_1000dbeb8)(*(undefined8 *)(alStack_1e0[1] + 0x40));
  children.unknown = (undefined *)((long)alStack_1e0 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  lVar1 = FUN_100003d18(&DAT_1000e81d8,&DAT_1000ad890);
  (*(code *)PTR____chkstk_darwin_1000dbeb8)
            (*(long *)(*(long *)(lVar1 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar8 = (undefined8 *)(children.unknown + -extraout_x8_00);
  lVar2 = FUN_100003d18(&DAT_1000e81e0,&DAT_1000ad898);
  lVar7 = *(long *)(lVar2 + -8);
  VVar3.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000dbeb8)(*(long *)(lVar7 + 0x40) + 0xfU & 0xfffffffffffffff0);
  VVar3 = SwiftUI::VerticalAlignment::get_center(VVar3);
  uStack_138 = *(undefined8 *)(unaff_x20 + 0x80);
  uStack_140 = *(undefined8 *)(unaff_x20 + 0x78);
  uStack_128 = *(undefined8 *)(unaff_x20 + 0x90);
  local_130 = *(undefined8 *)(unaff_x20 + 0x88);
  uStack_118 = *(undefined8 *)(unaff_x20 + 0xa0);
  uStack_120 = *(undefined8 *)(unaff_x20 + 0x98);
  local_110 = *(undefined1 *)(unaff_x20 + 0xa8);
  uStack_178 = *(undefined8 *)(unaff_x20 + 0x40);
  uStack_180 = *(undefined8 *)(unaff_x20 + 0x38);
  uStack_168 = *(undefined8 *)(unaff_x20 + 0x50);
  local_170 = *(undefined8 *)(unaff_x20 + 0x48);
  uStack_158 = *(undefined8 *)(unaff_x20 + 0x60);
  uStack_160 = *(undefined8 *)(unaff_x20 + 0x58);
  uStack_148 = *(undefined8 *)(unaff_x20 + 0x70);
  local_150 = *(undefined8 *)(unaff_x20 + 0x68);
  uStack_1a8 = *(undefined8 *)(unaff_x20 + 0x10);
  local_1b0 = *(undefined8 *)(unaff_x20 + 8);
  uStack_198 = *(undefined8 *)(unaff_x20 + 0x20);
  uStack_1a0 = *(undefined8 *)(unaff_x20 + 0x18);
  uStack_188 = *(undefined8 *)(unaff_x20 + 0x30);
  local_190 = *(undefined8 *)(unaff_x20 + 0x28);
  FUN_10009d7ec(local_108);
  FUN_10000dbcc(local_108);
  *puVar8 = VVar3.unknown;
  puVar8[1] = local_108[0];
  *(undefined1 *)(puVar8 + 2) = 0;
  lVar4 = FUN_100003d18(&DAT_1000e81e8,&DAT_1000ad8a0);
  AVar5.unknown = (undefined *)FUN_100065408((long)puVar8 + (long)*(int *)(lVar4 + 0x2c));
  SwiftUI::AccessibilityChildBehavior::get_contain(AVar5);
  uVar6 = FUN_100065914();
  (extension_SwiftUI)::SwiftUI::View::_accessibilityElement(children);
  (**(code **)(alStack_1e0[1] + 8))(children.unknown,apuStack_1d0[0]);
  FUN_100065a58(puVar8);
  local_1c0 = lVar1;
  uStack_1b8 = uVar6;
  _swift_getOpaqueTypeConformance2
            (&local_1c0,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_accessibilityElement(children:_SwiftUI_AccessibilityChildBehavior)__>_some>>_1000da8f0
             ,1);
  SVar9.bridgeObject = (void *)0x80000001000c99e0;
  SVar9.str = (char *)0xd000000000000013;
  (extension_SwiftUI)::SwiftUI::View::accessibilityIdentifier(SVar9);
  (**(code **)(lVar7 + 8))((long)puVar8 - extraout_x8_01,lVar2);
  return;
}



