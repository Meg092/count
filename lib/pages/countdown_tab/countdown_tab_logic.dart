import 'dart:typed_data';
import 'package:count_down/db_countdown/data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/background_helper.dart';
import '../countdown_home/countdown_home_view.dart';
import '../countdown_home/countdown_home_logic.dart';
import '../countdown_add/countdown_add_view.dart';
import '../countdown_settings/countdown_settings_view.dart';

class CountdownTabLogic extends GetxController {
  final db = Get.find<DB>();
  final currentIndex = 0.obs;
  late PageController pageController;
  final Rx<Uint8List?> currentBackground = Rx<Uint8List?>(null);

  final List<Widget> pages = [
    const CountdownHomeView(),
    const CountdownAddView(),
    const CountdownSettingsView(),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: 0);
    _loadBackground();
  }

  Future<void> _loadBackground() async {
    final backgroundData = await db.getCurrentBackgroundData();
    if (backgroundData != null) {
      currentBackground.value = backgroundData;
    } else {
      currentBackground.value = await BackgroundHelper.getDefaultBackground();
    }
  }

  Future<void> refreshBackground() async {
    await _loadBackground();
  }

  void onTabTap(int index) {
    currentIndex.value = index;
    pageController.jumpToPage(index);

    if (index == 0) {
      try {
        final homeLogic = Get.find<CountdownHomeLogic>();
        homeLogic.loadEvents();
      } catch (e) {}
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
