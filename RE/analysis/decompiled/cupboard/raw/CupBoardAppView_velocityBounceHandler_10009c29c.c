
void FUN_10009c29c(undefined8 param_1,long param_2)

{
  undefined8 *puVar1;
  code *pcVar2;
  long lVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  
  lVar3 = FUN_100099024(0);
  puVar1 = (undefined8 *)(param_2 + *(int *)(lVar3 + 0x20));
  uVar4 = FUN_10009e618(*puVar1,*(undefined1 *)(puVar1 + 1));
  FUN_100034778(param_1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x10009c30c);
    (*pcVar2)();
  }
  _swift_release(uVar4);
  return;
}



