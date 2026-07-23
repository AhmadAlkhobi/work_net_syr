
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/repository/auth_repository.dart';
import '../email_verification/email_verification_view.dart';

class ForgotPasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  var isLoading = false.obs;

  void sendOtp() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    final result =
        await _authRepository.forgotPassword(email: emailController.text);
    isLoading.value = false;

    result.fold((l) => BotToast.showText(text: 'فشل: $l'), (r) {
      BotToast.showText(text: r);
      Get.to(() => EmailVerificationView(),
          arguments: {'email': emailController.text, 'type': 'PASSWORD_RESET'});
    });
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
