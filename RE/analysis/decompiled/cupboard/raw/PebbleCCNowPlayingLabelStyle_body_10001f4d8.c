
/* WARNING: Removing unreachable block (ram,0x00010001f614) */
/* WARNING: Removing unreachable block (ram,0x00010001f544) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x00010001f82c */
/* WARNING: Restarted to delay deadcode elimination for space: register */

void FUN_10001f4d8(long param_1,MainActor *param_2)

{
  int iVar1;
  long lVar2;
  TextStyle TVar3;
  long lVar4;
  long lVar5;
  MainActor *pMVar6;
  UnownedSerialExecutor UVar7;
  ulong uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  MainActor *extraout_x1;
  undefined8 extraout_x1_00;
  long lVar11;
  long extraout_x8;
  long extraout_x8_00;
  long lVar12;
  long extraout_x8_01;
  long extraout_x8_02;
  undefined8 *puVar13;
  long lVar14;
  long lVar15;
  MainActor *local_150 [2];
  long local_140 [6];
  MainActor *local_110 [16];
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined1 local_80;
  
  local_150[0] = param_2;
  local_140[2] = param_1;
  TVar3 = SwiftUI::Font::TextStyle::typeMetadataAccessor();
  local_140[1] = (long)(byte)TVar3.value;
  lVar11 = *(long *)(local_140[1] - 8);
  (*(code *)PTR____chkstk_darwin_1000db5d8)(*(undefined8 *)(lVar11 + 0x40));
  lVar15 = (long)local_150 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  lVar4 = FUN_10001fa70(0);
  (*(code *)PTR____chkstk_darwin_1000db5d8)(*(undefined8 *)(*(long *)(lVar4 + -8) + 0x40));
  puVar13 = (undefined8 *)(lVar15 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0));
  lVar5 = FUN_100003d18(&DAT_1000e4ca8,&DAT_1000a8a20);
  lVar12 = *(long *)(lVar5 + -8);
  (*(code *)PTR____chkstk_darwin_1000db5d8)(*(long *)(lVar12 + 0x40) + 0xfU & 0xfffffffffffffff0);
  local_140[0] = FUN_100003d18(&DAT_1000e5068,&DAT_1000a8a28);
  (*(code *)PTR____chkstk_darwin_1000db5d8)
            (*(long *)(*(long *)(local_140[0] + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar14 = ((long)puVar13 - extraout_x8_01) - extraout_x8_02;
  pMVar6 = Swift::MainActor::typeMetadataAccessor();
  local_150[1] = Swift::MainActor::get_shared(pMVar6,extraout_x1);
  UVar7 = Swift::Actor::get_unownedExecutor();
  uVar8 = _swift_task_isCurrentExecutor();
  if ((uVar8 & 1) == 0) {
    _swift_task_reportUnexpectedExecutor
              ("CupBoard/PebbleCCNowPlaying.swift",0x21,1,0x12,UVar7.unknown,extraout_x1_00);
  }
  local_110[0] = local_150[0];
  SwiftUI::LabelStyleConfiguration::Title::typeMetadataAccessor();
  FUN_10001facc(&DAT_1000e47b0,PTR_typeMetadataAccessor_1000da710,
                PTR_SwiftUI__SwiftUI__LabelStyleConfiguration__Title_>SwiftUI__View_1000da708);
  SwiftUI::LabelGroup::_init();
  local_140[4] = _swift_getKeyPath(&DAT_1000a8a30);
  FUN_100008c24(local_140 + 4);
  puVar13[0x11] = local_110[0xf];
  puVar13[0x10] = local_110[0xe];
  puVar13[0x13] = uStack_88;
  puVar13[0x12] = uStack_90;
  *(undefined1 *)(puVar13 + 0x14) = local_80;
  puVar13[9] = local_110[7];
  puVar13[8] = local_110[6];
  puVar13[0xb] = local_110[9];
  puVar13[10] = local_110[8];
  puVar13[0xd] = local_110[0xb];
  puVar13[0xc] = local_110[10];
  puVar13[0xf] = local_110[0xd];
  puVar13[0xe] = local_110[0xc];
  puVar13[5] = local_110[3];
  puVar13[4] = local_110[2];
  puVar13[7] = local_110[5];
  puVar13[6] = local_110[4];
  pMVar6 = local_110[0];
  lVar2 = local_140[4];
  puVar13[1] = local_140[5];
  *puVar13 = lVar2;
  puVar13[3] = local_110[1];
  puVar13[2] = pMVar6;
  iVar1 = *(int *)(lVar4 + 0x14);
  local_140[3] = 0x4032000000000000;
  (**(code **)(lVar11 + 0x68))
            (lVar15,*(undefined4 *)
                     PTR___enum_case_for_SwiftUI_Font_TextStyle_subheadline_SwiftUI_Font_TextStyle_Type___>_SwiftUI_Font_TextStyle_1000da810
             ,local_140[1]);
  uVar9 = FUN_100017e20();
  SwiftUI::ScaledMetric::init
            ((long)puVar13 + (long)iVar1,uVar9,lVar15,
             PTR___type_metadata_for_CoreGraphics_CGFloat_1000dadb8,uVar9);
  uVar9 = FUN_1000097a0(&DAT_1000e4cb8,&DAT_1000e4ca8,&DAT_1000a8a20,
                        PTR_SwiftUI__SwiftUI__LabelGroup<undefined>_>SwiftUI__View_1000da380);
  uVar10 = FUN_10001facc(&DAT_1000e5070,FUN_10001fa70,&TargetProtocolConformanceDescriptor_1000a8af0
                        );
  (extension_SwiftUI)::SwiftUI::View::_labelGroupStyle_v0(lVar14,puVar13,lVar5,lVar4,uVar9,uVar10);
  FUN_10001fb14(puVar13);
  (**(code **)(lVar12 + 8))((long)puVar13 - extraout_x8_01,lVar5);
  uVar9 = _swift_getKeyPath(&DAT_1000a8a58);
  puVar13 = (undefined8 *)(lVar14 + *(int *)(local_140[0] + 0x24));
  *puVar13 = uVar9;
  puVar13[1] = 0;
  uVar9 = _swift_getKeyPath(&DAT_1000a8a88);
  lVar4 = local_140[2];
  FUN_10001fdcc(lVar14,local_140[2]);
  _swift_release_x8(local_150[1]);
  lVar5 = FUN_100003d18(&DAT_1000e5078,&DAT_1000a8ab8);
  puVar13 = (undefined8 *)(lVar4 + *(int *)(lVar5 + 0x24));
  *puVar13 = uVar9;
  puVar13[1] = 0;
  return;
}



