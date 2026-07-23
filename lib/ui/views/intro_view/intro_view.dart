import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/utils.dart';
import 'intro_controller.dart';

class IntroView extends StatefulWidget {
  const IntroView({super.key});

  @override
  State<IntroView> createState() => _IntroViewState();
}

class _IntroViewState extends State<IntroView> {
  IntroController controller = Get.put(IntroController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: ListView(
        children: [
          Obx(() {
            return Column(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: screenWidth(12),
                  ),
                  child: Container(
                    width: screenWidth(1.2),
                    height: screenWidth(1.3),
                    child: Image.asset(
                      'assets/images/pngs/${controller.images[controller.index.value]}.png',
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: screenWidth(16),
                    start: screenWidth(10),
                    end: screenWidth(10),
                  ),
                  child: Text(
                    controller.descriptions[controller.index.value],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth(12),
                    ),
                  ),
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                        top: screenWidth(8),
                        bottom: screenWidth(
                          11,
                        )),
                    child: DotsIndicator(
                      decorator: DotsDecorator(
                        activeColor: AppColors.maincolor,
                        color: Color.fromARGB(255, 158, 158, 158),
                        activeShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      dotsCount: controller.descriptions.length,
                      position: controller.index.toDouble(),

                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    controller.changeDescriptions();
                  },
                  child: customButton(
                    text: controller.index == controller.descriptions.length - 1
                        ? 'تسجيل دخول / انشاء حساب'
                        : "التالي",
                  ),
                ),
                InkWell(
                  onTap: () {
                    controller.changeDescriptions_2();
                  },
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(top: screenWidth(26)),
                    child: customButton(
                      text: controller.index == 0 ? 'تخط المقدمة' : 'السابق',
                      color: AppColors.whitecolor,
                      colorBorder: AppColors.maincolor,
                      colorText: AppColors.maincolor,
                    ),
                  ),
                ),
              ],
            );
          })
        ],
      )),
    );
  }
}
