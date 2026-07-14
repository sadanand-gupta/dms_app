import 'package:flutter/material.dart';

/// Breakpoints for responsive design across all devices.
class Breakpoints {
  Breakpoints._();

  static const double mobileSmall = 320;
  static const double mobile = 375;
  static const double mobileLarge = 428;
  static const double tablet = 600;
  static const double tabletLarge = 768;
  static const double desktop = 1024;
  static const double desktopLarge = 1440;
}

/// Device type enumeration.
enum DeviceType { mobileSmall, mobile, mobileLarge, tablet, desktop }

/// Responsive utility class that provides screen-aware sizing, padding,
/// and layout helpers. Use throughout the app for consistent scaling.
///
/// Usage:
/// ```dart
/// final responsive = Responsive(context);
/// responsive.isMobile    // true on phones
/// responsive.isTablet    // true on tablets/iPads
/// responsive.isDesktop   // true on desktop/web
/// responsive.wp(50)      // 50% of screen width
/// responsive.hp(30)      // 30% of screen height
/// responsive.sp(16)      // scaled font size
/// responsive.horizontalPadding  // adaptive horizontal padding
/// responsive.gridColumns // 2 on mobile, 3 on tablet, 4 on desktop
/// ```
class Responsive {
  final BuildContext context;
  late final double screenWidth;
  late final double screenHeight;
  late final double statusBarHeight;
  late final double bottomPadding;
  late final Orientation orientation;
  late final DeviceType deviceType;

  Responsive(this.context) {
    final mediaQuery = MediaQuery.of(context);
    screenWidth = mediaQuery.size.width;
    screenHeight = mediaQuery.size.height;
    statusBarHeight = mediaQuery.padding.top;
    bottomPadding = mediaQuery.padding.bottom;
    orientation = mediaQuery.orientation;
    deviceType = _getDeviceType();
  }

  DeviceType _getDeviceType() {
    if (screenWidth < Breakpoints.mobile) return DeviceType.mobileSmall;
    if (screenWidth < Breakpoints.tablet) return DeviceType.mobile;
    if (screenWidth < Breakpoints.mobileLarge && orientation == Orientation.portrait) {
      return DeviceType.mobile;
    }
    if (screenWidth < Breakpoints.desktop) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  // Device type checks
  bool get isMobileSmall => deviceType == DeviceType.mobileSmall;
  bool get isMobile => deviceType == DeviceType.mobile || deviceType == DeviceType.mobileSmall;
  bool get isMobileLarge => deviceType == DeviceType.mobileLarge;
  bool get isTablet => deviceType == DeviceType.tablet;
  bool get isDesktop => deviceType == DeviceType.desktop;
  bool get isPortrait => orientation == Orientation.portrait;
  bool get isLandscape => orientation == Orientation.landscape;

  /// Width percentage — returns a fraction of screen width.
  /// wp(50) returns 50% of screen width.
  double wp(double percentage) => screenWidth * (percentage / 100);

  /// Height percentage — returns a fraction of screen height.
  /// hp(30) returns 30% of screen height.
  double hp(double percentage) => screenHeight * (percentage / 100);

  /// Scaled pixel — scales font size based on screen width.
  /// Base reference: 375px (iPhone 11 width).
  double sp(double fontSize) {
    final scaleFactor = screenWidth / 375;
    final clampedScale = scaleFactor.clamp(0.85, 1.3);
    return fontSize * clampedScale;
  }

  /// Adaptive horizontal padding based on device type.
  double get horizontalPadding {
    if (isDesktop) return 32;
    if (isTablet) return 24;
    return 16;
  }

  /// Adaptive vertical padding.
  double get verticalPadding {
    if (isDesktop) return 24;
    if (isTablet) return 20;
    return 12;
  }

  /// Adaptive content max width (prevents ultra-wide layouts on desktop).
  double get contentMaxWidth {
    if (isDesktop) return 1200;
    if (isTablet) return 800;
    return screenWidth;
  }

  /// Grid columns for responsive grids.
  int get gridColumns {
    if (isDesktop) return 4;
    if (isTablet) return 3;
    return 2;
  }

  /// Grid cross axis count for stat cards.
  int get statCardColumns {
    if (isDesktop) return 4;
    if (isTablet && isLandscape) return 4;
    if (isTablet) return 4;
    return 2;
  }

  /// Grid child aspect ratio based on device.
  double get cardAspectRatio {
    if (isDesktop) return 1.8;
    if (isTablet) return 1.5;
    if (isMobileSmall) return 1.2;
    return 1.3;
  }

  /// Adaptive icon size.
  double get iconSize {
    if (isDesktop) return 28;
    if (isTablet) return 26;
    return 24;
  }

  /// Adaptive avatar radius.
  double get avatarRadius {
    if (isDesktop) return 32;
    if (isTablet) return 28;
    return 24;
  }

  /// Adaptive large avatar radius (for profile screens).
  double get largeAvatarRadius {
    if (isDesktop) return 60;
    if (isTablet) return 52;
    return 44;
  }

  /// Bottom nav bar height.
  double get bottomNavHeight {
    if (isTablet) return 70;
    return 60;
  }

  /// Adaptive spacing between sections.
  double get sectionSpacing {
    if (isDesktop) return 32;
    if (isTablet) return 24;
    return 16;
  }

  /// Value based on device type.
  T value<T>({
    required T mobile,
    T? mobileLarge,
    T? tablet,
    T? desktop,
  }) {
    switch (deviceType) {
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobileLarge ?? mobile;
      case DeviceType.tablet:
        return tablet ?? mobileLarge ?? mobile;
      case DeviceType.mobileLarge:
        return mobileLarge ?? mobile;
      case DeviceType.mobile:
      case DeviceType.mobileSmall:
        return mobile;
    }
  }
}

/// A widget that rebuilds its child based on screen size.
/// Provides different builders for mobile, tablet, and desktop.
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, Responsive responsive) mobile;
  final Widget Function(BuildContext context, Responsive responsive)? tablet;
  final Widget Function(BuildContext context, Responsive responsive)? desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    if (responsive.isDesktop && desktop != null) {
      return desktop!(context, responsive);
    }
    if (responsive.isTablet && tablet != null) {
      return tablet!(context, responsive);
    }
    return mobile(context, responsive);
  }
}

/// A wrapper that constrains content width on large screens
/// and centers it, preventing ultra-wide layouts.
class ResponsiveConstraint extends StatelessWidget {
  final Widget child;
  final double? maxWidth;
  final EdgeInsetsGeometry? padding;

  const ResponsiveConstraint({
    super.key,
    required this.child,
    this.maxWidth,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? responsive.contentMaxWidth,
        ),
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(
            horizontal: responsive.horizontalPadding,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Extension on BuildContext for easy access to Responsive.
extension ResponsiveExtension on BuildContext {
  Responsive get responsive => Responsive(this);
}
