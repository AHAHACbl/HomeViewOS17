
/* WARNING: Removing unreachable block (ram,0x000100022918) */
/* WARNING: Removing unreachable block (ram,0x000100022854) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x0001000229d0 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_1000227ec(undefined8 param_1)

{
  undefined8 *puVar1;
  long lVar2;
  LocalCoordinateSpace LVar3;
  DragGesture DVar4;
  long lVar5;
  GestureState GVar6;
  long lVar7;
  long extraout_x8;
  long lVar8;
  long extraout_x8_00;
  long extraout_x8_01;
  undefined8 unaff_x20;
  long lVar9;
  long lVar10;
  ulong uVar11;
  ulong uVar12;
  ulong uVar13;
  undefined8 uStack_d0;
  
  lVar2 = FUN_100020f2c(0);
  lVar7 = *(long *)(lVar2 + -8);
  lVar2 = *(long *)(lVar7 + 0x40);
  (*(code *)PTR____chkstk_darwin_1000db6d0)();
  lVar10 = (long)&uStack_d0 - (lVar2 + 0xfU & 0xfffffffffffffff0);
  LVar3 = SwiftUI::LocalCoordinateSpace::typeMetadataAccessor();
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(undefined8 *)(*(long *)(LVar3.unknown + -8) + 0x40));
  DVar4 = SwiftUI::DragGesture::typeMetadataAccessor();
  lVar8 = *(long *)(DVar4.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db6d0)(*(undefined8 *)(lVar8 + 0x40));
  lVar9 = (lVar10 - (extraout_x8 + 0xfU & 0xfffffffffffffff0)) -
          (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  lVar5 = FUN_100003d18(&DAT_1000e5430,&DAT_1000a8ec0);
  (*(code *)PTR____chkstk_darwin_1000db6d0)
            (*(long *)(*(long *)(lVar5 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  (extension_SwiftUI)::SwiftUI::CoordinateSpaceProtocol::_get_local();
  SwiftUI::DragGesture::_init
            (lVar9,0,lVar5,LVar3.unknown,
             PTR___protocol_witness_table_for_SwiftUI_LocalCoordinateSpace___SwiftUI_CoordinateSpaceProtocol_in_SwiftUI_1000da6c8
            );
  FUN_1000236ac();
  uVar13 = (ulong)*(byte *)(lVar7 + 0x50);
  uVar12 = uVar13 + 0x10 & (uVar13 ^ 0xffffffffffffffff);
  lVar2 = uVar12 + lVar2;
  uVar11 = lVar2 + 7U & 0xfffffffffffffff8;
  lVar7 = _swift_allocObject(&DAT_1000d5158,uVar11 + 8,uVar13 | 7);
  FUN_10002370c(lVar10,lVar7 + uVar12);
  *(undefined8 *)(lVar7 + uVar11) = param_1;
  FUN_100024288(&DAT_1000e5438,PTR_typeMetadataAccessor_1000da3f8,
                PTR_SwiftUI__SwiftUI__DragGesture_>SwiftUI__Gesture_1000da3f0);
  FUN_100024288(&DAT_1000e5440,PTR_typeMetadataAccessor_1000da3e0,
                PTR_SwiftUI__SwiftUI__DragGesture__Value_>Swift__Equatable_1000da3e8);
  (extension_SwiftUI)::SwiftUI::Gesture::_onChanged();
  _swift_release_x21();
  (**(code **)(lVar8 + 8))(lVar9,DVar4.unknown);
  GVar6.unknown = (undefined *)FUN_100003d18(&DAT_1000e5448,&DAT_1000a8ec8);
  SwiftUI::GestureState::get_projectedValue(GVar6);
  puVar1 = (undefined8 *)((lVar9 - extraout_x8_01) + (long)*(int *)(lVar5 + 0x30));
  *puVar1 = FUN_10002311c;
  puVar1[1] = 0;
  FUN_1000236ac(unaff_x20,lVar10);
  lVar2 = _swift_allocObject(&DAT_1000d5180,lVar2,uVar13 | 7);
  FUN_10002370c(lVar10,lVar2 + uVar12);
  FUN_1000097a0(&DAT_1000e5450,&DAT_1000e5430,&DAT_1000a8ec0,
                PTR_SwiftUI__SwiftUI__GestureStateGesture<undefined,undefined>_>SwiftUI__Gesture_1000da368
               );
  (extension_SwiftUI)::SwiftUI::Gesture::_onEnded();
  _swift_release_x19();
  FUN_10000e934(lVar9 - extraout_x8_01,&DAT_1000e5430,&DAT_1000a8ec0);
  return;
}



