
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/utils.dart';
import '../onboarding_profile/fill_personal_info_view.dart';
import '../onboarding_profile/on_boarding_profile_controller.dart';

class RegisterSuccessView extends StatelessWidget {
  final String? userName;
  const RegisterSuccessView({super.key, this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Text('قم بإعداد ملفك الشخصي',
                style: TextStyle(
                    fontSize: screenWidth(20), fontWeight: FontWeight.bold)),
            SizedBox(height: screenWidth(60)),
            Text('من فضلك أكمل ملفك الشخصي للحصول على تجربة أفضل',
                style: TextStyle(
                    fontSize: screenWidth(26),
                    color: Color.fromARGB(255, 108, 107, 107))),
            Spacer(flex: 1),
            Image.asset('assets/images/pngs/login.png',
                height: screenWidth(1.5)),
            Spacer(flex: 2),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
              child: customButton(
                text: 'متابعة',
                onTap: () {

                  Get.put(OnboardingProfileController(userName: userName),
                      permanent: true);

                  Get.to(() => FillPersonalInfoView());
                },
              ),
            ),
            Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
