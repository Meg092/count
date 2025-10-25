import 'package:get/get.dart';
import 'countdown_tab_logic.dart';
import '../countdown_home/countdown_home_logic.dart';
import '../countdown_add/countdown_add_logic.dart';
import '../countdown_settings/countdown_settings_logic.dart';

class CountdownTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownTabLogic());
    Get.lazyPut(() => CountdownHomeLogic());
    Get.lazyPut(() => CountdownAddLogic());
    Get.lazyPut(() => CountdownSettingsLogic());
  }
}
