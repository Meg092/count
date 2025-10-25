import 'package:get/get.dart';
import 'countdown_set_background_logic.dart';

class CountdownSetBackgroundBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownSetBackgroundLogic());
  }
}
