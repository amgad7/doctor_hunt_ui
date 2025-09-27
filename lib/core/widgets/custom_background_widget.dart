import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:flutter/material.dart';

class CustomBackgroundWidget extends StatelessWidget {
  final Widget child;
  const CustomBackgroundWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppAssets.background,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          child,
        ],
      ),
    );
  }
}
