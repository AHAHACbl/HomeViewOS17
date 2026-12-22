
/* WARNING: Removing unreachable block (ram,0x000100026e10) */

void FUN_100026d98(double param_1,undefined8 param_2,undefined8 param_3,ulong param_4,ulong param_5)

{
  NamedCoordinateSpace NVar1;
  EmptyVisualEffect x;
  CGFloat y;
  GeometryProxy extraout_x1;
  long lVar2;
  long extraout_x8;
  undefined1 auStack_b0 [8];
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  char local_88;
  
  NVar1 = SwiftUI::NamedCoordinateSpace::typeMetadataAccessor();
  lVar2 = *(long *)(NVar1.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1000db7b8)(*(undefined8 *)(lVar2 + 0x40));
  if ((param_4 & 1) == 0) {
    x = SwiftUI::EmptyVisualEffect::typeMetadataAccessor();
    y.unknown = (undefined *)
                FUN_100027380(&DAT_1000e54b8,PTR_typeMetadataAccessor_1000da5b0,
                              PTR_SwiftUI__SwiftUI__EmptyVisualEffect_>SwiftUI__VisualEffect_1000da5a8
                             );
    goto LAB_100026fa4;
  }
  (extension_SwiftUI)::SwiftUI::CoordinateSpaceProtocol::_get_scrollView();
  SwiftUI::GeometryProxy::_bounds
            ((NamedCoordinateSpace)(auStack_b0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0)),
             extraout_x1);
  (**(code **)(lVar2 + 8))(auStack_b0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),NVar1.unknown);
  if (local_88 == '\x01') {
LAB_100026ec0:
    if (((param_5 & 1) == 0) && (0.0 < param_1)) {
      _exp(param_1 / -70.0,0);
    }
  }
  else {
    param_1 = (double)_CGRectGetMinY(local_a8,uStack_a0,local_98,uStack_90);
    if (param_1 <= 0.0) {
      param_1 = -param_1;
      goto LAB_100026ec0;
    }
  }
  x = SwiftUI::EmptyVisualEffect::typeMetadataAccessor();
  y.unknown = (undefined *)
              FUN_100027380(&DAT_1000e54b8,PTR_typeMetadataAccessor_1000da5b0,
                            PTR_SwiftUI__SwiftUI__EmptyVisualEffect_>SwiftUI__VisualEffect_1000da5a8
                           );
LAB_100026fa4:
  (extension_SwiftUI)::SwiftUI::VisualEffect::_offset((CGFloat)x.unknown,y);
  return;
}



