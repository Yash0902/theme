part of 'theme_bloc.dart';


abstract class ThemeEvent {}

class ToggleThemeEvent extends ThemeEvent {

}

class SetLightThemeEvent extends ThemeEvent {
  final ThemeMode themeMode;
  SetLightThemeEvent({required this.themeMode});

}

// //! *********************************************************************
//
// import 'dart:ui';
//
// abstract class ThemeEvent {}
// class ToggleThemeEvent extends ThemeEvent {}
// class SetThemeEvent extends ThemeEvent {
//   final bool isDark;
//   SetThemeEvent(this.isDark);
// }
//
// class SystemThemeChangedEvent extends ThemeEvent {
//   final Brightness brightness;
//   SystemThemeChangedEvent(this.brightness);
// }
//


