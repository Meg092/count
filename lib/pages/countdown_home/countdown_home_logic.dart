import 'dart:async';
import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../db_countdown/data.dart';
import '../../db_countdown/db_countdown_entity.dart';
import '../../utils/countdown_utils.dart';

class CountdownHomeLogic extends GetxController {
  final db = Get.find<DB>();

  final events = <CountdownEvent>[].obs;
  final backgroundCache = <int, Uint8List>{}.obs;
  final isLoading = true.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    loadEvents();
    _startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      events.refresh();
    });
  }

  Future<void> loadEvents() async {
    try {
      isLoading.value = true;
      final loadedEvents = await db.getEvents();
      events.value = loadedEvents;

      for (final event in loadedEvents) {
        if (!backgroundCache.containsKey(event.backgroundId)) {
          final bgData = await db.getBackgroundDataById(event.backgroundId);
          if (bgData != null) {
            backgroundCache[event.backgroundId] = bgData;
          }
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to load data, please retry',
        toastLength: Toast.LENGTH_SHORT,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> onRefresh() async {
    await loadEvents();
  }

  Future<void> onDeleteEvent(int id) async {
    try {
      final success = await db.deleteEvent(id);
      if (success) {
        Fluttertoast.showToast(
          msg: 'Deleted successfully',
          toastLength: Toast.LENGTH_SHORT,
        );
        await loadEvents();
      } else {
        Fluttertoast.showToast(
          msg: 'Failed to delete, please retry',
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to delete: $e',
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  void onEventTap(CountdownEvent event) {
    Get.toNamed('/countdown_detail', arguments: {'eventId': event.id});
  }

  String getDisplayText(CountdownEvent event) {
    if (event.type == 'countdown') {
      final eventTime = CountdownUtils.parseDateTime(event.eventTime!);
      if (eventTime == null) return 'Data error';
      return CountdownUtils.calculateCountdownByUnit(
        eventTime,
        event.displayUnit,
      );
    } else {
      final startTime = CountdownUtils.parseDateTime(event.startTime!);
      final endTime = CountdownUtils.parseDateTime(event.endTime!);
      if (startTime == null || endTime == null) return 'Data error';
      final percentage = CountdownUtils.calculatePercentage(startTime, endTime);
      return CountdownUtils.formatPercentage(percentage);
    }
  }

  String getDateRangeText(CountdownEvent event) {
    if (event.type == 'countdown') {
      final eventTime = CountdownUtils.parseDateTime(event.eventTime!);
      if (eventTime == null) return '';
      return CountdownUtils.formatDate(eventTime);
    } else {
      final startTime = CountdownUtils.parseDateTime(event.startTime!);
      final endTime = CountdownUtils.parseDateTime(event.endTime!);
      if (startTime == null || endTime == null) return '';
      return '${CountdownUtils.formatDate(startTime)} - ${CountdownUtils.formatDate(endTime)}';
    }
  }

  Uint8List? getEventBackground(CountdownEvent event) {
    return backgroundCache[event.backgroundId];
  }

  double getEventProgress(CountdownEvent event) {
    if (event.type == 'countdown') {
      final createdAt = CountdownUtils.parseDateTime(event.createdAt);
      final eventTime = CountdownUtils.parseDateTime(event.eventTime!);

      if (createdAt == null || eventTime == null) return 0.0;

      final now = DateTime.now();

      if (now.isBefore(createdAt)) return 0.0;

      if (now.isAfter(eventTime)) return 1.0;

      final totalDuration = eventTime.difference(createdAt).inMilliseconds;
      final elapsedDuration = now.difference(createdAt).inMilliseconds;

      if (totalDuration == 0) return 1.0;

      final progress = elapsedDuration / totalDuration;
      return progress.clamp(0.0, 1.0);
    } else {
      final startTime = CountdownUtils.parseDateTime(event.startTime!);
      final endTime = CountdownUtils.parseDateTime(event.endTime!);

      if (startTime == null || endTime == null) return 0.0;

      final percentage = CountdownUtils.calculatePercentage(startTime, endTime);
      return (percentage / 100.0).clamp(0.0, 1.0);
    }
  }
}
