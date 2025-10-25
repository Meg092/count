import 'package:get/get.dart';

import 'countdown_timer_logic.dart';

class CountdownTimerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      CountdownTimerLogic(),
      permanent: true,
    );
  }
}
