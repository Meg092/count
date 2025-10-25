import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'countdown_home_logic.dart';

class CountdownHomeView extends GetView<CountdownHomeLogic> {
  const CountdownHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [_buildAppBar(), Expanded(child: _buildEventList())],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 44.h,
      alignment: Alignment.center,
      child: Text(
        'All',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildEventList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: Colors.white),
        );
      }

      if (controller.events.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.event_busy, size: 64.w, color: Colors.white60),
              SizedBox(height: 16.h),
              Text(
                'No events',
                style: TextStyle(fontSize: 18.sp, color: Colors.white60),
              ),
              SizedBox(height: 8.h),
              Text(
                'Tap the button below to create',
                style: TextStyle(fontSize: 14.sp, color: Colors.white60),
              ),
            ],
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: controller.onRefresh,
        color: const Color(0xFF00A8E8),
        child: ListView.separated(
          padding: EdgeInsets.only(top: 12.h, bottom: 12.h),
          itemCount: controller.events.length,
          separatorBuilder: (context, index) => SizedBox(height: 12.h),
          itemBuilder: (context, index) {
            final event = controller.events[index];
            final isFirstCard = index == 0;
            return _buildEventCard(event, isFirstCard: isFirstCard);
          },
        ),
      );
    });
  }

  Widget _buildEventCard(event, {required bool isFirstCard}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Slidable(
        key: Key(event.id.toString()),
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          extentRatio: 0.3,
          children: [
            SizedBox(width: 8.w),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 0),
                child: SlidableAction(
                  onPressed: (context) => _showDeleteConfirmDialog(event),
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  label: 'Delete',
                  borderRadius: BorderRadius.circular(16.w),
                ),
              ),
            ),
          ],
        ),
        child: GestureDetector(
          onTap: () => controller.onEventTap(event),
          child: isFirstCard ? _buildLargeCard(event) : _buildSmallCard(event),
        ),
      ),
    );
  }

  void _showDeleteConfirmDialog(event) {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF2C2C2E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.w),
        ),
        title: Text(
          'Delete Event',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "${event.title}"?',
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.white.withOpacity(0.6),
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Get.back();
              await controller.onDeleteEvent(event.id!);
            },
            child: Text(
              'Delete',
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLargeCard(event) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: controller.getEventProgress(event),
                child: Container(color: Colors.green.withOpacity(0.6)),
              ),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 18.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.w),
            color: Colors.black.withOpacity(0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.title,
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                maxLines: 1,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.getDisplayText(event),
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    controller.getDateRangeText(event),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white.withOpacity(0.7),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSmallCard(event) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: controller.getEventProgress(event),
                child: Container(color: Colors.green.withOpacity(0.6)),
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.w),
            color: Colors.black.withOpacity(0.5),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      event.title,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      controller.getDateRangeText(event),
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.white.withOpacity(0.7),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                controller.getDisplayText(event),
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
