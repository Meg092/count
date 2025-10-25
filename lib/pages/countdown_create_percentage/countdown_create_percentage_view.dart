import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'countdown_create_percentage_logic.dart';
import '../../component/text_field.dart';

class CountdownCreatePercentageView
    extends GetView<CountdownCreatePercentageLogic> {
  const CountdownCreatePercentageView({super.key});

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
                Expanded(child: _buildForm()),
                _buildCreateButton(),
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
                  'Percentage Event',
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

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Color(0xFF1A1A1A).withOpacity(0.9),
          borderRadius: BorderRadius.circular(16.w),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleInput(),
            SizedBox(height: 24.h),
            _buildStartTimePicker(),
            SizedBox(height: 24.h),
            _buildEndTimePicker(),
            SizedBox(height: 24.h),
            _buildUnitSelector(),
            SizedBox(height: 24.h),
            _buildBackgroundSelector(),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Event Title',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 12.h),
        Obx(
          () => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.w),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MyTextField(
              value: controller.title.value,
              onChange: controller.onTitleChanged,
              hintText: 'Enter title',
              textStyle: TextStyle(
                fontSize: 15.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStartTimePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Start Time',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: () => controller.onSelectStartTime(),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.w),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() {
                  final startTime = controller.startTime.value;
                  final selectedUnit = controller.selectedUnit.value;
                  String displayText = 'Select time';
                  if (startTime != null) {
                    if (selectedUnit == 0) {
                      displayText =
                          '${startTime.year}/${startTime.month.toString().padLeft(2, '0')}/${startTime.day.toString().padLeft(2, '0')}';
                    } else {
                      displayText =
                          '${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}';
                    }
                  }
                  return Text(
                    displayText,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: startTime != null ? Colors.black : Colors.grey,
                    ),
                  );
                }),
                Image.asset(
                  'assets/icon_arrow_right_white.png',
                  width: 20.w,
                  height: 20.w,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEndTimePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select End Time',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: () => controller.onSelectEndTime(),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.w),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() {
                  final endTime = controller.endTime.value;
                  final selectedUnit = controller.selectedUnit.value;
                  String displayText = 'Select time';
                  if (endTime != null) {
                    if (selectedUnit == 0) {
                      displayText =
                          '${endTime.year}/${endTime.month.toString().padLeft(2, '0')}/${endTime.day.toString().padLeft(2, '0')}';
                    } else {
                      displayText =
                          '${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';
                    }
                  }
                  return Text(
                    displayText,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: endTime != null ? Colors.black : Colors.grey,
                    ),
                  );
                }),
                Image.asset(
                  'assets/icon_arrow_right_white.png',
                  width: 20.w,
                  height: 20.w,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUnitSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Display Unit',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 12.h),
        Obx(
          () => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.w),
            ),
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                Expanded(child: _buildUnitOption('Y/M/D', 0)),
                Expanded(child: _buildUnitOption('D/H/M/S', 1)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUnitOption(String text, int index) {
    final isSelected = controller.selectedUnit.value == index;
    return GestureDetector(
      onTap: () => controller.onUnitChanged(index),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(8.w),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Custom Background',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 12.h),
        Obx(() {
          final backgroundList = controller.backgroundList;
          final isLoading = controller.isLoadingBackgrounds.value;

          if (isLoading) {
            return SizedBox(
              height: 100.h,
              child: Center(child: CircularProgressIndicator()),
            );
          }

          return SizedBox(
            height: 146.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: backgroundList.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Container(
                    width: 100.w,
                    height: 146.h,
                    margin: EdgeInsets.only(right: 12.w),
                    child: _buildAddCustomBg(),
                  );
                }
                return Container(
                  width: 100.w,
                  height: 146.h,
                  margin: EdgeInsets.only(right: 12.w),
                  child: _buildBgOption(index),
                );
              },
            ),
          );
        }),
      ],
    );
  }

  Widget _buildAddCustomBg() {
    return GestureDetector(
      onTap: () => controller.onSelectCustomBackground(),
      child: Container(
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
      final backgroundList = controller.backgroundList;

      if (backgroundList.isEmpty || index > backgroundList.length) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12.w),
          ),
          child: const Center(child: CircularProgressIndicator()),
        );
      }

      final background = backgroundList[index - 1];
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

  Widget _buildCreateButton() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Obx(() {
          final isCreating = controller.isCreating.value;
          return GestureDetector(
            onTap: isCreating ? null : () => controller.onCreateEvent(),
            child: Container(
              width: double.infinity,
              height: 50.h,
              decoration: BoxDecoration(
                color:
                    isCreating
                        ? Color(0xFF00A8E8).withOpacity(0.5)
                        : Color(0xFF00A8E8),
                borderRadius: BorderRadius.circular(12.w),
              ),
              child: Center(
                child: Text(
                  isCreating ? 'Creating...' : 'Create Event',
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
