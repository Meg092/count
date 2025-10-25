import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import '../../db_countdown/data.dart';
import '../../db_countdown/db_countdown_entity.dart';
import '../../utils/countdown_utils.dart';
import '../../utils/background_helper.dart';

class CountdownCreatePercentageLogic extends GetxController {
  final db = Get.find<DB>();

  final title = ''.obs;
  final selectedUnit = 0.obs;
  final selectedBgId = Rx<int?>(null);
  final startTime = Rx<DateTime?>(null);
  final endTime = Rx<DateTime?>(null);
  final isCreating = false.obs;
  final backgroundList = <BackgroundInfo>[].obs;
  final backgroundDataCache = <int, Uint8List>{}.obs;
  final isLoadingBackgrounds = true.obs;

  Future<Uint8List> getCurrentBackground() async {
    final backgroundData = await db.getCurrentBackgroundData();
    if (backgroundData != null) {
      return backgroundData;
    }
    return await BackgroundHelper.getDefaultBackground();
  }

  Uint8List? getBackgroundDataById(int id) {
    return backgroundDataCache[id];
  }

  @override
  void onInit() {
    super.onInit();
    _loadBackgrounds();
  }

  Future<void> _loadBackgrounds() async {
    try {
      isLoadingBackgrounds.value = true;
      final backgrounds = await db.getBackgrounds();
      backgroundList.value = backgrounds;

      for (final bg in backgrounds) {
        final data = await db.getBackgroundDataById(bg.id);
        if (data != null) {
          backgroundDataCache[bg.id] = data;
        }
      }

      if (selectedBgId.value == null && backgrounds.isNotEmpty) {
        selectedBgId.value = backgrounds.first.id;
      }
    } catch (e) {
      print('Error loading backgrounds: $e');
    } finally {
      isLoadingBackgrounds.value = false;
    }
  }

  void onTitleChanged(String value) {
    title.value = value;
  }

  void onUnitChanged(int index) {
    selectedUnit.value = index;
  }

  void onBgSelected(int id) {
    selectedBgId.value = id;
  }

  Future<void> onSelectStartTime() async {
    final now = DateTime.now();

    if (selectedUnit.value == 0) {
      final initialDate = startTime.value ?? now;

      final selectedDate = await showDatePicker(
        context: Get.context!,
        initialDate: initialDate,
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
        builder: (context, child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: ColorScheme.light(primary: const Color(0xFF00A8E8)),
            ),
            child: child!,
          );
        },
      );

      if (selectedDate != null) {
        startTime.value = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          0,
          0,
        );
      }
    } else {
      // 天时分秒模式：只选择时间，日期使用今天
      final initialTime =
          startTime.value != null
              ? TimeOfDay.fromDateTime(startTime.value!)
              : TimeOfDay.now();

      final selectedTime = await showTimePicker(
        context: Get.context!,
        initialTime: initialTime,
        builder: (context, child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: ColorScheme.light(primary: const Color(0xFF00A8E8)),
            ),
            child: child!,
          );
        },
      );

      if (selectedTime != null) {
        startTime.value = DateTime(
          now.year,
          now.month,
          now.day,
          selectedTime.hour,
          selectedTime.minute,
        );
      }
    }
  }

  Future<void> onSelectEndTime() async {
    final now = DateTime.now();

    if (selectedUnit.value == 0) {
      final firstDate = startTime.value ?? DateTime(2000);
      var initialDate = endTime.value ?? now.add(const Duration(days: 1));

      if (initialDate.isBefore(firstDate)) {
        initialDate = firstDate;
      }

      final selectedDate = await showDatePicker(
        context: Get.context!,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: DateTime(2100),
        builder: (context, child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: ColorScheme.light(primary: const Color(0xFF00A8E8)),
            ),
            child: child!,
          );
        },
      );

      if (selectedDate != null) {
        endTime.value = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          0,
          0,
        );
      }
    } else {
      // 天时分秒模式：只选择时间，日期使用今天
      final initialTime =
          endTime.value != null
              ? TimeOfDay.fromDateTime(endTime.value!)
              : TimeOfDay.now();

      final selectedTime = await showTimePicker(
        context: Get.context!,
        initialTime: initialTime,
        builder: (context, child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: ColorScheme.light(primary: const Color(0xFF00A8E8)),
            ),
            child: child!,
          );
        },
      );

      if (selectedTime != null) {
        endTime.value = DateTime(
          now.year,
          now.month,
          now.day,
          selectedTime.hour,
          selectedTime.minute,
        );
      }
    }
  }

  Future<void> onSelectCustomBackground() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        final bytes = await image.readAsBytes();

        final background = Background(
          backgroundData: bytes,
          createdAt: DateTime.now().toIso8601String(),
        );
        final backgroundId = await db.insertBackground(background);

        if (backgroundId != null) {
          backgroundDataCache[backgroundId] = bytes;
          await _loadBackgrounds();

          selectedBgId.value = backgroundId;

          Fluttertoast.showToast(
            msg: 'Custom background added successfully',
            toastLength: Toast.LENGTH_SHORT,
          );
        } else {
          Fluttertoast.showToast(
            msg: 'Failed to save background',
            toastLength: Toast.LENGTH_SHORT,
          );
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to select image, please retry',
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  Future<void> onCreateEvent() async {
    if (isCreating.value) return;

    final titleError = CountdownUtils.validateTitle(title.value);
    if (titleError != null) {
      Fluttertoast.showToast(msg: titleError, toastLength: Toast.LENGTH_SHORT);
      return;
    }

    final timeError = CountdownUtils.validatePercentageTime(
      startTime.value,
      endTime.value,
    );
    if (timeError != null) {
      Fluttertoast.showToast(msg: timeError, toastLength: Toast.LENGTH_SHORT);
      return;
    }

    isCreating.value = true;

    try {
      if (selectedBgId.value == null) {
        Fluttertoast.showToast(
          msg: 'Please select a background',
          toastLength: Toast.LENGTH_SHORT,
        );
        isCreating.value = false;
        return;
      }

      final now = DateTime.now();
      final event = CountdownEvent(
        type: 'percentage',
        title: title.value.trim(),
        startTime: startTime.value!.toIso8601String(),
        endTime: endTime.value!.toIso8601String(),
        displayUnit: CountdownUtils.getDisplayUnitString(selectedUnit.value),
        backgroundId: selectedBgId.value!,
        createdAt: now.toIso8601String(),
        updatedAt: now.toIso8601String(),
      );

      final result = await db.insertEvent(event);

      if (result != null) {
        Fluttertoast.showToast(
          msg: 'Created successfully',
          toastLength: Toast.LENGTH_SHORT,
        );
        Get.back();
      } else {
        Fluttertoast.showToast(
          msg: 'Failed to create, please retry',
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to create: $e',
        toastLength: Toast.LENGTH_SHORT,
      );
    } finally {
      isCreating.value = false;
    }
  }
}
