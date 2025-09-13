import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/routes/app_routes.dart';
import 'package:social_app/app/themes/app_colors.dart';

class HomeWidgets {
  Widget buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 24,
        ),
        if (label.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }

  Widget buildPost() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        /*  boxShadow: [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ], */
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          GestureDetector(
            onTap: (){
              Get.toNamed(AppRoutes.profileUser);
            },
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(1),
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 1,
                    ),
                  ),
                  child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.grey[300],
                      child: Image.asset(
                        "assets/images/Image.png",
                        fit: BoxFit.cover,
                      )),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'jana_strassmann',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'Artist',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Post Image
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFFB2DFDB),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Placeholder for the actual image
                  Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFB2DFDB),
                            Color(0xFF80CBC4),
                          ],
                        ),
                      ),
                      child: Image.asset(
                        "assets/images/unsplash_9y_ublr8bFk.png",
                        fit: BoxFit.cover,
                      )),
               Positioned(
                    top: 12,
                    right: 12,
                    child: InkWell(
                      onTap: () => Get.toNamed(AppRoutes.signup),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(
                          "assets/icons/icons8-bookmark-100.png",
                          height: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'lorem ispsam some thing now em ispsam some thing  it out, load lorem ispsam some, load lorem ispsam some thing now rough try it out, load loret out, load lorem ispsam some thing noh try it out, load',
            maxLines: 3,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          // Post Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Image.asset("assets/icons/icons8-heart-100.png", height: 28),
                onPressed: () {},
              ),
              const Text(
                '187',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              // const Text(
              //   ' Like',
              //   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              // ),
              Expanded(child: const SizedBox()),
              IconButton(
                icon: Image.asset("assets/icons/bubble-chat.png", height: 26),
                onPressed: () {
                  Get.toNamed(AppRoutes.comments);
                },
              ),
              const Text(
                '24',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              // const Text(
              //   ' Comment',
              //   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              // ),
              Expanded(child: const SizedBox()),
              IconButton(
                icon: Image.asset("assets/icons/share1.png", height: 28),
                onPressed: () {},
              ),
              // const Text(
              //   'Share',
              //   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              // ),
            ],
          ),

          const SizedBox(height: 8),

          // Like Count
        /*  const Text(
            'Liked by you and 124 others',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ), */

        ],
      ),
    );
  }

  Widget buildStoryItem(String username, String imagePath, bool isAddStory) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(3),
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary,
                width: 2,
              ),
            ),
            child: isAddStory
                ? CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.grey,
                    child: Image.asset(
                      "assets/images/Image.png",
                      fit: BoxFit.cover,
                    ))
                : CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.grey[300],
                    // In a real app, you'd use NetworkImage or AssetImage
                    child:
                        const Icon(Icons.person, size: 40, color: Colors.grey),
                  ),
          ),
          const SizedBox(height: 8),
          Text(
            username,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategoryItem(String username, String imagePath, bool isAddStory) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      child: Container(
        padding: EdgeInsets.all(5),

        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: AppColors.primary,
            width: 0.5,
          ),
        ),
        child: Center(
          child: Text(
            username,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
