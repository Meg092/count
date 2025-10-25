import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'countdown_detail_logic.dart';

class CountdownDetailView extends GetView<CountdownDetailLogic> {
  const CountdownDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final event = controller.event.value;

        if (event == null) {
          return FutureBuilder<Uint8List>(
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
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              );
            },
          );
        }

        return Obx(() {
          final bgData = controller.backgroundData.value;
          return Container(
            decoration: BoxDecoration(
              image:
                  bgData != null
                      ? DecorationImage(
                        image: MemoryImage(bgData),
                        fit: BoxFit.cover,
                      )
                      : null,
              color: bgData == null ? Colors.black : null,
            ),
            child: Stack(children: [_buildContent(), _buildBackButton()]),
          );
        });
      }),
    );
  }

  Widget _buildContent() {
    return Obx(() {
      final event = controller.event.value;
      if (event == null) {
        return const Center(
          child: CircularProgressIndicator(color: Colors.white),
        );
      }

      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                event.title,
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 15,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 20.h),
              Obx(
                () => Text(
                  controller.displayText.value,
                  style: TextStyle(
                    fontSize: 52.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 15,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildBackButton() {
    return SafeArea(
      child: Positioned(
        top: 8.h,
        left: 16.w,
        child: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.chevron_left, color: Colors.white, size: 28.w),
          ),
        ),
      ),
    );
  }
}
