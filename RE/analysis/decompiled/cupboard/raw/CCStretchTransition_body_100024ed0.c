
void FUN_100024ed0(Animation param_1)

{
  Animation AVar1;
  char *unaff_x20;
  
  if (*unaff_x20 == '\x01') {
    SwiftUI::Animation::linear(0.2,param_1);
  }
  else if ((unaff_x20[0x18] & 1U) == 0) {
    AVar1 = SwiftUI::Animation::spring(0.5,0.4,0.0,param_1);
    SwiftUI::Animation::speed(1.0,AVar1);
    _swift_release_x20();
  }
  else {
    SwiftUI::Animation::spring(0.15,0.85,0.25,param_1);
  }
  FUN_100003d18(&DAT_1000e54c0,&DAT_1000a9040);
  FUN_100003d18(&DAT_1000e54c8,&DAT_1000a9048);
  FUN_100024a84(&DAT_1000e54d0,&DAT_1000e54c0,&DAT_1000a9040);
  FUN_10002504c();
  (extension_SwiftUI)::SwiftUI::View::_animation();
  _swift_release_x21();
  return;
}



