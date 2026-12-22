
/* WARNING: Removing unreachable block (ram,0x000100048ccc) */
/* WARNING: Removing unreachable block (ram,0x000100048c4c) */

void FUN_100048be0(undefined8 param_1)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  long extraout_x8;
  long lVar6;
  long extraout_x8_00;
  long lVar7;
  String SVar8;
  undefined1 auStack_90 [8];
  undefined8 local_88;
  long local_80;
  undefined *puStack_78;
  undefined8 local_70;
  undefined8 uStack_68;
  
  local_88 = param_1;
  lVar1 = FUN_100003d18(&DAT_1000e70c8,&DAT_1000ac0c8);
  lVar5 = *(long *)(lVar1 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbc28)(*(long *)(lVar5 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar2 = FUN_100003d18(&DAT_1000e70d0,&DAT_1000ac0d0);
  lVar6 = *(long *)(lVar2 + -8);
  (*(code *)PTR____chkstk_darwin_1000dbc28)(*(long *)(lVar6 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar7 = (long)(auStack_90 + -extraout_x8) - extraout_x8_00;
  FUN_100003d18(&DAT_1000e70d8,&DAT_1000ac0d8);
  FUN_1000097a0(&DAT_1000e70e0,&DAT_1000e70d8,&DAT_1000ac0d8,
                PTR_SwiftUI__SwiftUI__Label<undefined,undefined>_>SwiftUI__View_1000da998);
  SwiftUI::Button::_init();
  uVar3 = FUN_1000097a0(&DAT_1000e70e8,&DAT_1000e70c8,&DAT_1000ac0c8,
                        PTR_SwiftUI__SwiftUI__Button<undefined>_>SwiftUI__View_1000da9a8);
  uVar4 = FUN_100048e94();
  (extension_SwiftUI)::SwiftUI::View::_buttonStyle(lVar7,uVar4,lVar1,&DAT_1000d4d08,uVar3,uVar4);
  (**(code **)(lVar5 + 8))(auStack_90 + -extraout_x8,lVar1);
  puStack_78 = &DAT_1000d4d08;
  local_80 = lVar1;
  local_70 = uVar3;
  uStack_68 = uVar4;
  _swift_getOpaqueTypeConformance2
            (&local_80,
             PTR___opaque_type_descriptor_for_<<opaque_return_type_of_(extension_in_SwiftUI):SwiftUI_View_buttonStyle<A_where_A1:_SwiftUI_PrimitiveButtonStyle>(A1)__>_some>>_1000da878
             ,1);
  SVar8.bridgeObject = (void *)0xeb000000006e6f74;
  SVar8.str = (char *)0x7475622d656d6f68;
  (extension_SwiftUI)::SwiftUI::View::accessibilityIdentifier(SVar8);
  (**(code **)(lVar6 + 8))(lVar7,lVar2);
  return;
}



