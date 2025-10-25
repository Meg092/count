import 'package:get/get.dart';
import 'countdown_detail_logic.dart';

class CountdownDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownDetailLogic());
  }
}
