import 'package:get/get.dart';
import 'package:social_app/app/modules/comments/controllers/comments_controller.dart';
import 'package:social_app/app/modules/friends/controllers/friends_controller.dart';
import 'package:social_app/app/modules/posts/controllers/post_controller.dart';
import 'package:social_app/app/modules/profile/controllers/profile_controller.dart';
import 'package:social_app/app/modules/signup/controllers/signup_controller.dart';
import 'package:social_app/bcodez/bottom_nav/controller.dart';
import '../app/modules/home/controllers/home_controller.dart';

import '../app/modules/login/controllers/login_controller.dart';
import '../app/modules/notification/controllers/notification_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    //  Get.lazyPut<SplashController>(()=> SplashController());
    Get.lazyPut<BottomNavController>(() => BottomNavController());

    // Registered once, recreated if deleted and accessed again
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<PostController>(() => PostController(), fenix: true);
    Get.lazyPut<FriendsController>(() => FriendsController(), fenix: true);
    Get.lazyPut<NotificationController>(() => NotificationController(),
        fenix: true);
    Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
    Get.lazyPut<SignupController>(() => SignupController(), fenix: true);
    Get.lazyPut<CommentsController>(() => CommentsController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
  }
}
