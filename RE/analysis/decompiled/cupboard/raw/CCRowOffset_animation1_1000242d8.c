
/* WARNING: Removing unreachable block (ram,0x000100024330) */

Animation FUN_1000242d8(ulong param_1,ulong param_2,ulong param_3)

{
  code *pcVar1;
  Spring SVar2;
  Animation AVar3;
  Animation AVar4;
  Animation extraout_x1;
  long lVar5;
  long extraout_x8;
  ulong unaff_x30;
  double dVar6;
  
  SVar2 = SwiftUI::Spring::typeMetadataAccessor();
  lVar5 = *(long *)(SVar2.unknown + -8);
  AVar3.unknown = (undefined *)(*PTR____chkstk_darwin_1000db6d8)(*(undefined8 *)(lVar5 + 0x40));
  if ((param_1 & 1) == 0) {
    dVar6 = 0.2;
    if ((param_3 & 1) == 0) {
      dVar6 = 0.15;
    }
    if ((param_2 & 1) == 0) {
      dVar6 = 0.0;
    }
    if ((param_3 & 1) == 0) {
      SwiftUI::Spring::init(0.6,0.7);
      AVar4 = SwiftUI::Animation::interpolatingSpring
                        ((Spring)(&stack0xffffffffffffffb0 +
                                 -(extraout_x8 + 0xfU & 0xfffffffffffffff0)),0.0,extraout_x1);
      (**(code **)(lVar5 + 8))
                (&stack0xffffffffffffffb0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),AVar3.unknown
                );
      AVar3 = SwiftUI::Animation::speed(1.0,AVar4);
      _swift_release_x22();
    }
    else {
      AVar3 = SwiftUI::Animation::linear(0.2,AVar3);
    }
    AVar3 = SwiftUI::Animation::delay(dVar6,AVar3);
    _swift_release_x19();
    return (Animation)AVar3.unknown;
  }
  if ((param_3 & 1) != 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
      AVar3 = SwiftUI::Animation::linear(0.2,AVar3);
      return (Animation)AVar3.unknown;
    }
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1000243ac);
    (*pcVar1)();
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
    AVar3 = SwiftUI::Animation::spring(0.15,0.85,0.25,AVar3);
    return (Animation)AVar3.unknown;
  }
                    /* WARNING: Does not return */
  pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100024430);
  (*pcVar1)();
}



