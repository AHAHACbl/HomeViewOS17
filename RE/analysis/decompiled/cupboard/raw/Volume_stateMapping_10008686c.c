
undefined8 FUN_10008686c(float param_1)

{
  undefined8 uVar1;
  bool bVar2;
  
  if (param_1 == 0.0) {
    return 0x6574756d;
  }
  bVar2 = false;
  if ((0.0 <= param_1) && (bVar2 = false, !NAN(param_1))) {
    bVar2 = param_1 < 0.17;
  }
  if (bVar2) {
    return 0x6f6e6f6d206e696d;
  }
  bVar2 = false;
  if ((0.17 <= param_1) && (bVar2 = false, !NAN(param_1))) {
    bVar2 = param_1 < 0.34;
  }
  if (bVar2) {
    return 0x6e696d;
  }
  if ((0.34 <= param_1) && (param_1 < 0.67)) {
    return 0x666c6168;
  }
  if ((0.67 <= param_1) && (param_1 < 1.0)) {
    return 0x6c6c7566;
  }
  uVar1 = 0x78616d;
  if (param_1 != 1.0) {
    uVar1 = 0x666c6168;
  }
  return uVar1;
}



