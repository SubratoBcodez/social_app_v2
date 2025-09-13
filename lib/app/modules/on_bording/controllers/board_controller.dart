import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/routes/app_routes.dart';
import 'package:social_app/bcodez/bottom_nav/bottom_nav_view.dart';

import '../../splash/views/splash_view.dart';

class OnBoardingController extends GetxController {
  void getStarted() {
  //  Get.off(()=>SplashView());
    Get.offAndToNamed(AppRoutes.signup);
    if (kDebugMode) {
      print("Get Started pressed");
    }
  }

  void login() {
    Get.offAndToNamed(AppRoutes.login);
    if (kDebugMode) {
      print("Login pressed");
    }
  }
}