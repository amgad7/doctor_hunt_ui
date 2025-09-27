import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/app_routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      context.pushReplacementNamed(AppRoutes.onBoardingScreen);
    });
    return Scaffold(
      body: Image.asset(
        AppAssets.splashScreen,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.fill,
      ),
    );
  }
}
