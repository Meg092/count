import 'package:get/get.dart';
import 'countdown_create_percentage_logic.dart';

class CountdownCreatePercentageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownCreatePercentageLogic());
  }
}
