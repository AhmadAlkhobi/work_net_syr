
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/colors.dart';
import '../../../shared/custom_widgets/custom_container_button.dart';
import '../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../shared/utils.dart';
import 'change_password_controller.dart';

class ChangePasswordView extends StatelessWidget {
  ChangePasswordView({Key? key}) : super(key: key);

  final ChangePasswordController controller =
      Get.put(ChangePasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whitecolor,
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: screenWidth(1.25),
                      top: screenWidth(30),
                      bottom: screenWidth(25),
                    ),
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Image.asset('assets/images/pngs/back_icon.png'),
                    ),
                  ),

                  Center(
                    child: Text(
                      'تغيير كلمة المرور',
                      style: TextStyle(
                          color: AppColors.blackColor,
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth(15)),
                    ),
                  ),
                  SizedBox(height: screenWidth(10)),

                  Text('كلمة المرور القديمة',
                      style: TextStyle(fontSize: screenWidth(18))),
                  Obx(() => Padding(
                        padding: EdgeInsetsDirectional.only(
                            top: screenWidth(60), bottom: screenWidth(60)),
                        child: CustomTextFormField(
                          controller: controller.oldPasswordController,
                          obscureText: controller.isOldPasswordObscured.value,
                          showVisibilityIcon: true,
                          toggleVisibility:
                              controller.toggleOldPasswordVisibility,
                          validator: (value) =>
                              value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                        ),
                      )),

                  Text('كلمة المرور الجديدة',
                      style: TextStyle(fontSize: screenWidth(18))),
                  Obx(() => Padding(
                        padding: EdgeInsetsDirectional.only(
                            top: screenWidth(60), bottom: screenWidth(60)),
                        child: CustomTextFormField(
                          controller: controller.newPasswordController,
                          obscureText: controller.isNewPasswordObscured.value,
                          showVisibilityIcon: true,
                          toggleVisibility:
                              controller.toggleNewPasswordVisibility,
                          validator: (value) => value!.length < 8
                              ? 'يجب أن تكون كلمة المرور 8 محارف على الأقل'
                              : null,
                        ),
                      )),

                  Text('تأكيد كلمة المرور',
                      style: TextStyle(fontSize: screenWidth(18))),
                  Obx(() => Padding(
                        padding: EdgeInsetsDirectional.only(
                            top: screenWidth(60), bottom: screenWidth(20)),
                        child: CustomTextFormField(
                          controller:
                              controller.newPasswordConfirmationController,
                          obscureText: controller
                              .isNewPasswordConfirmationObscured.value,
                          showVisibilityIcon: true,
                          toggleVisibility: controller
                              .toggleNewPasswordConfirmationVisibility,
                          validator: (value) {
                            if (value!.isEmpty) return 'هذا الحقل مطلوب';
                            if (value != controller.newPasswordController.text)
                              return 'كلمتا المرور غير متطابقتين';
                            return null;
                          },
                        ),
                      )),

                  SizedBox(height: screenWidth(10)),

                  Center(
                    child: Obx(
                      () => controller.isLoading.value
                          ? CircularProgressIndicator(
                              color: AppColors.maincolor)
                          : Column(
                              children: [
                                InkWell(

                                  onTap: controller.changePassword,
                                  child: customButton(text: 'تأكيد'),
                                ),
                                SizedBox(height: screenWidth(30)),
                                InkWell(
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
                  ),
                  SizedBox(height: screenWidth(15)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
