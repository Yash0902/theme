import 'package:flutter/material.dart';

extension ThemeX on BuildContext {
  // Whole ThemeData
  ThemeData get theme => Theme.of(this);

  // Colors
  Color get primary => theme.colorScheme.primary;
  Color get scaffold => theme.scaffoldBackgroundColor;
  Color get appBar => theme.appBarTheme.backgroundColor ?? theme.primaryColor;
  Color get textPrimary => theme.textTheme.bodyLarge?.color ?? Colors.black;
  Color get textSecondary => theme.textTheme.bodyMedium?.color ?? Colors.grey;
  Color get card => theme.cardColor;

  // Text styles
  TextStyle get titleLarge => theme.textTheme.bodyLarge!;
  TextStyle get titleMedium => theme.textTheme.bodyMedium!;
  TextStyle get headlineSmall => theme.textTheme.headlineSmall ?? const TextStyle(fontSize: 18);

  // Theme mode info
  bool get isDark => theme.brightness == Brightness.dark;
}
