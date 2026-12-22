
/* WARNING: Removing unreachable block (ram,0x000100060144) */
/* WARNING: Removing unreachable block (ram,0x000100060080) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x0001000603f4 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_10005ffd8(undefined8 param_1)

{
  long lVar1;
  FormatStyle FVar2;
  Date DVar3;
  undefined8 uVar4;
  Text TVar5;
  undefined *puVar6;
  undefined8 uVar7;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  long lVar8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x12;
  long lVar9;
  undefined8 uVar10;
  undefined1 *puVar11;
  long lVar12;
  long lVar13;
  String SVar14;
  String SVar15;
  undefined1 auStack_90 [8];
  undefined8 local_88;
  undefined *local_80;
  undefined1 local_70;
  undefined *local_68;
  
  local_88 = param_1;
  lVar1 = FUN_100003d18(&DAT_1000e7f30,&DAT_1000ad210);
  (*(code *)PTR____chkstk_darwin_1000dbe58)
            (*(long *)(*(long *)(lVar1 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  FVar2 = Foundation::Date::FormatStyle::typeMetadataAccessor();
  lVar8 = *(long *)(FVar2.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dbe58)(*(undefined8 *)(lVar8 + 0x40));
  puVar11 = auStack_90 + (-(extraout_x8_00 + 0xfU & 0xfffffffffffffff0) - extraout_x8);
  lVar1 = FUN_100003d18(&DAT_1000e6cd0,&DAT_1000abb60);
  (*(code *)PTR____chkstk_darwin_1000dbe58)
            (*(long *)(*(long *)(lVar1 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar9 = (long)puVar11 - extraout_x8_01;
  DVar3 = Foundation::Date::typeMetadataAccessor();
  lVar1 = *(long *)(DVar3.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dbe58)(*(undefined8 *)(lVar1 + 0x40));
  lVar13 = lVar9 - (extraout_x8_02 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_1000dbe58)();
  lVar12 = lVar13 - extraout_x12;
  FUN_10005fd9c(lVar9);
  (**(code **)(lVar1 + 0x30))(lVar9,1,DVar3.unknown);
  if ((int)DVar3.unknown == 1) {
    FUN_10000e934(lVar9,&DAT_1000e6cd0,&DAT_1000abb60);
    SwiftUI::TimeDataSource::get_currentDate((TimeDataSource)DVar3.unknown);
    if (DAT_1000e7f80 != -1) {
      _swift_once(&DAT_1000e7f80,FUN_1000622f0);
    }
    uVar4 = FUN_1000037b4(FVar2.unknown,&DAT_1000e7f88);
    (**(code **)(lVar8 + 0x10))(puVar11,uVar4,FVar2.unknown);
    uVar4 = FUN_1000633a0(&DAT_1000e7f58,PTR_typeMetadataAccessor_1000dab38,
                          PTR_Foundation__Foundation__Date__FormatStyle_>Foundation__DiscreteFormatStyle_1000dab28
                         );
    TVar5 = (extension_SwiftUI)::SwiftUI::Text::_init
                      (uVar4,puVar11,DVar3.unknown,FVar2.unknown,uVar4);
    local_70 = SUB81(DVar3.unknown,0);
    local_80 = TVar5.unknown;
    local_68 = FVar2.unknown;
    FUN_10003b4f0();
    uVar4 = local_88;
    SVar14.bridgeObject = (void *)0x80000001000c9970;
    SVar14.str = (char *)0xd000000000000018;
    (extension_SwiftUI)::SwiftUI::View::accessibilityIdentifier(SVar14);
    FUN_100036bb4(TVar5.unknown,extraout_x1,DVar3.unknown);
    _swift_bridgeObjectRelease(FVar2.unknown);
    uVar10 = 1;
  }
  else {
    (**(code **)(lVar1 + 0x20))(lVar12,lVar9,DVar3.unknown);
    (**(code **)(lVar1 + 0x10))(lVar13,lVar12,DVar3.unknown);
    if (DAT_1000e7f80 != -1) {
      _swift_once(&DAT_1000e7f80,FUN_1000622f0);
    }
    uVar4 = FUN_1000037b4(FVar2.unknown,&DAT_1000e7f88);
    (**(code **)(lVar8 + 0x10))(puVar11,uVar4,FVar2.unknown);
    puVar6 = (undefined *)
             FUN_1000633a0(&DAT_1000e7f68,PTR_typeMetadataAccessor_1000dab38,
                           PTR_Foundation__Foundation__Date__FormatStyle_>Foundation__FormatStyle_1000dab30
                          );
    uVar4 = FUN_1000633a0(&DAT_1000e7f70,PTR_typeMetadataAccessor_1000dab40,
                          PTR_Foundation__Foundation__Date_>Swift__Equatable_1000dab48);
    TVar5 = SwiftUI::Text::_init(uVar4,puVar11,FVar2.unknown,puVar6,uVar4);
    local_70 = SUB81(FVar2.unknown,0);
    local_80 = TVar5.unknown;
    local_68 = puVar6;
    FUN_10003b4f0();
    uVar4 = local_88;
    SVar15.bridgeObject = (void *)0x80000001000c9990;
    SVar15.str = (char *)0xd000000000000021;
    (extension_SwiftUI)::SwiftUI::View::accessibilityIdentifier(SVar15);
    (**(code **)(lVar1 + 8))(lVar12,DVar3.unknown);
    FUN_100036bb4(TVar5.unknown,extraout_x1_00,FVar2.unknown);
    _swift_bridgeObjectRelease(puVar6);
    uVar10 = 0;
  }
  uVar7 = FUN_100003d18(&DAT_1000e7f60,&DAT_1000ad220);
  _swift_storeEnumTagMultiPayload(uVar4,uVar7,uVar10);
  return;
}



