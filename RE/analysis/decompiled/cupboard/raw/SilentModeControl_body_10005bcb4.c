
/* WARNING: Removing unreachable block (ram,0x00010005bd20) */

void FUN_10005bcb4(void)

{
  undefined *puVar1;
  Binding<bool> BVar2;
  long lVar3;
  Bindable BVar4;
  MainActor *pMVar5;
  long lVar6;
  long lVar7;
  long extraout_x8;
  undefined1 auVar8 [16];
  String SVar9;
  Binding<bool> local_80;
  
  lVar3 = FUN_100003d18(&DAT_1000e7bd0,&DAT_1000acef8);
  lVar7 = *(long *)(lVar3 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbdc0)(*(long *)(lVar7 + 0x40) + 0xfU & 0xfffffffffffffff0);
  BVar4.unknown = (undefined *)FUN_100003d18(&DAT_1000e7b28,&DAT_1000ace80);
  SwiftUI::Bindable::get_wrappedValue(BVar4);
  BVar2.unknown = local_80.unknown;
  Swift::MainActor::typeMetadataAccessor();
  auVar8 = _swift_retain_x23();
  pMVar5 = Swift::MainActor::get_shared(auVar8._0_8_,auVar8._8_8_);
  lVar6 = _swift_allocObject(&DAT_1000d69d0,0x28,7);
  puVar1 = PTR___protocol_witness_table_for_Swift_MainActor___Swift_Actor_in_Swift_1000dae28;
  *(MainActor **)(lVar6 + 0x10) = pMVar5;
  *(undefined **)(lVar6 + 0x18) = puVar1;
  *(undefined **)(lVar6 + 0x20) = BVar2.unknown;
  auVar8 = _swift_retain_x23();
  pMVar5 = Swift::MainActor::get_shared(auVar8._0_8_,auVar8._8_8_);
  lVar6 = _swift_allocObject(&DAT_1000d69f8,0x28,7);
  *(MainActor **)(lVar6 + 0x10) = pMVar5;
  *(undefined **)(lVar6 + 0x18) = puVar1;
  *(undefined **)(lVar6 + 0x20) = BVar2.unknown;
  SwiftUI::Binding::init();
  _swift_release_x23();
  FUN_100003d18(&DAT_1000e7bd8,&DAT_1000acf00);
  FUN_10005ca80();
  SwiftUI::Toggle::_init(local_80);
  FUN_1000097a0(&DAT_1000e7bf8,&DAT_1000e7bd0,&DAT_1000acef8,
                PTR_SwiftUI__SwiftUI__Toggle<undefined>_>SwiftUI__View_1000da9e0);
  SVar9.bridgeObject = (void *)0x80000001000c9820;
  SVar9.str = (char *)0xd000000000000013;
  (extension_SwiftUI)::SwiftUI::View::accessibilityIdentifier(SVar9);
  (**(code **)(lVar7 + 8))((long)&local_80 - extraout_x8,lVar3);
  return;
}



