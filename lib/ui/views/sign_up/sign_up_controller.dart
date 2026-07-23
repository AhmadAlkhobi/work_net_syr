import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/repository/auth_repository.dart';
import '../email_verification/email_verification_view.dart';

class SignupController extends GetxController {

  final AuthRepository _authRepository = AuthRepository();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  var isPasswordObscured = true.obs;
  final RxBool isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordObscured.value = !isPasswordObscured.value;
  }

  void performSignup() async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (formKey.currentState!.validate()) {
      isLoading.value = true;

      final result = await _authRepository.register(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
      );

      isLoading.value = false;

      result.fold(
        (errorMessage) {

          BotToast.showText(text: "فشل إنشاء الحساب: $errorMessage");
        },
        (registerResponse) {

          BotToast.showText(
              text: "تم إنشاء الحساب بنجاح، يرجى التحقق من بريدك الإلكتروني.");

          Get.to(() => EmailVerificationView(), arguments: {
            'email': emailController.text,
            'type': 'REGISTER_VERIFICATION'
          });
        },
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
