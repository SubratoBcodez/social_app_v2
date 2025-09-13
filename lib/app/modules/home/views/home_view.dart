import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/routes/app_routes.dart';
import 'package:social_app/app/widgets/home_widgets.dart';

import '../../../themes/app_colors.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const Text(
          'Media X',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(

            icon: Image.asset("assets/icons/icons8-search-100.png",
                color: AppColors.primary, height: 28),
            onPressed: () {},
          ),
          IconButton(
            padding: EdgeInsets.only(left: 5,right: 20),
            icon: Badge(
              isLabelVisible: controller.notificationCount.value > 0,
              label: Text("${controller.notificationCount.value}"),
              child: Image.asset("assets/icons/icons8-notification-100.png",
                  color: AppColors.primary, height: 28),
            ),
            onPressed: () {

              Get.toNamed(AppRoutes.notification);
              controller.notificationCount.value = 0;
            },
          ),

        ],
      ),
      body: Container(
        //  padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20))),
        child: ListView(
          shrinkWrap: true,
          children: [
            Container(
              height: 120,
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(vertical: 10),
              //  margin: const EdgeInsets.only(bottom: 10),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  HomeWidgets().buildStoryItem("You", "", true),
                  HomeWidgets()
                      .buildStoryItem("uzoma_10", "assets/user1.jpg", true),
                  HomeWidgets()
                      .buildStoryItem("_.buchi._", "assets/user2.jpg", true),
                  HomeWidgets()
                      .buildStoryItem("__chihoko", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildStoryItem("__chihoko", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildStoryItem("__chihoko", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildStoryItem("__chihoko", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildStoryItem("_.gand", "assets/user4.jpg", false),
                ],
              ),
            ),
            Obx(
              () => Container(
                color: AppColors.white,
                margin: EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.log("true");
                          if (controller.home.value) {
                            //   controller.forYou.value = false;
                          } else {
                            controller.home.value = true;
                          }
                        },
                        //  splashColor: Colors.transparent,
                        child: Column(
                          children: [
                            Text(
                              "Foryou",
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
                                  color: controller.home.value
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
                          if (controller.home.value) {
                            controller.home.value = false;
                          } else {
                            //  controller.home.value = true;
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
                                  color: controller.home.value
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
            ),
            Obx(()=>Visibility(
                visible: controller.home.value,
                child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    itemBuilder: (_, index) {
                      return HomeWidgets().buildPost();
                    }),
              ),
            ),
          /*  Container(
              height: 30,

              //  margin: const EdgeInsets.only(bottom: 10),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  HomeWidgets().buildCategoryItem("🎵 Music", "", true),
                  HomeWidgets()
                      .buildCategoryItem("🎮 Games", "assets/user1.jpg", true),
                  HomeWidgets()
                      .buildCategoryItem("👕 Fashion", "assets/user2.jpg", true),
                  HomeWidgets()
                      .buildCategoryItem("⚽ Football", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildCategoryItem("__chihoko", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildCategoryItem("__chihoko", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildCategoryItem("__chihoko", "assets/user3.jpg", true),
                  HomeWidgets()
                      .buildCategoryItem("_.gand", "assets/user4.jpg", false),
                ],
              ),
            ), */
            Obx(()=>Visibility(
                visible: !controller.home.value,
                child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 1,
                    itemBuilder: (_, index) {
                      return HomeWidgets().buildPost();
                    }),
              ),
            ),
            // HomeWidgets().buildPost(),
            // HomeWidgets().buildPost(),
            // HomeWidgets().buildPost(),
          ],
        ),
      ),
    );
  }
}
