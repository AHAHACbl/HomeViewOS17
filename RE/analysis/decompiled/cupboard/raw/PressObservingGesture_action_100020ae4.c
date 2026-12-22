
void FUN_100020ae4(undefined8 param_1,undefined8 param_2,code *param_3)

{
  long lVar1;
  long lVar2;
  
  lVar1 = FUN_1000a5f80();
  if ((((lVar1 == 1) || (lVar2 = FUN_1000a5f80(param_1), lVar2 == 3)) ||
      (lVar2 = FUN_1000a5f80(param_1), lVar2 == 5)) || (lVar2 = FUN_1000a5f80(param_1), lVar2 == 4))
  {
    (*param_3)(lVar1 == 1);
  }
  return;
}



