

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState(themeMode: ThemeMode.system)) {
    // on<ThemeEvent>((event, emit) {
    //   final newMode = state.themeMode == ThemeMode.dark
    //       ? ThemeMode.dark
    //       : ThemeMode.light;
    //   emit(state.copyWith(themeMode: newMode));
    // });

    on<SetLightThemeEvent>((event, emit) {
      emit(state.copyWith(themeMode: event.themeMode));
    });
  }
}





// //! ****************************** Direct change in App colors bloc ******************************
// import 'dart:ui';
//
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:themeproject/bloc/themebloc/theme_event.dart';
// import 'package:themeproject/bloc/themebloc/theme_state.dart';
// import 'package:themeproject/theme/appcolors.dart';
//
// class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
//   ThemeBloc() : super(ThemeState(isDark: false)) {
//     on<ToggleThemeEvent>((event, emit) {
//       final newDark = !state.isDark;
//       AppColors.isDarkMode = newDark;
//       emit(ThemeState(isDark: newDark, isSystem: false));
//     });
//
//     // on<SetThemeEvent>((event, emit) {
//     //   AppColors.isDarkMode = event.isDark;
//     //   emit(ThemeState(isDark: event.isDark, isSystem: false));
//     // });
//
//     on<SystemThemeChangedEvent>((event, emit) {
//       final newDark = event.brightness == Brightness.dark;
//       AppColors.isDarkMode = newDark;
//       emit(ThemeState(isDark: newDark, isSystem: true));
//     });
//   }
// }
//
