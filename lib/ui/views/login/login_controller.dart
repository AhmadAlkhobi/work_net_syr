
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/repository/auth_repository.dart';
import '../../../core/data/repository/shared_prefrence_repository.dart';
import '../../../core/services/saved_service.dart';
import '../main_view/main_view.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final SharedPrefrenceRepository _storage = SharedPrefrenceRepository();
  final SavedService _savedService = Get.find();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  var isPasswordObscured = true.obs;
  final RxBool isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordObscured.value = !isPasswordObscured.value;
  }

  void performLogin() async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (formKey.currentState!.validate()) {
      isLoading.value = true;

      final result = await _authRepository.login(
        email: emailController.text,
        password: passwordController.text,
      );

      isLoading.value = false;

      result.fold(
        (errorMessage) {
          BotToast.showText(text: "فشل تسجيل الدخول: $errorMessage");
        },
        (loginResponse) async {

          _storage.setTokenInfo(loginResponse.toTokenInfo);

          await _savedService.syncWithServer();

          BotToast.showText(text: "تم تسجيل الدخول بنجاح");
          Get.offAll(() => MainView());
        },
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
