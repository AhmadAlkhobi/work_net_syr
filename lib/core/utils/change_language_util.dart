import 'package:get/get.dart';

import '../../app/my_app/my_app.dart';
import '../../ui/shared/utils.dart';

class ChageLanguageUtil {

  void changeLanguage(String code) {
    storage.setAppLnaguage(code);
    Get.updateLocale(getLocal());
  }
}
