import 'package:flutter/widgets.dart';

extension ResponsiveContext on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  double get width => screenSize.width;
  double get height => screenSize.height;

  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;

  double get horizontalPagePadding {
    if (isDesktop) return 120;
    if (isTablet) return 48;
    return 16;
  }

  double get maxContentWidth => isDesktop ? 520 : double.infinity;
}
