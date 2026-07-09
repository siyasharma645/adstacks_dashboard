import 'package:flutter/material.dart';

enum ScreenType { mobile, tablet, desktop }

class Breakpoints {
  static const double tablet = 700;
  static const double desktop = 1150;

  static ScreenType of(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktop) return ScreenType.desktop;
    if (width >= tablet) return ScreenType.tablet;
    return ScreenType.mobile;
  }

  static bool isMobile(BuildContext context) => of(context) == ScreenType.mobile;
  static bool isTablet(BuildContext context) => of(context) == ScreenType.tablet;
  static bool isDesktop(BuildContext context) => of(context) == ScreenType.desktop;
}
