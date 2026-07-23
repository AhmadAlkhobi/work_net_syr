
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/repository/auth_repository.dart';
import '../../shared/utils.dart';
import '../main_view/main_view.dart';

class CreateNewPasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController newPasswordController,
      passwordConfirmationController;
  var isLoading = false.obs;

  var isNewPasswordObscured = true.obs;
  var isPasswordConfirmationObscured = true.obs;

  late String email;

  @override
  void onInit() {
    super.onInit();
    newPasswordController = TextEditingController();
    passwordConfirmationController = TextEditingController();

    final arguments = Get.arguments as Map<String, dynamic>;
    email = arguments['email'];
  }

  void toggleNewPasswordVisibility() =>
      isNewPasswordObscured.value = !isNewPasswordObscured.value;
  void togglePasswordConfirmationVisibility() =>
      isPasswordConfirmationObscured.value =
          !isPasswordConfirmationObscured.value;

  void resetPassword() async {
    if (!formKey.currentState!.validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();

    isLoading.value = true;
    final result = await _authRepository.resetPassword(
      email: email,
      password: newPasswordController.text,
      passwordConfirmation: passwordConfirmationController.text,
    );
    isLoading.value = false;

    result.fold(
      (l) => BotToast.showText(text: "فشل: $l"),
      (loginResponse) {

        storage.setTokenInfo(loginResponse.toTokenInfo);

        BotToast.showText(text: "تم تغيير كلمة المرور وتسجيل الدخول بنجاح");

        Get.offAll(() => MainView());
      },
    );
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    passwordConfirmationController.dispose();
    super.onClose();
  }
}
