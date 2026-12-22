
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x000100092dd4 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_100092bc4(long param_1)

{
  undefined8 *puVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  MainActor *this;
  UnownedSerialExecutor UVar5;
  ulong uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x12;
  long extraout_x12_00;
  long lVar10;
  long lVar11;
  long lVar12;
  long lVar13;
  long lVar14;
  MainActor *apMStack_80 [2];
  long local_70;
  long local_68;
  
  local_68 = param_1;
  local_70 = FUN_100003d18(&DAT_1000ea098,&DAT_1000b0610);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)
            (*(long *)(*(long *)(local_70 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar10 = (long)apMStack_80 - extraout_x8;
  lVar3 = FUN_100086f58(0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(*(long *)(lVar3 + -8) + 0x40));
  lVar12 = lVar10 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  lVar11 = lVar12 - extraout_x12;
  lVar4 = FUN_1000473d8(0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)(*(undefined8 *)(*(long *)(lVar4 + -8) + 0x40));
  lVar14 = lVar11 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_1000dc1a8)();
  lVar13 = lVar14 - extraout_x12_00;
  this = Swift::MainActor::typeMetadataAccessor();
  apMStack_80[1] = Swift::MainActor::get_shared(this,extraout_x1);
  UVar5 = Swift::Actor::get_unownedExecutor();
  uVar6 = _swift_task_isCurrentExecutor();
  if ((uVar6 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/ControlCenterView.swift",0x20,1,0x79,UVar5.unknown,extraout_x1_00);
  }
  FUN_100004120();
  uVar7 = FUN_100046a98(0);
  uVar8 = FUN_100096a18(&DAT_1000e6fa8,FUN_100046a98,&TargetProtocolConformanceDescriptor_1000abe54)
  ;
  (extension_SwiftUI)::SwiftUI::Bindable::_init(lVar13,uVar8,uVar7,uVar8);
  puVar1 = (undefined8 *)(lVar13 + *(int *)(lVar4 + 0x14));
  uVar7 = _swift_getKeyPath(&DAT_1000b05a0);
  *puVar1 = uVar7;
  uVar7 = FUN_100003d18(&DAT_1000e7098,&DAT_1000b05d0);
  _swift_storeEnumTagMultiPayload(puVar1,uVar7,0);
  puVar1 = (undefined8 *)(lVar13 + *(int *)(lVar4 + 0x18));
  uVar8 = _swift_getKeyPath(&DAT_1000b02c0);
  *puVar1 = uVar8;
  *(undefined1 *)(puVar1 + 1) = 0;
  FUN_10000420c();
  uVar8 = FUN_1000862f0(0);
  uVar9 = FUN_100096a18(&DAT_1000e4388,FUN_1000862f0,&TargetProtocolConformanceDescriptor_1000af84c)
  ;
  (extension_SwiftUI)::SwiftUI::Bindable::_init(lVar11,uVar9,uVar8,uVar9);
  SwiftUI::LazyState::_init();
  puVar1 = (undefined8 *)(lVar11 + *(int *)(lVar3 + 0x18));
  uVar8 = _swift_getKeyPath(&DAT_1000b0618);
  *puVar1 = uVar8;
  uVar8 = FUN_100003d18(&DAT_1000e9910,&DAT_1000b0d10);
  _swift_storeEnumTagMultiPayload(puVar1,uVar8,0);
  puVar1 = (undefined8 *)(lVar11 + *(int *)(lVar3 + 0x1c));
  uVar8 = _swift_getKeyPath(&DAT_1000b05a0);
  *puVar1 = uVar8;
  _swift_storeEnumTagMultiPayload(puVar1,uVar7,0);
  FUN_100096a88(lVar13,lVar14,FUN_1000473d8);
  FUN_100096a88(lVar11,lVar12,FUN_100086f58);
  FUN_100096a88(lVar14,lVar10,FUN_1000473d8);
  lVar3 = local_70;
  iVar2 = *(int *)(local_70 + 0x30);
  FUN_100096a88(lVar12,lVar10 + iVar2,FUN_100086f58);
  lVar4 = local_68;
  FUN_100096ae8(lVar10,local_68,FUN_1000473d8);
  FUN_100096ae8(lVar10 + iVar2,lVar4 + *(int *)(lVar3 + 0x30),FUN_100086f58);
  FUN_100096b48(lVar12,FUN_100086f58);
  FUN_100096b48(lVar14,FUN_1000473d8);
  FUN_100096b48(lVar11,FUN_100086f58);
  FUN_100096b48(lVar13,FUN_1000473d8);
  _swift_release_x8(apMStack_80[1]);
  return;
}



