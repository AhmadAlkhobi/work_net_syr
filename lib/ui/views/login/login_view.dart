
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';
import '../forgot_password_view/forgot_password_view.dart';
import '../sign_up/sign_up_view.dart';
import 'login_controller.dart';

class LoginView extends StatelessWidget {
  final controller = Get.put(LoginController());

  LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: ListView(
            children: [
              Row(
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                        start: screenWidth(2.95), top: screenWidth(15)),
                    child: Text(
                      'تسجيل الدخول',
                      style: TextStyle(
                          fontSize: screenWidth(18),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(
                    start: screenWidth(20), end: screenWidth(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.only(
                          top: screenWidth(6), bottom: screenWidth(11)),
                      child: Text(
                        "مرحباً بعودتك",
                        style: TextStyle(fontSize: screenWidth(11)),
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomTextFormField(
                      controller: controller.emailController,
                      hintText: 'البريد الإلكتروني',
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
                    Obx(() => Padding(
                        padding: EdgeInsetsDirectional.only(
                            top: screenWidth(20), bottom: screenWidth(4)),
                        child: CustomTextFormField(
                          hintText: 'كلمة المرور',
                          controller: controller.passwordController,
                          obscureText: controller.isPasswordObscured.value,
                          showVisibilityIcon: true,
                          toggleVisibility: controller.togglePasswordVisibility,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال كلمة المرور';
                            }
                            return null;
                          },
                        ))),

                    Obx(() {
                      return controller.isLoading.value
                          ? Padding(

                              padding: EdgeInsets.symmetric(
                                  vertical: screenWidth(45)),
                              child: Center(
                                  child: CircularProgressIndicator(
                                color: AppColors.maincolor,
                              )),
                            )
                          : InkWell(
                              onTap: controller.performLogin,
                              child: customButton(text: 'تسجيل الدخول'),
                            );
                    }),

                    Padding(
                      padding: EdgeInsetsDirectional.only(
                          top: screenWidth(20), bottom: screenWidth(20)),
                      child: InkWell(
                        onTap: () => Get.to(() => ForgotPasswordView()),
                        child: customButton(
                          text: 'نسيت كلمة المرور',
                          color: Color.fromARGB(29, 158, 158, 158),
                          colorText: AppColors.blackColor,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => Get.to(() => SignupView()),
                      child: customButton(
                        text: 'إنشاء حساب',
                        color: AppColors.whitecolor,
                        colorText: AppColors.blackColor,
                        colorBorder: Color.fromARGB(87, 158, 158, 158),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
