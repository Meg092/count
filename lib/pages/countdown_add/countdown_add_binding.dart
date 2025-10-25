import 'package:get/get.dart';
import 'countdown_add_logic.dart';

class CountdownAddBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownAddLogic());
  }
}
