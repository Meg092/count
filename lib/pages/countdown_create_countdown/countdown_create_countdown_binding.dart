import 'package:get/get.dart';
import 'countdown_create_countdown_logic.dart';

class CountdownCreateCountdownBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownCreateCountdownLogic());
  }
}
