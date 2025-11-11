import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:themeproject/bloc/themebloc/theme_bloc.dart';
import 'package:themeproject/theme/appcolors.dart';
import 'package:themeproject/theme/appstyle.dart';
import 'package:themeproject/utils/theme_extend.dart';
import 'package:themeproject/utils/theme_helper.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    final t = AppThemeHelper(context);
    final themeBloc = context.read<ThemeBloc>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor:context.appBar,
        title: Text("Profile",
            style: t.titleMedium.copyWith(color: t.textPrimary)
        ),
        actions: [
          PopupMenuButton<ThemeMode>(
            icon: const Icon(Icons.light),
            onSelected: (mode) => themeBloc.add(SetLightThemeEvent(themeMode: mode)),
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: ThemeMode.light,
                child: Text('Light Mode'),
              ),
              PopupMenuItem(
                value: ThemeMode.dark,
                child: Text('Dark Mode'),
              ),
              PopupMenuItem(
                value: ThemeMode.system,
                child: Text('System Default'),
              ),
            ],
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: t.scaffold,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: const NetworkImage(
                "https://t4.ftcdn.net/jpg/05/42/36/11/360_F_542361185_VFRJWpR2FH5OiAEVveWO7oZnfSccZfD3.jpg",
              ),
              backgroundColor:context.primary,
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Yash Sharma", style:context.titleLarge),
                Text("+91 7890902310",
                    style:context.titleMedium),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
