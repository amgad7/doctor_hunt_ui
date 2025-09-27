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

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isCheck = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackgroundWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            HeightSpace(152),
            Text(
              "Join us to start searching",

              style: AppTextStyle.rubik24SemiBold,
              textAlign: TextAlign.center,
            ),
            HeightSpace(15),
            Text(
              "You can search c ourse, apply course and find scholarship for abroad studies",
              style: AppTextStyle.rubik14SemiBold,
              textAlign: TextAlign.center,
            ),
            HeightSpace(67),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SocialLoginIcon(iconPath: AppAssets.googleIcon,
                    text: "Google",),
                SocialLoginIcon(
                  iconPath: AppAssets.facebookIcon,
                  text: "Facebook",
                ),
              ],
            ),
            HeightSpace(34),
            CustomTextField(hintText: "Name", borderColor: AppColors.grey),
            HeightSpace(18),
            CustomTextField(hintText: "Email", borderColor: AppColors.grey),
            HeightSpace(18),
            CustomTextField(
              hintText: "Password",
              suffixIcon: Icon(Icons.remove_red_eye_outlined),
              borderColor: AppColors.grey,
            ),
            HeightSpace(14),
            Row(
              children: [
                Checkbox(
                  value: isCheck,
                  onChanged: (value) {
                    setState(() {
                      isCheck = value!;
                    });
                  },
                ),
                Text(
                  "I agree with the Terms of Service & Privacy Policy",
                  style: AppTextStyle.rubik14SemiBold.copyWith(fontSize: 12),
                ),
              ],
            ),
            HeightSpace(40),
            PrimaryButtonWidget(
              buttonText: "Sign Up",
              borderRadius: 12.r,
              width: 295.w,
              height: 54.h,
              buttonColor: AppColors.primaryColor,
              onPressed: () {},
            ),
            HeightSpace(17),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?",
                  style: AppTextStyle.rubik14SemiBold,
                ),
                TextButton(
                  onPressed: () {
                    GoRouter.of(context).pushNamed(AppRoutes.signInScreen);
                  },
                  child: Text(
                    "Login In",
                    style: AppTextStyle.rubik14SemiBold.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
