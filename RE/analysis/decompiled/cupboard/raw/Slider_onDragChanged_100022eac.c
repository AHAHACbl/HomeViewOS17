
void FUN_100022eac(double param_1,double param_2,undefined8 param_3,long param_4)

{
  __int64 *p_Var1;
  MainActor *this;
  UnownedSerialExecutor UVar2;
  ulong uVar3;
  long lVar4;
  LazyState LVar5;
  SliderStyleConfiguration SVar6;
  code *pcVar7;
  GestureState GVar8;
  Value VVar9;
  State SVar10;
  SliderStyleConfiguration *this_00;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  double dVar11;
  double local_b8;
  double local_b0;
  char local_a8;
  State local_a0;
  __int64 _Stack_98;
  undefined1 local_90;
  __int64 local_88;
  __int64 local_80;
  __int64 _Stack_78;
  
  this = Swift::MainActor::typeMetadataAccessor();
  Swift::MainActor::get_shared(this,extraout_x1);
  UVar2 = Swift::Actor::get_unownedExecutor();
  uVar3 = _swift_task_isCurrentExecutor();
  if ((uVar3 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/PebbleCCVerticalSlider.swift",0x25,1,0x5b,UVar2.unknown,extraout_x1_00);
  }
  lVar4 = FUN_100020f2c(0);
  LVar5.unknown = (undefined *)FUN_100003d18(&DAT_1000e4918,&DAT_1000a9d80);
  SwiftUI::LazyState::get_wrappedValue(LVar5);
  if ((local_a0.generation & 1U) == 0) {
    local_a0.generation._0_1_ = 1;
    SVar6.unknown =
         (undefined *)SwiftUI::LazyState::set_wrappedValue((LazyState *)&local_a0,LVar5.unknown);
    pcVar7 = (code *)SwiftUI::SliderStyleConfiguration::_get_onEditingChanged(SVar6);
    (*pcVar7)(1);
    _swift_release_x20();
  }
  p_Var1 = (__int64 *)(param_4 + *(int *)(lVar4 + 0x1c));
  local_90 = (undefined1)p_Var1[2];
  local_88 = p_Var1[3];
  _Stack_98 = p_Var1[1];
  local_a0.generation = *p_Var1;
  _Stack_78 = p_Var1[5];
  local_80 = p_Var1[4];
  GVar8.unknown = (undefined *)FUN_100003d18(&DAT_1000e5448,&DAT_1000a8ec8);
  VVar9.unknown = (undefined *)SwiftUI::GestureState::get_wrappedValue(GVar8);
  if (local_a8 == '\x01') {
    VVar9.unknown = (undefined *)SwiftUI::DragGesture::Value::get_startLocation(VVar9);
    local_b0 = param_2;
  }
  SwiftUI::DragGesture::Value::get_location(VVar9);
  p_Var1 = (__int64 *)(param_4 + *(int *)(lVar4 + 0x18));
  local_a0.generation = *p_Var1;
  _Stack_98 = p_Var1[1];
  SVar10.generation = FUN_100003d18(&DAT_1000e5428,&DAT_1000a8eb8);
  SwiftUI::State::get_wrappedValue(SVar10);
  if (DAT_1000e5368 != -1) {
    _swift_once(&DAT_1000e5368,FUN_1000215e0);
  }
  dVar11 = local_b8 - (param_2 - local_b0) / param_1;
  local_a0.generation = (__int64)dVar11;
  if (dVar11 < 1.0 - DAT_1000e5370) {
    local_a0.generation = (__int64)(1.0 - DAT_1000e5370);
  }
  if (DAT_1000e5370 <= (double)local_a0.generation) {
    local_a0.generation = (__int64)DAT_1000e5370;
  }
  this_00 = (SliderStyleConfiguration *)
            SwiftUI::State::set_wrappedValue(&local_a0,SVar10.generation);
  if (dVar11 < 0.0) {
    dVar11 = 0.0;
  }
  dVar11 = (double)NEON_fminnm(dVar11,0x3ff0000000000000);
  SwiftUI::SliderStyleConfiguration::set_value(this_00,dVar11);
  _swift_release_x21();
  return;
}



