
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/utils.dart';
import 'email_verification_controller.dart';

class EmailVerificationView extends StatelessWidget {
  final EmailVerificationController controller =
      Get.put(EmailVerificationController());
  EmailVerificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.only(
              start: screenWidth(20),
              end: screenWidth(20),
              top: screenWidth(20)),
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(
                    top: screenWidth(30), start: screenWidth(1.28)),
                child: IconButton(
                  icon: Image.asset(
                    'assets/images/pngs/back_icon.png',
                    width: screenWidth(16),
                  ),
                  onPressed: () => Get.back(),
                ),
              ),
              SizedBox(height: screenWidth(40)),
              Center(
                  child: Obx(() => Text(controller.title.value,
                      style: TextStyle(
                          fontSize: screenWidth(15),
                          fontWeight: FontWeight.bold)))),
              SizedBox(height: screenWidth(5)),
              Center(
                  child: Text("ادخل الكود الخاص بك",
                      style: TextStyle(
                          fontSize: screenWidth(18),
                          fontWeight: FontWeight.bold))),
              SizedBox(height: screenWidth(20)),
              Center(
                  child: Obx(() => Text(
                      "تم إرسال رمز مكون من 4 أرقام إلى\n${controller.email.value}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.grey, fontSize: screenWidth(28))))),
              Padding(
                padding: EdgeInsetsDirectional.symmetric(
                    vertical: screenWidth(18), horizontal: screenWidth(10)),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(4, (index) {
                      return Obx(() {
                        bool isFilled = controller.values[index].isNotEmpty;
                        return SizedBox(
                          width: screenWidth(7.5),
                          height: screenWidth(7.5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.whitecolor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isFilled
                                    ? AppColors.maincolor
                                    : Colors.grey.shade400,
                                width: isFilled ? 1.5 : 1.0,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: TextFormField(
                              cursorColor: AppColors.maincolor,
                              controller: controller.code[index],
                              focusNode: controller.focusNodes[index],
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              maxLength: 1,
                              style: TextStyle(
                                  fontSize: screenWidth(14),
                                  fontWeight: FontWeight.bold),
                              decoration: InputDecoration(
                                  counterText: '', border: InputBorder.none),
                              onChanged: (val) {
                                controller.values[index] =
                                    val;

                                if (val.isNotEmpty && index < 3) {
                                  FocusScope.of(context).requestFocus(
                                      controller.focusNodes[index + 1]);
                                } else if (val.isEmpty && index > 0) {
                                  FocusScope.of(context).requestFocus(
                                      controller.focusNodes[index - 1]);
                                } else if (val.isNotEmpty && index == 3) {
                                  FocusScope.of(context).unfocus();
                                }
                              },
                            ),
                          ),
                        );
                      });
                    }),
                  ),
                ),
              ),
              SizedBox(height: screenWidth(8)),
              Obx(() => InkWell(
                    onTap: controller.isLoading.value
                        ? null
                        : controller.handleVerification,
                    child: controller.isLoading.value
                        ? Container(
                            height: screenWidth(8.5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: AppColors.maincolor.withOpacity(0.7),
                            ),
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: AppColors.maincolor),
                            ),
                          )
                        : customButton(
                            text: "تأكيد",
                            color: AppColors.maincolor,
                            colorText: AppColors.whitecolor,
                            boldText: true,
                          ),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
