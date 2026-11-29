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
  int timeToAnimation = 2000;
  int animationDuration = 2000;
  double imageOpacity = 0;

  @override
  void initState() {
    waitAndShow();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundSplashScreen,
      body: Center(
        child: Stack(
          children: [
            AnimatedOpacity(
              opacity: imageOpacity,
              curve: Curves.easeIn,
              duration: Duration(milliseconds: timeToAnimation),
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Image.asset(
                  'assets/images/splash_launcher.png',
                  width: 250,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Lottie.asset(
                'assets/animations/splash_animation.json',
                width: 250,
              ),
            ),
          ],
        ),
      ),
    );
  }

  waitAndShow() {
    Future.delayed(Duration(milliseconds: timeToAnimation)).then((value) {
      setState(() {
        imageOpacity = 1;
      });
      waitAndNextScreen();
    });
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
