
import 'package:get/get.dart';

import '../../shared/utils.dart';
import '../login/login_view.dart';

class IntroController extends GetxController {
  List<String> descriptions = [
    ' نحن نؤمن أن لكل شخص الحق في فرصة عمل تفتح له آفاق جديدة',
    ' سواء كنت باحثًا عن عمل أو صاحب عمل، فنحن هنا لتسهيل رحلتك',
    ' لا تفوت الفرصة! انضم إلينا الآن وابدأ مغامرتك المهنية معنا '
  ];
  List<String> images = ['intro_1', 'intro_2', 'intro_3'];

  RxInt index = 0.obs;

  @override
  void onInit() {
    storage.setFirstLunch(false);
    super.onInit();
  }

  void changeDescriptions() {
    if (index.value == descriptions.length - 1)
      Get.to(LoginView());
    else if (index.value < descriptions.length - 1) index.value++;
  }

  void changeDescriptions_2() {
    if (index.value == 0)
      Get.to(LoginView());
    else
      index.value--;
  }
}
