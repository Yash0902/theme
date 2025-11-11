import 'package:flutter/material.dart';

class AppThemeHelper {
  final BuildContext context;


  AppThemeHelper(this.context);

  // Shortcut for the full ThemeData
  ThemeData get theme => Theme.of(context);

  // Common colors
  Color get primary => theme.colorScheme.primary;
  Color get scaffold => theme.scaffoldBackgroundColor;
  Color get appBar => theme.appBarTheme.backgroundColor ?? theme.primaryColor;

  // Text colors
  Color get textPrimary => theme.textTheme.bodyLarge?.color ?? Colors.black;
  Color get textSecondary => theme.textTheme.bodyMedium?.color ?? Colors.grey;

  // Text styles
  TextStyle get titleLarge => theme.textTheme.bodyLarge!;
  TextStyle get titleMedium => theme.textTheme.bodyMedium!;

  // Other utilities
  bool get isDark => theme.brightness == Brightness.dark;
}
