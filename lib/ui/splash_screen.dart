import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'app_theme.dart';
import 'navigation_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int animationDuration = 2200;

  @override
  void initState() {
    waitAndNextScreen();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundSplashScreen,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Lottie.asset(
            'assets/animations/splash_animation.json',
            width: 250,
          ),
        ),
      ),
    );
  }

  waitAndNextScreen() {
    Future.delayed(Duration(milliseconds: animationDuration)).then((value) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NavigationPage()),
      );
    });
  }
}
