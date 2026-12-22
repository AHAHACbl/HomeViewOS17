
/* WARNING: Removing unreachable block (ram,0x0001000476e0) */
/* WARNING: Removing unreachable block (ram,0x000100047760) */
/* WARNING: Removing unreachable block (ram,0x00010004765c) */

void FUN_100047604(undefined8 param_1)

{
  long lVar1;
  Bindable BVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  LocalizedStringKey LVar5;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  ulong uVar6;
  long lVar7;
  ulong uVar8;
  long lVar9;
  long lVar10;
  long lVar11;
  String stringLiteral;
  String SVar12;
  undefined8 auStack_100 [4];
  undefined1 auStack_e0 [8];
  long local_d8;
  long local_d0;
  long local_c8;
  long local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined4 local_98;
  undefined8 local_78;
  undefined8 uStack_70;
  undefined4 local_68;
  undefined8 extraout_x1;
  
  local_b8 = param_1;
  lVar1 = FUN_1000473d8(0);
  local_d8 = *(long *)(lVar1 + -8);
  lVar7 = *(long *)(local_d8 + 0x40);
  (*(code *)PTR____chkstk_darwin_1000dbc18)();
  BVar2.unknown = (undefined *)FUN_100003d18(&DAT_1000e6fc0,&DAT_1000abee0);
  lVar1 = *(long *)(BVar2.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dbc18)(*(long *)(lVar1 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar9 = (long)(auStack_e0 + -(lVar7 + 0xfU & 0xfffffffffffffff0)) - extraout_x8;
  local_d0 = FUN_100003d18(&DAT_1000e7088,&DAT_1000abf60);
  local_c0 = *(long *)(local_d0 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbc18)(*(long *)(local_c0 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar10 = lVar9 - extraout_x8_00;
  local_c8 = FUN_100003d18(&DAT_1000e7090,&DAT_1000abf68);
  (*(code *)PTR____chkstk_darwin_1000dbc18)
            (*(long *)(*(long *)(local_c8 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar11 = lVar10 - extraout_x8_01;
  SwiftUI::Bindable::get_projectedValue(BVar2);
  uVar3 = _swift_getKeyPath(&DAT_1000abf70);
  ___extension_in_SwiftUI__SwiftUI_Bindable<A_where_A:_AnyObject>_subscript_getter___<A>_dynamicMember__Swift_ReferenceWritableKeyPath<A,A1>___>_SwiftUI_Binding<A1>
            (&local_78,uVar3,BVar2.unknown);
  _swift_release_x22();
  (**(code **)(lVar1 + 8))(lVar9,BVar2.unknown);
  FUN_1000482d4();
  uVar6 = (ulong)*(byte *)(local_d8 + 0x50);
  uVar8 = uVar6 + 0x10 & (uVar6 ^ 0xffffffffffffffff);
  lVar9 = _swift_allocObject(&DAT_1000d6360,uVar8 + lVar7,uVar6 | 7);
  FUN_100048484(auStack_e0 + -(lVar7 + 0xfU & 0xfffffffffffffff0),lVar9 + uVar8);
  local_a8 = local_78;
  uStack_a0 = uStack_70;
  local_98 = local_68;
  local_b0 = 0x3f80000000000000;
  _swift_retain_x23();
  _swift_retain_x26();
  FUN_100003d18(&DAT_1000e70a0,&DAT_1000abfa0);
  uVar3 = FUN_1000097a0(&DAT_1000e70a8,&DAT_1000e70a0,&DAT_1000abfa0,
                        PTR_SwiftUI__SwiftUI__IDView<undefined,undefined>_>SwiftUI__View_1000da9b8);
  uVar4 = FUN_100048550();
  *(undefined8 *)(lVar11 + -0x18) = uVar4;
  *(undefined8 *)(lVar11 + -0x10) = uVar4;
  *(undefined8 *)(lVar11 + -0x20) = uVar3;
  (extension_SwiftUI)::SwiftUI::Slider::_init
            ((Binding<undefined>)&local_a8,(ClosedRange<undefined>)&local_b0);
  _swift_release_x26();
  _swift_release_x23();
  stringLiteral.bridgeObject = (void *)0x80000001000c9240;
  stringLiteral.str = (char *)0xd000000000000019;
  LVar5 = SwiftUI::LocalizedStringKey::init(stringLiteral);
  FUN_1000097a0(&DAT_1000e70b8,&DAT_1000e7088,&DAT_1000abf60,
                PTR_SwiftUI__SwiftUI__Slider<undefined,undefined>_>SwiftUI__View_1000da9c8);
  lVar1 = local_d0;
  (extension_SwiftUI)::SwiftUI::View::accessibilityLabel(LVar5);
  _swift_bridgeObjectRelease(lVar9);
  _swift_bridgeObjectRelease(extraout_x1);
  (**(code **)(local_c0 + 8))(lVar10,lVar1);
  SVar12.bridgeObject = (void *)0x80000001000c9260;
  SVar12.str = (char *)0xd000000000000011;
  (extension_SwiftUI)::SwiftUI::ModifiedContent::_accessibilityIdentifier(SVar12);
  FUN_1000485a4(lVar11);
  return;
}



