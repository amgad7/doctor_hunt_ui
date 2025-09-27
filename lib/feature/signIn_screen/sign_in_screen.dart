import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:doctor_hunt/core/routing/app_routes.dart';
import 'package:doctor_hunt/core/styles/app_colors.dart';
import 'package:doctor_hunt/core/styles/app_text_style.dart';
import 'package:doctor_hunt/core/widgets/custom_background_widget.dart';
import 'package:doctor_hunt/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/core/widgets/primary_button_widget.dart';
import 'package:doctor_hunt/core/widgets/spacing_widgets.dart';
import 'package:doctor_hunt/feature/signIn_screen/widgets/social_login_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackgroundWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            HeightSpace(152),
            Text(
              "Welcome back",
              style: AppTextStyle.rubik24SemiBold,
              textAlign: TextAlign.center,
            ),
            HeightSpace(15),
            Text(
              "You can search c ourse, apply course and find scholarship for abroad studies",
              style: AppTextStyle.rubik14SemiBold,
              textAlign: TextAlign.center,
            ),
            HeightSpace(78),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SocialLoginIcon(iconPath: AppAssets.googleIcon, text: "Google"),
                SocialLoginIcon(
                  iconPath: AppAssets.facebookIcon,
                  text: "Facebook",
                ),
              ],
            ),
            HeightSpace(37),
            CustomTextField(hintText: "Email", borderColor: AppColors.grey),
            HeightSpace(18),
            CustomTextField(
              hintText: "Password",
              suffixIcon: Icon(Icons.remove_red_eye_outlined),
              borderColor: AppColors.grey,
            ),
            HeightSpace(32),
            PrimaryButtonWidget(
              buttonText: "Login",
              borderRadius: 12.r,
              width: 295.w,
              height: 54.h,
              buttonColor: AppColors.primaryColor,
              onPressed: () {},
            ),
            HeightSpace(19),
            Text(
              "Forgot Password?",
              style: AppTextStyle.rubik14SemiBold.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: AppTextStyle.rubik14SemiBold,
                ),
                TextButton(
                  onPressed: () {
                    GoRouter.of(context).pushNamed(AppRoutes.homeScreen);
                  },
                  child: Text(
                    "Join us",
                    style: AppTextStyle.rubik14SemiBold.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            HeightSpace(40)
          ],
        ),
      ),
    );
  }
}
