import 'package:flutter/material.dart';

/// All custom colors used in the app, in one place.
///
/// Use these instead of writing `Color(0x...)` in widgets, so the brand
/// colors can be changed from here.
abstract final class AppColors {
  /// NMU Dental brand red: app bars, buttons, icons and highlights.
  static const Color primary = Color(0xff931A23);

  /// Lighter red used at the end of the welcome banner gradient.
  static const Color primaryLight = Color(0xffB52D38);

  /// Brighter red used at the end of header gradients.
  static const Color primaryBright = Color(0xffC92A2A);

  /// Blue used with [primary] in profile header gradients.
  static const Color accentBlue = Color(0xff2563EB);

  /// Light blue-grey page background (chat, profiles, prescriptions).
  static const Color pageBackground = Color(0xffF4F7FB);

  /// Very light shadow under the chat header.
  static const Color subtleShadow = Color(0x11000000);

  /// Around the app when it is shown in a wide window.
  static const Color desktopBackdrop = Color(0xffE5E7EB);
}
