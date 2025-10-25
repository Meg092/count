import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'countdown_tab_logic.dart';

class CountdownTabView extends GetView<CountdownTabLogic> {
  const CountdownTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final backgroundData = controller.currentBackground.value;
      if (backgroundData == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      return Stack(
        children: [
          Positioned.fill(
            child: Image.memory(backgroundData, fit: BoxFit.cover),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            extendBody: true,
            body: PageView(
              controller: controller.pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: controller.pages,
            ),
            bottomNavigationBar: _buildBottomNavigationBar(),
          ),
        ],
      );
    });
  }

  Widget _buildBottomNavigationBar() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.1), width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.onTabTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(0.5),
          selectedFontSize: 11.sp,
          unselectedFontSize: 11.sp,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/tab/tab_home_normal.png',
                width: 26.w,
                height: 26.w,
              ),
              activeIcon: Image.asset(
                'assets/tab/tab_home_active.png',
                width: 26.w,
                height: 26.w,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/tab/tab_add_normal.png',
                width: 26.w,
                height: 26.w,
              ),
              activeIcon: Image.asset(
                'assets/tab/tab_add_active.png',
                width: 26.w,
                height: 26.w,
              ),
              label: 'Add',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/tab/tab_settings_normal.png',
                width: 26.w,
                height: 26.w,
              ),
              activeIcon: Image.asset(
                'assets/tab/tab_settings_active.png',
                width: 26.w,
                height: 26.w,
              ),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
