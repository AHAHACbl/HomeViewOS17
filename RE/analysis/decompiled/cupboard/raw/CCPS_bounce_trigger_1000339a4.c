
/* WARNING: Removing unreachable block (ram,0x000100033b10) */

void FUN_1000339a4(void)

{
  undefined *puVar1;
  undefined *puVar2;
  __uint8 _Var3;
  long lVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  TaskPriority TVar7;
  MainActor *pMVar8;
  UnownedSerialExecutor UVar9;
  long lVar10;
  undefined1 extraout_w1;
  undefined1 extraout_w1_00;
  undefined1 uVar11;
  long extraout_x1;
  undefined8 *puVar12;
  long extraout_x8;
  long lVar13;
  long unaff_x20;
  Task TVar14;
  ulong uVar15;
  undefined1 *puVar16;
  undefined1 auVar17 [16];
  undefined1 auStack_d0 [8];
  undefined8 local_c8;
  undefined8 uStack_c0;
  undefined *local_b8;
  long lStack_b0;
  
  lVar4 = FUN_100003d18(&DAT_1000e4380,&DAT_1000a7050);
  (*(code *)PTR____chkstk_darwin_1000db9e0)
            (*(long *)(*(long *)(lVar4 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar16 = auStack_d0 + -extraout_x8;
  uVar5 = _swift_getKeyPath(&DAT_1000aaa90);
  uVar6 = FUN_1000356c4(_TtC8CupBoard19CCPresentationState::__observationRegistrar);
  Observation::ObservationRegistrar::_access(&stack0xffffffffffffff60,uVar5,uVar6);
  _swift_release_x21();
  puVar1 = PTR___type_metadata_for____1000dad90;
  TVar14.unknown = *(undefined **)(unaff_x20 + 0x48);
  uVar11 = extraout_w1;
  if (TVar14.unknown != (undefined *)0x0) {
    _swift_retain_x20();
    Swift::Task::cancel(TVar14);
    _swift_release_x20();
    uVar11 = extraout_w1_00;
  }
  SwiftUI::Transaction::set_disablesAnimations((Transaction *)0x1,(bool)uVar11);
  SwiftUI::_withTransaction((Transaction_conflict)0x0);
  TVar7 = Swift::TaskPriority::typeMetadataAccessor();
  lVar13 = *(long *)(TVar7.unknown + -8);
  (**(code **)(lVar13 + 0x38))(puVar16,1,1,TVar7.unknown);
  Swift::MainActor::typeMetadataAccessor();
  auVar17 = _swift_retain_x19();
  pMVar8 = Swift::MainActor::get_shared(auVar17._0_8_,auVar17._8_8_);
  lVar4 = _swift_allocObject(&DAT_1000d5c28,0x28,7);
  puVar2 = PTR___protocol_witness_table_for_Swift_MainActor___Swift_Actor_in_Swift_1000dae28;
  *(MainActor **)(lVar4 + 0x10) = pMVar8;
  *(undefined **)(lVar4 + 0x18) = puVar2;
  *(long *)(lVar4 + 0x20) = unaff_x20;
  TVar7.unknown = (undefined *)(**(code **)(lVar13 + 0x30))(puVar16,1,TVar7.unknown);
  if ((int)TVar7.unknown == 1) {
    uVar15 = 0x1c00;
  }
  else {
    _Var3 = Swift::TaskPriority::get_rawValue(TVar7);
    uVar15 = (ulong)_Var3 | 0x1c00;
  }
  if (pMVar8 == (MainActor *)0x0) {
    UVar9.unknown = (undefined *)0x0;
    lVar13 = 0;
  }
  else {
    _swift_getObjectType(pMVar8);
    _swift_unknownObjectRetain(pMVar8);
    UVar9 = Swift::Actor::get_unownedExecutor();
    _swift_unknownObjectRelease(pMVar8);
    lVar13 = extraout_x1;
  }
  lVar10 = _swift_allocObject(&DAT_1000d5c50,0x20,7);
  *(undefined **)(lVar10 + 0x10) = &DAT_1000aaac0;
  *(long *)(lVar10 + 0x18) = lVar4;
  if (lVar13 == 0 && UVar9.unknown == (undefined *)0x0) {
    puVar12 = (undefined8 *)0x0;
  }
  else {
    local_c8 = 0;
    uStack_c0 = 0;
    puVar12 = &local_c8;
    local_b8 = UVar9.unknown;
    lStack_b0 = lVar13;
  }
  uVar5 = _swift_task_create(uVar15,puVar12,puVar1 + 8,&DAT_1000aaad0,lVar10);
  FUN_10000e934(puVar16,&DAT_1000e4380,&DAT_1000a7050);
  FUN_100032300(uVar5);
  _swift_release_x23();
  return;
}



