
import 'package:e_commerce/ui/views/create_new_password/create_new_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';

class CreateNewPasswordView extends StatelessWidget {
  final controller = Get.put(CreateNewPasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
            children: [
              Padding(
                padding: EdgeInsets.only(
                    top: screenWidth(6), bottom: screenWidth(20)),
                child: Center(
                  child: Text('إنشاء كلمة مرور جديدة',
                      style: TextStyle(
                          fontSize: screenWidth(14),
                          fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(height: screenWidth(5.5)),
              Text('كلمة المرور الجديدة',
                  style: TextStyle(fontSize: screenWidth(18))),
              Obx(() => Padding(
                    padding: EdgeInsetsDirectional.only(
                        top: screenWidth(40), bottom: screenWidth(30)),
                    child: CustomTextFormField(
                      controller: controller.newPasswordController,
                      obscureText: controller.isNewPasswordObscured.value,
                      showVisibilityIcon: true,
                      toggleVisibility: controller.toggleNewPasswordVisibility,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال كلمة المرور';
                        }
                        if (!isComplexPassword(value)) {
                          return 'كلمة المرور يجب أن تكون معقدة';
                        }
                        return null;
                      },
                    ),
                  )),
              Text('تأكيد كلمة المرور',
                  style: TextStyle(fontSize: screenWidth(18))),
              Obx(() => Padding(
                    padding: EdgeInsetsDirectional.only(
                        top: screenWidth(40), bottom: screenWidth(20)),
                    child: CustomTextFormField(
                      controller: controller.passwordConfirmationController,
                      obscureText:
                          controller.isPasswordConfirmationObscured.value,
                      showVisibilityIcon: true,
                      toggleVisibility:
                          controller.togglePasswordConfirmationVisibility,
                      validator: (value) {
                        if (value!.isEmpty) return 'هذا الحقل مطلوب';
                        if (value != controller.newPasswordController.text)
                          return 'كلمتا المرور غير متطابقتين';
                        return null;
                      },
                    ),
                  )),
              SizedBox(height: screenWidth(5.5)),
              Obx(() {
                return controller.isLoading.value
                    ? Center(
                        child: CircularProgressIndicator(
                            color: AppColors.maincolor))
                    : InkWell(
                        onTap: controller.resetPassword,
                        child: customButton(text: 'تأكيد', boldText: true),
                      );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
