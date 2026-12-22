
/* WARNING: Removing unreachable block (ram,0x000100011218) */
/* WARNING: Removing unreachable block (ram,0x000100011120) */
/* WARNING: Removing unreachable block (ram,0x00010001109c) */
/* WARNING: Removing unreachable block (ram,0x00010001119c) */
/* WARNING: Removing unreachable block (ram,0x00010001129c) */
/* WARNING: Removing unreachable block (ram,0x000100010754) */

void FUN_1000106ec(undefined8 param_1,long param_2)

{
  undefined *puVar1;
  undefined *puVar2;
  undefined *puVar3;
  undefined *puVar4;
  ContentShapeKinds CVar5;
  ModifiedContent MVar6;
  ModifiedContent MVar7;
  ModifiedContent MVar8;
  ModifiedContent MVar9;
  undefined8 uVar10;
  Tree TVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  HStack HVar15;
  TupleContent TVar16;
  LabelGroup LVar17;
  VStack VVar18;
  VerticalAlignment VVar19;
  HStack<undefined> HVar20;
  Set SVar21;
  Alignment AVar22;
  ContentShapeKinds CVar23;
  long lVar24;
  long extraout_x8;
  undefined1 *puVar25;
  undefined8 uVar26;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long lVar27;
  long lVar28;
  long extraout_x8_04;
  long lVar29;
  long lVar30;
  undefined8 uVar31;
  undefined8 uVar32;
  undefined1 auVar33 [16];
  undefined1 auStack_3b0 [8];
  undefined *local_3a8;
  undefined8 local_3a0;
  undefined8 local_398;
  undefined *local_390;
  undefined *local_388;
  undefined *local_380;
  undefined *local_378;
  undefined *local_370;
  undefined *local_368;
  undefined *local_360;
  undefined *local_358;
  undefined *local_350;
  undefined *local_348;
  undefined8 local_340;
  undefined *local_338;
  undefined *local_330;
  undefined8 local_328;
  long local_320;
  undefined8 local_318;
  undefined8 local_310;
  undefined8 local_308;
  undefined8 local_2c0;
  undefined8 uStack_2b8;
  undefined8 local_2b0;
  undefined8 uStack_2a8;
  undefined8 local_2a0;
  undefined8 uStack_298;
  undefined8 local_290;
  undefined8 uStack_288;
  undefined *local_280;
  undefined *puStack_278;
  undefined8 local_270;
  undefined8 uStack_268;
  undefined8 local_260;
  undefined8 uStack_258;
  undefined8 local_250;
  undefined8 uStack_248;
  undefined8 *local_230;
  undefined8 local_228;
  undefined8 local_220;
  undefined8 local_218;
  undefined8 local_210;
  undefined8 uStack_208;
  undefined8 local_200;
  undefined8 uStack_1f8;
  undefined8 *local_1f0;
  undefined8 local_1e8;
  undefined8 uStack_1e0;
  undefined8 local_1d8;
  undefined8 uStack_1d0;
  undefined8 local_1c8;
  undefined8 uStack_1c0;
  undefined8 local_1b8;
  undefined8 uStack_1b0;
  undefined8 local_1a8;
  undefined8 local_1a0;
  undefined8 local_198;
  undefined8 local_190;
  undefined8 local_188;
  undefined8 local_180;
  undefined8 local_178;
  undefined8 local_170;
  undefined8 *local_168;
  undefined8 local_160;
  undefined8 local_158;
  undefined8 local_150;
  undefined8 local_148;
  undefined8 local_140;
  undefined8 local_138;
  undefined8 local_130;
  undefined8 local_128;
  undefined8 local_120;
  undefined8 local_118;
  undefined8 local_110;
  undefined8 uStack_108;
  undefined8 local_100;
  undefined8 uStack_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined *local_e0;
  undefined8 local_d8;
  undefined *local_d0;
  undefined *local_c8;
  undefined8 local_c0;
  undefined8 uStack_b8;
  undefined8 local_b0;
  undefined8 uStack_a8;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 local_90;
  undefined8 uStack_88;
  undefined *local_80;
  undefined *local_78;
  undefined *puStack_70;
  
  CVar5 = SwiftUI::ContentShapeKinds::typeMetadataAccessor();
  lVar24 = *(long *)(CVar5.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db468)(*(undefined8 *)(lVar24 + 0x40));
  puVar25 = auStack_3b0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0);
  local_308 = *(undefined8 *)(param_2 + 0x10);
  local_320 = FUN_100008ff4(&DAT_1000e4838,&DAT_1000a88f0);
  MVar6 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  FUN_10001cd70(0xff);
  MVar7 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  FUN_100008ff4(&DAT_1000e4670,&DAT_1000a7680);
  MVar8 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  MVar9 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  puVar4 = 
  PTR_SwiftUI__SwiftUI___EnvironmentKeyWritingModifier<undefined>_>SwiftUI__ViewModifier_1000da7c8;
  uVar31 = *(undefined8 *)(param_2 + 0x28);
  local_310 = uVar31;
  local_330 = (undefined *)
              FUN_1000097a0(&DAT_1000e4840,&DAT_1000e4838,&DAT_1000a88f0,
                            PTR_SwiftUI__SwiftUI___EnvironmentKeyWritingModifier<undefined>_>SwiftUI__ViewModifier_1000da7c8
                           );
  puVar3 = PTR__SwiftUI__SwiftUI__ModifiedContent<undefined,undefined>_>SwiftUI__View_1000da530;
  local_90 = uVar31;
  uStack_88 = local_330;
  uVar31 = _swift_getWitnessTable
                     (PTR__SwiftUI__SwiftUI__ModifiedContent<undefined,undefined>_>SwiftUI__View_1000da530
                      ,MVar6.unknown,&local_90);
  uStack_98 = FUN_100017400(&DAT_1000e4848,FUN_10001cd70,
                            &TargetProtocolConformanceDescriptor_1000a8688);
  local_a0 = uVar31;
  uVar31 = _swift_getWitnessTable(puVar3,MVar7.unknown,&local_a0);
  uStack_a8 = FUN_1000097a0(&DAT_1000e4850,&DAT_1000e4670,&DAT_1000a7680,puVar4);
  local_b0 = uVar31;
  uVar31 = _swift_getWitnessTable(puVar3,MVar8.unknown,&local_b0);
  uVar10 = FUN_100015524();
  local_c0 = uVar31;
  uStack_b8 = uVar10;
  _swift_getWitnessTable(puVar3,MVar9.unknown,&local_c0);
  local_338 = (undefined *)SwiftUI::ZStack::typeMetadataAccessor();
  local_80 = local_338;
  FUN_100008ff4(&DAT_1000e4860,&DAT_1000a7ad8);
  local_318 = *(undefined8 *)(param_2 + 0x18);
  FUN_100008ff4(&DAT_1000e4868,&DAT_1000a7ae0);
  local_350 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  FUN_100008ff4(&DAT_1000e47a0,&DAT_1000a7860);
  local_370 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  FUN_1000097a0(&DAT_1000e4870,&DAT_1000e4860,&DAT_1000a7ad8,
                PTR_SwiftUI__SwiftUI___LayoutRoot<undefined>_>SwiftUI___VariadicView_Root_1000da410)
  ;
  local_358 = (undefined *)SwiftUI::_VariadicView::Tree::typeMetadataAccessor();
  local_368 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  FUN_100008ff4(&DAT_1000e4878,&DAT_1000a7af0);
  local_378 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  FUN_100008ff4(&DAT_1000e4880,&DAT_1000a7af8);
  local_360 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_348 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_328 = *(undefined8 *)(param_2 + 0x20);
  local_d0 = local_348;
  MVar6 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  MVar7 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  TVar11 = SwiftUI::_VariadicView::Tree::typeMetadataAccessor();
  MVar8 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  MVar9 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_3a8 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_390 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_e0 = local_390;
  local_d8 = FUN_100008ff4(&DAT_1000e4888,&DAT_1000a7b00);
  local_388 = (undefined *)SwiftUI::TupleContent::typeMetadataAccessor();
  uVar31 = FUN_1000097a0(&DAT_1000e4890,&DAT_1000e4860,&DAT_1000a7ad8,
                         PTR_SwiftUI__SwiftUI___LayoutRoot<undefined>_>SwiftUI___VariadicView_ViewRoot_1000da418
                        );
  uVar32 = *(undefined8 *)(param_2 + 0x38);
  local_3a0 = uVar31;
  local_340 = uVar32;
  local_398 = FUN_1000097a0(&DAT_1000e4898,&DAT_1000e4868,&DAT_1000a7ae0,puVar4);
  local_100 = uVar32;
  uStack_f8 = local_398;
  uVar32 = _swift_getWitnessTable(puVar3,MVar6.unknown,&local_100);
  uVar12 = FUN_1000097a0(&DAT_1000e4798,&DAT_1000e47a0,&DAT_1000a7860,
                         PTR_SwiftUI__SwiftUI___GeometryActionModifier<undefined>_>SwiftUI__ViewModifier_1000da730
                        );
  local_110 = uVar32;
  uStack_108 = uVar12;
  local_118 = _swift_getWitnessTable(puVar3,MVar7.unknown,&local_110);
  puVar2 = PTR__SwiftUI__SwiftUI___VariadicView__Tree<undefined,undefined>_>SwiftUI__View_1000da490;
  local_120 = uVar31;
  local_130 = _swift_getWitnessTable
                        (PTR__SwiftUI__SwiftUI___VariadicView__Tree<undefined,undefined>_>SwiftUI__View_1000da490
                         ,TVar11.unknown,&local_120);
  local_128 = uVar12;
  uVar31 = _swift_getWitnessTable(puVar3,MVar8.unknown,&local_130);
  uVar32 = FUN_1000097a0(&DAT_1000e48a0,&DAT_1000e4878,&DAT_1000a7af0,
                         PTR_SwiftUI__SwiftUI___ClipEffect<undefined>_>SwiftUI__ViewModifier_1000da408
                        );
  local_140 = uVar31;
  local_138 = uVar32;
  uVar31 = _swift_getWitnessTable(puVar3,MVar9.unknown,&local_140);
  uVar13 = FUN_1000097a0(&DAT_1000e48a8,&DAT_1000e4880,&DAT_1000a7af8,
                         PTR_SwiftUI__SwiftUI___OverlayModifier<undefined>_>SwiftUI__ViewModifier_1000da590
                        );
  local_150 = uVar31;
  local_148 = uVar13;
  uVar31 = _swift_getWitnessTable(puVar3,local_3a8,&local_150);
  uVar14 = FUN_100015578();
  local_160 = uVar31;
  local_158 = uVar14;
  local_f0 = _swift_getWitnessTable(puVar3,local_390,&local_160);
  local_e8 = FUN_1000155cc();
  puVar1 = 
  PTR__SwiftUI__SwiftUI__TupleContent<protocol_conformance_descriptor_for_<each_A_where_A:_SwiftUI_View>_SwiftUI_TupleContent<Pack_repeat_A_>_:_SwiftUI_View_in_SwiftUI>_>SwiftUI__View_1000da438
  ;
  local_168 = &local_f0;
  local_390 = 
  PTR__SwiftUI__SwiftUI__TupleContent<protocol_conformance_descriptor_for_<each_A_where_A:_SwiftUI_View>_SwiftUI_TupleContent<Pack_repeat_A_>_:_SwiftUI_View_in_SwiftUI>_>SwiftUI__View_1000da438
  ;
  _swift_getWitnessTable
            (PTR__SwiftUI__SwiftUI__TupleContent<protocol_conformance_descriptor_for_<each_A_where_A:_SwiftUI_View>_SwiftUI_TupleContent<Pack_repeat_A_>_:_SwiftUI_View_in_SwiftUI>_>SwiftUI__View_1000da438
             ,local_388,&local_168);
  HVar15 = SwiftUI::HStack::typeMetadataAccessor();
  local_c8 = HVar15.unknown;
  TVar16 = SwiftUI::TupleContent::typeMetadataAccessor();
  uVar26 = *(undefined8 *)(param_2 + 0x30);
  local_180 = local_398;
  local_188 = uVar26;
  local_198 = _swift_getWitnessTable(puVar3,local_350,&local_188);
  local_190 = uVar12;
  local_1a0 = _swift_getWitnessTable(puVar3,local_370,&local_198);
  local_1a8 = local_3a0;
  local_1b8 = _swift_getWitnessTable(puVar2,local_358,&local_1a8);
  uStack_1b0 = uVar12;
  local_1c8 = _swift_getWitnessTable(puVar3,local_368,&local_1b8);
  uStack_1c0 = uVar32;
  local_1d8 = _swift_getWitnessTable(puVar3,local_378,&local_1c8);
  uStack_1d0 = uVar13;
  local_1e8 = _swift_getWitnessTable(puVar3,local_360,&local_1d8);
  uStack_1e0 = uVar14;
  local_178 = _swift_getWitnessTable(puVar3,local_348,&local_1e8);
  local_348 = PTR_SwiftUI__SwiftUI__HStack<undefined>_>SwiftUI__View_1000da9b0;
  local_170 = _swift_getWitnessTable
                        (PTR_SwiftUI__SwiftUI__HStack<undefined>_>SwiftUI__View_1000da9b0,
                         HVar15.unknown);
  local_1f0 = &local_178;
  _swift_getWitnessTable(puVar1,TVar16.unknown,&local_1f0);
  LVar17 = SwiftUI::LabelGroup::typeMetadataAccessor();
  uVar31 = _swift_getWitnessTable
                     (PTR_SwiftUI__SwiftUI__LabelGroup<undefined>_>SwiftUI__View_1000da380,
                      LVar17.unknown);
  uVar32 = FUN_100015790();
  puVar1 = 
  PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_labelGroupStyle_v0<A_where_A1:_SwiftUI_LabelGroupStyle_v0>(A1)__>_some>>_1000da8e0
  ;
  puStack_278 = &DAT_1000d4cc0;
  local_280 = LVar17.unknown;
  local_270 = uVar31;
  uStack_268 = uVar32;
  _swift_getOpaqueTypeMetadata2
            (0xff,&local_280,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_labelGroupStyle_v0<A_where_A1:_SwiftUI_LabelGroupStyle_v0>(A1)__>_some>>_1000da8e0
             ,0);
  FUN_100008ff4(&DAT_1000e48f0,&DAT_1000ab280);
  MVar6 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  MVar7 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  puStack_278 = &DAT_1000d4cc0;
  local_280 = LVar17.unknown;
  local_270 = uVar31;
  uStack_268 = uVar32;
  uVar31 = _swift_getOpaqueTypeConformance2(&local_280,puVar1,1);
  uStack_1f8 = FUN_1000097a0(&DAT_1000e48f8,&DAT_1000e48f0,&DAT_1000ab280,puVar4);
  local_380 = puVar3;
  local_200 = uVar31;
  local_210 = _swift_getWitnessTable(puVar3,MVar6.unknown,&local_200);
  uStack_208 = local_330;
  _swift_getWitnessTable(puVar3,MVar7.unknown,&local_210);
  VVar18 = SwiftUI::VStack::typeMetadataAccessor();
  puStack_70 = PTR___type_metadata_for_SwiftUI_Spacer_1000da9d8;
  local_78 = VVar18.unknown;
  TVar16 = SwiftUI::TupleContent::typeMetadataAccessor();
  local_228 = _swift_getWitnessTable
                        (PTR_SwiftUI__SwiftUI__ZStack<undefined>_>SwiftUI__View_1000da9f0,local_338)
  ;
  local_220 = _swift_getWitnessTable
                        (PTR_SwiftUI__SwiftUI__VStack<undefined>_>SwiftUI__View_1000da9e8,
                         VVar18.unknown);
  local_218 = FUN_1000157e4();
  local_230 = &local_228;
  local_360 = (undefined *)_swift_getWitnessTable(local_390,TVar16.unknown,&local_230);
  HVar15 = SwiftUI::HStack::typeMetadataAccessor();
  local_358 = *(undefined **)(HVar15.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db468)
            (*(long *)((long)local_358 + 0x40) + 0xfU & 0xfffffffffffffff0);
  MVar6 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_350 = *(undefined **)(MVar6.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db468)
            (*(long *)((long)local_350 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar30 = ((long)puVar25 - extraout_x8_00) - extraout_x8_01;
  MVar7 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_338 = *(undefined **)(MVar7.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db468)
            (*(long *)((long)local_338 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar29 = lVar30 - extraout_x8_02;
  MVar8 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_320 = *(long *)(MVar8.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db468)(*(long *)(local_320 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar27 = lVar29 - extraout_x8_03;
  local_370 = (undefined *)lVar27;
  local_330 = (undefined *)SwiftUI::ModifiedContent::typeMetadataAccessor();
  lVar28 = *(long *)(local_330 + -8);
  VVar19.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000db468)(*(long *)(lVar28 + 0x40) + 0xfU & 0xfffffffffffffff0);
  local_368 = (undefined *)(lVar27 - extraout_x8_04);
  local_270 = local_308;
  uStack_268 = local_318;
  local_260 = local_328;
  uStack_258 = local_310;
  uStack_248 = local_340;
  local_250 = uVar26;
  VVar19 = SwiftUI::VerticalAlignment::get_center(VVar19);
  HVar20 = SwiftUI::HStack::_init(VVar19);
  SVar21 = SwiftUI::Edge::Set::get_leading(HVar20.unknown);
  uVar31 = _swift_getWitnessTable(local_348,HVar15.unknown);
  (extension_SwiftUI)::SwiftUI::View::_padding(SVar21);
  SVar21.unknown =
       (undefined *)
       (**(code **)((long)local_358 + 8))((long)puVar25 - extraout_x8_00,HVar15.unknown);
  SVar21 = SwiftUI::Edge::Set::get_trailing(SVar21);
  uVar32 = FUN_100015850();
  puVar1 = local_380;
  local_290 = uVar31;
  uStack_288 = uVar32;
  uVar31 = _swift_getWitnessTable(local_380,MVar6.unknown,&local_290);
  (extension_SwiftUI)::SwiftUI::View::_padding(SVar21);
  SVar21.unknown = (undefined *)(**(code **)((long)local_350 + 8))(lVar30,MVar6.unknown);
  SVar21 = SwiftUI::Edge::Set::get_vertical(SVar21);
  local_2a0 = uVar31;
  uStack_298 = uVar32;
  uVar31 = _swift_getWitnessTable(puVar1,MVar7.unknown,&local_2a0);
  puVar2 = local_370;
  (extension_SwiftUI)::SwiftUI::View::_padding(SVar21);
  AVar22.unknown = (undefined *)(**(code **)((long)local_338 + 8))(lVar29,MVar7.unknown);
  SwiftUI::Alignment::get_center(AVar22);
  local_2b0 = uVar31;
  uStack_2a8 = uVar32;
  uVar31 = _swift_getWitnessTable(puVar1,MVar8.unknown,&local_2b0);
  puVar3 = local_368;
  (extension_SwiftUI)::SwiftUI::View::_frame((Alignment)0x0);
  CVar23.unknown = (undefined *)(**(code **)(local_320 + 8))(puVar2,MVar8.unknown);
  SwiftUI::ContentShapeKinds::get_interaction(CVar23);
  puVar2 = local_330;
  local_2c0 = uVar31;
  uStack_2b8 = uVar10;
  uVar31 = _swift_getWitnessTable(puVar1,local_330,&local_2c0);
  auVar33 = FUN_1000158a4();
  (extension_SwiftUI)::SwiftUI::View::_contentShape
            (param_1,puVar25,auVar33._8_8_,0,puVar2,
             PTR___type_metadata_for_SwiftUI_Rectangle_1000daa78,uVar31,auVar33._0_8_);
  (**(code **)(lVar24 + 8))(puVar25,CVar5.unknown);
  (**(code **)(lVar28 + 8))(puVar3,puVar2);
  return;
}



