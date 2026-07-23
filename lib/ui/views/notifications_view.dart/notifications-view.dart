
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/utils.dart';
import 'notification_controller.dart';
import 'widgets/notification_card.dart';


class NotificationsView extends StatelessWidget {
  final NotificationsController controller = Get.put(NotificationsController());

  NotificationsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),

      body: Column(
        children: [

          _buildDynamicTitle(),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(
                    child:
                        CircularProgressIndicator(color: AppColors.maincolor));
              }
              if (controller.hasError.value) {
                return _buildErrorState();
              }
              return _buildSuccessBody();
            }),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: screenWidth(20),

      leadingWidth: 120,
      leading: Obx(() {
        if (controller.notifications.isEmpty ||
            controller.isActionInProgress.value) return SizedBox.shrink();
        return Row(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(start: screenWidth(30)),
              child: IconButton(
                icon: Icon(Icons.mark_chat_read_outlined,
                    color: AppColors.maincolor),
                onPressed: controller.markAllAsRead,
              ),
            ),
            IconButton(
              icon:
                  Icon(Icons.delete_sweep_outlined, color: AppColors.redColor),
              onPressed: controller.deleteAll,
            ),
          ],
        );
      }),

      actions: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth(40)),
          child: IconButton(
            icon: Image.asset('assets/images/pngs/back_icon.png',
                width: screenWidth(18)),
            onPressed: Get.back,
          ),
        ),
      ],
    );
  }

  Widget _buildDynamicTitle() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenWidth(90)),
      child: Obx(() => Text(
            controller.notifications.isEmpty ? 'لا يوجد إشعارات' : 'الإشعارات',
            style: TextStyle(
                color: AppColors.blackColor,
                fontWeight: FontWeight.bold,
                fontSize: screenWidth(16)),
          )),
    );
  }

  Widget _buildSuccessBody() {
    return Obx(() {
      if (controller.notifications.isEmpty) {
        return _buildEmptyState();
      }
      return RefreshIndicator(
        onRefresh: controller.fetchNotifications,
        color: AppColors.maincolor,
        child: ListView.separated(
          padding: EdgeInsets.fromLTRB(
              screenWidth(20), 0, screenWidth(20), screenWidth(20)),
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) =>
              NotificationCard(notification: controller.notifications[index]),
          separatorBuilder: (context, index) =>
              SizedBox(height: screenWidth(20)),
        ),
      );
    });
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: screenWidth(25)),
        child: Column(

          children: [
            Text(
              "لا يوجد لديك إشعارات في هذه اللحظة،\nشكراً لك",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.grey, fontSize: screenWidth(24), height: 1.5),
            ),
            SizedBox(height: screenWidth(3.5)),
            Image.asset('assets/images/pngs/notification_empty.png',
                width: screenWidth(1.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth(25)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off,
                color: AppColors.greyColor.withOpacity(0.5),
                size: screenWidth(3)),
            SizedBox(height: screenWidth(15)),
            Text("حدث خطأ ما",
                style: TextStyle(
                    fontSize: screenWidth(18), fontWeight: FontWeight.bold)),
            SizedBox(height: screenWidth(40)),
            Text(
              "لم نتمكن من جلب البيانات، يرجى التحقق من اتصالك بالإنترنت.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: screenWidth(24)),
            ),
            SizedBox(height: screenWidth(12)),
            SizedBox(
              width: screenWidth(2.5),
              height: screenWidth(9),
              child: customButton(
                text: 'إعادة المحاولة',
                onTap: controller.fetchNotifications,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
