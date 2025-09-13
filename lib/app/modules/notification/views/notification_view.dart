import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/themes/app_colors.dart';

import '../controllers/notification_controller.dart';

class NotificationViews extends GetView<NotificationController> {
  const NotificationViews({super.key});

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
          'Notification',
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
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // Recent Section
                  const Padding(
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
                  ),

                  // Notification Items
                  _buildNotificationItem(
                    username: 'aditya_prasodjo',
                    action: 'commented: Supercool work 🔥',
                    time: '4hr',
                    hasBlueCheckmark: true,
                    showFollowButton: false,
                  ),

                  _buildNotificationItem(
                    username: 'ahsannn_',
                    action: 'started following you',
                    time: '1m',
                    hasBlueCheckmark: false,
                    showFollowButton: true,
                  ),

                  _buildNotificationItem(
                    username: 'ernilasan360',
                    action: 'liked your posts',
                    time: '10m',
                    hasBlueCheckmark: true,
                    showFollowButton: false,
                  ),

                  _buildNotificationItem(
                    username: 'dedenih',
                    action: 'mentioned you in a post: List nih bro wkwk',
                    time: '1 hour ago',
                    hasBlueCheckmark: false,
                    showFollowButton: false,
                  ),

                  // Last 7 Days Section
                  const Padding(
                    padding: EdgeInsets.only(top: 24, bottom: 16),
                    child: Text(
                      'LAST 7 DAYS',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  _buildNotificationItem(
                    username: 'honey_199',
                    action: 'send you a message',
                    time: 'Oct 31',
                    hasBlueCheckmark: true,
                    showFollowButton: false,
                  ),

                  _buildNotificationItem(
                    username: 'ulbyannisa',
                    action: 'started following you',
                    time: 'Oct 31',
                    hasBlueCheckmark: false,
                    showFollowButton: false,
                    showFollowingLabel: true,
                  ),

                  _buildNotificationItem(
                    username: 'ui_radens',
                    action: 'liked your posts',
                    time: 'Oct 30',
                    hasBlueCheckmark: true,
                    showFollowButton: false,
                  ),

                  _buildNotificationItem(
                    username: 'bambang.jpg',
                    action: 'commented: Awesome mockup 🔥',
                    time: 'Oct 31',
                    hasBlueCheckmark: false,
                    showFollowButton: false,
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

  Widget _buildNotificationItem({
    required String username,
    required String action,
    required String time,
    required bool hasBlueCheckmark,
    required bool showFollowButton,
    bool showFollowingLabel = false,
  }) {
    return Container(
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
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: action,
                        style: const TextStyle(
                            fontWeight: FontWeight.w400, fontSize: 12),
                      ),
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
          /*  if (showFollowButton)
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
          else if (showFollowingLabel)
            const Text(
              'Following',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            )
          else
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.image,
                color: Colors.grey,
                size: 20,
              ),
            ), */
        ],
      ),
    );
  }
}
