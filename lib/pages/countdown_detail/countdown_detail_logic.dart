import 'dart:async';
import 'dart:typed_data';
import 'package:get/get.dart';
import '../../db_countdown/data.dart';
import '../../db_countdown/db_countdown_entity.dart';
import '../../utils/countdown_utils.dart';
import '../../utils/background_helper.dart';

class CountdownDetailLogic extends GetxController {
  final db = Get.find<DB>();

  final event = Rx<CountdownEvent?>(null);
  final backgroundData = Rx<Uint8List?>(null);
  final displayText = ''.obs;
  Timer? _timer;

  Future<Uint8List> getCurrentBackground() async {
    final backgroundData = await db.getCurrentBackgroundData();
    if (backgroundData != null) {
      return backgroundData;
    }
    return await BackgroundHelper.getDefaultBackground();
  }

  @override
  void onInit() {
    super.onInit();
    _loadEvent();
    _startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  Future<void> _loadEvent() async {
    final args = Get.arguments as Map<String, dynamic>?;
    if (args == null || args['eventId'] == null) {
      Get.back();
      return;
    }

    final eventId = args['eventId'] as int;
    final loadedEvent = await db.getEventById(eventId);

    if (loadedEvent != null) {
      event.value = loadedEvent;
      final bgData = await db.getBackgroundDataById(loadedEvent.backgroundId);
      backgroundData.value = bgData;
      _updateDisplayText();
    } else {
      Get.back();
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateDisplayText();
    });
  }

  void _updateDisplayText() {
    final currentEvent = event.value;
    if (currentEvent == null) return;

    if (currentEvent.type == 'countdown') {
      final eventTime = CountdownUtils.parseDateTime(currentEvent.eventTime!);
      if (eventTime != null) {
        displayText.value = CountdownUtils.calculateCountdownByUnit(
          eventTime,
          currentEvent.displayUnit,
        );
      }
    } else {
      final startTime = CountdownUtils.parseDateTime(currentEvent.startTime!);
      final endTime = CountdownUtils.parseDateTime(currentEvent.endTime!);
      if (startTime != null && endTime != null) {
        final percentage = CountdownUtils.calculatePercentage(
          startTime,
          endTime,
        );
        displayText.value = CountdownUtils.formatPercentage(percentage);
      }
    }
  }

  String getDateRangeText() {
    final currentEvent = event.value;
    if (currentEvent == null) return '';

    if (currentEvent.type == 'countdown') {
      final eventTime = CountdownUtils.parseDateTime(currentEvent.eventTime!);
      if (eventTime == null) return '';
      return CountdownUtils.formatDateTime(eventTime);
    } else {
      final startTime = CountdownUtils.parseDateTime(currentEvent.startTime!);
      final endTime = CountdownUtils.parseDateTime(currentEvent.endTime!);
      if (startTime == null || endTime == null) return '';
      return '${CountdownUtils.formatDateTime(startTime)}\nto\n${CountdownUtils.formatDateTime(endTime)}';
    }
  }
}
