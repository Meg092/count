import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'countdown_add_logic.dart';

class CountdownAddView extends GetView<CountdownAddLogic> {
  const CountdownAddView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            SizedBox(height: 20.h),
            _buildEventTypeOptions(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 44.h,
      alignment: Alignment.center,
      child: Text(
        'Add',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildEventTypeOptions() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          _buildOptionCard(
            icon: 'assets/icon_countdown_event.png',
            title: 'Countdown Event',
            onTap: () => controller.onCreateCountdownEvent(),
          ),
          SizedBox(height: 12.h),
          _buildOptionCard(
            icon: 'assets/icon_percentage_event.png',
            title: 'Percentage Event',
            onTap: () => controller.onCreatePercentageEvent(),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        decoration: BoxDecoration(
          color: Color(0xFF000000).withOpacity(0.4),
          borderRadius: BorderRadius.circular(10.w),
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 38.w, height: 38.w),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            Image.asset(
              'assets/icon_arrow_right_black.png',
              width: 22.w,
              height: 22.w,
            ),
          ],
        ),
      ),
    );
  }
}
