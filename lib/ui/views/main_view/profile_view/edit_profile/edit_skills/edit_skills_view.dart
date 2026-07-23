
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../shared/colors.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/utils.dart';
import '../../../../onboarding_profile/on_boarding_profile_controller.dart';
import 'edit_skills_controller.dart';

class EditSkillsView extends StatelessWidget {

  final List<String> skills;
  final OnboardingProfileController? onboardingController;
  final bool isForCreatingPost;

  EditSkillsView({
    Key? key,
    required this.skills,
    this.onboardingController,
    this.isForCreatingPost = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final EditSkillsController controller = Get.put(EditSkillsController(
      skills,
      onboardingController: onboardingController,
      isForCreatingPost: isForCreatingPost,
    ));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("إضافة المهارات",
            style: TextStyle(
                color: AppColors.blackColor,
                fontSize: screenWidth(20),
                fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.blackColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenWidth(25)),
              Container(
                padding: EdgeInsets.all(screenWidth(25)),
                decoration: BoxDecoration(
                  color: AppColors.maincolor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "إن إضافة جميع المهارات التي تمتلكها سيساعدك على زيادة فرصتك في الحصول على عمل، لذا احرص على إضافة جميع المهارات التي تمتلكها.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.maincolor,
                      fontSize: screenWidth(26),
                      height: 1.5),
                ),
              ),
              SizedBox(height: screenWidth(15)),
              TextField(
                controller: controller.skillController,
                onSubmitted: (_) => controller.addSkill(),
                cursorColor: AppColors.maincolor,
                decoration: InputDecoration(
                  hintText: "المهارة (مثال: Flutter)",
                  hintStyle: TextStyle(fontSize: screenWidth(24)),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.add_circle, color: AppColors.maincolor),
                    onPressed: controller.addSkill,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                      vertical: screenWidth(35), horizontal: screenWidth(25)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(
                          color: AppColors.greyColor.withOpacity(0.5))),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(
                          color: AppColors.greyColor.withOpacity(0.5))),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide:
                          BorderSide(color: AppColors.maincolor, width: 2)),
                ),
              ),
              SizedBox(height: screenWidth(20)),
              Expanded(
                child: Obx(() {
                  if (controller.currentSkills.isEmpty) {
                    return Center(
                        child: Text("لم تتم إضافة أي مهارات بعد.",
                            style: TextStyle(fontSize: screenWidth(24))));
                  }
                  return SingleChildScrollView(
                    child: Wrap(
                      spacing: screenWidth(40),
                      runSpacing: screenWidth(50),
                      children: controller.currentSkills.map((skill) {
                        return Chip(
                          label: Text(skill,
                              style: TextStyle(fontSize: screenWidth(26))),
                          backgroundColor: AppColors.greyColor.withOpacity(0.2),
                          deleteIcon: Icon(Icons.close, size: screenWidth(22)),

                          onDeleted: () => controller.removeSkill(skill),
                          padding: EdgeInsets.symmetric(
                              horizontal: screenWidth(30),
                              vertical: screenWidth(40)),
                        );
                      }).toList(),
                    ),
                  );
                }),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: screenWidth(25)),
                child: Obx(() {
                  return controller.isSaving.value
                      ? Center(
                          child: CircularProgressIndicator(
                              color: AppColors.maincolor))

                      : customButton(
                          text: "حفظ المهارات",
                          onTap: controller.saveSkills,
                        );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
