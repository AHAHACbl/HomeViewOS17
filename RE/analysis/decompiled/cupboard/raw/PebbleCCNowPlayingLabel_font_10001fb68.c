
undefined * FUN_10001fb68(void)

{
  Design DVar1;
  long lVar2;
  ScaledMetric SVar3;
  Weight WVar4;
  Font FVar5;
  long extraout_x8;
  CGFloat size;
  undefined1 auStack_50 [16];
  
  lVar2 = FUN_100003d18(&DAT_1000e4920,&DAT_1000a8b30);
  (*(code *)PTR____chkstk_darwin_1000db5d8)
            (*(long *)(*(long *)(lVar2 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  SVar3.unknown = (undefined *)FUN_100003d18(&DAT_1000e4a28,&DAT_1000a7f90);
  WVar4.unknown = (undefined *)SwiftUI::ScaledMetric::get_wrappedValue(SVar3);
  SwiftUI::Font::Weight::get_medium(WVar4);
  DVar1 = SwiftUI::Font::Design::typeMetadataAccessor();
  (**(code **)(*(long *)((ulong)(byte)DVar1.value - 8) + 0x38))
            (auStack_50 + -extraout_x8,1,1,(ulong)(byte)DVar1.value);
  FVar5 = SwiftUI::Font::_system(size,(Font)0x0);
  FUN_10001e02c(auStack_50 + -extraout_x8);
  return FVar5.unknown;
}



