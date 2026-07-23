
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/data/repository/auth_repository.dart';

class ChangePasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController oldPasswordController,
      newPasswordController,
      newPasswordConfirmationController;

  var isLoading = false.obs;

  var isOldPasswordObscured = true.obs;
  var isNewPasswordObscured = true.obs;
  var isNewPasswordConfirmationObscured = true.obs;

  void toggleOldPasswordVisibility() =>
      isOldPasswordObscured.value = !isOldPasswordObscured.value;
  void toggleNewPasswordVisibility() =>
      isNewPasswordObscured.value = !isNewPasswordObscured.value;
  void toggleNewPasswordConfirmationVisibility() =>
      isNewPasswordConfirmationObscured.value =
          !isNewPasswordConfirmationObscured.value;

  @override
  void onInit() {
    oldPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    newPasswordConfirmationController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    newPasswordConfirmationController.dispose();
    super.onClose();
  }

  void changePassword() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    final result = await _authRepository.changePassword(
      oldPassword: oldPasswordController.text,
      newPassword: newPasswordController.text,
      newPasswordConfirmation: newPasswordConfirmationController.text,
    );
    isLoading.value = false;

    result.fold(
      (l) => BotToast.showText(text: 'فشل: $l'),
      (r) {
        BotToast.showText(text: 'نجاح: $r');
        Get.back();
      },
    );
  }
}
