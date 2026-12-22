
void FUN_100094c80(void)

{
  code *pcVar1;
  ulong uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  long unaff_x22;
  ulong unaff_x30;
  
  lVar5 = *(long *)(unaff_x22 + 0x38);
  _swift_release_x8(*(undefined8 *)(unaff_x22 + 0x40));
  uVar2 = FUN_10009da9c(*(undefined8 *)(lVar5 + 0xc0),*(undefined1 *)(lVar5 + 200));
  if ((uVar2 & 1) != 0) {
    lVar5 = **(long **)(unaff_x22 + 0x38);
    if (*(double *)(lVar5 + 0xd0) == 1.0) {
      *(undefined8 *)(lVar5 + 0xd0) = 0x3ff0000000000000;
    }
    else {
      uVar3 = _swift_getKeyPath(&DAT_1000b0290);
      *(long *)(unaff_x22 + 0x20) = lVar5;
      *(undefined8 *)(unaff_x22 + 0x28) = 0x3ff0000000000000;
      uVar4 = _TtC8CupBoard18ControlCenterModel::__observationRegistrar;
      *(long *)(unaff_x22 + 0x30) = lVar5;
      uVar4 = FUN_100096a18(uVar4,&DAT_1000e43a0,FUN_1000089e4,
                            &TargetProtocolConformanceDescriptor_1000a6fd4);
      Observation::ObservationRegistrar::_withMutation
                (unaff_x22 + 0x30,uVar3,FUN_100096488,unaff_x22 + 0x10,
                 PTR___type_metadata_for____1000dad90 + 8,uVar4);
      _swift_release_x19();
    }
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100094da8);
    (*pcVar1)();
  }
                    /* WARNING: Could not recover jumptable at 0x000100094db0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(unaff_x22 + 8))();
  return;
}



