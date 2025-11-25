import 'package:flutter/material.dart';

class Responsive extends StatelessWidget {
  final Widget desktop;
  final Widget tablet;
  final Widget largeMobile;
  final Widget mobile;

  const Responsive({
    super.key,
    required this.desktop,
    required this.tablet,
    required this.largeMobile,
    required this.mobile,
  });
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1224;
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 700 &&
      MediaQuery.of(context).size.width < 1224;
  static bool isLargeMobile(BuildContext context) =>
      MediaQuery.of(context).size.width >= 450 &&
      MediaQuery.of(context).size.width < 700;
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 450;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    if (width >= 1224) {
      return desktop;
    } else if (width >= 700) {
      return tablet;
    } else if (width >= 450) {
      return largeMobile;
    } else {
      return mobile;
    }
  }
}
