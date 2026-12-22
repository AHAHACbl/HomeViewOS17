
/* WARNING: Removing unreachable block (ram,0x00010002af10) */
/* WARNING: Removing unreachable block (ram,0x00010002afa0) */
/* WARNING: Removing unreachable block (ram,0x00010002ae5c) */

void FUN_10002ade4(undefined8 param_1,undefined8 param_2,long param_3)

{
  int iVar1;
  undefined *puVar2;
  undefined1 *puVar3;
  _ViewModifier_Content _Var4;
  ModifiedContent MVar5;
  ModifiedContent MVar6;
  UnitPoint UVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  long extraout_x8;
  long lVar10;
  long extraout_x8_00;
  long extraout_x8_01;
  long lVar11;
  double *unaff_x20;
  long lVar12;
  double dVar13;
  double dVar14;
  double dVar15;
  undefined1 auStack_f0 [8];
  undefined8 local_e8;
  long local_e0;
  undefined1 *local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  long local_c0;
  long local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined *local_98;
  undefined8 uStack_90;
  undefined1 local_81;
  
  local_c8 = *(undefined8 *)(param_3 + 0x10);
  local_d0 = *(undefined8 *)(param_3 + 0x18);
  local_e8 = param_2;
  local_b0 = param_1;
  local_c0 = FUN_10002f990(0);
  local_b8 = *(long *)(local_c0 + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(long *)(local_b8 + 0x40) + 0xfU & 0xfffffffffffffff0);
  local_d8 = auStack_f0 + -extraout_x8;
  _swift_getWitnessTable(&TargetProtocolConformanceDescriptor_1000aa130,param_3);
  _Var4 = SwiftUI::_ViewModifier_Content::typeMetadataAccessor();
  MVar5 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  lVar10 = *(long *)(MVar5.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db868)(*(long *)(lVar10 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar11 = (long)(auStack_f0 + -extraout_x8) - extraout_x8_00;
  FUN_100008ff4(&DAT_1000e59e8,&DAT_1000aa180);
  MVar6 = SwiftUI::ModifiedContent::typeMetadataAccessor();
  local_e0 = *(long *)(MVar6.unknown + -8);
  UVar7.unknown =
       (undefined *)
       (*PTR____chkstk_darwin_1000db868)(*(long *)(local_e0 + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar12 = lVar11 - extraout_x8_01;
  dVar13 = *unaff_x20;
  dVar14 = dVar13 * -0.06999999999999995 + 1.0;
  dVar15 = 1.0;
  if (dVar14 <= 1.0) {
    dVar15 = dVar14;
  }
  SwiftUI::UnitPoint::get_center(UVar7);
  UVar7.unknown =
       (undefined *)
       _swift_getWitnessTable
                 (PTR_SwiftUI__SwiftUI___ViewModifier_Content<undefined>_>SwiftUI__View_1000da6e8,
                  _Var4.unknown);
  (extension_SwiftUI)::SwiftUI::View::_scaleEffect((CGSize)_Var4.unknown,UVar7);
  local_81 = *(undefined1 *)((long)unaff_x20 + (long)*(int *)(param_3 + 0x2c));
  uStack_90 = FUN_1000250f0();
  puVar2 = PTR__SwiftUI__SwiftUI__ModifiedContent<undefined,undefined>_>SwiftUI__View_1000da530;
  local_98 = UVar7.unknown;
  uVar8 = _swift_getWitnessTable
                    (PTR__SwiftUI__SwiftUI__ModifiedContent<undefined,undefined>_>SwiftUI__View_1000da530
                     ,MVar5.unknown,&local_98);
  uVar9 = FUN_10002e29c();
  FUN_100025350(lVar12,&local_81,MVar5.unknown,&DAT_1000d5200,uVar8,uVar9);
  (**(code **)(lVar10 + 8))(lVar11,MVar5.unknown);
  puVar3 = local_d8;
  iVar1 = *(int *)(param_3 + 0x2c);
  FUN_10002ec78(local_d8,dVar15,dVar13 * 0.050000000000000044 + 1.0,local_c8,local_d0);
  uStack_a0 = FUN_1000097a0(&DAT_1000e59f8,&DAT_1000e59e8,&DAT_1000aa180,
                            &TargetProtocolConformanceDescriptor_1000a9198);
  local_a8 = uVar8;
  uVar8 = _swift_getWitnessTable(puVar2,MVar6.unknown,&local_a8);
  lVar10 = local_c0;
  uVar9 = _swift_getWitnessTable(&TargetProtocolConformanceDescriptor_1000aa460,local_c0);
  (extension_SwiftUI)::SwiftUI::View::__glassEffect
            (local_b0,(long)unaff_x20 + (long)iVar1,puVar3,MVar6.unknown,lVar10,uVar8,uVar9);
  (**(code **)(local_b8 + 8))(puVar3,lVar10);
  (**(code **)(local_e0 + 8))(lVar12,MVar6.unknown);
  return;
}



