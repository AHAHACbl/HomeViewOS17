
void FUN_100048a10(undefined8 *param_1)

{
  long lVar1;
  MainActor *this;
  UnownedSerialExecutor UVar2;
  ulong uVar3;
  Image IVar4;
  SymbolRenderingMode SVar5;
  undefined8 uVar6;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  Image IVar7;
  String systemName;
  undefined1 auStack_f0 [8];
  undefined8 local_e8;
  undefined8 uStack_e0;
  undefined8 local_d8;
  undefined8 uStack_d0;
  undefined8 local_c8;
  undefined8 uStack_c0;
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  undefined8 uStack_80;
  undefined8 local_78;
  undefined8 uStack_70;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined1 local_48;
  
  lVar1 = FUN_100003d18(&DAT_1000e46f0,&DAT_1000a77b0);
  (*(code *)PTR____chkstk_darwin_1000dbc28)
            (*(long *)(*(long *)(lVar1 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  IVar7.unknown = auStack_f0 + -extraout_x8;
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar2 = Swift::Actor::get_unownedExecutor();
  uVar3 = _swift_task_isCurrentExecutor();
  if ((uVar3 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/HomeButton.swift",0x19,1,0x13,UVar2.unknown,extraout_x1_00);
  }
  systemName.bridgeObject = (void *)0xe700000000000000;
  systemName.str = (char *)0x74696b656d6f68;
  IVar4 = SwiftUI::Image::init(systemName);
  SwiftUI::SymbolRenderingMode::get_palette((SymbolRenderingMode)IVar4.unknown);
  SVar5 = SwiftUI::SymbolRenderingMode::typeMetadataAccessor();
  (**(code **)(*(long *)(SVar5.unknown + -8) + 0x38))(IVar7.unknown,0,1,SVar5.unknown);
  IVar4 = SwiftUI::Image::_symbolRenderingMode(IVar7);
  _swift_release_x23();
  FUN_100048fc8(IVar7.unknown);
  uVar6 = _swift_getKeyPath(&DAT_1000ac0e8);
  _swift_release_x20();
  local_e8 = uVar6;
  FUN_100008c24(&local_e8);
  param_1[0x10] = uStack_70;
  param_1[0xf] = local_78;
  param_1[0x12] = uStack_60;
  param_1[0x11] = local_68;
  param_1[0x14] = uStack_50;
  param_1[0x13] = local_58;
  param_1[8] = uStack_b0;
  param_1[7] = local_b8;
  param_1[10] = uStack_a0;
  param_1[9] = local_a8;
  param_1[0xc] = uStack_90;
  param_1[0xb] = local_98;
  param_1[0xe] = uStack_80;
  param_1[0xd] = local_88;
  param_1[2] = uStack_e0;
  param_1[1] = local_e8;
  param_1[4] = uStack_d0;
  param_1[3] = local_d8;
  *param_1 = IVar4.unknown;
  *(undefined1 *)(param_1 + 0x15) = local_48;
  param_1[6] = uStack_c0;
  param_1[5] = local_c8;
  return;
}



