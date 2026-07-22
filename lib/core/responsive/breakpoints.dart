/// Device size classification used by the responsive helpers.
enum DeviceType { smallPhone, phone, largePhone, tablet, desktop }

/// Width breakpoints (logical pixels). Chosen to cover small phones through
/// tablets and desktop/web. Keep UI decisions based on these, never on
/// hardcoded device sizes.
class Breakpoints {
  const Breakpoints._();

  static const double smallPhone = 360;
  static const double phone = 400;
  static const double largePhone = 480;
  static const double tablet = 600;
  static const double largeTablet = 840;
  static const double desktop = 1200;

  static DeviceType deviceType(double width) {
    if (width >= desktop) return DeviceType.desktop;
    if (width >= tablet) return DeviceType.tablet;
    if (width >= largePhone) return DeviceType.largePhone;
    if (width >= phone) return DeviceType.phone;
    return DeviceType.smallPhone;
  }
}
