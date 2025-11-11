import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:themeproject/bloc/themebloc/theme_bloc.dart';
import 'package:themeproject/screen/home_screen.dart';
import 'package:themeproject/theme/apptheme.dart';
import 'package:themeproject/utils/navigator.dart';

void main() {
  runApp(

    BlocProvider(
      create: (_) => ThemeBloc(),
      child: const MyApp(),
    ),

  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return MaterialApp(
          navigatorKey: NavigationService.navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'Theme Switcher',
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode:state.themeMode,
          home: const HomePage(),
        );
      },
    );
  }
}
