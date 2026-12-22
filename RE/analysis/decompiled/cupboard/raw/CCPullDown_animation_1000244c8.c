
Animation FUN_1000244c8(Animation param_1,uint param_2,uint param_3)

{
  code *pcVar1;
  Animation AVar2;
  ulong unaff_x30;
  double dVar3;
  
  if (((ulong)param_1.unknown & 1) == 0) {
    dVar3 = 0.2;
    if ((param_3 & 1) == 0) {
      dVar3 = 0.15;
    }
    if ((param_2 & 1) == 0) {
      dVar3 = 0.0;
    }
    if ((param_3 & 1) == 0) {
      AVar2 = SwiftUI::Animation::spring(0.5,0.55,0.0,param_1);
      AVar2 = SwiftUI::Animation::speed(1.0,AVar2);
      _swift_release_x19();
      AVar2 = SwiftUI::Animation::delay(dVar3,AVar2);
      _swift_release_x20();
    }
    else {
      AVar2 = SwiftUI::Animation::linear(0.2,param_1);
      AVar2 = SwiftUI::Animation::delay(dVar3,AVar2);
      _swift_release_x19();
    }
    return (Animation)AVar2.unknown;
  }
  if ((param_3 & 1) != 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100024508);
      (*pcVar1)();
    }
    AVar2 = SwiftUI::Animation::linear(0.2,param_1);
    return (Animation)AVar2.unknown;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100024590);
    (*pcVar1)();
  }
  AVar2 = SwiftUI::Animation::spring(0.15,0.85,0.25,param_1);
  return (Animation)AVar2.unknown;
}



