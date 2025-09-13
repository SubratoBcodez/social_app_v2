import 'package:get/get.dart';
import 'package:social_app/app/modules/friends/views/friends_view.dart';
import 'package:social_app/app/modules/notification/views/notification_view.dart';
import 'package:social_app/app/modules/on_bording/views/board_view.dart';
import 'package:social_app/app/modules/posts/views/post_view.dart';
import 'package:social_app/app/modules/profile/views/profile_updates.dart';
import 'package:social_app/app/modules/profile/views/profile_view.dart';
import 'package:social_app/app/modules/profile/views/profile_view_user.dart';
import 'package:social_app/app/modules/signup/views/signup_view.dart';
import 'package:social_app/app/modules/splash/views/splash_view.dart';
import 'package:social_app/bcodez/bottom_nav/bottom_nav_view.dart';
import '../modules/comments/views/comments_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/login/views/login_view.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.onBoard;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
    ),
    GetPage(
      name: AppRoutes.onBoard,
      page: () => const OnBoardingView(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRoutes.bottomNav,
      page: () => const BottomNavView(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
    ),
    GetPage(
      name: AppRoutes.comments,
      page: () => const CommentsViews(),
    ),
    GetPage(
      name: AppRoutes.notification,
      page: () => const NotificationViews(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
    ),
    GetPage(
      name: AppRoutes.profileUser,
      page: () => const ProfileViewUser(),
    ),
    GetPage(
      name: AppRoutes.profileUpdate,
      page: () => const ProfileUpdates(),
    ),
    GetPage(
      name: AppRoutes.postDetails,
      page: () => const PostView(),
    ),
    GetPage(
      name: AppRoutes.friends,
      page: () => const FriendsViews(),
    ),
  ];
}
