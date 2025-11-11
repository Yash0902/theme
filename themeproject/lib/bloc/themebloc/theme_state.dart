part of 'theme_bloc.dart';


class ThemeState {
  final ThemeMode themeMode;
  ThemeState({ required this.themeMode});

  ThemeState copyWith({ThemeMode? themeMode}) =>
      ThemeState(themeMode: themeMode ?? this.themeMode);
}


// //! *********************************************************************
//
// class ThemeState {
//   final bool isDark;
//   final bool isSystem;
//
//   ThemeState({required this.isDark, this.isSystem = false});
//
//   ThemeState copyWith({bool? isDark, bool? isSystem}) =>
//       ThemeState(isDark: isDark ?? this.isDark, isSystem: isSystem ?? this.isSystem);
// }
//

