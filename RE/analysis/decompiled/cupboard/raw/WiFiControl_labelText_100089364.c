
void FUN_100089364(undefined8 *param_1,undefined8 param_2,undefined8 param_3,uint param_4,
                  undefined8 param_5)

{
  bool bVar1;
  MainActor *this;
  UnownedSerialExecutor UVar2;
  ulong uVar3;
  LocalizedStringKey LVar4;
  Text TVar5;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  String stringLiteral;
  String stringLiteral_00;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar2 = Swift::Actor::get_unownedExecutor();
  uVar3 = _swift_task_isCurrentExecutor();
  if ((uVar3 & 1) == 0) {
    param_4 = 1;
    param_5 = 0x14;
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/WiFiControl.swift",0x1a,1,0x14,UVar2.unknown,extraout_x1_00);
  }
  if (DAT_1000e64e8 != -1) {
    _swift_once(&DAT_1000e64e8,FUN_100038a30);
  }
  bVar1 = DAT_1000f1528 != '\x01';
  if (bVar1) {
    stringLiteral_00.bridgeObject = (void *)0xe500000000000000;
    stringLiteral_00.str = (char *)0x69462d6957;
    LVar4 = SwiftUI::LocalizedStringKey::init(stringLiteral_00);
  }
  else {
    stringLiteral.bridgeObject = (void *)0xe400000000000000;
    stringLiteral.str = (char *)0x4e414c57;
    LVar4 = SwiftUI::LocalizedStringKey::init(stringLiteral);
  }
  uVar3 = (ulong)(param_4 & 1);
  TVar5 = SwiftUI::Text::_init(LVar4);
  _swift_release_x20();
  *param_1 = TVar5.unknown;
  param_1[1] = extraout_x1_01;
  param_1[2] = uVar3 & 0xff;
  param_1[3] = param_5;
  *(bool *)(param_1 + 4) = bVar1;
  return;
}



