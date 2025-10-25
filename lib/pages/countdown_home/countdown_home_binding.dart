import 'package:get/get.dart';
import 'countdown_home_logic.dart';

class CountdownHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownHomeLogic());
  }
}
