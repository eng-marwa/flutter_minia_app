import 'package:flutter/material.dart';
import 'package:flutter_minia_app/presentation/features/onboarding/screens/onboarding_screen.dart';
import 'package:flutter_minia_app/presentation/features/splash_screen.dart';
import 'package:flutter_minia_app/presentation/resources/color_manager.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: ColorManager.primaryColor,
        fontFamily: 'Montserrat',
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
