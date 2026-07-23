import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/enums/bottom_navigation_bar.dart';

class MainController extends GetxController {
  PageController pageController = PageController(initialPage: 3);
  Rx<BottomNavigationEnum> selectedView = BottomNavigationEnum.HOME.obs;
  void onBottomNavigationTap(BottomNavigationEnum selected, int index) {
    selectedView.value = selected;
    pageController.jumpToPage(index);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
