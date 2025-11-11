import 'package:flutter/material.dart';
import 'dart:async';

import 'package:instagram/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Spacer(),
          Center(
            child: Image.asset(
              width: 40,
              height: 40,
              "assets/images/splash.png",
            ),
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                Text(
                  "from",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    decoration: TextDecoration.none,
                    fontStyle: FontStyle.italic,
                  ),
                ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Icon(Icons.person),
                    Text(
                      "Meta",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.pink,
                        decoration: TextDecoration.none,
                        fontStyle: FontStyle.italic,

                      ),
                    ),
                  ],
               )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
