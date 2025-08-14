import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_minia_app/presentation/features/home/home_screen.dart';
import 'package:flutter_minia_app/presentation/features/onboarding/screens/onboarding_screen.dart';
import 'package:flutter_minia_app/presentation/resources/image_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: SvgPicture.asset(ImageManager.logo)));
  }
}
