
void FUN_10004aed4(undefined8 *param_1,undefined8 param_2,undefined8 param_3,byte param_4,
                  undefined8 param_5)

{
  MainActor *this;
  UnownedSerialExecutor UVar1;
  ulong uVar2;
  LocalizedStringKey LVar3;
  Text TVar4;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  String stringLiteral;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar1 = Swift::Actor::get_unownedExecutor();
  uVar2 = _swift_task_isCurrentExecutor();
  if ((uVar2 & 1) == 0) {
    param_4 = 1;
    param_5 = 0xf;
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/IntercomControl.swift",0x1e,1,0xf,UVar1.unknown,extraout_x1_00);
  }
  stringLiteral.bridgeObject = (void *)0xe800000000000000;
  stringLiteral.str = (char *)0x6d6f637265746e49;
  LVar3 = SwiftUI::LocalizedStringKey::init(stringLiteral);
  param_4 = param_4 & 1;
  TVar4 = SwiftUI::Text::_init(LVar3);
  _swift_release_x20();
  *param_1 = TVar4.unknown;
  param_1[1] = extraout_x1_01;
  *(byte *)(param_1 + 2) = param_4;
  param_1[3] = param_5;
  return;
}



