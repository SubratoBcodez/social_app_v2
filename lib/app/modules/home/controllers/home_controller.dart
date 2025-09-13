import 'package:get/get.dart';

class HomeController extends GetxController {
  // Reactive variable
  var counter = 0.obs;
  var notificationCount = 5.obs;
  var messageCount = 1.obs;


  var home = true.obs;
  var forYou = false.obs;

  void increment() {
    counter++;
  }
}
