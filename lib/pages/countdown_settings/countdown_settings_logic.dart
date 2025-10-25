import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../db_countdown/data.dart';
import '../countdown_tab/countdown_tab_logic.dart';

class CountdownSettingsLogic extends GetxController {
  final db = Get.find<DB>();

  Future<void> onClearAllEvents() async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Confirm Clear'),
        content: const Text(
          'Are you sure you want to delete all events? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        final success = await db.clearAllEvents();
        if (success) {
          Fluttertoast.showToast(
            msg: 'All events cleared',
            toastLength: Toast.LENGTH_SHORT,
          );
        } else {
          Fluttertoast.showToast(
            msg: 'Operation failed, please retry',
            toastLength: Toast.LENGTH_SHORT,
          );
        }
      } catch (e) {
        Fluttertoast.showToast(
          msg: 'Operation failed: $e',
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    }
  }

  void onSetBackground() async {
    final result = await Get.toNamed('/countdown_set_background');
    if (result == true) {
      final tabLogic = Get.find<CountdownTabLogic>();
      await tabLogic.refreshBackground();
    }
  }
}
