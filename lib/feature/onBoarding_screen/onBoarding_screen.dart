import 'package:carousel_slider/carousel_slider.dart';
import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:doctor_hunt/core/routing/app_routes.dart';
import 'package:doctor_hunt/core/styles/app_colors.dart';
import 'package:doctor_hunt/core/widgets/primary_button_widget.dart';
import 'package:doctor_hunt/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/styles/app_text_style.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  List<String> titles = [
    "Find Trusted Doctors",
    "Choose Best Doctors",
    "Easy Appointments",
  ];
  List<String> subtitles = [
    "Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.",
    "Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.",
    "Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.",
  ];
  List<String> images = [AppAssets.photo1, AppAssets.photo2, AppAssets.photo3];

  CarouselSliderController carouselSliderController =
      CarouselSliderController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              currentPage == 1 ? AppAssets.onBoarding2 :
              AppAssets.onBoarding,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 91),
              child: Image.asset(images[currentPage]),
            ),
            HeightSpace(84),

            CarouselSlider.builder(
              carouselController: carouselSliderController,
              itemCount: titles.length,
              options: CarouselOptions(
                height: 180,
                viewportFraction: 1,
                enableInfiniteScroll: false,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentPage = index;
                  });
                },
              ),
              itemBuilder: (context, index, realIndex) {
                return Column(
                  children: [
                    Text(titles[index], style: AppTextStyle.rubik28SemiBold),
                    HeightSpace(15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 35),
                      child: Text(
                        subtitles[index],
                        style: AppTextStyle.rubik14SemiBold,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                );
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                titles.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentPage == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentPage == index ? Colors.blue : Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            HeightSpace(30),

            if (currentPage == titles.length - 1)
              PrimaryButtonWidget(
                buttonText: "Get Started",
                borderRadius: 10,
                width: 295.w,
                height: 54.h,
                buttonColor: AppColors.primaryColor,
                onPressed: () {
                  GoRouter.of(context).pushNamed(AppRoutes.signUpScreen);
                },
              ),

            HeightSpace(10),

            if (currentPage < titles.length - 1)
              TextButton(
                onPressed: () {
                  carouselSliderController.animateToPage(titles.length - 1);
                  setState(() {});
                },
                child: Text("Skip", style: AppTextStyle.rubik14SemiBold),
              ),
          ],
        ),
      ),
    );
  }
}
