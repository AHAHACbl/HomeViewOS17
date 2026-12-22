
/* WARNING: Removing unreachable block (ram,0x000100087248) */
/* WARNING: Removing unreachable block (ram,0x0001000871c4) */

void FUN_100087168(long param_1)

{
  undefined8 *puVar1;
  bool bVar2;
  ulong uVar3;
  long lVar4;
  Bindable BVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  Animation AVar8;
  LazyState LVar9;
  LocalizedStringKey LVar10;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long lVar11;
  undefined4 uVar12;
  undefined8 unaff_x20;
  undefined1 *puVar13;
  long lVar14;
  long lVar15;
  ulong uVar16;
  String stringLiteral;
  String SVar17;
  long alStack_110 [4];
  long local_e8;
  undefined1 auStack_e4 [4];
  long local_e0;
  long local_d8;
  ulong local_d0;
  long lStack_c8;
  undefined1 *local_c0;
  long local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined4 local_98;
  ulong local_90 [2];
  undefined8 local_78;
  undefined8 uStack_70;
  undefined4 local_68;
  undefined8 extraout_x1;
  
  local_b8 = param_1;
  lVar4 = FUN_100086f58(0);
  local_c0 = *(undefined1 **)(lVar4 + -8);
  lVar14 = *(long *)((long)local_c0 + 0x40);
  (*(code *)PTR____chkstk_darwin_1000dc058)();
  puVar13 = &stack0xffffffffffffff10 + -(lVar14 + 0xfU & 0xfffffffffffffff0);
  BVar5.unknown = (undefined *)FUN_100003d18(&DAT_1000e9848,&DAT_1000af908);
  lVar4 = *(long *)(BVar5.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dc058)(*(long *)(lVar4 + 0x40) + 0xfU & 0xfffffffffffffff0);
  local_e0 = FUN_100003d18(&DAT_1000e9900,&DAT_1000af978);
  (*(code *)PTR____chkstk_darwin_1000dc058)
            (*(long *)(*(long *)(local_e0 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar15 = ((long)puVar13 - extraout_x8) - extraout_x8_00;
  local_d8 = FUN_100003d18(&DAT_1000e9908,&DAT_1000af980);
  (*(code *)PTR____chkstk_darwin_1000dc058)
            (*(long *)(*(long *)(local_d8 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar11 = lVar15 - extraout_x8_01;
  local_e8 = lVar11;
  SwiftUI::Bindable::get_projectedValue(BVar5);
  uVar6 = _swift_getKeyPath(&DAT_1000af988);
  ___extension_in_SwiftUI__SwiftUI_Bindable<A_where_A:_AnyObject>_subscript_getter___<A>_dynamicMember__Swift_ReferenceWritableKeyPath<A,A1>___>_SwiftUI_Binding<A1>
            (&local_78,uVar6,BVar5.unknown);
  _swift_release_x25();
  (**(code **)(lVar4 + 8))((long)puVar13 - extraout_x8,BVar5.unknown);
  FUN_1000881b4();
  local_d0 = (ulong)*(byte *)((long)local_c0 + 0x50);
  uVar16 = local_d0 + 0x10 & (local_d0 ^ 0xffffffffffffffff);
  lStack_c8 = lVar14;
  lVar4 = _swift_allocObject(&DAT_1000d7968,uVar16 + lVar14,local_d0 | 7);
  local_c0 = puVar13;
  FUN_100088214(puVar13,lVar4 + uVar16);
  local_a8 = local_78;
  uStack_a0 = uStack_70;
  local_98 = local_68;
  local_b0 = 0x3f80000000000000;
  _swift_retain_x22();
  _swift_retain_x21();
  FUN_100003d18(&DAT_1000e70a0,&DAT_1000abfa0);
  uVar6 = FUN_1000097a0(&DAT_1000e70a8,&DAT_1000e70a0,&DAT_1000abfa0,
                        PTR_SwiftUI__SwiftUI__IDView<undefined,undefined>_>SwiftUI__View_1000da9b8);
  uVar7 = FUN_100048550();
  *(undefined8 *)(lVar11 + -0x18) = uVar7;
  *(undefined8 *)(lVar11 + -0x10) = uVar7;
  *(undefined8 *)(lVar11 + -0x20) = uVar6;
  (extension_SwiftUI)::SwiftUI::Slider::_init
            ((Binding<undefined>)&local_a8,(ClosedRange<undefined>)&local_b0);
  _swift_release_x21();
  AVar8.unknown = (undefined *)_swift_release_x22();
  AVar8 = SwiftUI::Animation::get_easeInOut(AVar8);
  LVar9.unknown = (undefined *)FUN_100003d18(&DAT_1000e4918,&DAT_1000a9d80);
  SwiftUI::LazyState::get_wrappedValue(LVar9);
  bVar2 = (local_90[0] & 1) == 0;
  if (bVar2) {
    SwiftUI::Bindable::get_wrappedValue(BVar5);
    uVar6 = _swift_getKeyPath(&DAT_1000af9b0);
    uVar7 = FUN_100088860(_TtC8CupBoard11VolumeModel::__observationRegistrar,&DAT_1000e4388,
                          FUN_1000862f0,&TargetProtocolConformanceDescriptor_1000af84c);
    Observation::ObservationRegistrar::_access(local_90,uVar6,uVar7);
    _swift_release_x19();
    uVar12 = *(undefined4 *)(local_90[0] + 0x14);
    _swift_release_x21();
  }
  else {
    uVar12 = 0;
  }
  puVar1 = (undefined8 *)(lVar15 + *(int *)(local_e0 + 0x24));
  *puVar1 = AVar8.unknown;
  *(undefined4 *)(puVar1 + 1) = uVar12;
  *(bool *)((long)puVar1 + 0xc) = !bVar2;
  stringLiteral.bridgeObject = (void *)0x80000001000c9eb0;
  stringLiteral.str = (char *)0xd000000000000015;
  LVar10 = SwiftUI::LocalizedStringKey::init(stringLiteral);
  FUN_1000882e8();
  lVar11 = local_e8;
  (extension_SwiftUI)::SwiftUI::View::accessibilityLabel(LVar10);
  _swift_bridgeObjectRelease(lVar4);
  _swift_bridgeObjectRelease(extraout_x1);
  FUN_10000e934(lVar15,&DAT_1000e9900,&DAT_1000af978);
  lVar14 = local_b8;
  SVar17.bridgeObject = (void *)0xed0000726564696c;
  SVar17.str = (char *)0x732d656d756c6f76;
  (extension_SwiftUI)::SwiftUI::ModifiedContent::_accessibilityIdentifier(SVar17);
  FUN_10000e934(lVar11,&DAT_1000e9908,&DAT_1000af980);
  puVar13 = local_c0;
  FUN_1000881b4(unaff_x20,local_c0);
  lVar4 = lStack_c8;
  uVar3 = local_d0;
  lVar11 = _swift_allocObject(&DAT_1000d7990,uVar16 + lStack_c8,local_d0 | 7);
  FUN_100088214(puVar13,lVar11 + uVar16);
  lVar15 = FUN_100003d18(&DAT_1000e9930,&DAT_1000af9e0);
  puVar1 = (undefined8 *)(lVar14 + *(int *)(lVar15 + 0x24));
  *puVar1 = FUN_1000883cc;
  puVar1[1] = lVar11;
  puVar1[2] = 0;
  puVar1[3] = 0;
  FUN_1000881b4(unaff_x20,puVar13);
  lVar4 = _swift_allocObject(&DAT_1000d79b8,uVar16 + lVar4,uVar3 | 7);
  FUN_100088214(puVar13,lVar4 + uVar16);
  lVar11 = FUN_100003d18(&DAT_1000e9938,&DAT_1000af9e8);
  puVar1 = (undefined8 *)(lVar14 + *(int *)(lVar11 + 0x24));
  *puVar1 = 0;
  puVar1[1] = 0;
  puVar1[2] = FUN_1000885f8;
  puVar1[3] = lVar4;
  return;
}



