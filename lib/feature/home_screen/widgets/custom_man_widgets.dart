import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:doctor_hunt/core/routing/app_routes.dart';
import 'package:doctor_hunt/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CustomManWidgets extends StatelessWidget {
  CustomManWidgets({super.key});

  List<Color> colors = [
    Colors.purple,
    AppColors.primaryColor,
    Colors.deepOrangeAccent,
    Colors.redAccent,
  ];

  List<String> images = [
    AppAssets.youth,
    AppAssets.heart,
    AppAssets.eyes,
    AppAssets.body,
  ];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(context).pushNamed(AppRoutes.findDoctorScreen);
      },
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 12.w,
          childAspectRatio: 0.9,
        ),
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return Container(
            // ضروري return هنا!
            width: 80.w,
            height: 90.h,
            decoration: BoxDecoration(
              color: colors[index],
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Center(child: SvgPicture.asset(images[index])),
          );
        },
      ),
    );
  }
}
