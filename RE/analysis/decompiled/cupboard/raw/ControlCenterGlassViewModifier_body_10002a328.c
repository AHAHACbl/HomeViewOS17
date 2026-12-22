
/* WARNING: Removing unreachable block (ram,0x00010002a6b4) */
/* WARNING: Removing unreachable block (ram,0x00010002a574) */
/* WARNING: Removing unreachable block (ram,0x00010002a40c) */
/* WARNING: Removing unreachable block (ram,0x00010002a488) */
/* WARNING: Removing unreachable block (ram,0x00010002a5fc) */
/* WARNING: Removing unreachable block (ram,0x00010002a7d4) */
/* WARNING: Removing unreachable block (ram,0x00010002a390) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x00010002aaf4 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_10002a328(undefined8 param_1,undefined8 param_2,long param_3)

{
  byte bVar1;
  _Glass with;
  _GlassEffectTransition _Var2;
  ContentEffect contentEffect;
  _Glass _Var3;
  long lVar4;
  _ViewModifier_Content _Var5;
  ModifiedContent MVar6;
  undefined8 uVar7;
  _Glass _Var8;
  undefined8 uVar9;
  ContentEffect CVar10;
  undefined8 uVar11;
  _Glass extraout_x1;
  _Glass extraout_x1_00;
  _GlassEffectTransition extraout_x1_01;
  long extraout_x8;
  long extraout_x8_00;
  undefined *puVar12;
  long lVar13;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long extraout_x8_04;
  long lVar14;
  long extraout_x8_05;
  long lVar15;
  undefined8 *puVar16;
  long extraout_x12;
  long extraout_x12_00;
  long extraout_x12_01;
  long lVar17;
  long unaff_x20;
  code *pcVar18;
  double dVar19;
  double dVar20;
  double dVar21;
  undefined auStack_1a0 [8];
  undefined8 local_198;
  uint local_18c;
  undefined8 local_188;
  undefined8 local_180;
  long local_178;
  _Glass local_170;
  undefined *local_168;
  long local_160;
  long local_158;
  long local_150;
  undefined8 local_148;
  undefined8 local_140;
  long local_138;
  long local_130;
  long local_128;
  long local_120;
  long local_118;
  long local_110;
  long local_108;
  long local_100;
  long local_f8;
  _GlassEffectTransition local_f0;
  ContentEffect local_e8;
  long local_e0;
  undefined8 local_d8;
  undefined *local_d0;
  long local_c8;
  undefined *puStack_c0;
  undefined8 local_b8;
  double local_b0;
  undefined *local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  
  local_d8 = param_2;
  local_b8 = param_1;
  puStack_c0 = (undefined *)SwiftUI::_GlassEffectTransition::ContentEffect::typeMetadataAccessor();
  local_c8 = *(long *)(puStack_c0 + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(undefined8 *)(local_c8 + 0x40));
  puVar12 = auStack_1a0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0);
  local_e8.unknown = puVar12;
  local_d0 = (undefined *)SwiftUI::_GlassEffectTransition::typeMetadataAccessor();
  local_e0 = *(long *)(local_d0 + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(undefined8 *)(local_e0 + 0x40));
  puVar12 = puVar12 + -(extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  local_f0.unknown = puVar12;
  _Var3 = SwiftUI::_Glass::typeMetadataAccessor();
  lVar13 = *(long *)(_Var3.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(undefined8 *)(lVar13 + 0x40));
  local_170.unknown = puVar12 + -(extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_1000db868)();
  lVar15 = (long)(puVar12 + -(extraout_x8_01 + 0xfU & 0xfffffffffffffff0)) - extraout_x12;
  local_178 = lVar15;
  (*(code *)PTR____chkstk_darwin_1000db868)();
  lVar15 = lVar15 - extraout_x12_00;
  local_130 = lVar15;
  (*(code *)PTR____chkstk_darwin_1000db868)();
  lVar15 = lVar15 - extraout_x12_01;
  lVar17 = *(long *)(param_3 + 0x10);
  local_108 = *(long *)(lVar17 + -8);
  local_100 = lVar15;
  (*(code *)PTR____chkstk_darwin_1000db868)(*(undefined8 *)(local_108 + 0x40));
  lVar15 = lVar15 - (extraout_x8_02 + 0xfU & 0xfffffffffffffff0);
  local_148 = *(undefined8 *)(param_3 + 0x18);
  lVar4 = FUN_10002d6ec(0,lVar17);
  local_128 = *(long *)(lVar4 + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(long *)(local_128 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  local_158 = lVar15 - extraout_x8_03;
  _swift_getWitnessTable(&TargetProtocolConformanceDescriptor_1000a9f80,param_3);
  _Var5 = SwiftUI::_ViewModifier_Content::typeMetadataAccessor();
  MVar6 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_150 = *(long *)(MVar6.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(long *)(local_150 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  lVar14 = (lVar15 - extraout_x8_03) - extraout_x8_04;
  local_168 = _Var5.unknown;
  local_160 = lVar14;
  uVar7 = _swift_getWitnessTable
                    (PTR_SwiftUI__SwiftUI___ViewModifier_Content<undefined>_>SwiftUI__View_1000da6e8
                     ,_Var5.unknown);
  local_118 = lVar4;
  uStack_90 = _swift_getWitnessTable(&TargetProtocolConformanceDescriptor_1000aa130,lVar4);
  local_180 = uVar7;
  local_98 = uVar7;
  local_140 = _swift_getWitnessTable
                        (PTR__SwiftUI__SwiftUI__ModifiedContent<undefined,undefined>_>SwiftUI__View_1000da530
                         ,MVar6.unknown,&local_98);
  local_a8 = MVar6.unknown;
  uStack_a0 = local_140;
  local_f8 = _swift_getOpaqueTypeMetadata2
                       (0,&local_a8,
                        PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View__glassEffectTransition(_:_SwiftUI__GlassEffectTransition,isEnabled:_Swift_Bool)__>_some>>_1000da8f8
                        ,0);
  local_110 = *(long *)(local_f8 + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(long *)(local_110 + 0x40) + 0xfU & 0xfffffffffffffff0)
  ;
  local_120 = lVar14 - extraout_x8_05;
  puVar16 = (undefined8 *)(unaff_x20 + *(int *)(param_3 + 0x2c));
  local_188 = *puVar16;
  local_18c = (uint)*(byte *)(puVar16 + 1);
  puVar12 = (undefined *)FUN_10009e618();
  dVar19 = (double)FUN_100032fec();
  dVar20 = (double)FUN_1000330f8();
  uVar7 = _swift_getKeyPath(&DAT_1000a9fd0);
  local_a8 = puVar12;
  local_198 = FUN_10002d724(_TtC8CupBoard19CCPresentationState::__observationRegistrar,
                            &DAT_1000e5608,FUN_1000354b8,
                            &TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(&local_a8,uVar7);
  _swift_release_x27();
  dVar21 = *(double *)(puVar12 + 0x38);
  _swift_release_x28();
  puVar16 = (undefined8 *)(local_108 + 0x10);
  local_138 = lVar15;
  local_108 = lVar17;
  (*(code *)*puVar16)(lVar15);
  if (DAT_1000e4108 != -1) {
    _swift_once(&DAT_1000e4108,FUN_1000036b8);
  }
  if (dVar20 < dVar19) {
    dVar20 = dVar19;
  }
  if (dVar21 < dVar20) {
    dVar21 = dVar20;
  }
  uVar7 = FUN_1000037b4(_Var3.unknown,&DAT_1000f13b8);
  lVar4 = local_178;
  _Var8.unknown = (undefined *)(**(code **)(lVar13 + 0x10))(local_178,uVar7,_Var3.unknown);
  with.unknown = local_170.unknown;
  SwiftUI::_Glass::get_identity(_Var8);
  lVar15 = local_130;
  dVar20 = 0.0;
  if (*(char *)(unaff_x20 + *(int *)(param_3 + 0x24)) == '\0') {
    dVar20 = 1.0;
  }
  SwiftUI::_Glass::mix(with,dVar20,extraout_x1);
  pcVar18 = *(code **)(lVar13 + 8);
  (*pcVar18)(with.unknown,_Var3.unknown);
  (*pcVar18)(lVar4,_Var3.unknown);
  puVar16 = (undefined8 *)(unaff_x20 + *(int *)(param_3 + 0x30));
  puVar12 = (undefined *)FUN_10009f084(*puVar16,*(undefined1 *)(puVar16 + 1));
  uVar7 = _swift_getKeyPath(&DAT_1000a9ff8);
  local_a8 = puVar12;
  uVar9 = FUN_10002d724(_TtC8CupBoard22ExpandedMenuStateModel::__observationRegistrar,&DAT_1000e4530
                        ,FUN_10000ac78,&TargetProtocolConformanceDescriptor_1000a72e8);
  Observation::ObservationRegistrar::_access(&local_a8,uVar7,uVar9);
  _swift_release_x21();
  bVar1 = puVar12[0x11];
  _swift_release_x19();
  lVar4 = local_100;
  SwiftUI::_Glass::interactive((bool)((bVar1 ^ 0xff) & 1),extraout_x1_00);
  (*pcVar18)(lVar15,_Var3.unknown);
  puVar16 = (undefined8 *)(unaff_x20 + *(int *)(param_3 + 0x28));
  uVar7 = *puVar16;
  FUN_10009da9c(uVar7,*(undefined1 *)(puVar16 + 1));
  lVar13 = local_158;
  FUN_10002ad04(local_158,dVar21,local_138,lVar4,(uint)uVar7 & 1,local_108,local_148);
  lVar15 = local_118;
  lVar4 = local_160;
  (extension_SwiftUI)::SwiftUI::View::_modifier(local_160,uVar7,local_168,local_118,local_180);
  CVar10.unknown = (undefined *)(**(code **)(local_128 + 8))(lVar13,lVar15);
  contentEffect.unknown = local_e8.unknown;
  SwiftUI::_GlassEffectTransition::ContentEffect::get_disabled(CVar10);
  _Var2.unknown = local_f0.unknown;
  SwiftUI::_GlassEffectTransition::materialize(contentEffect,extraout_x1_01);
  (**(code **)(local_c8 + 8))(contentEffect.unknown,puStack_c0);
  lVar13 = local_120;
  uVar7 = local_140;
  (extension_SwiftUI)::SwiftUI::View::__glassEffectTransition(_Var2,true);
  (**(code **)(local_e0 + 8))(_Var2.unknown,local_d0);
  (**(code **)(local_150 + 8))(lVar4,MVar6.unknown);
  uVar9 = FUN_10002a0e8(param_3);
  puVar12 = (undefined *)FUN_10009e618(local_188,local_18c);
  dVar21 = (double)FUN_100032fec();
  dVar20 = (double)FUN_1000330f8();
  if (dVar20 < dVar21) {
    dVar20 = dVar21;
  }
  uVar11 = _swift_getKeyPath(&DAT_1000a9fd0);
  local_a8 = puVar12;
  Observation::ObservationRegistrar::_access(&local_a8,uVar11,local_198);
  _swift_release_x22();
  dVar21 = *(double *)(puVar12 + 0x38);
  _swift_release_x21();
  local_b0 = dVar21;
  if (dVar21 < dVar20) {
    local_b0 = dVar20;
  }
  uStack_a0 = uVar7;
  local_a8 = MVar6.unknown;
  uVar7 = _swift_getOpaqueTypeConformance2
                    (&local_a8,
                     PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View__glassEffectTransition(_:_SwiftUI__GlassEffectTransition,isEnabled:_Swift_Bool)__>_some>>_1000da8f8
                     ,1);
  uVar11 = FUN_100016110();
  lVar4 = local_f8;
  (extension_SwiftUI)::SwiftUI::View::_animation
            (local_b8,uVar9,&local_b0,local_f8,
             PTR___type_metadata_for_CoreGraphics_CGFloat_1000dadb8,uVar7,uVar11);
  _swift_release_x19();
  (**(code **)(local_110 + 8))(lVar13,lVar4);
  return;
}



