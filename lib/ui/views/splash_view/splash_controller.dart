import 'package:get/get.dart';

import '../intro_view/intro_view.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    Future.delayed(Duration(seconds: 3)).then((value) => Get.off(IntroView()

        ));
    super.onInit();
  }

  void reload() {
    onInit();
  }
}
