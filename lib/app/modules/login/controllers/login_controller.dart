import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/routes/app_routes.dart';

class LoginController extends GetxController {
  final loginKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void loginAccount() {
    if (loginKey.currentState?.validate() ?? false) {
      Get.offAndToNamed(AppRoutes.bottomNav);
      // Handle account creation logic here
      Get.snackbar(
        'Success',
        'Login successful!',
        backgroundColor: const Color(0xFF4CAF50),
        colorText: Colors.white,
      );
    }
  }

  void signUp() {
    Get.offNamed(AppRoutes.signup);
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();

    super.onClose();
  }
}
