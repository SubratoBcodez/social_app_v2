import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/modules/profile/controllers/profile_controller.dart';
import '../../../themes/app_colors.dart';
import '../../../widgets/custom_button.dart';

class ProfileUpdates extends GetView<ProfileController> {
  const ProfileUpdates({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: Image.asset("assets/icons/icons8-close-100.png",height: 30,color: AppColors.white,),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.tune, color: Colors.black),
          //   onPressed: () {},
          // ),
        ],
      ),
      body: Container(padding: EdgeInsets.symmetric(horizontal: 20,vertical: 40),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Form(
          key: controller.profileKey,
          child: ListView(
            children: [

              SizedBox(
                height: 150,
                width: 150,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Center(
                      child: Container(
                        width: 120,
                        height: 120,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primary, width: 3),
                          image: const DecorationImage(
                            image: NetworkImage("https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150"), // Replace with your image
                            fit: BoxFit.cover,
                          ),
                        ),
                        // Placeholder for profile image
                      ),
                    ),
                  Positioned(
                    bottom: 10,
                    right: 120,
                    child: Container(
                      padding: EdgeInsets.all(7),
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        "assets/icons/icons8-photo-gallery-100.png",
                        color: Colors.white,
                        height: 20,
                      ),
                    ),
                  ),
                  ],
                ),
              ),
              SizedBox(height: 40,),
              // Email Field
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextFormField(
                  controller: controller.emailController,
                  validator: controller.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'Aditya Prasodjo',
                    hintStyle: TextStyle(color: Color(0xFF999999)),
                    prefixIcon:
                    Icon(Icons.email_outlined, color: Color(0xFF999999)),
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextFormField(
                  controller: controller.emailController,
                  validator: controller.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'aditya_prasodjo',
                    hintStyle: TextStyle(color: Color(0xFF999999)),
                    prefixIcon:
                    Icon(Icons.email_outlined, color: Color(0xFF999999)),
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 16),// Email Field
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextFormField(
                  controller: controller.emailController,
                  validator: controller.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'Content creator & Filmmaker',
                    hintStyle: TextStyle(color: Color(0xFF999999)),
                    prefixIcon:
                    Icon(Icons.email_outlined, color: Color(0xFF999999)),
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 16),                  // Email Field
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextFormField(
                  controller: controller.emailController,
                  validator: controller.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'maria@hotmail.com',
                    hintStyle: TextStyle(color: Color(0xFF999999)),
                    prefixIcon:
                    Icon(Icons.email_outlined, color: Color(0xFF999999)),
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 16),                  // Email Field
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextFormField(
                  controller: controller.emailController,
                  validator: controller.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: '+880 123456789',
                    hintStyle: TextStyle(color: Color(0xFF999999)),
                    prefixIcon:
                    Icon(Icons.email_outlined, color: Color(0xFF999999)),
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 36),                  // Email Field
              // Login Account Button
              CustomButton().button(onPressed: (){}, title: "Update Profile"),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
