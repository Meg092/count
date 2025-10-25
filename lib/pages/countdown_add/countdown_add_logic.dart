import 'package:get/get.dart';

class CountdownAddLogic extends GetxController {
  void onCreateCountdownEvent() {
    Get.toNamed('/countdown_create_countdown');
  }

  void onCreatePercentageEvent() {
    Get.toNamed('/countdown_create_percentage');
  }
}
