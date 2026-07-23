
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/colors.dart';
import '../../shared/utils.dart';
import 'change_password/change_password_view.dart';
import 'setting_controller.dart';
import 'widgets/setting_navigation_row.dart';
import 'widgets/settings_toggle_row.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final SettingsController controller = Get.put(SettingsController());

    return Scaffold(
      backgroundColor: AppColors.whitecolor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth(25)),
          child: ListView(
            children: [
              Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: screenWidth(20),
                    bottom: screenWidth(25),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.only(
                            start: screenWidth(3.13), end: screenWidth(5)),
                        child: Text(
                          'الإعدادات',
                          style: TextStyle(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth(15)),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Get.back(),

                        icon: Image.asset(
                          'assets/images/pngs/back_icon.png',
                          height: screenWidth(20),
                        ),
                      ),
                    ],
                  )),

              SizedBox(height: screenWidth(8)),

              SettingsToggleRow(
                icon: Icons.notifications_outlined,
                text: 'الإشعارات',
                controllerValue: controller.isNotificationsEnabled,
                onChanged: controller.toggleNotificationStatus,
                isLoading: controller
                    .isUpdatingNotifications,
              ),

              SizedBox(height: screenWidth(25)),

              SettingsToggleRow(
                icon: Icons.dark_mode_outlined,
                text: 'الوضع المظلم',
                controllerValue: controller.isDarkModeEnabled,
                onChanged: (value) =>
                    controller.isDarkModeEnabled.value = value,
              ),

              SizedBox(height: screenWidth(25)),

              SettingsNavigationRow(
                icon: Icons.lock_outline,
                text: 'كلمة المرور',
                onTap: () => Get.to(() => ChangePasswordView()),
              ),

              SizedBox(height: screenWidth(25)),

              SettingsNavigationRow(
                icon: Icons.logout,
                text: 'تسجيل الخروج',
                onTap: () => controller.showLogoutConfirmation(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
