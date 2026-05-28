import 'dart:ui';

enum AppColor { primary, secundary, tertiary, neutral, background, select }

extension AppColorValue on AppColor {
  Color get value {
    switch (this) {
      case AppColor.primary:
        return const Color(0xff000000);
      case AppColor.secundary:
        return const Color(0xFF666666);
      case AppColor.tertiary:
        return const Color(0xFF000000);
      case AppColor.neutral:
        return const Color(0xFFF2F2F2);
      case AppColor.background:
        return const Color(0xFFFFFFFF);
      case AppColor.select:
        return const Color(0xFFACABAB);
    }
  }
}
