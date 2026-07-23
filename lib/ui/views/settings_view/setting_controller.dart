
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/repository/notification_repository.dart';
import '../../../core/data/repository/shared_prefrence_repository.dart';
import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/utils.dart';
import '../login/login_view.dart';

class SettingsController extends GetxController {

  final NotificationRepository _notificationRepository =
      NotificationRepository();
  final SharedPrefrenceRepository _storage = SharedPrefrenceRepository();

  var isNotificationsEnabled = true.obs;
  var isDarkModeEnabled = false.obs;
  var isUpdatingNotifications =
      false.obs;

  void toggleNotificationStatus(bool value) async {
    isUpdatingNotifications.value = true;

    final result =
        await _notificationRepository.toggleNotifications(enabled: value);

    result.fold((errorMessage) {

      BotToast.showText(text: 'فشل: $errorMessage');

    }, (successMessage) {

      isNotificationsEnabled.value = value;
      BotToast.showText(text: successMessage);
    });

    isUpdatingNotifications.value = false;
  }

  void showLogoutConfirmation() {
    Get.bottomSheet(
      Container(
        height: screenWidth(1.6),
        padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
        decoration: BoxDecoration(
          color: AppColors.whitecolor,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25), topRight: Radius.circular(25)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('تسجيل الخروج',
                style: TextStyle(
                    fontSize: screenWidth(20), fontWeight: FontWeight.bold)),
            SizedBox(height: screenWidth(30)),
            Text('هل أنت متأكد أنك تريد تسجيل الخروج',
                style: TextStyle(fontSize: screenWidth(24))),
            SizedBox(height: screenWidth(20)),
            GestureDetector(
              onTap: () {
                _storage.clearAllData();

                Get.offAll(() => LoginView());
              },
              child: customButton(text: 'تأكيد'),
            ),
            SizedBox(height: screenWidth(40)),
            GestureDetector(
              onTap: () => Get.back(),
              child: customButton(
                  text: 'إلغاء',
                  color:
                      AppColors.greyColor.withOpacity(0.2),
                  colorText: AppColors.blackColor),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
