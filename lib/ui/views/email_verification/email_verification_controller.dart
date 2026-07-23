
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/repository/auth_repository.dart';
import '../../shared/utils.dart';
import '../create_new_password/create_new_password_view.dart';
import '../register_success_view/register_success_view.dart';

class EmailVerificationController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  List<TextEditingController> code =
      List.generate(4, (_) => TextEditingController());
  List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());
  var isLoading = false.obs;
  var email = ''.obs;
  var operationType = 'REGISTER_VERIFICATION'.obs;
  var title = 'تأكيد البريد الإلكتروني'.obs;

  var values = RxList<String>(List.generate(4, (_) => ''));

  @override
  void onInit() {
    super.onInit();
    Map args = Get.arguments ?? {};
    email.value = args['email'] ?? '';
    operationType.value = args['type'] ?? 'REGISTER_VERIFICATION';
    title.value = (operationType.value == 'PASSWORD_RESET')
        ? 'نسيت كلمة المرور'
        : 'تأكيد البريد الإلكتروني';
  }

  void handleVerification() async {
    if (operationType.value == 'PASSWORD_RESET') {
      await verifyPasswordResetCode();
    } else if (operationType.value == 'REGISTER_VERIFICATION') {
      await verifyOtp();
    }
  }

  Future<void> verifyOtp() async {
    FocusManager.instance.primaryFocus?.unfocus();
    String enteredCode = code.map((c) => c.text).join();
    if (enteredCode.length != 4) {
      BotToast.showText(text: "الرجاء إدخال رمز مكون من 4 أرقام");
      return;
    }

    isLoading.value = true;

    final result = await _authRepository.verifyOtp(
      email: email.value,
      otp: enteredCode,
    );
    isLoading.value = false;

    result.fold(
      (errorMessage) {
        BotToast.showText(text: "فشل التحقق: $errorMessage");
      },
      (loginResponse) {

        storage.setTokenInfo(loginResponse.toTokenInfo);
        BotToast.showText(text: "تم تفعيل الحساب وتسجيل الدخول بنجاح");
        Get.offAll(() => RegisterSuccessView(
              userName: loginResponse.user?.name,
            ));
      },
    );
  }

  Future<void> verifyPasswordResetCode() async {
    FocusManager.instance.primaryFocus?.unfocus();
    String enteredCode = code.map((c) => c.text).join();
    if (enteredCode.length != 4) {
      BotToast.showText(text: "الرجاء إدخال رمز مكون من 4 أرقام");
      return;
    }

    isLoading.value = true;
    final result = await _authRepository.verifyPasswordResetOtp(
        email: email.value, otp: enteredCode);
    isLoading.value = false;

    result.fold((l) => BotToast.showText(text: "فشل: $l"), (r) {
      BotToast.showText(text: r);
      Get.off(() => CreateNewPasswordView(), arguments: {
        'email': email.value,
        'otp': enteredCode,
      });
    });
  }

  @override
  void onClose() {
    for (var c in code) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}
