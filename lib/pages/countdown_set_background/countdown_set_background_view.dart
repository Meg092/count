import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'countdown_set_background_logic.dart';

class CountdownSetBackgroundView extends GetView<CountdownSetBackgroundLogic> {
  const CountdownSetBackgroundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: FutureBuilder<Uint8List>(
        future: controller.getCurrentBackground(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: MemoryImage(snapshot.data!),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                _buildAppBar(),
                _buildContent(),
                Spacer(),
                _buildSubmitButton(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAppBar() {
    return SafeArea(
      bottom: false,
      child: Container(
        height: 44.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Icon(Icons.chevron_left, color: Colors.white, size: 28.w),
            ),
            Expanded(
              child: Center(
                child: Text(
                  'Set Background',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(width: 28.w),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Obx(() {
      if (controller.isLoadingBackgrounds.value) {
        return Container(
          height: 500.h,
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.w),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 21, 16, 16).withOpacity(0.8),
            borderRadius: BorderRadius.circular(16.w),
          ),
          child: const Center(child: CircularProgressIndicator()),
        );
      }

      return Container(
        height: 500.h,
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        padding: EdgeInsets.fromLTRB(20.w, 20.w, 20.w, 20.w),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 21, 16, 16).withOpacity(0.8),
          borderRadius: BorderRadius.circular(16.w),
        ),
        child: SingleChildScrollView(
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.w,
              childAspectRatio: 0.7,
            ),
            itemCount: controller.presetBackgrounds.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return _buildAddCustomBg();
              }
              return _buildBgOption(index);
            },
          ),
        ),
      );
    });
  }

  Widget _buildAddCustomBg() {
    return GestureDetector(
      onTap: () => controller.onSelectCustomBackground(),
      child: Container(
        width: 96.w,
        height: 138.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.w),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle, color: Color(0xFF666666), size: 32.w),
            SizedBox(height: 8.h),
            Text(
              'Custom',
              style: TextStyle(fontSize: 13.sp, color: Color(0xFF666666)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBgOption(int index) {
    return Obx(() {
      final presetBackgrounds = controller.presetBackgrounds;

      if (presetBackgrounds.isEmpty || index > presetBackgrounds.length) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12.w),
          ),
          child: const Center(child: CircularProgressIndicator()),
        );
      }

      final background = presetBackgrounds[index - 1];
      final isSelected = controller.selectedBgId.value == background.id;
      final bgData = controller.getBackgroundDataById(background.id);

      if (bgData == null) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12.w),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.grey,
            ),
          ),
        );
      }

      return GestureDetector(
        onTap: () => controller.onBgSelected(background.id),
        child: Stack(
          children: [
            Container(
              width: 96.w,
              height: 138.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.w),
                image: DecorationImage(
                  image: MemoryImage(bgData),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                bottom: 8.w,
                right: 8.w,
                child: Image.asset(
                  'assets/icon_check_selected.png',
                  width: 24.w,
                  height: 24.w,
                ),
              ),
          ],
        ),
      );
    });
  }

  Widget _buildSubmitButton() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Obx(() {
          final isSubmitting = controller.isSubmitting.value;
          return GestureDetector(
            onTap: isSubmitting ? null : () => controller.onSubmit(),
            child: Container(
              width: double.infinity,
              height: 50.h,
              decoration: BoxDecoration(
                color:
                    isSubmitting
                        ? Color(0xFF00A8E8).withOpacity(0.5)
                        : Color(0xFF00A8E8),
                borderRadius: BorderRadius.circular(12.w),
              ),
              child: Center(
                child: Text(
                  isSubmitting ? 'Submitting...' : 'Confirm',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
