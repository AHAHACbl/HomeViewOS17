
/* WARNING: Removing unreachable block (ram,0x000100027f2c) */

void FUN_100027ebc(long param_1,undefined8 param_2,undefined8 param_3,TransitionPhase param_4)

{
  undefined8 *puVar1;
  undefined1 uVar2;
  undefined1 uVar3;
  long lVar4;
  TransitionPhase TVar5;
  bool bVar6;
  byte bVar7;
  uint uVar8;
  long lVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined *puVar12;
  EmptyVisualEffect EVar13;
  long extraout_x8;
  undefined8 uVar14;
  undefined1 uVar15;
  undefined8 *unaff_x20;
  double dVar16;
  double dVar17;
  undefined8 local_e0;
  long local_d8;
  undefined8 local_d0;
  long local_c8;
  long lStack_c0;
  long local_b8;
  undefined *local_b0;
  undefined8 uStack_a8;
  undefined8 local_a0;
  undefined8 uStack_98;
  long local_90 [2];
  
  local_d0 = param_2;
  local_b8 = param_1;
  lStack_c0 = FUN_100003d18(&DAT_1000e56b8,&DAT_1000a98c8);
  local_c8 = *(long *)(lStack_c0 + -8);
  (*(code *)PTR____chkstk_darwin_1000db7c8)(*(long *)(local_c8 + 0x40) + 0xfU & 0xfffffffffffffff0);
  local_d8 = (long)&local_e0 - extraout_x8;
  TVar5.value = FUN_10009e454(unaff_x20[4],*(undefined1 *)(unaff_x20 + 5));
  bVar6 = SwiftUI::TransitionPhase::___infix(TVar5,(TransitionPhase)0x1,param_4);
  uVar14 = unaff_x20[2];
  uVar15 = *(undefined1 *)(unaff_x20 + 3);
  dVar17 = 0.0;
  if (bVar6) {
    FUN_10009e618(uVar14,uVar15);
    dVar16 = (double)FUN_100032fec();
    _swift_release_x20();
    FUN_10009e618(uVar14,uVar15);
    dVar17 = (double)FUN_1000330f8();
    _swift_release_x20();
    if (dVar17 < dVar16) {
      dVar17 = dVar16;
    }
  }
  lVar9 = FUN_10009e618(uVar14,uVar15);
  uVar10 = _swift_getKeyPath(&DAT_1000a98d0);
  local_90[0] = lVar9;
  uVar11 = FUN_1000286a8(_TtC8CupBoard19CCPresentationState::__observationRegistrar,&DAT_1000e5608,
                         FUN_1000354b8,&TargetProtocolConformanceDescriptor_1000aa8dc);
  Observation::ObservationRegistrar::_access(local_90,uVar10,uVar11);
  _swift_release_x28();
  uVar3 = *(undefined1 *)(lVar9 + 0x73);
  _swift_release_x27();
  lVar9 = FUN_10009e618(uVar14,uVar15);
  uVar14 = _swift_getKeyPath(&DAT_1000a98f8);
  local_90[0] = lVar9;
  Observation::ObservationRegistrar::_access
            (_TtC8CupBoard19CCPresentationState::__observationRegistrar,local_90,uVar14,uVar11);
  _swift_release_x24();
  if ((*(byte *)(lVar9 + 0x31) & 1) == 0) {
    uVar14 = _swift_getKeyPath(&DAT_1000a9920);
    local_90[0] = lVar9;
    Observation::ObservationRegistrar::_access(local_90,uVar14,uVar11);
    _swift_release_x24();
    uVar15 = *(undefined1 *)(lVar9 + 0x30);
  }
  else {
    uVar15 = 1;
  }
  _swift_release_x19();
  uVar2 = 0;
  if (0.0 < dVar17) {
    uVar2 = uVar3;
  }
  uVar11 = *unaff_x20;
  uVar3 = *(undefined1 *)(unaff_x20 + 1);
  uVar8 = FUN_10009da9c(uVar11,uVar3);
  FUN_1000242d8(uVar2,uVar15,uVar8 & 1);
  local_e0 = FUN_100003d18(&DAT_1000e56c0,&DAT_1000a9948);
  FUN_100003d18(&DAT_1000e56c8,&DAT_1000a9950);
  FUN_1000097a0(&DAT_1000e56d0,&DAT_1000e56c0,&DAT_1000a9948,
                PTR_SwiftUI__SwiftUI___ViewModifier_Content<undefined>_>SwiftUI__View_1000da6e8);
  puVar12 = (undefined *)FUN_100008ff4(&DAT_1000e56d8,&DAT_1000a9958);
  uVar14 = FUN_100008ff4(&DAT_1000e5640,&DAT_1000a9730);
  uVar10 = FUN_1000097a0(&DAT_1000e56e0,&DAT_1000e56d8,&DAT_1000a9958,
                         PTR_SwiftUI__SwiftUI__PlaceholderContentView<undefined>_>SwiftUI__View_1000da6f0
                        );
  EVar13 = SwiftUI::EmptyVisualEffect::typeMetadataAccessor();
  uStack_a8 = FUN_1000286a8(&DAT_1000e54b8,PTR_typeMetadataAccessor_1000da5b0,
                            PTR_SwiftUI__SwiftUI__EmptyVisualEffect_>SwiftUI__VisualEffect_1000da5a8
                           );
  local_b0 = EVar13.unknown;
  uStack_98 = _swift_getOpaqueTypeConformance2
                        (&local_b0,
                         PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_VisualEffect_offset(x:_CoreGraphics_CGFloat,y:_CoreGraphics_CGFloat)__>_some>>_1000da440
                         ,1);
  local_b0 = puVar12;
  uStack_a8 = uVar14;
  local_a0 = uVar10;
  _swift_getOpaqueTypeConformance2
            (&local_b0,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_visualEffect<A_where_A1:_SwiftUI_VisualEffect>(_Sendable_(SwiftUI_EmptyVisualEffect,SwiftUI_GeometryProxy)__>_A1)__>_some>>_1000da8b8
             ,1);
  lVar9 = local_d8;
  (extension_SwiftUI)::SwiftUI::View::_animation();
  _swift_release_x28();
  bVar7 = FUN_10009da9c(uVar11,uVar3);
  uVar10 = unaff_x20[6];
  uVar14 = _swift_getKeyPath(&DAT_1000a9968);
  lVar4 = local_b8;
  (**(code **)(local_c8 + 0x20))(local_b8,lVar9,lStack_c0);
  lVar9 = FUN_100003d18(&DAT_1000e56e8,&DAT_1000a9990);
  puVar1 = (undefined8 *)(lVar4 + *(int *)(lVar9 + 0x24));
  *puVar1 = uVar14;
  *(undefined1 *)(puVar1 + 1) = 0;
  *(byte *)(puVar1 + 2) = bVar7 & 1;
  puVar1[3] = uVar10;
  return;
}



