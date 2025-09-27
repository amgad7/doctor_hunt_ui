import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:doctor_hunt/core/styles/app_colors.dart';
import 'package:doctor_hunt/core/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SocialLoginIcon extends StatelessWidget {
  final String iconPath;
  final String text;

  const SocialLoginIcon({
    super.key,
    required this.iconPath,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 40),
      width: 160.w,
      height: 54.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SvgPicture.asset(iconPath, width: 19.w, height: 19),
          Text(text,style: AppTextStyle.rubik14SemiBold,),
        ],
      ),
    );
  }
}
