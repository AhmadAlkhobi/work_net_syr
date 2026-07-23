
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/utils.dart';
import 'splash_controller.dart';

// ignore: must_be_immutable
class SplashView extends StatelessWidget {
  SplashView({super.key});

  SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Image.asset(
          'assets/images/pngs/splash.png',
          fit: BoxFit.cover,
          width: screenWidth(1),
        ),
      ),
    );
  }
}
