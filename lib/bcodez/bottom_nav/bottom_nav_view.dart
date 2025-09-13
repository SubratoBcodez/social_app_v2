import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/modules/friends/views/friends_view.dart';
import 'package:social_app/app/modules/home/views/home_view.dart';
import 'package:social_app/app/modules/login/views/login_view.dart';
import 'package:social_app/app/modules/profile/views/profile_view.dart';
import 'package:social_app/app/modules/signup/views/signup_view.dart';
import 'package:social_app/bcodez/bottom_nav/controller.dart';

import '../../app/themes/app_colors.dart';

class BottomNavView extends GetView<BottomNavController> {
  const BottomNavView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => _getSelectedPage()),

      bottomNavigationBar: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(5),
                topRight: Radius.circular(5),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12, // Shadow color with opacity
                  offset: const Offset(0, -2), // Shadow position (x, y) - negative y for upward shadow
                  blurRadius: 20, // How blurry the shadow is
                  spreadRadius: 0, // How much the shadow spreads
                ),
              ],
            ),
            child: Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavItem("assets/icons/icons8-home-100.png", "Home", 0),
                    _buildNavItem("assets/icons/icons8-email-100.png", "Message", 1),
                    SizedBox(width: 40,),
                    _buildNavItem("assets/icons/icons8-people-100.png", "Search", 3),
                    _buildNavItem("assets/icons/icons8-test-account-100.png", "Profile", 4),
                  ],
                )),
          ),
          Positioned(
              bottom: 35,
              left: 100,
              right: 100,
              child: _buildNavMainItem(Icons.chat_bubble_outline, "Chat", 2)),
        ],
      ),
    );
  }

  Widget _buildNavItem(String icon, String label, int index) {
    bool isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            color: isSelected ? Colors.black : AppColors.grey,
            height: 30,
          ),
        /*  if (label.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : AppColors.grey,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ], */
        ],
      ),
    );
  }
  Widget _buildNavMainItem(IconData icon, String label, int index) {
    bool isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
          color: AppColors.white
        ),
        child: Container(
          padding: EdgeInsets.all(13),
          decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primary],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            shape: BoxShape.circle
          ),
          child: Image.asset("assets/icons/button.png",height: 30,color: AppColors.white,),
        ),
      ),
    );
  }

  Widget _getSelectedPage() {
    switch (controller.selectedIndex.value) {
      case 0:
        return const HomeView();
      case 1:
        return const LoginView();
      case 2:
        return const SignupView();
      case 3:
        return const FriendsViews();
      case 4:
        return const ProfileView();
      default:
        return const HomeView();
    }
  }
}
