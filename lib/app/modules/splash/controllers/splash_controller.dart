import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../bcodez/bottom_nav/bottom_nav_view.dart';

// Splash Controller
class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Get.log("Splash Starting");
    _navigateToNextScreen();
    Get.log("Splash Started");
  }

  void _navigateToNextScreen() {
    Get.log("3-second timer");
    Future.delayed(const Duration(seconds: 3), () {
      // Check if user is logged in
      bool isLoggedIn = _checkLoginStatus();

      if (isLoggedIn) {
        // Navigate to home page
        Get.to(()=>BottomNavView());
      //  Get.offAndToNamed("bottomNav");
      } else {
        // Navigate to login page
        Get.offAndToNamed("login");
      }
    });
  }

  bool _checkLoginStatus() {
    // Replace this with your actual login check logic
    // For example: checking SharedPreferences, secure storage, or authentication service

    // Example implementation:
    // return GetStorage().read('isLoggedIn') ?? false;
    // or
    // return AuthService.instance.isAuthenticated;

    // Placeholder - replace with your logic
    return true; // Change this based on your authentication logic
  }
}