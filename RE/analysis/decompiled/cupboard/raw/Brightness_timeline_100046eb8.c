
/* WARNING: Removing unreachable block (ram,0x000100046efc) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x000100047064 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

undefined1  [16] FUN_100046eb8(void)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  code *pcVar3;
  PebbleMicaAnimationTimelineEntry PVar4;
  undefined8 uVar5;
  Duration DVar6;
  ulong uVar7;
  ulong uVar8;
  ulong uVar9;
  undefined8 local_48;
  undefined8 uStack_40;
  
  PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::typeMetadataAccessor();
  uVar9 = *(ulong *)(*(long *)(PVar4.unknown + -8) + 0x48);
  uVar7 = (ulong)*(byte *)(*(long *)(PVar4.unknown + -8) + 0x50);
  uVar8 = uVar7 + 0x20 & (uVar7 ^ 0xffffffffffffffff);
  auVar1._8_8_ = 0;
  auVar1._0_8_ = uVar9;
  uVar9 = uVar9 * 5;
  if ((SUB168(auVar1 * ZEXT816(5),8) == 0) && (!CARRY8(uVar8,uVar9))) {
    uVar5 = FUN_100003d18(&DAT_1000e6fb0,&DAT_1000acf10);
    DVar6.unknown = (undefined *)_swift_allocObject(uVar5,uVar8 + uVar9,uVar7 | 7);
    *(undefined8 *)(DVar6.unknown + 0x18) = 10;
    *(undefined8 *)(DVar6.unknown + 0x10) = 5;
    Swift::Duration::get_zero(DVar6);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x6f6e6f6d206e696d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x6e696d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x64696d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x78616d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x6c6c7566);
    uVar5 = FUN_100003d18(&DAT_1000e6fb8,&DAT_1000abec8);
    SwiftUI::Binding::constant(&local_48,uVar5,uVar5);
    _swift_release_x19();
    auVar2._8_8_ = uStack_40;
    auVar2._0_8_ = local_48;
    return auVar2;
  }
                    /* WARNING: Does not return */
  pcVar3 = (code *)SoftwareBreakpoint(1,0x10004708c);
  (*pcVar3)();
}



