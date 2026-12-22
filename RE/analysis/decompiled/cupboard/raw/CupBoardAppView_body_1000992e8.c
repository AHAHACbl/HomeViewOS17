
/* WARNING: Removing unreachable block (ram,0x000100099774) */
/* WARNING: Removing unreachable block (ram,0x0001000995fc) */
/* WARNING: Removing unreachable block (ram,0x0001000993f4) */
/* WARNING: Removing unreachable block (ram,0x00010009968c) */
/* WARNING: Removing unreachable block (ram,0x000100099800) */
/* WARNING: Removing unreachable block (ram,0x00010009934c) */

void FUN_1000992e8(undefined8 param_1)

{
  undefined8 *puVar1;
  undefined4 uVar2;
  bool bVar3;
  int iVar4;
  AccessibilityTraits AVar5;
  byte bVar6;
  ColorScheme CVar7;
  undefined1 uVar8;
  long lVar9;
  Alignment AVar10;
  ulong uVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  LazyState LVar14;
  Animation AVar15;
  Color CVar16;
  Set SVar17;
  long lVar18;
  ulong uVar19;
  long lVar20;
  undefined8 uVar21;
  undefined8 uVar22;
  undefined8 extraout_x1;
  long lVar23;
  long extraout_x8;
  undefined *puVar24;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long lVar25;
  long extraout_x8_04;
  long extraout_x8_05;
  long extraout_x8_06;
  long extraout_x8_07;
  long extraout_x8_08;
  long extraout_x8_09;
  long extraout_x12;
  long extraout_x13;
  long lVar26;
  ulong uVar27;
  long unaff_x20;
  ulong uVar28;
  undefined8 *puVar29;
  double dVar30;
  undefined8 auStack_1b0 [2];
  long alStack_1a0 [5];
  long local_178;
  AccessibilityTraits local_170;
  long local_168;
  ulong local_160;
  ulong local_158;
  undefined *local_150;
  long local_148;
  ulong local_140;
  long local_138;
  long local_130;
  long local_128;
  long local_120;
  long local_118;
  ulong local_110;
  long local_108;
  long local_100;
  long local_f8;
  long local_f0;
  long local_e8;
  long local_e0;
  long local_d8;
  undefined8 local_d0;
  long local_c8;
  undefined *local_c0;
  long local_b8;
  long local_b0;
  ulong local_a0;
  ulong local_98;
  undefined *local_90;
  undefined8 local_88;
  undefined *local_80;
  
  local_d0 = param_1;
  lVar9 = FUN_100099024(0);
  local_100 = *(long *)(lVar9 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc290)();
  lVar23 = (long)alStack_1a0 - (extraout_x13 + 0xfU & 0xfffffffffffffff0);
  local_d8 = lVar23;
  local_b0 = extraout_x13;
  (*(code *)PTR____chkstk_darwin_1000dc290)();
  lVar23 = lVar23 - extraout_x12;
  local_e0 = lVar23;
  local_150 = (undefined *)SwiftUI::AccessibilityTraits::typeMetadataAccessor();
  local_158 = *(ulong *)(local_150 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc290)(*(undefined8 *)(local_158 + 0x40));
  puVar24 = (undefined *)(lVar23 - (extraout_x8 + 0xfU & 0xfffffffffffffff0));
  local_170.unknown = puVar24;
  lVar23 = FUN_100003d18(&DAT_1000ea2c8,&DAT_1000b0938);
  (*(code *)PTR____chkstk_darwin_1000dc290)
            (*(long *)(*(long *)(lVar23 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar29 = (undefined8 *)(puVar24 + -extraout_x8_00);
  alStack_1a0[1] = FUN_100003d18(&DAT_1000ea2d0,&DAT_1000b0940);
  (*(code *)PTR____chkstk_darwin_1000dc290)
            (*(long *)(*(long *)(alStack_1a0[1] + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar26 = (long)puVar29 - extraout_x8_01;
  alStack_1a0[3] = FUN_100003d18(&DAT_1000ea2d8,&DAT_1000b0948);
  (*(code *)PTR____chkstk_darwin_1000dc290)
            (*(long *)(*(long *)(alStack_1a0[3] + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  alStack_1a0[2] = lVar26 - extraout_x8_02;
  local_160 = FUN_100003d18(&DAT_1000ea2e0,&DAT_1000b0950);
  (*(code *)PTR____chkstk_darwin_1000dc290)
            (*(long *)(*(long *)(local_160 - 8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar25 = (lVar26 - extraout_x8_02) - extraout_x8_03;
  alStack_1a0[4] = lVar25;
  local_140 = FUN_100003d18(&DAT_1000ea2e8,&DAT_1000b0958);
  local_168 = *(long *)(local_140 - 8);
  (*(code *)PTR____chkstk_darwin_1000dc290)(*(long *)(local_168 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar25 = lVar25 - extraout_x8_04;
  local_178 = lVar25;
  local_130 = FUN_100003d18(&DAT_1000ea2f0,&DAT_1000b0960);
  local_138 = *(long *)(local_130 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc290)(*(long *)(local_138 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar25 = lVar25 - extraout_x8_05;
  local_148 = lVar25;
  local_c0 = (undefined *)FUN_100003d18(&DAT_1000ea2f8,&DAT_1000b0968);
  (*(code *)PTR____chkstk_darwin_1000dc290)
            (*(long *)(*(long *)((long)local_c0 - 8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar25 = lVar25 - extraout_x8_06;
  local_128 = lVar25;
  local_110 = FUN_100003d18(&DAT_1000ea300,&DAT_1000b0970);
  local_118 = *(long *)(local_110 - 8);
  (*(code *)PTR____chkstk_darwin_1000dc290)(*(long *)(local_118 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar25 = lVar25 - extraout_x8_07;
  local_120 = lVar25;
  local_f8 = FUN_100003d18(&DAT_1000ea308,&DAT_1000b0978);
  local_108 = *(long *)(local_f8 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc290)(*(long *)(local_108 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar25 = lVar25 - extraout_x8_08;
  local_b8 = lVar25;
  local_e8 = FUN_100003d18(&DAT_1000ea310,&DAT_1000b0980);
  AVar10.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000dc290)
                 (*(long *)(*(long *)(local_e8 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar25 = lVar25 - extraout_x8_09;
  local_f0 = lVar25;
  AVar10 = SwiftUI::Alignment::get_center(AVar10);
  *puVar29 = AVar10.unknown;
  puVar29[1] = extraout_x1;
  lVar23 = FUN_100003d18(&DAT_1000ea318,&DAT_1000b0988);
  FUN_10009a460((long)puVar29 + (long)*(int *)(lVar23 + 0x2c));
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(lVar9 + 0x20));
  uVar11 = FUN_10009e618(*puVar1,*(undefined1 *)(puVar1 + 1));
  uVar12 = _swift_getKeyPath(&DAT_1000b0990);
  local_98 = uVar11;
  uVar13 = FUN_1000a15fc(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                         FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(&local_98,uVar12,uVar13);
  _swift_release_x24();
  bVar3 = *(bool *)(uVar11 + 0x30);
  _swift_release_x23();
  FUN_1000097a0(&DAT_1000ea320,&DAT_1000ea2c8,&DAT_1000b0938,
                PTR_SwiftUI__SwiftUI__ZStack<undefined>_>SwiftUI__View_1000da9f0);
  (extension_MultiUserUIServices)::SwiftUI::View::_glassDematerializing(bVar3);
  FUN_10000e934(puVar29,&DAT_1000ea2c8,&DAT_1000b0938);
  LVar14.unknown = (undefined *)FUN_100003d18(&DAT_1000ea200,&DAT_1000b08b0);
  SwiftUI::LazyState::get_wrappedValue(LVar14);
  uVar11 = local_98;
  uVar12 = _swift_getKeyPath(&DAT_1000b09b8);
  local_98 = uVar11;
  uVar13 = FUN_1000a15fc(_TtC8CupBoard18ControlCenterModel::__observationRegistrar,&DAT_1000e43a0,
                         FUN_1000089e4,&TargetProtocolConformanceDescriptor_1000a6fd4);
  Observation::ObservationRegistrar::_access(&local_98,uVar12,uVar13);
  _swift_release_x24();
  uVar12 = *(undefined8 *)(uVar11 + 0xd0);
  _swift_release_x25();
  lVar23 = FUN_100003d18(&DAT_1000ea328,&DAT_1000b09e0);
  *(undefined8 *)(lVar26 + *(int *)(lVar23 + 0x24)) = uVar12;
  SwiftUI::LazyState::get_wrappedValue(LVar14);
  uVar11 = local_98;
  uVar12 = _swift_getKeyPath(&DAT_1000b09b8);
  local_98 = uVar11;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard18ControlCenterModel::__observationRegistrar,&local_98,uVar12,uVar13);
  _swift_release_x23();
  dVar30 = *(double *)(uVar11 + 0xd0);
  _swift_release_x24();
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(lVar9 + 0x24));
  AVar15.unknown = (undefined *)FUN_10009da9c(*puVar1,*(undefined1 *)(puVar1 + 1));
  if (dVar30 <= 0.0) {
    if (((ulong)AVar15.unknown & 1) == 0) {
      AVar15 = SwiftUI::Animation::easeOut(0.15,AVar15);
      goto LAB_100099b00;
    }
  }
  else if (((ulong)AVar15.unknown & 1) == 0) {
    AVar15 = SwiftUI::Animation::easeIn(0.15,AVar15);
    goto LAB_100099b00;
  }
  AVar15 = SwiftUI::Animation::linear(0.2,AVar15);
LAB_100099b00:
  SwiftUI::LazyState::get_wrappedValue(LVar14);
  uVar11 = local_98;
  uVar12 = _swift_getKeyPath(&DAT_1000b09b8);
  local_98 = uVar11;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard18ControlCenterModel::__observationRegistrar,&local_98,uVar12,uVar13);
  _swift_release_x24();
  uVar12 = *(undefined8 *)(uVar11 + 0xd0);
  _swift_release_x25();
  CVar16.unknown = (undefined *)FUN_100003d18(&DAT_1000ea330,&DAT_1000b09e8);
  iVar4 = *(int *)(CVar16.unknown + 0x24);
  *(undefined8 *)(lVar26 + iVar4) = AVar15.unknown;
  ((undefined8 *)(lVar26 + iVar4))[1] = uVar12;
  CVar16 = SwiftUI::Color::get_white(CVar16);
  CVar16 = SwiftUI::Color::opacity(0.001,CVar16);
  SVar17.unknown = (undefined *)_swift_release_x20();
  SVar17 = SwiftUI::Edge::Set::get_all(SVar17);
  puVar1 = (undefined8 *)(lVar26 + *(int *)(alStack_1a0[1] + 0x24));
  *puVar1 = CVar16.unknown;
  *(char *)(puVar1 + 1) = (char)SVar17.unknown;
  AVar5.unknown = local_170.unknown;
  SwiftUI::AccessibilityTraits::get_isModal((AccessibilityTraits)SVar17.unknown);
  FUN_10009e810();
  lVar23 = alStack_1a0[2];
  (extension_SwiftUI)::SwiftUI::View::accessibilityAddTraits(AVar5);
  (**(code **)(local_158 + 8))(AVar5.unknown,local_150);
  FUN_10000e934(lVar26,&DAT_1000ea2d0,&DAT_1000b0940);
  uVar12 = _swift_getKeyPath(&DAT_1000b09f0);
  puVar1 = (undefined8 *)(lVar23 + *(int *)(alStack_1a0[3] + 0x24));
  *puVar1 = uVar12;
  *(undefined1 *)(puVar1 + 1) = 0;
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(lVar9 + 0x1c));
  local_150 = (undefined *)*puVar1;
  local_158 = CONCAT44(local_158._4_4_,(uint)*(byte *)(puVar1 + 1));
  local_c8 = lVar9;
  bVar6 = FUN_10009da9c();
  FUN_10009ead8();
  lVar9 = alStack_1a0[4];
  (extension_SwiftUI)::SwiftUI::View::accessibilityHidden((bool)((bVar6 ^ 0xff) & 1));
  FUN_10000e934(lVar23,&DAT_1000ea2d8,&DAT_1000b0948);
  uVar12 = FUN_10009eb90(&DAT_1000ea370,&DAT_1000ea2e0,&DAT_1000b0950,FUN_10009ead8);
  uVar13 = FUN_10009ec44();
  uVar11 = local_160;
  lVar23 = local_178;
  (extension_SwiftUI)::SwiftUI::View::_gesture
            (local_178,uVar13,local_160,&DAT_1000d5370,uVar12,uVar13);
  FUN_10000e934(lVar9,&DAT_1000ea2e0,&DAT_1000b0950);
  local_98 = uVar11;
  local_90 = &DAT_1000d5370;
  local_88 = uVar12;
  local_80 = (undefined *)uVar13;
  uVar12 = _swift_getOpaqueTypeConformance2
                     (&local_98,
                      PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_gesture<A_where_A1:_SwiftUI_UIGestureRecognizerRepresentable>(A1)__>_some>>_1000da920
                      ,1);
  uVar11 = local_140;
  lVar9 = local_148;
  (extension_PebbleUI)::SwiftUI::View::_pebbleSheetHost();
  (**(code **)(local_168 + 8))(lVar23,uVar11);
  SwiftUI::LazyState::get_wrappedValue(LVar14);
  FUN_1000040a0();
  _swift_release_x20();
  FUN_10000ac78(0);
  local_98 = uVar11;
  local_90 = (undefined *)uVar12;
  _swift_getOpaqueTypeConformance2
            (&local_98,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_PebbleUI):SwiftUI_View_pebbleSheetHost()__>_some>>_1000da308
             ,1);
  local_140 = FUN_1000a15fc(&DAT_1000e4530,FUN_10000ac78,
                            &TargetProtocolConformanceDescriptor_1000a72e8);
  lVar26 = local_128;
  lVar23 = local_130;
  (extension_SwiftUI)::SwiftUI::View::_environment();
  _swift_release_x23();
  (**(code **)(local_138 + 8))(lVar9,lVar23);
  uVar12 = _swift_getKeyPath(&DAT_1000b0a28);
  puVar1 = (undefined8 *)(lVar26 + *(int *)((long)local_c0 + 0x24));
  lVar9 = FUN_100003d18(&DAT_1000e49a0,&DAT_1000a7c08);
  iVar4 = *(int *)(lVar9 + 0x1c);
  uVar2 = *(undefined4 *)
           PTR___enum_case_for_SwiftUI_ColorScheme_dark_SwiftUI_ColorScheme_Type___>_SwiftUI_ColorScheme_1000da3a0
  ;
  CVar7 = SwiftUI::ColorScheme::typeMetadataAccessor();
  (**(code **)(*(long *)((ulong)(byte)CVar7.value - 8) + 0x68))
            ((long)puVar1 + (long)iVar4,uVar2,(ulong)(byte)CVar7.value);
  *puVar1 = uVar12;
  uVar8 = FUN_10009da9c(local_150,local_158 & 0xffffffff);
  lVar20 = local_e0;
  local_98 = CONCAT71(local_98._1_7_,uVar8) & 0xffffffffffffff01;
  FUN_10009ecc0(unaff_x20,local_e0);
  lVar23 = local_b0;
  uVar28 = (ulong)*(byte *)(local_100 + 0x50);
  uVar27 = uVar28 + 0x10 & (uVar28 ^ 0xffffffffffffffff);
  lVar18 = _swift_allocObject(&DAT_1000d7f78,uVar27 + local_b0,uVar28 | 7);
  FUN_1000a14b0(lVar20,lVar18 + uVar27,FUN_100099024);
  local_130 = FUN_10009ed38();
  puVar24 = local_c0;
  lVar9 = local_120;
  (extension_SwiftUI)::SwiftUI::View::_onChange
            (local_120,&local_98,1,FUN_10009ed20,lVar18,local_c0,
             PTR___type_metadata_for_Swift_Bool_1000daca0,local_130,
             PTR___protocol_witness_table_for_Swift_Bool___Swift_Equatable_in_Swift_1000daca8);
  _swift_release_x24();
  FUN_10000e934(lVar26,&DAT_1000ea2f8,&DAT_1000b0968);
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(local_c8 + 0x28));
  local_a0 = FUN_1000a08d0(*puVar1,*(undefined1 *)(puVar1 + 1),FUN_10003d980,&DAT_1000e7050,
                           &DAT_1000b08e0);
  FUN_10009ecc0(unaff_x20,lVar20);
  lVar23 = _swift_allocObject(&DAT_1000d7fa0,uVar27 + lVar23,uVar28 | 7);
  FUN_1000a14b0(lVar20,lVar23 + uVar27,FUN_100099024);
  uVar12 = FUN_100003d18(&DAT_1000e7050,&DAT_1000b08e0);
  local_98 = (ulong)puVar24;
  local_90 = PTR___type_metadata_for_Swift_Bool_1000daca0;
  local_88 = local_130;
  local_80 = PTR___protocol_witness_table_for_Swift_Bool___Swift_Equatable_in_Swift_1000daca8;
  local_c0 = 
  PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_onChange<A_where_A1:_Swift_Equatable>(of:_A1,initial:_Swift_Bool,_:_()__>_())__>_some>>_1000da930
  ;
  local_100 = uVar12;
  uVar13 = _swift_getOpaqueTypeConformance2
                     (&local_98,
                      PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_onChange<A_where_A1:_Swift_Equatable>(of:_A1,initial:_Swift_Bool,_:_()__>_())__>_some>>_1000da930
                      ,1);
  local_128 = FUN_10009ef84();
  uVar11 = local_110;
  (extension_SwiftUI)::SwiftUI::View::_onChange
            (local_b8,&local_a0,1,FUN_10009ef6c,lVar23,local_110,uVar12,uVar13,local_128);
  _swift_release_x24();
  (**(code **)(local_118 + 8))(lVar9,uVar11);
  _objc_release_x26();
  puVar1 = (undefined8 *)(unaff_x20 + *(int *)(local_c8 + 0x18));
  uVar19 = FUN_10009f084(*puVar1,*(undefined1 *)(puVar1 + 1));
  uVar12 = _swift_getKeyPath(&DAT_1000b0a70);
  local_98 = uVar19;
  Observation::ObservationRegistrar::_access(&local_98,uVar12,local_140);
  _swift_release_x26();
  uVar8 = *(undefined1 *)(uVar19 + 0x11);
  _swift_release_x24();
  local_a0 = (CONCAT71(local_a0._1_7_,uVar8) ^ 0xff) & 0xffffffffffffff01;
  FUN_10009ecc0(unaff_x20,lVar20);
  lVar18 = _swift_allocObject(&DAT_1000d7fc8,uVar27 + local_b0,uVar28 | 7);
  FUN_1000a14b0(lVar20,lVar18 + uVar27,FUN_100099024);
  local_98 = uVar11;
  local_90 = (undefined *)local_100;
  local_80 = (undefined *)local_128;
  local_88 = uVar13;
  uVar12 = _swift_getOpaqueTypeConformance2(&local_98,local_c0,1);
  lVar26 = local_b8;
  lVar23 = local_f0;
  lVar9 = local_f8;
  (extension_SwiftUI)::SwiftUI::View::_onChange
            (local_f0,&local_a0,1,FUN_10009f250,lVar18,local_f8,
             PTR___type_metadata_for_Swift_Bool_1000daca0,uVar12,
             PTR___protocol_witness_table_for_Swift_Bool___Swift_Equatable_in_Swift_1000daca8);
  _swift_release_x22();
  (**(code **)(local_108 + 8))(lVar26,lVar9);
  FUN_10009ecc0(unaff_x20,lVar20);
  lVar9 = _swift_allocObject(&DAT_1000d7ff0,uVar27 + local_b0,uVar28 | 7);
  FUN_1000a14b0(lVar20,lVar9 + uVar27,FUN_100099024);
  lVar26 = FUN_100003d18(&DAT_1000ea3b0,&DAT_1000b0a98);
  puVar1 = (undefined8 *)(lVar23 + *(int *)(lVar26 + 0x24));
  *puVar1 = 0;
  puVar1[1] = 0;
  puVar1[2] = FUN_10009f268;
  puVar1[3] = lVar9;
  FUN_10009ecc0(unaff_x20,lVar20);
  lVar26 = _swift_allocObject(&DAT_1000d8018,uVar27 + local_b0,uVar28 | 7);
  FUN_1000a14b0(lVar20,lVar26 + uVar27,FUN_100099024);
  lVar9 = local_d8;
  FUN_10009ecc0(unaff_x20,local_d8);
  lVar20 = _swift_allocObject(&DAT_1000d8040,uVar27 + local_b0,uVar28 | 7);
  FUN_1000a14b0(lVar9,lVar20 + uVar27,FUN_100099024);
  uVar12 = _swift_getKeyPath(&DAT_1000b0ac0);
  lVar9 = local_e8;
  puVar1 = (undefined8 *)(lVar23 + *(int *)(local_e8 + 0x24));
  *puVar1 = &DAT_1000b0aa8;
  puVar1[1] = lVar26;
  puVar1[2] = &DAT_1000b0ab8;
  puVar1[3] = lVar20;
  puVar1[4] = uVar12;
  *(undefined1 *)(puVar1 + 5) = 0;
  uVar12 = FUN_100003d18(&DAT_1000ea3b8,&DAT_1000b0ae8);
  uVar13 = FUN_10009f494();
  uVar21 = FUN_10009f6ec();
  uVar22 = FUN_10009f740();
  *(undefined8 *)(lVar25 + -0x10) = uVar22;
  (extension_SwiftUI)::SwiftUI::View::_staticIf
            (local_d0,uVar22,FUN_10009d65c,0,lVar9,&DAT_1000d81a8,uVar12,uVar13,uVar21);
  FUN_10000e934(lVar23,&DAT_1000ea310,&DAT_1000b0980);
  return;
}



