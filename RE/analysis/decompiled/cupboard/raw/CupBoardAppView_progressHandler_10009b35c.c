
void FUN_10009b35c(double param_1,long param_2)

{
  undefined8 *puVar1;
  LazyState LVar2;
  long lVar3;
  
  if (0.0 < param_1) {
    FUN_100099024(0);
    LVar2.unknown = (undefined *)FUN_100003d18(&DAT_1000ea208,&DAT_1000b08b8);
    SwiftUI::LazyState::get_wrappedValue(LVar2);
    FUN_100037d38();
    _swift_release_x20();
  }
  lVar3 = FUN_100099024(0);
  puVar1 = (undefined8 *)(param_2 + *(int *)(lVar3 + 0x20));
  FUN_10009e618(*puVar1,*(undefined1 *)(puVar1 + 1));
  FUN_100033718(param_1);
  _swift_release_x20();
  return;
}



