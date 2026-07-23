
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';
import 'forgot_password_controller.dart';

class ForgotPasswordView extends StatelessWidget {
  final controller = Get.put(ForgotPasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: ListView(children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                    top: screenWidth(30), start: screenWidth(1.22)),
                child: IconButton(
                  icon: Image.asset(
                    'assets/images/pngs/back_icon.png',
                    width: screenWidth(16),
                  ),
                  onPressed: () => Get.back(),
                ),
              ),
            ),
            SizedBox(height: screenWidth(30)),
            Center(
              child: Text(
                'نسيت كلمة المرور',
                style: TextStyle(
                    fontSize: screenWidth(14), fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: screenWidth(10)),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                  vertical: screenWidth(15), horizontal: screenWidth(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ادخل البريد الإلكتروني',
                      style: TextStyle(fontSize: screenWidth(18))),
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                        top: screenWidth(20), bottom: screenWidth(5)),
                    child: CustomTextFormField(
                      controller:
                          controller.emailController,
                      validator: (value) {
                        if (value!.isEmpty)
                          return 'الرجاء إدخال البريد الإلكتروني';
                        if (!isEmailValid(value))
                          return 'الرجاء إدخال بريد إلكتروني صحيح';
                        return null;
                      },
                    ),
                  ),
                  Obx(() {
                    return controller.isLoading.value
                        ? Center(
                            child: CircularProgressIndicator(
                                color: AppColors.maincolor))
                        : InkWell(
                            onTap: controller
                                .sendOtp,
                            child: customButton(text: 'تأكيد', boldText: true),
                          );
                  }),
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}
