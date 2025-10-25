import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import '../../db_countdown/data.dart';
import '../../db_countdown/db_countdown_entity.dart';
import '../../utils/background_helper.dart';

class CountdownSetBackgroundLogic extends GetxController {
  final db = Get.find<DB>();

  final selectedBgId = 0.obs;
  final isSubmitting = false.obs;
  final presetBackgrounds = <BackgroundInfo>[].obs;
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
    _loadData();
  }

  Future<void> _loadData() async {
    await _loadBackgrounds();
    await _loadCurrentBackground();
  }

  Future<void> _loadBackgrounds() async {
    try {
      isLoadingBackgrounds.value = true;
      final backgrounds = await db.getBackgrounds();
      presetBackgrounds.value = backgrounds;

      for (final bg in backgrounds) {
        final data = await db.getBackgroundDataById(bg.id);
        if (data != null) {
          backgroundDataCache[bg.id] = data;
        }
      }

      print('Loaded ${presetBackgrounds.length} backgrounds');
    } catch (e) {
      print('Error loading backgrounds: $e');
      Fluttertoast.showToast(
        msg: 'Failed to load backgrounds',
        toastLength: Toast.LENGTH_SHORT,
      );
    } finally {
      isLoadingBackgrounds.value = false;
    }
  }

  Future<void> _loadCurrentBackground() async {
    final currentBgId = await db.getCurrentBackgroundId();
    if (currentBgId != null) {
      selectedBgId.value = currentBgId;
    }
  }

  void onBgSelected(int id) {
    selectedBgId.value = id;
  }

  Future<void> onSelectCustomBackground() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        final bytes = await image.readAsBytes();

        final newBackground = Background(
          backgroundData: bytes,
          createdAt: DateTime.now().toIso8601String(),
        );
        final newBackgroundId = await db.insertBackground(newBackground);

        if (newBackgroundId != null) {
          backgroundDataCache[newBackgroundId] = bytes;
          await _loadBackgrounds();

          selectedBgId.value = newBackgroundId;

          Fluttertoast.showToast(
            msg: 'Custom background added',
            toastLength: Toast.LENGTH_SHORT,
          );
        } else {
          Fluttertoast.showToast(
            msg: 'Failed to save custom background',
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

  Future<void> onSubmit() async {
    if (isSubmitting.value) return;

    isSubmitting.value = true;

    try {
      if (selectedBgId.value < 1) {
        Fluttertoast.showToast(
          msg: 'Please select a background',
          toastLength: Toast.LENGTH_SHORT,
        );
        isSubmitting.value = false;
        return;
      }

      final success = await db.updateCurrentBackground(selectedBgId.value);

      if (success) {
        Fluttertoast.showToast(
          msg: 'Background updated',
          toastLength: Toast.LENGTH_SHORT,
        );
        Get.back(result: true);
      } else {
        Fluttertoast.showToast(
          msg: 'Failed to update, please retry',
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to update: $e',
        toastLength: Toast.LENGTH_SHORT,
      );
    } finally {
      isSubmitting.value = false;
    }
  }
}
