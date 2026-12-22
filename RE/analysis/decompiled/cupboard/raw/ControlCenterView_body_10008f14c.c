
/* WARNING: Removing unreachable block (ram,0x00010008f564) */
/* WARNING: Removing unreachable block (ram,0x00010008f448) */
/* WARNING: Removing unreachable block (ram,0x00010008f2e4) */
/* WARNING: Removing unreachable block (ram,0x00010008f240) */
/* WARNING: Removing unreachable block (ram,0x00010008f3c8) */
/* WARNING: Removing unreachable block (ram,0x00010008f4d8) */
/* WARNING: Removing unreachable block (ram,0x00010008f648) */
/* WARNING: Removing unreachable block (ram,0x00010008f1bc) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x00010008fa68 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_10008f14c(undefined8 param_1)

{
  undefined8 *puVar1;
  undefined *puVar2;
  undefined *puVar3;
  long lVar4;
  TaskPriority TVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  long lVar9;
  long lVar10;
  long lVar11;
  Set SVar12;
  LazyState LVar13;
  undefined8 uVar14;
  void *pvVar15;
  MainActor *pMVar16;
  TaskPriority TVar17;
  MainActor *extraout_x1;
  code *pcVar18;
  long lVar19;
  long extraout_x8;
  long lVar20;
  long lVar21;
  long extraout_x8_00;
  long lVar22;
  long lVar23;
  long lVar24;
  long extraout_x8_01;
  long lVar25;
  long extraout_x8_02;
  long lVar26;
  long extraout_x8_03;
  long lVar27;
  long extraout_x8_04;
  long lVar28;
  long lVar29;
  long extraout_x8_05;
  long lVar30;
  long extraout_x8_06;
  long lVar31;
  long lVar32;
  long extraout_x8_07;
  long lVar33;
  long lVar34;
  long extraout_x12;
  long lVar35;
  long extraout_x12_00;
  long unaff_x20;
  ulong uVar36;
  ulong uVar37;
  Binding<ScrollPosition> BVar38;
  undefined8 uVar39;
  long lVar40;
  ulong uVar41;
  String SVar42;
  String SVar43;
  undefined8 auStack_1d0 [2];
  undefined8 uStack_1c0;
  long local_1b0 [30];
  long local_c0;
  undefined8 uStack_b8;
  long local_b0;
  undefined *puStack_a8;
  undefined8 local_a0;
  undefined *local_98;
  byte local_82;
  byte local_81 [17];
  
  lVar4 = FUN_100003d18(&DAT_1000e5768,&DAT_1000a9d48);
  lVar19 = *(long *)(lVar4 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(long *)(lVar19 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar20 = (long)&uStack_1c0 - extraout_x8;
  TVar5 = Swift::TaskPriority::typeMetadataAccessor();
  lVar21 = *(long *)(TVar5.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(lVar21 + 0x40));
  lVar34 = lVar20 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  lVar22 = lVar34 - extraout_x12;
  lVar6 = FUN_10008e5d4(0);
  lVar23 = *(long *)(lVar6 + -8);
  lVar35 = *(long *)(lVar23 + 0x40);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  lVar24 = lVar22 - (extraout_x12_00 + 0xfU & 0xfffffffffffffff0);
  lVar6 = FUN_100003d18(&DAT_1000e9de8,&DAT_1000b01a0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)
            (*(long *)(*(long *)(lVar6 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  BVar38.unknown = (undefined *)(lVar24 - extraout_x8_01);
  lVar6 = FUN_100003d18(&DAT_1000e9df0,&DAT_1000b01a8);
  lVar25 = *(long *)(lVar6 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(long *)(lVar25 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar7 = FUN_100003d18(&DAT_1000e9df8,&DAT_1000b01b0);
  lVar26 = *(long *)(lVar7 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(long *)(lVar26 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar40 = ((long)BVar38.unknown - extraout_x8_02) - extraout_x8_03;
  lVar8 = FUN_100003d18(&DAT_1000e9e00,&DAT_1000b01b8);
  lVar27 = *(long *)(lVar8 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(long *)(lVar27 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar28 = lVar40 - extraout_x8_04;
  lVar9 = FUN_100003d18(&DAT_1000e9e08,&DAT_1000b01c0);
  lVar29 = *(long *)(lVar9 + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(long *)(lVar29 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar30 = lVar28 - extraout_x8_05;
  lVar10 = FUN_100003d18(&DAT_1000e9e10,&DAT_1000b01c8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)
            (*(long *)(*(long *)(lVar10 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar31 = lVar30 - extraout_x8_06;
  lVar11 = FUN_100003d18(&DAT_1000e9e18,&DAT_1000b01d0);
  lVar32 = *(long *)(lVar11 + -8);
  SVar12.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000dc1a8)(*(long *)(lVar32 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar33 = lVar31 - extraout_x8_07;
  SVar12 = SwiftUI::Axis::Set::get_vertical(SVar12);
  FUN_100003d18(&DAT_1000e9e20,&DAT_1000b01d8);
  FUN_10009547c();
  SwiftUI::ScrollView::_init(SVar12,true);
  LVar13.unknown = (undefined *)FUN_100003d18(&DAT_1000e9d10,&DAT_1000b00c0);
  SwiftUI::LazyState::get_projectedValue(LVar13);
  uVar14 = FUN_1000097a0(&DAT_1000e9ee0,&DAT_1000e9df0,&DAT_1000b01a8,
                         PTR_SwiftUI__SwiftUI__ScrollView<undefined>_>SwiftUI__View_1000da388);
  (extension_SwiftUI)::SwiftUI::View::_scrollPosition(BVar38);
  FUN_10000e934(BVar38.unknown,&DAT_1000e9de8,&DAT_1000b01a0);
  (**(code **)(lVar25 + 8))((long)BVar38.unknown - extraout_x8_02,lVar6);
  uVar39 = *(undefined8 *)(unaff_x20 + 0xc0);
  uStack_1c0._4_4_ = (uint)*(byte *)(unaff_x20 + 200);
  FUN_10009da9c(uVar39);
  local_81[0] = (byte)uVar14 & 1;
  FUN_100096a88();
  uVar37 = (ulong)*(byte *)(lVar23 + 0x50);
  uVar36 = uVar37 + 0x10 & (uVar37 ^ 0xffffffffffffffff);
  pvVar15 = (void *)_swift_allocObject(&DAT_1000d7dc8,uVar36 + lVar35,uVar37 | 7);
  FUN_100096ae8(lVar24,(long)pvVar15 + uVar36,FUN_10008e5d4);
  local_b0 = lVar6;
  puStack_a8 = (undefined *)uVar14;
  uVar14 = _swift_getOpaqueTypeConformance2
                     (&local_b0,
                      PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_scrollPosition(_:_SwiftUI_Binding<SwiftUI_ScrollPosition>,anchor:_SwiftUI_UnitPoint_)__>_some>>_1000da8c0
                      ,1);
  (extension_SwiftUI)::SwiftUI::View::_onChange
            (lVar28,local_81,0,FUN_100095b80,pvVar15,lVar7,
             PTR___type_metadata_for_Swift_Bool_1000daca0,uVar14,
             PTR___protocol_witness_table_for_Swift_Bool___Swift_Equatable_in_Swift_1000daca8);
  _swift_release_x28();
  (**(code **)(lVar26 + 8))(lVar40,lVar7);
  FUN_10009da9c(uVar39,uStack_1c0._4_4_);
  FUN_100096a88();
  pMVar16 = Swift::MainActor::typeMetadataAccessor();
  pMVar16 = Swift::MainActor::get_shared(pMVar16,extraout_x1);
  uVar41 = uVar37 + 0x20 & (uVar37 ^ 0xffffffffffffffff);
  lVar23 = _swift_allocObject(&DAT_1000d7df0,uVar41 + lVar35,uVar37 | 7);
  puVar2 = PTR___protocol_witness_table_for_Swift_MainActor___Swift_Actor_in_Swift_1000dae28;
  *(MainActor **)(lVar23 + 0x10) = pMVar16;
  *(undefined **)(lVar23 + 0x18) = puVar2;
  pcVar18 = FUN_10008e5d4;
  TVar17.unknown = (undefined *)FUN_100096ae8(lVar24,lVar23 + uVar41);
  Swift::TaskPriority::get_userInitiated(TVar17);
  local_82 = (byte)local_81 & 1;
  local_b0 = -0x2fffffffffffffd3;
  puStack_a8 = (undefined *)0x80000001000c9fd0;
  local_c0 = 0xcd;
  SVar42 = Swift::CustomStringConvertible::get_description();
  SVar43.bridgeObject = pvVar15;
  SVar43.str = (char *)pcVar18;
  Swift::String::append(SVar42,SVar43);
  _swift_bridgeObjectRelease(SVar42.bridgeObject);
  puVar2 = puStack_a8;
  lVar6 = local_b0;
  (**(code **)(lVar21 + 0x10))(lVar34,lVar22,TVar5.unknown);
  *(undefined **)(lVar33 + -8) =
       PTR___protocol_witness_table_for_Swift_Bool___Swift_Equatable_in_Swift_1000daca8;
  *(undefined **)(lVar33 + -0x10) = PTR___type_metadata_for_Swift_Bool_1000daca0;
  SwiftUI::_TaskValueModifier2::_init
            (lVar20,TVar17.unknown,lVar6,puVar2,0,0,lVar34,&DAT_1000b0238,lVar23);
  (**(code **)(lVar27 + 0x10))(lVar30,lVar28,lVar8);
  lVar6 = FUN_100003d18(&DAT_1000e9ef0,&DAT_1000b0240);
  (**(code **)(lVar19 + 0x20))(lVar30 + *(int *)(lVar6 + 0x24),lVar20,lVar4);
  (**(code **)(lVar21 + 8))(lVar22,TVar5.unknown);
  (**(code **)(lVar27 + 8))(lVar28,lVar8);
  FUN_100096a88();
  lVar6 = _swift_allocObject(&DAT_1000d7e18,uVar36 + lVar35,uVar37 | 7);
  FUN_100096ae8(lVar24,lVar6 + uVar36,FUN_10008e5d4);
  puVar3 = PTR___protocol_witness_table_for_Swift_Bool___Swift_Equatable_in_Swift_1000daca8;
  puVar2 = PTR___type_metadata_for_Swift_Bool_1000daca0;
  puStack_a8 = PTR___type_metadata_for_Swift_Bool_1000daca0;
  local_98 = PTR___protocol_witness_table_for_Swift_Bool___Swift_Equatable_in_Swift_1000daca8;
  local_b0 = lVar7;
  local_a0 = uVar14;
  local_a0 = _swift_getOpaqueTypeConformance2
                       (&local_b0,
                        PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_onChange<A_where_A1:_Swift_Equatable>(of:_A1,initial:_Swift_Bool,_:_()__>_())__>_some>>_1000da930
                        ,1);
  puStack_a8 = puVar2;
  local_98 = puVar3;
  local_b0 = lVar8;
  _swift_getOpaqueTypeConformance2(&local_b0,&DAT_1000b3c30,1);
  uVar14 = FUN_100016110();
  *(undefined8 *)(lVar33 + -0x10) = uVar14;
  (extension_SwiftUI)::SwiftUI::View::_onScrollGeometryChange();
  _swift_release_x22();
  (**(code **)(lVar29 + 8))(lVar30,lVar9);
  FUN_100096a88(unaff_x20,lVar24,FUN_10008e5d4);
  lVar6 = _swift_allocObject(&DAT_1000d7e40,uVar36 + lVar35,uVar37 | 7);
  FUN_100096ae8(lVar24,lVar6 + uVar36,FUN_10008e5d4);
  puVar1 = (undefined8 *)(lVar31 + *(int *)(lVar10 + 0x24));
  *puVar1 = thunk_FUN_100022c1c;
  puVar1[1] = 0;
  puVar1[2] = FUN_100095efc;
  puVar1[3] = lVar6;
  FUN_100096a88(unaff_x20,lVar24,FUN_10008e5d4);
  lVar6 = _swift_allocObject(&DAT_1000d7e68,uVar36 + lVar35,uVar37 | 7);
  FUN_100096ae8(lVar24,lVar6 + uVar36,FUN_10008e5d4);
  uVar14 = FUN_100095f9c();
  (extension_SwiftUI)::SwiftUI::View::_onScrollPhaseChange();
  _swift_release_x21();
  FUN_1000961b4(lVar31);
  LVar13.unknown = (undefined *)FUN_100003d18(&DAT_1000e9d18,&DAT_1000b00f0);
  SwiftUI::LazyState::get_wrappedValue(LVar13);
  FUN_100096a88(unaff_x20,lVar24,FUN_10008e5d4);
  lVar6 = _swift_allocObject(&DAT_1000d7e90,uVar36 + lVar35,uVar37 | 7);
  FUN_100096ae8(lVar24,lVar6 + uVar36,FUN_10008e5d4);
  local_c0 = lVar10;
  uStack_b8 = uVar14;
  uVar14 = _swift_getOpaqueTypeConformance2
                     (&local_c0,
                      PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_onScrollPhaseChange((SwiftUI_ScrollPhase,SwiftUI_ScrollPhase,SwiftUI_ScrollPhaseChangeContext)__>_())__>_some>>_1000da8e8
                      ,1);
  uVar39 = FUN_1000962a0();
  (extension_SwiftUI)::SwiftUI::View::_onChange
            (param_1,&local_b0,1,FUN_100096214,lVar6,lVar11,&DAT_1000d7d98,uVar14,uVar39);
  _swift_release_x21();
  (**(code **)(lVar32 + 8))(lVar33,lVar11);
  return;
}



