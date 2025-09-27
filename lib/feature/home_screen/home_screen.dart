import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:doctor_hunt/core/routing/app_routes.dart';
import 'package:doctor_hunt/core/styles/app_colors.dart';
import 'package:doctor_hunt/core/styles/app_text_style.dart';
import 'package:doctor_hunt/core/widgets/custom_background_widget.dart';
import 'package:doctor_hunt/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/core/widgets/spacing_widgets.dart';
import 'package:doctor_hunt/feature/book_screen.dart';
import 'package:doctor_hunt/feature/chat_screen.dart';
import 'package:doctor_hunt/feature/favorite_screen.dart';
import 'package:doctor_hunt/feature/home_screen/widgets/custom_man_widgets.dart';
import 'package:doctor_hunt/feature/home_screen/widgets/model/doctor_model.dart';
import 'package:doctor_hunt/feature/home_screen/widgets/model/feature_doctor_model.dart';
import 'package:doctor_hunt/feature/home_screen/widgets/model/popular_doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Doctor> liveDoctors = [
    Doctor(image: AppAssets.live1),
    Doctor(image: AppAssets.live2),
    Doctor(image: AppAssets.live3),
  ];

  final List<PopularDoctor> popularDoctors = [
    PopularDoctor(
      image: AppAssets.live1,
      name: "Dr. Fillerup Grab",
      specialty: "Medicine Specialist",
      rating: 4.5,
    ),
    PopularDoctor(
      image: AppAssets.live2,
      name: "Dr. Blessing",
      specialty: "Dentist Specialist",
      rating: 4.8,
    ),
  ];

  final List<FeatureDoctor> featureDoctors = [
    FeatureDoctor(
      image: AppAssets.live1,
      name: "Dr. Crick",
      price: "\$ 25.00/ hours",
      rating: 3.7,
      isFavorite: true,
    ),
    FeatureDoctor(
      image: AppAssets.live2,
      name: "Dr. Strain",
      price: "\$ 22.00/ hours",
      rating: 3.0,
    ),
    FeatureDoctor(
      image: AppAssets.live3,
      name: "Dr. Lachinet",
      price: "\$ 29.00/ hours",
      rating: 2.9,
      isFavorite: true,
    ),
  ];

  List<Widget> get screens => [
    HomeScreen(),
    FavoriteScreen(),
    ChatScreen(),
    BookScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: Container(
        height: 80.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 0,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildBottomNavItem(icon: Icons.home, index: 0),
            _buildBottomNavItem(icon: Icons.favorite, index: 1),
            _buildBottomNavItem(icon: Icons.menu_book_sharp, index: 2),
            _buildBottomNavItem(icon: Icons.chat_outlined, index: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({required IconData icon, required int index}) {
    bool isActive = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryColor : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 24.sp,
          color: isActive ? AppColors.white : AppColors.grey,
        ),
      ),
    );
  }

  Widget HomeScreen() {
    return CustomBackgroundWidget(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 156.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20.r),
                      bottomRight: Radius.circular(20.r),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        HeightSpace(47),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Hi Amgad Ahmed!",
                                  style: AppTextStyle.rubik20SemiBold,
                                ),
                                HeightSpace(6),
                                Text(
                                  "Find Your Doctor",
                                  style: AppTextStyle.rubik25Bold,
                                ),
                              ],
                            ),
                            WidthSpace(71),
                            CircleAvatar(
                              radius: 24.r,
                              backgroundImage: AssetImage(AppAssets.appBarIcon),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 126.h,
                  left: 20.w,
                  right: 20.w,
                  child: CustomTextField(width: 335.w, hintText: "Search...."),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(start: 16.w, end: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeightSpace(40),
                  Text("Live Doctors", style: AppTextStyle.rubik18SemiBold),
                  HeightSpace(20),
                  SizedBox(
                    height: 150.h,
                    child: InkWell(
                      onTap: () {
                        context.pushNamed(AppRoutes.doctorLiveChatScreen);
                      },
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: liveDoctors.length,
                        itemBuilder: (context, index) {
                          final doctor = liveDoctors[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: Column(
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      width: 116.w,
                                      height: 150.h,
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: BorderRadius.circular(
                                          6.r,
                                        ),
                                        image: DecorationImage(
                                          image: AssetImage(doctor.image),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child:
                                          doctor.isLive
                                              ? Align(
                                                alignment: Alignment.topRight,
                                                child: Container(
                                                  margin: EdgeInsets.all(8.r),
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 8.w,
                                                    vertical: 4.h,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.red,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12.r,
                                                        ),
                                                  ),
                                                  child: Text(
                                                    "LIVE",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 10.sp,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              )
                                              : null,
                                    ),
                                    Positioned(
                                      top: 70.h,
                                      left: 42.w,
                                      right: 50.w,
                                      child: Icon(
                                        Icons.play_circle_outline_outlined,
                                        color: AppColors.white,
                                        size: 50,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 160.h, child: CustomManWidgets()),

                  // Popular Doctor Section
                  Row(
                    children: [
                      Text(
                        "Popular Doctor",
                        style: AppTextStyle.rubik18SemiBold,
                      ),
                      WidthSpace(142),
                      Text("See all", style: AppTextStyle.rubik14SemiBold),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                  HeightSpace(22),

                  // Popular Doctors ListView
                  SizedBox(
                    height: 264.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: popularDoctors.length,
                      itemBuilder: (context, index) {
                        final doctor = popularDoctors[index];
                        return Container(
                          width: 190.w,
                          margin: EdgeInsets.only(right: 16.w),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                spreadRadius: 2,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: 170.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8.r),
                                    topRight: Radius.circular(8.r),
                                  ),
                                  image: DecorationImage(
                                    image: AssetImage(doctor.image),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(12.w),
                                child: Column(
                                  children: [
                                    Text(
                                      doctor.name,
                                      style: AppTextStyle.rubik16SemiBold,
                                    ),
                                    HeightSpace(4),
                                    Text(
                                      doctor.specialty,
                                      style: AppTextStyle.rubik14SemiBold
                                          .copyWith(color: AppColors.grey),
                                    ),
                                    HeightSpace(8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: List.generate(5, (starIndex) {
                                        return Icon(
                                          Icons.star,
                                          size: 14.sp,
                                          color:
                                              starIndex < doctor.rating.floor()
                                                  ? Colors.amber
                                                  : Colors.grey[300],
                                        );
                                      }),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  HeightSpace(30),

                  // Feature Doctor Section
                  Row(
                    children: [
                      Text(
                        "Feature Doctor",
                        style: AppTextStyle.rubik18SemiBold,
                      ),
                      WidthSpace(132),
                      Text("See all", style: AppTextStyle.rubik14SemiBold),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                  HeightSpace(22),

                  // Feature Doctors ListView
                  SizedBox(
                    height: 180.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: featureDoctors.length,
                      itemBuilder: (context, index) {
                        final doctor = featureDoctors[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Container(
                            width: 120.w,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(8.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      height: 100.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(8.r),
                                          topRight: Radius.circular(8.r),
                                        ),
                                        image: DecorationImage(
                                          image: AssetImage(doctor.image),
                                          fit: BoxFit.fitHeight,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 8.h,
                                      left: 8.w,
                                      child: Container(
                                        padding: EdgeInsets.all(4.w),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          doctor.isFavorite
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          size: 16.sp,
                                          color:
                                              doctor.isFavorite
                                                  ? Colors.red
                                                  : AppColors.grey,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 8.h,
                                      right: 8.w,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 6.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.orange,
                                          borderRadius: BorderRadius.circular(
                                            8.r,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.star,
                                              size: 10.sp,
                                              color: Colors.white,
                                            ),
                                            SizedBox(width: 2.w),
                                            Text(
                                              doctor.rating.toString(),
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.all(5.w),
                                  child: Column(
                                    children: [
                                      Text(
                                        doctor.name,
                                        style: AppTextStyle.rubik14SemiBold,
                                        textAlign: TextAlign.center,
                                      ),
                                      HeightSpace(12),
                                      Text(
                                        doctor.price,
                                        style: AppTextStyle.rubik14SemiBold
                                            .copyWith(
                                              color: AppColors.primaryColor,
                                            ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  HeightSpace(100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
