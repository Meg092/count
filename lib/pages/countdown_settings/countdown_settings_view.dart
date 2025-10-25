import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'countdown_settings_logic.dart';

class CountdownSettingsView extends GetView<CountdownSettingsLogic> {
  const CountdownSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            SizedBox(height: 20.h),
            _buildSettingsList(),
            const Spacer(),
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
        'Settings',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSettingsList() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          _buildSettingItem(
            'Clear All Events',
            () => controller.onClearAllEvents(),
          ),
          SizedBox(height: 16.h),
          _buildSettingItem(
            'Set Background',
            () => controller.onSetBackground(),
          ),
          SizedBox(height: 16.h),
          _buildSettingItem('App Version', () => {}, version: 'v1.00'),
        ],
      ),
    );
  }

  Widget _buildSettingItem(
    String title,
    VoidCallback onTap, {
    String version = '',
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: Color(0xFF000000).withOpacity(0.4),
          borderRadius: BorderRadius.circular(16.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            version.isNotEmpty
                ? Text(
                  version,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                )
                : Icon(Icons.chevron_right, color: Colors.white, size: 20.w),
          ],
        ),
      ),
    );
  }
}
