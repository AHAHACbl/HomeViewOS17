
/* WARNING: Removing unreachable block (ram,0x0001000219fc) */
/* WARNING: Removing unreachable block (ram,0x000100021710) */
/* WARNING: Removing unreachable block (ram,0x0001000218c0) */
/* WARNING: Removing unreachable block (ram,0x000100021a8c) */
/* WARNING: Removing unreachable block (ram,0x00010002168c) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x000100022340 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_100021630(undefined8 param_1)

{
  undefined8 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  undefined *puVar5;
  long lVar6;
  long lVar7;
  AccessibilityChildBehavior children;
  RoundedCornerStyle RVar8;
  long lVar9;
  Alignment AVar10;
  long lVar11;
  RoundedRectangle RVar12;
  ContentShapeKinds CVar13;
  LazyState LVar14;
  GestureMask GVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  MainActor *this;
  UnownedSerialExecutor UVar18;
  ulong uVar19;
  SliderStyleConfiguration SVar20;
  Label LVar21;
  Set SVar22;
  long lVar23;
  AccessibilityChildBehavior AVar24;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  MainActor *extraout_x1_01;
  undefined8 extraout_x1_02;
  long extraout_x8;
  undefined *puVar25;
  long lVar26;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long extraout_x8_04;
  long extraout_x8_05;
  long extraout_x8_06;
  long lVar27;
  long extraout_x8_07;
  long extraout_x8_08;
  long extraout_x12;
  undefined8 *puVar28;
  code *pcVar29;
  undefined8 unaff_x20;
  ulong uVar30;
  ulong uVar31;
  undefined8 *puVar32;
  undefined8 auStack_200 [2];
  MainActor *apMStack_1f0 [3];
  ulong local_1d8;
  long local_1d0;
  undefined *local_1c8;
  code *local_1c0;
  undefined4 local_1b4;
  ulong local_1b0;
  long local_1a8;
  long local_1a0;
  long local_198;
  long local_190;
  long local_188;
  undefined *local_180;
  long local_178;
  long local_170;
  long local_168;
  long local_160;
  long local_158;
  long local_150;
  long local_148;
  long local_140;
  long local_138;
  long local_130;
  long local_128;
  long local_120;
  AccessibilityChildBehavior local_118;
  long local_110;
  undefined *puStack_108;
  undefined8 local_100;
  long local_f8;
  undefined8 local_e8;
  undefined1 local_e0;
  double local_d8;
  long local_d0;
  undefined *local_c8;
  undefined8 local_c0;
  undefined *puStack_b8;
  double local_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  undefined8 uStack_80;
  
  local_100 = param_1;
  puStack_108 = (undefined *)SwiftUI::AccessibilityChildBehavior::typeMetadataAccessor();
  local_110 = *(long *)(puStack_108 + -8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(undefined8 *)(local_110 + 0x40));
  puVar25 = (undefined *)((long)apMStack_1f0 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  local_118.unknown = puVar25;
  local_1b0 = FUN_100020f2c(0);
  local_130 = *(long *)(local_1b0 + -8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)();
  lVar26 = (long)puVar25 - (extraout_x12 + 0xfU & 0xfffffffffffffff0);
  local_128 = lVar26;
  local_120 = extraout_x12;
  local_180 = (undefined *)SwiftUI::Capsule::typeMetadataAccessor();
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(undefined8 *)(*(long *)(local_180 + -8) + 0x40));
  lVar26 = lVar26 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  local_188 = lVar26;
  local_1a0 = FUN_100003d18(&DAT_1000e5320,&DAT_1000a8da0);
  (*(code *)PTR____chkstk_darwin_1000db6d0)
            (*(long *)(*(long *)(local_1a0 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar26 = lVar26 - extraout_x8_01;
  local_1a8 = lVar26;
  local_190 = FUN_100003d18(&DAT_1000e5328,&DAT_1000a8da8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)
            (*(long *)(*(long *)(local_190 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar26 = lVar26 - extraout_x8_02;
  local_198 = lVar26;
  local_f8 = FUN_100003d18(&DAT_1000e5330,&DAT_1000a8db0);
  local_1c8 = *(undefined **)(local_f8 + -8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)
            (*(long *)((long)local_1c8 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar26 = lVar26 - extraout_x8_03;
  lVar9 = FUN_100003d18(&DAT_1000e5338,&DAT_1000a8db8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)
            (*(long *)(*(long *)(lVar9 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar32 = (undefined8 *)(lVar26 - extraout_x8_04);
  local_170 = FUN_100003d18(&DAT_1000e5340,&DAT_1000a8dc0);
  (*(code *)PTR____chkstk_darwin_1000db6d0)
            (*(long *)(*(long *)(local_170 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  local_1d0 = (long)puVar32 - extraout_x8_05;
  local_150 = FUN_100003d18(&DAT_1000e5348,&DAT_1000a8dc8);
  local_160 = *(long *)(local_150 + -8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(long *)(local_160 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar27 = ((long)puVar32 - extraout_x8_05) - extraout_x8_06;
  local_178 = lVar27;
  local_140 = FUN_100003d18(&DAT_1000e5350,&DAT_1000a8dd0);
  local_158 = *(long *)(local_140 + -8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(long *)(local_158 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar27 = lVar27 - extraout_x8_07;
  local_168 = lVar27;
  local_138 = FUN_100003d18(&DAT_1000e5358,&DAT_1000a8dd8);
  AVar10.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000db6d0)
                 (*(long *)(*(long *)(local_138 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar27 = lVar27 - extraout_x8_08;
  local_148 = lVar27;
  AVar10 = SwiftUI::Alignment::get_bottom(AVar10);
  *puVar32 = AVar10.unknown;
  puVar32[1] = extraout_x1;
  lVar11 = FUN_100003d18(&DAT_1000e5360,&DAT_1000a8de0);
  FUN_1000223a4((long)puVar32 + (long)*(int *)(lVar11 + 0x2c));
  if (DAT_1000e5368 != -1) {
    _swift_once(&DAT_1000e5368,FUN_1000215e0);
  }
  uVar16 = DAT_1000e5380;
  lVar11 = FUN_100003d18(&DAT_1000e5388,&DAT_1000a8de8);
  puVar1 = (undefined8 *)((long)puVar32 + (long)*(int *)(lVar11 + 0x24));
  RVar12 = SwiftUI::RoundedRectangle::typeMetadataAccessor();
  iVar4 = *(int *)(RVar12.unknown + 0x14);
  uVar3 = *(undefined4 *)
           PTR___enum_case_for_SwiftUI_RoundedCornerStyle_continuous_SwiftUI_RoundedCornerStyle_Type___>_SwiftUI_RoundedCornerStyle_1000da670
  ;
  RVar8 = SwiftUI::RoundedCornerStyle::typeMetadataAccessor();
  uVar30 = (ulong)(byte)RVar8.value;
  puVar28 = (undefined8 *)(*(long *)(uVar30 - 8) + 0x68);
  pcVar29 = (code *)*puVar28;
  local_1d8 = (ulong)puVar28 & 0xffffffffffff | 0xb2e4000000000000;
  (*pcVar29)((long)puVar1 + (long)iVar4,uVar3,uVar30);
  *puVar1 = uVar16;
  puVar1[1] = uVar16;
  lVar11 = FUN_100003d18(&DAT_1000e5390,&DAT_1000a8df0);
  *(undefined2 *)((long)puVar1 + (long)*(int *)(lVar11 + 0x24)) = 0x100;
  puVar1 = (undefined8 *)((long)puVar32 + (long)*(int *)(lVar9 + 0x24));
  CVar13.unknown = (undefined *)FUN_100003d18(&DAT_1000e4680,&DAT_1000a76c0);
  SwiftUI::ContentShapeKinds::get_interaction(CVar13);
  local_1c0 = pcVar29;
  local_1b4 = uVar3;
  (*pcVar29)((long)puVar1 + (long)*(int *)(RVar12.unknown + 0x14),uVar3,uVar30);
  *puVar1 = uVar16;
  puVar1[1] = uVar16;
  *(undefined1 *)((long)puVar1 + (long)*(int *)(CVar13.unknown + 0x24)) = 0;
  uVar31 = local_1b0;
  LVar14.unknown = (undefined *)FUN_100003d18(&DAT_1000e4578,&DAT_1000a7b50);
  SwiftUI::LazyState::get_wrappedValue(LVar14);
  GVar15.unknown = (undefined *)FUN_1000227ec(lVar26,local_a8);
  GVar15 = SwiftUI::GestureMask::get_all(GVar15);
  uVar16 = FUN_100023384();
  uVar17 = FUN_1000097a0(&DAT_1000e53c8,&DAT_1000e5330,&DAT_1000a8db0,
                         PTR_SwiftUI__SwiftUI___EndedGesture<undefined>_>SwiftUI__Gesture_1000da478)
  ;
  lVar23 = local_f8;
  lVar11 = local_1d0;
  (extension_SwiftUI)::SwiftUI::View::_gesture
            (local_1d0,lVar26,GVar15.unknown,lVar9,local_f8,uVar16,uVar17);
  (**(code **)((long)local_1c8 + 8))(lVar26,lVar23);
  AVar10.unknown = (undefined *)FUN_10000e934(puVar32,&DAT_1000e5338,&DAT_1000a8db8);
  local_1c8 = (undefined *)SwiftUI::Alignment::get_bottom(AVar10);
  apMStack_1f0[2] = (MainActor *)extraout_x1_00;
  this = Swift::MainActor::typeMetadataAccessor();
  apMStack_1f0[1] = Swift::MainActor::get_shared(this,extraout_x1_01);
  UVar18 = Swift::Actor::get_unownedExecutor();
  uVar19 = _swift_task_isCurrentExecutor();
  if ((uVar19 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/PebbleCCVerticalSlider.swift",0x25,1,0x33,UVar18.unknown,extraout_x1_02);
  }
  SVar20.unknown = (undefined *)FUN_100003d18(&DAT_1000e53d0,&DAT_1000a8e08);
  lVar26 = local_1a8;
  lVar9 = lVar11 + *(int *)(SVar20.unknown + 0x24);
  local_f8 = (long)*(int *)(uVar31 + 0x24);
  LVar21 = SwiftUI::SliderStyleConfiguration::get_label(SVar20);
  SwiftUI::Alignment::get_center((Alignment)LVar21.unknown);
  SwiftUI::_FrameLayout::_init((Alignment)0x404b000000000000);
  lVar7 = local_188;
  lVar23 = local_1a0;
  uVar3 = local_1b4;
  pcVar29 = local_1c0;
  puVar32 = (undefined8 *)(lVar26 + *(int *)(local_1a0 + 0x24));
  puVar32[1] = uStack_a0;
  *puVar32 = local_a8;
  puVar32[3] = uStack_90;
  puVar32[2] = local_98;
  puVar32[5] = uStack_80;
  puVar32[4] = local_88;
  local_1b0 = uVar30;
  (*local_1c0)(local_188,local_1b4,uVar30);
  uVar16 = FUN_100023520();
  uVar17 = FUN_100024288(&DAT_1000e53e8,PTR_typeMetadataAccessor_1000daa10,
                         PTR_SwiftUI__SwiftUI__Capsule_>SwiftUI__Shape_1000daa08);
  lVar6 = local_198;
  (extension_PebbleUI)::SwiftUI::View::_passthroughMaterialBackground
            (local_198,lVar7,lVar23,local_180,uVar16,uVar17);
  FUN_1000235dc(lVar7);
  SVar22.unknown = (undefined *)FUN_10000e934(lVar26,&DAT_1000e5320,&DAT_1000a8da0);
  SVar22 = SwiftUI::Edge::Set::get_all(SVar22);
  puVar2 = (undefined1 *)(lVar6 + *(int *)(local_190 + 0x24));
  *puVar2 = (char)SVar22.unknown;
  *(undefined8 *)(puVar2 + 0x10) = 0x4026000000000000;
  *(undefined8 *)(puVar2 + 8) = 0;
  *(undefined8 *)(puVar2 + 0x20) = 0x4026000000000000;
  *(undefined8 *)(puVar2 + 0x18) = 0x4020000000000000;
  puVar2[0x28] = 0;
  lVar26 = FUN_100003d18(&DAT_1000e53f0,&DAT_1000a8e10);
  *(undefined1 *)(lVar9 + *(int *)(lVar26 + 0x24)) = 0;
  FUN_100023630(lVar6,lVar9);
  _swift_release_x8(apMStack_1f0[1]);
  lVar26 = FUN_100003d18(&DAT_1000e53f8,&DAT_1000a8e18);
  puVar32 = (undefined8 *)(lVar9 + *(int *)(lVar26 + 0x24));
  *puVar32 = local_1c8;
  puVar32[1] = apMStack_1f0[2];
  lVar9 = FUN_100003d18(&DAT_1000e5400,&DAT_1000a8e20);
  lVar9 = lVar11 + *(int *)(lVar9 + 0x24);
  (*pcVar29)(lVar9,uVar3,local_1b0);
  lVar26 = FUN_100003d18(&DAT_1000e46d8,&DAT_1000a7718);
  *(undefined1 *)(lVar9 + *(int *)(lVar26 + 0x24)) = 1;
  puVar32 = (undefined8 *)(lVar9 + *(int *)(lVar26 + 0x28));
  uVar16 = _swift_getKeyPath(&DAT_1000a8e30);
  *puVar32 = uVar16;
  *(undefined1 *)(puVar32 + 1) = 0;
  puVar32 = (undefined8 *)(lVar9 + *(int *)(lVar26 + 0x2c));
  uVar16 = _swift_getKeyPath(&DAT_1000a8e60);
  *puVar32 = uVar16;
  *(undefined1 *)(puVar32 + 1) = 0;
  puVar32 = (undefined8 *)(lVar9 + *(int *)(lVar26 + 0x30));
  uVar16 = _swift_getKeyPath(&DAT_1000a8e88);
  lVar9 = local_128;
  *puVar32 = uVar16;
  *(undefined1 *)(puVar32 + 1) = 0;
  FUN_1000236ac(unaff_x20,local_128);
  uVar30 = (ulong)*(byte *)(local_130 + 0x50);
  uVar31 = uVar30 + 0x10 & (uVar30 ^ 0xffffffffffffffff);
  lVar23 = _swift_allocObject(&DAT_1000d5108,uVar31 + local_120,uVar30 | 7);
  SVar20.unknown = (undefined *)FUN_10002370c(lVar9,lVar23 + uVar31);
  lVar26 = local_170;
  puVar32 = (undefined8 *)(lVar11 + *(int *)(local_170 + 0x24));
  *puVar32 = FUN_100022c1c;
  puVar32[1] = 0;
  puVar32[2] = FUN_100023768;
  puVar32[3] = lVar23;
  local_b0 = SwiftUI::SliderStyleConfiguration::get_value(SVar20);
  FUN_1000236ac(unaff_x20,lVar9);
  lVar23 = _swift_allocObject(&DAT_1000d5130,uVar31 + local_120,uVar30 | 7);
  FUN_10002370c(lVar9,lVar23 + uVar31);
  uVar16 = FUN_100023858();
  lVar9 = local_178;
  puVar5 = PTR___protocol_witness_table_for_Swift_Double___Swift_Equatable_in_Swift_1000dacb8;
  puVar25 = PTR___type_metadata_for_Swift_Double_1000dacb0;
  (extension_SwiftUI)::SwiftUI::View::_onChange
            (local_178,&local_b0,0,FUN_1000237d8,lVar23,lVar26,
             PTR___type_metadata_for_Swift_Double_1000dacb0,uVar16,
             PTR___protocol_witness_table_for_Swift_Double___Swift_Equatable_in_Swift_1000dacb8);
  _swift_release_x21();
  AVar24.unknown = (undefined *)FUN_10000e934(lVar11,&DAT_1000e5340,&DAT_1000a8dc0);
  children.unknown = local_118.unknown;
  SwiftUI::AccessibilityChildBehavior::get_ignore(AVar24);
  local_d0 = lVar26;
  local_c8 = puVar25;
  puStack_b8 = puVar5;
  local_c0 = uVar16;
  uVar16 = _swift_getOpaqueTypeConformance2
                     (&local_d0,
                      PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_onChange<A_where_A1:_Swift_Equatable>(of:_A1,initial:_Swift_Bool,_:_(A1,A1)__>_())__>_some>>_1000da928
                      ,1);
  lVar26 = local_150;
  lVar11 = local_168;
  (extension_SwiftUI)::SwiftUI::View::_accessibilityElement(children);
  (**(code **)(local_110 + 8))(children.unknown,puStack_108);
  (**(code **)(local_160 + 8))(lVar9,lVar26);
  local_d0 = lVar26;
  local_c8 = (undefined *)uVar16;
  _swift_getOpaqueTypeConformance2
            (&local_d0,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_accessibilityElement(children:_SwiftUI_AccessibilityChildBehavior)__>_some>>_1000da8f0
             ,1);
  lVar26 = local_140;
  lVar9 = local_148;
  (extension_SwiftUI)::SwiftUI::View::accessibilityAdjustableAction();
  SVar20.unknown = (undefined *)(**(code **)(local_158 + 8))(lVar11,lVar26);
  local_d8 = SwiftUI::SliderStyleConfiguration::get_value(SVar20);
  local_d0 = 0;
  local_c8 = (undefined *)CONCAT71(local_c8._1_7_,1);
  local_e8 = 0;
  local_e0 = 1;
  *(undefined **)(lVar27 + -0x10) = puVar25;
  *(undefined **)(lVar27 + -8) =
       PTR___protocol_witness_table_for_Swift_Double___Swift_Numeric_in_Swift_1000dacc0;
  (extension_SwiftUI)::SwiftUI::ModifiedContent::_accessibilityValue
            (local_100,SVar20.unknown,&local_d0,&local_e8,0,0,0,0,local_138);
  FUN_10000e934(lVar9,&DAT_1000e5358,&DAT_1000a8dd8);
  return;
}



