
/* WARNING: Removing unreachable block (ram,0x00010004b14c) */

void FUN_10004b0e0(void)

{
  long lVar1;
  long lVar2;
  long extraout_x8;
  String SVar3;
  
  lVar1 = FUN_100003d18(&DAT_1000e7260,&DAT_1000acc70);
  lVar2 = *(long *)(lVar1 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbc70)(*(long *)(lVar2 + 0x40) + 0xfU & 0xfffffffffffffff0);
  FUN_100003d18(&DAT_1000e7268,&DAT_1000ac830);
  FUN_1000097a0(&DAT_1000e7270,&DAT_1000e7268,&DAT_1000ac830,
                PTR_SwiftUI__SwiftUI__Label<undefined,undefined>_>SwiftUI__View_1000da998);
  SwiftUI::Button::_init();
  FUN_1000097a0(&DAT_1000e7278,&DAT_1000e7260,&DAT_1000acc70,
                PTR_SwiftUI__SwiftUI__Button<undefined>_>SwiftUI__View_1000da9a8);
  SVar3.bridgeObject = (void *)0x80000001000c9350;
  SVar3.str = (char *)0xd000000000000010;
  (extension_SwiftUI)::SwiftUI::View::accessibilityIdentifier(SVar3);
  (**(code **)(lVar2 + 8))(&stack0xffffffffffffffa0 + -extraout_x8,lVar1);
  return;
}



