import 'package:doctor_hunt/feature/doctor_live_screen/doctor_live_screen.dart';
import 'package:doctor_hunt/feature/find_doctor_screen/find_doctor_screen.dart';
import 'package:doctor_hunt/feature/home_screen/home_screen.dart';
import 'package:doctor_hunt/feature/onBoarding_screen/onBoarding_screen.dart';
import 'package:doctor_hunt/feature/signIn_screen/sign_in_screen.dart';
import 'package:doctor_hunt/feature/signUp_screen/signUp_screen.dart';
import 'package:doctor_hunt/feature/splash_screen/splash_screen.dart';
import 'package:go_router/go_router.dart';
import 'app_routes.dart';

class RouteGeneratorConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: [
      GoRoute(
        path: AppRoutes.splashScreen,
        name: AppRoutes.splashScreen,
        builder: (context, state) =>SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onBoardingScreen,
        name: AppRoutes.onBoardingScreen,
        builder: (context, state) =>OnBoardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.signInScreen,
        name: AppRoutes.signInScreen,
        builder: (context, state) =>SignInScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUpScreen,
        name: AppRoutes.signUpScreen,
        builder: (context, state) =>SignUpScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeScreen,
        name: AppRoutes.homeScreen,
        builder: (context, state) =>HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.doctorLiveChatScreen,
        name: AppRoutes.doctorLiveChatScreen,
        builder: (context, state) =>DoctorLiveScreen(),
      ),
      GoRoute(
        path: AppRoutes.findDoctorScreen,
        name: AppRoutes.findDoctorScreen,
        builder: (context, state) =>FindDoctorsScreen(),
      ),




    ],
  );
}
