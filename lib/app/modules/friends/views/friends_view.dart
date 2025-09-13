import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/routes/app_routes.dart';
import 'package:social_app/app/themes/app_colors.dart';

import '../controllers/friends_controller.dart';

class FriendsViews extends GetView<FriendsController> {
  const FriendsViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Friends',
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
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            Obx(()=>Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.log("true");
                        if (controller.following.value) {
                          //   controller.forYou.value = false;
                        } else {
                          controller.following.value = true;
                        }
                      },
                      //  splashColor: Colors.transparent,
                      child: Column(
                        children: [
                          Text(
                            "Following",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 10),
                            height: 3,
                            width: MediaQuery.of(context).size.width / 2 - 30,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: controller.following.value
                                    ? AppColors.primary
                                    : AppColors.white),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      onTap: () {
                        if (controller.following.value) {
                          controller.following.value = false;
                        } else {
                          //  controller.home.value = true;
                        }
                      },
                      //  splashColor: Colors.transparent,
                      child: Column(
                        children: [
                          Text(
                            "Requests",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 10),
                            height: 3,
                            width: MediaQuery.of(context).size.width / 2 - 30,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: controller.following.value
                                    ? AppColors.white
                                    : AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // Recent Section
                /*  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'RECENT',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                  ), */

                  // Notification Items
                  buildFriendsItem(
                    username: 'aditya_prasodjo',
                    action: 'commented: Supercool work 🔥',
                    time: 'Developer',
                    hasBlueCheckmark: true,
                    showFollowButton: true,
                      showFollowingLabel: true
                  ),

                  buildFriendsItem(
                    username: 'ahsannn_',
                    action: 'started following you',
                    time: 'Chaka',
                    hasBlueCheckmark: false,
                    showFollowButton: true,
                      showFollowingLabel: true
                  ),

                  buildFriendsItem(
                    username: 'ernilasan360',
                    action: 'liked your posts',
                    time: 'Bengali',
                    hasBlueCheckmark: true,
                    showFollowButton: true,
                      showFollowingLabel: true
                  ),

                  buildFriendsItem(
                    username: 'dedenih',
                    action: 'mentioned you in a post: List nih bro wkwk',
                    time: 'pubg player',
                    hasBlueCheckmark: false,
                    showFollowButton: true,
                      showFollowingLabel: true
                  ),

                  buildFriendsItem(
                    username: 'honey_199',
                    action: 'send you a message',
                    time: 'Player',
                    hasBlueCheckmark: true,
                    showFollowButton: true,
                      showFollowingLabel: true
                  ),

                  buildFriendsItem(
                    username: 'ulbyannisa',
                    action: 'started following you',
                    time: 'Footballer',
                    hasBlueCheckmark: false,
                    showFollowButton: true,
                    showFollowingLabel: true,
                  ),

                  buildFriendsItem(
                    username: 'ui_radens',
                    action: 'liked your posts',
                    time: 'Liker',
                    hasBlueCheckmark: true,
                    showFollowButton: true,
                      showFollowingLabel: true
                  ),

                  buildFriendsItem(
                    username: 'bambang.jpg',
                    action: 'commented: Awesome mockup 🔥',
                    time: 'Musician',
                    hasBlueCheckmark: false,
                    showFollowButton: true,
                      showFollowingLabel: true
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFriendsItem({
    required String username,
    required String action,
    required String time,
    required bool hasBlueCheckmark,
    required bool showFollowButton,
    bool showFollowingLabel = false,
  }) {
    return InkWell(
      splashColor: AppColors.grey,
      radius: 25,
      onTap: (){
        Get.toNamed(AppRoutes.profileUser);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        margin: EdgeInsets.only(bottom: 10),
      //  decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            // Profile Image with Blue Checkmark
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.all(1),
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 1,
                    ),
                  ),
                  child: CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.grey[300],
                      child: Image.asset(
                        "assets/images/Image.png",
                        fit: BoxFit.cover,
                      )),
                ),
                /*  if (hasBlueCheckmark)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 10,
                      ),
                    ),
                  ), */
              ],
            ),

            const SizedBox(width: 12),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                      ),
                      children: [
                        TextSpan(
                          text: username,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        // const TextSpan(text: ' '),
                        // TextSpan(
                        //   text: action,
                        //   style: const TextStyle(
                        //       fontWeight: FontWeight.w400, fontSize: 12),
                        // ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    time,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // Right side content
              if (showFollowButton)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Follow',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else
              const Text(
                'Following',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              )
          ],
        ),
      ),
    );
  }
}
