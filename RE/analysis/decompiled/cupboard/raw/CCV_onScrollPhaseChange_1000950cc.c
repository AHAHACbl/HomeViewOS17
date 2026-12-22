
/* WARNING: Removing unreachable block (ram,0x00010009513c) */

void FUN_1000950cc(undefined1 param_1 [16],double param_2,undefined8 param_3,undefined8 param_4,
                  ScrollPhase param_5,ScrollPhase param_6,uint param_7,long param_8)

{
  undefined1 uVar1;
  code *pcVar2;
  bool bVar3;
  ScrollGeometry SVar4;
  MainActor *this;
  UnownedSerialExecutor UVar5;
  ulong uVar6;
  long lVar7;
  ScrollGeometry SVar8;
  ScrollPhaseChangeContext SVar9;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  double extraout_x1_01;
  long lVar10;
  long extraout_x8;
  long extraout_x12;
  ulong unaff_x30;
  undefined8 extraout_d0;
  double extraout_d0_00;
  undefined1 auVar11 [16];
  undefined1 auStack_90 [8];
  MainActor *local_88;
  
  SVar4 = SwiftUI::ScrollGeometry::typeMetadataAccessor();
  lVar10 = *(long *)(SVar4.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(lVar10 + 0x40));
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  this = Swift::MainActor::typeMetadataAccessor();
  local_88 = Swift::MainActor::get_shared(this,extraout_x1);
  UVar5 = Swift::Actor::get_unownedExecutor();
  uVar6 = _swift_task_isCurrentExecutor();
  if ((uVar6 & 1) == 0) {
    param_7 = 1;
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0xdf,UVar5.unknown,extraout_x1_00);
  }
  lVar7 = FUN_10009e618(*(undefined8 *)(param_8 + 0xb0),*(undefined1 *)(param_8 + 0xb8));
  uVar1 = *(undefined1 *)(lVar7 + 0x70);
  *(__int8 *)(lVar7 + 0x70) = param_6.value;
  FUN_100034a80(uVar1);
  _swift_release_x20();
  auVar11 = FUN_1000044b0();
  lVar7 = HomeUI2::ControlCenterRecommendationModel::_get_recommendationList
                    (auVar11._0_8_,auVar11._8_8_);
  _swift_release_x20();
  uVar6 = *(ulong *)(lVar7 + 0x10);
  _swift_bridgeObjectRelease(lVar7);
  if ((2 < uVar6) &&
     (bVar3 = SwiftUI::ScrollPhase::___infix(param_5,(ScrollPhase)0x2,(ScrollPhase)(__int8)param_7),
     bVar3)) {
    SVar9.unknown._0_1_ =
         SwiftUI::ScrollPhase::___infix(param_6,(ScrollPhase)0x4,(ScrollPhase)(__int8)param_7);
    SVar9.unknown._1_7_ = 0;
    if (!SVar9.unknown._0_1_) {
      SVar8 = SwiftUI::ScrollPhaseChangeContext::get_geometry(SVar9);
      SwiftUI::ScrollGeometry::get_visibleRect(SVar8);
      pcVar2 = *(code **)(lVar10 + 8);
      (*pcVar2)((long)(auStack_90 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0)) - extraout_x12,
                SVar4.unknown);
      SVar9.unknown = (undefined *)_CGRectGetMaxY(extraout_d0,param_2,param_3,param_4);
      SVar8 = SwiftUI::ScrollPhaseChangeContext::get_geometry(SVar9);
      SwiftUI::ScrollGeometry::get_contentSize(SVar8);
      SVar9.unknown =
           (undefined *)
           (*pcVar2)(auStack_90 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),SVar4.unknown);
      SwiftUI::ScrollPhaseChangeContext::_get_velocity(SVar9);
      if ((((param_7 & 0xff) != 1) && (20.0 < extraout_d0_00 - param_2)) && (0.0 < extraout_x1_01))
      {
        FUN_100030c68(0xd000000000000019,0x80000001000c92e0);
      }
      _swift_release(local_88);
      return;
    }
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
    _swift_release(local_88);
    return;
  }
                    /* WARNING: Does not return */
  pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x1000952a0);
  (*pcVar2)();
}



