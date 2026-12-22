
void FUN_10004afc0(undefined8 *param_1)

{
  MainActor *this;
  UnownedSerialExecutor UVar1;
  ulong uVar2;
  Image IVar3;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  String _internalSystemName;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 local_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined8 uStack_50;
  undefined8 uStack_48;
  undefined8 local_40;
  undefined8 uStack_38;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar1 = Swift::Actor::get_unownedExecutor();
  uVar2 = _swift_task_isCurrentExecutor();
  if ((uVar2 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/IntercomControl.swift",0x1e,1,0x11,UVar1.unknown,extraout_x1_00);
  }
  _internalSystemName.bridgeObject = (void *)0xe800000000000000;
  _internalSystemName.str = (char *)0x6d6f637265746e69;
  IVar3 = SwiftUI::Image::init(_internalSystemName);
  SwiftUI::Alignment::get_center((Alignment)IVar3.unknown);
  SwiftUI::_FlexFrameLayout::_init((Alignment)0x0);
  _swift_release_x20();
  param_1[8] = uStack_68;
  param_1[7] = uStack_70;
  param_1[10] = uStack_58;
  param_1[9] = local_60;
  param_1[0xc] = uStack_48;
  param_1[0xb] = uStack_50;
  param_1[0xe] = uStack_38;
  param_1[0xd] = local_40;
  param_1[2] = uStack_98;
  param_1[1] = local_a0;
  param_1[4] = uStack_88;
  param_1[3] = uStack_90;
  param_1[6] = uStack_78;
  param_1[5] = local_80;
  *param_1 = IVar3.unknown;
  return;
}



