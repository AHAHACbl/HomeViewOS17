
/* WARNING: Removing unreachable block (ram,0x0001000866bc) */
/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x000100086840 */
/* WARNING: Restarted to delay deadcode elimination for space: register */

undefined1  [16] FUN_100086674(void)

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
  undefined8 local_58;
  undefined8 uStack_50;
  
  PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::typeMetadataAccessor();
  uVar9 = *(ulong *)(*(long *)(PVar4.unknown + -8) + 0x48);
  uVar7 = (ulong)*(byte *)(*(long *)(PVar4.unknown + -8) + 0x50);
  uVar8 = uVar7 + 0x20 & (uVar7 ^ 0xffffffffffffffff);
  auVar1._8_8_ = 0;
  auVar1._0_8_ = uVar9;
  uVar9 = uVar9 * 6;
  if ((SUB168(auVar1 * ZEXT816(6),8) == 0) && (!CARRY8(uVar8,uVar9))) {
    uVar5 = FUN_100003d18(&DAT_1000e6fb0,&DAT_1000acf10);
    DVar6.unknown = (undefined *)_swift_allocObject(uVar5,uVar8 + uVar9,uVar7 | 7);
    *(undefined8 *)(DVar6.unknown + 0x18) = 0xc;
    *(undefined8 *)(DVar6.unknown + 0x10) = 6;
    Swift::Duration::get_zero(DVar6);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x6574756d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x6f6e6f6d206e696d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x6e696d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x666c6168);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PVar4 = PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x78616d);
    Swift::Duration::get_zero((Duration)PVar4.unknown);
    PebbleUI::PebbleMicaAnimationTimelineEntry::_init((Duration)0x6c6c7566);
    uVar5 = FUN_100003d18(&DAT_1000e6fb8,&DAT_1000abec8);
    SwiftUI::Binding::constant(&local_58,uVar5,uVar5);
    _swift_release_x19();
    auVar2._8_8_ = uStack_50;
    auVar2._0_8_ = local_58;
    return auVar2;
  }
                    /* WARNING: Does not return */
  pcVar3 = (code *)SoftwareBreakpoint(1,0x10008686c);
  (*pcVar3)();
}



