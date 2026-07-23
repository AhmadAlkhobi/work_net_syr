
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';
import 'sign_up_controller.dart';

class SignupView extends StatelessWidget {

  final controller = Get.put(SignupController());

  SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
                vertical: screenWidth(22), horizontal: screenWidth(20)),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                          top: screenWidth(14), bottom: screenWidth(10)),
                      child: Text(
                        "إنشاء حساب جديد",
                        style: TextStyle(
                            fontSize: screenWidth(14),
                            fontWeight: FontWeight.bold),
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  ),
                  Text(
                    'الاسم الكامل',
                    style: TextStyle(fontSize: screenWidth(18)),
                  ),
                  Padding(
                      padding: EdgeInsetsDirectional.only(
                          top: screenWidth(60), bottom: screenWidth(60)),
                      child: CustomTextFormField(
                        controller: controller.nameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'الرجاء إدخال الاسم';
                          }
                          return null;
                        },
                      )),
                  Text(
                    'البريد الاالكتروني ',
                    style: TextStyle(fontSize: screenWidth(18)),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                        top: screenWidth(60), bottom: screenWidth(60)),
                    child: CustomTextFormField(
                      controller: controller.emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال البريد الإلكتروني';
                        }
                        if (!isEmailValid(value)) {
                          return 'الرجاء إدخال بريد إلكتروني صحيح';
                        }
                        return null;
                      },
                    ),
                  ),
                  Text(
                    'كلمة المرور',
                    style: TextStyle(
                      fontSize: screenWidth(18),
                    ),
                  ),
                  Obx(() => Padding(
                      padding: EdgeInsetsDirectional.only(
                          top: screenWidth(60), bottom: screenWidth(10)),
                      child: CustomTextFormField(
                        controller: controller.passwordController,
                        obscureText: controller.isPasswordObscured.value,
                        showVisibilityIcon: true,
                        toggleVisibility: controller.togglePasswordVisibility,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'الرجاء إدخال كلمة المرور';
                          }
                          if (!isComplexPassword(value)) {
                            return 'كلمة المرور يجب أن تكون معقدة';
                          }
                          return null;
                        },
                      ))),
                  SizedBox(height: screenWidth(20)),

                  Center(

                    child: Obx(() {

                      return controller.isLoading.value

                          ? CircularProgressIndicator(
                              color: AppColors.maincolor,
                            )

                          : InkWell(
                              onTap: controller.performSignup,
                              child: customButton(
                                text: 'إنشاء حساب',
                                boldText: true,
                              ),
                            );
                    }),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
