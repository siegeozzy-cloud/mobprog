import 'package:flutter/material.dart';

// Values used in many places: the app name and its colors.
// Change these values to fit your own app.

class AppInfo {
  AppInfo._();

  // Enhancement 4: our own social media app name.
  static const String appName = 'InstaBook';
}

class AppColors {
  AppColors._();

  // Enhancement 5: our own color palette (deep purple + coral).
  static const Color primary = Color(0xFF5B2A86); // app bar title, like button
  static const Color accent = Color(0xFFFF6F59); // badges, highlights
  static const Color white = Colors.white;
  static const Color black = Color(0xFF1E1B24);
  static const Color grey = Color(0xFF8A8494);
  static const Color lightGrey = Color(0xFFF1ECF6);
  static const Color background = Color(0xFFF7F3FA);
  static const Color unread = Color(0xFFEDE3F7); // unread notification row
}
