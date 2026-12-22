
/* WARNING: Removing unreachable block (ram,0x0001000385f0) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100038594(void)

{
  undefined4 uVar1;
  RGBColorSpace RVar2;
  Color CVar4;
  Color CVar5;
  undefined8 uVar6;
  Color CVar7;
  UnitPoint UVar8;
  Gradient gradient;
  Color CVar9;
  Color CVar10;
  UnitPoint startPoint;
  UnitPoint endPoint;
  long lVar11;
  long extraout_x8;
  undefined1 *puVar12;
  code *pcVar13;
  undefined1 auStack_a0 [8];
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  undefined8 uStack_80;
  undefined8 local_78;
  undefined *puVar3;
  
  RVar2 = SwiftUI::Color::RGBColorSpace::typeMetadataAccessor();
  puVar3 = (undefined *)(ulong)(byte)RVar2.value;
  lVar11 = *(long *)(puVar3 + -8);
  CVar4.unknown = (undefined *)(*PTR____chkstk_darwin_1000dba18)(*(undefined8 *)(lVar11 + 0x40));
  puVar12 = auStack_a0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0);
  CVar4 = SwiftUI::Color::get_white(CVar4);
  uVar1 = *(undefined4 *)
           PTR___enum_case_for_SwiftUI_Color_RGBColorSpace_sRGB_SwiftUI_Color_RGBColorSpace_Type___>_SwiftUI_Color_RGBColorSpace_1000da948
  ;
  pcVar13 = *(code **)(lVar11 + 0x68);
  (*pcVar13)(puVar12,uVar1,puVar3);
  RVar2.value = (__int8)puVar12;
  CVar5 = SwiftUI::Color::init(RVar2,0.6039215686274509,0.6039215686274509,0.6039215686274509,1.0);
  uVar6 = FUN_100003d18(&DAT_1000e4978,&DAT_1000a7ba8);
  lVar11 = _swift_allocObject(uVar6,0x30,7);
  *(undefined8 *)(lVar11 + 0x18) = 4;
  *(undefined8 *)(lVar11 + 0x10) = 2;
  (*pcVar13)(puVar12,uVar1,puVar3);
  CVar7 = SwiftUI::Color::init(RVar2,0.6901960784313725,0.6901960784313725,0.7058823529411765,1.0);
  *(undefined **)(lVar11 + 0x20) = CVar7.unknown;
  endPoint.unknown = puVar3;
  (*pcVar13)(puVar12,uVar1);
  CVar7 = SwiftUI::Color::init(RVar2,0.5568627450980392,0.5607843137254902,0.5764705882352941,1.0);
  *(undefined **)(lVar11 + 0x28) = CVar7.unknown;
  UVar8 = SwiftUI::UnitPoint::get_top(CVar7.unknown);
  SwiftUI::UnitPoint::get_bottom(UVar8);
  gradient = SwiftUI::Gradient::init();
  SwiftUI::LinearGradient::init(gradient,startPoint,endPoint);
  (*pcVar13)(puVar12,uVar1,puVar3);
  CVar7 = SwiftUI::Color::init
                    (RVar2,0.30980392156862746,0.30980392156862746,0.30980392156862746,1.0);
  (*pcVar13)(puVar12,uVar1,puVar3);
  CVar9 = SwiftUI::Color::init(RVar2,0.6549019607843137,0.6549019607843137,0.6549019607843137,1.0);
  CVar10 = SwiftUI::Color::get_white(CVar9);
  CVar10 = SwiftUI::Color::opacity(0.12,CVar10);
  _swift_release_x22();
  uRam00000001000e6448 = 0x4031000000000000;
  _DAT_1000e6440 = 0x4022000000000000;
  uRam00000001000e6458 = 0x4053000000000000;
  _DAT_1000e6450 = 0x4020000000000000;
  uRam00000001000e6468 = 0x402c000000000000;
  _DAT_1000e6460 = 0x4039000000000000;
  _DAT_1000e6490 = uStack_90;
  _DAT_1000e6488 = local_98;
  DAT_1000e6470 = 0x4040000000000000;
  DAT_1000e6478 = CVar4.unknown;
  DAT_1000e6480 = CVar5.unknown;
  _DAT_1000e64a0 = uStack_80;
  _DAT_1000e6498 = local_88;
  DAT_1000e64a8 = local_78;
  DAT_1000e64b0 = CVar7.unknown;
  _DAT_1000e64c0 = 0x4040000000000000;
  _DAT_1000e64b8 = 0x3fd3333333333333;
  DAT_1000e64c8 = CVar9.unknown;
  DAT_1000e64d0 = 0x4024000000000000;
  DAT_1000e64d8 = CVar10.unknown;
  return;
}



