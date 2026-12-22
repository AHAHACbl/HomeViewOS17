
void FUN_1000953a0(void)

{
  MainActor *this;
  UnownedSerialExecutor UVar1;
  ulong uVar2;
  __int64 _Var3;
  undefined8 uVar4;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  State local_38;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar1 = Swift::Actor::get_unownedExecutor();
  uVar2 = _swift_task_isCurrentExecutor();
  if ((uVar2 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0xed,UVar1.unknown,extraout_x1_00);
  }
  _Var3 = FUN_10008e8fc();
  FUN_10008e5d4(0);
  local_38.generation = _Var3;
  uVar4 = FUN_100003d18(&DAT_1000e9f08,&DAT_1000b0250);
  SwiftUI::State::set_wrappedValue(&local_38,uVar4);
  _swift_release_x21();
  return;
}



