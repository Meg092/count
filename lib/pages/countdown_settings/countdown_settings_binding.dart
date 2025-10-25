import 'package:get/get.dart';
import 'countdown_settings_logic.dart';

class CountdownSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CountdownSettingsLogic());
  }
}
