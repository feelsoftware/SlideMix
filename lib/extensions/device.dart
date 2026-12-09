import 'package:flutter/material.dart';

extension BuildContextX on BuildContext {
  DeviceType get deviceType {
    final shortestSide = MediaQuery.sizeOf(this).shortestSide;
    return shortestSide <= 599 ? DeviceType.mobile : DeviceType.tablet;
  }

  Orientation get deviceOrientation => MediaQuery.orientationOf(this);
}

extension DeviceTypeX on DeviceType {
  bool get isMobile => this == DeviceType.mobile;

  bool get isTablet => this == DeviceType.tablet;
}

extension OrientationX on Orientation {
  bool get isPortrait => this == Orientation.portrait;

  bool get isLandscape => this == Orientation.landscape;
}

enum DeviceType {
  mobile,
  tablet,
}
