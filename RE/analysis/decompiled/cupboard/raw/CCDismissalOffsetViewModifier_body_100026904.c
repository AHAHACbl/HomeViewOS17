
/* WARNING: Type propagation algorithm not settling */

void FUN_100026904(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                  long param_5)

{
  undefined8 *puVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  Animation AVar5;
  long extraout_x8;
  long lVar6;
  double dVar7;
  double adStack_80 [2];
  
  lVar2 = FUN_100003d18(&DAT_1000e5620,&DAT_1000a96c0);
  (*(code *)PTR____chkstk_darwin_1000db7b8)
            (*(long *)(*(long *)(lVar2 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar6 = (long)adStack_80 - extraout_x8;
  uVar3 = _swift_getKeyPath(&DAT_1000a96c8);
  adStack_80[1] = (double)param_5;
  uVar4 = FUN_100027380(_TtC8CupBoard18ControlCenterModel::__observationRegistrar,&DAT_1000e43a0,
                        FUN_1000089e4,&TargetProtocolConformanceDescriptor_1000a6fd4);
  Observation::ObservationRegistrar::_access(adStack_80 + 1,uVar3,uVar4);
  _swift_release_x27();
  dVar7 = *(double *)(param_5 + 0xc0);
  puVar1 = (undefined8 *)(lVar6 + *(int *)(lVar2 + 0x24));
  *puVar1 = 0;
  puVar1[1] = dVar7;
  lVar2 = FUN_100003d18(&DAT_1000e5628,&DAT_1000a96f0);
  (**(code **)(*(long *)(lVar2 + -8) + 0x10))(lVar6,param_2,lVar2);
  AVar5.unknown = (undefined *)FUN_10009da9c(param_3,param_4);
  if (0.0 <= dVar7) {
    if (((ulong)AVar5.unknown & 1) == 0) {
      AVar5 = SwiftUI::Animation::spring(0.5,1.0,0.0,AVar5);
      goto LAB_100026abc;
    }
  }
  else if (((ulong)AVar5.unknown & 1) == 0) {
    AVar5 = SwiftUI::Animation::spring(0.3,1.0,0.0,AVar5);
    AVar5 = SwiftUI::Animation::speed(1.0,AVar5);
    _swift_release_x22();
    goto LAB_100026abc;
  }
  AVar5 = SwiftUI::Animation::linear(0.2,AVar5);
LAB_100026abc:
  FUN_10000e318(lVar6,param_1,&DAT_1000e5620,&DAT_1000a96c0);
  lVar2 = FUN_100003d18(&DAT_1000e5630,&DAT_1000a96f8);
  puVar1 = (undefined8 *)(param_1 + *(int *)(lVar2 + 0x24));
  *puVar1 = AVar5.unknown;
  puVar1[1] = dVar7;
  return;
}



