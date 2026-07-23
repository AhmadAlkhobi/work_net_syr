
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../shared/colors.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../../../shared/utils.dart';
import '../../../../onboarding_profile/on_boarding_profile_controller.dart';
import 'edit_experiences_controller.dart';

class EditExperiencesView extends StatelessWidget {
  final List<ExperienceModel> experiences;
  final OnboardingProfileController? onboardingController;

  EditExperiencesView({
    Key? key,
    required this.experiences,
    this.onboardingController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final EditExperiencesController controller = Get.put(
        EditExperiencesController(experiences,
            onboardingController: onboardingController));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("الخبرات العملية",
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
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(25)),
          child: Column(
            children: [
              Expanded(

                child: ListView(
                  children: [

                    _buildSectionTitle('أضف خبرة جديدة'),
                    _buildTextField(
                        label: "المسمى الوظيفي",
                        controller: controller.jobTitleController),
                    _buildTextField(
                        label: "عدد سنوات الخبرة",
                        controller: controller.yearsController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ]),
                    _buildTextField(
                        label: "أضف وصفاً وظيفياً ووضح فيه مهامك",
                        controller: controller.descriptionController,
                        maxLines: 4),

                    SizedBox(height: screenWidth(30)),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: ElevatedButton.icon(
                        onPressed: controller.addExperience,
                        icon: Icon(Icons.add),
                        label: Text("إضافة خبرة"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor:
                                AppColors.maincolor.withOpacity(0.15),
                            foregroundColor: AppColors.maincolor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            padding: EdgeInsets.symmetric(
                                horizontal: screenWidth(25),
                                vertical: screenWidth(45))),
                      ),
                    ),

                    Divider(height: screenWidth(15)),

                    _buildSectionTitle('الخبرات المضافة'),
                    Obx(() {
                      if (controller.currentExperiences.isEmpty) {
                        return Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: screenHeight(20)),
                          child: Center(
                              child: Text("لم تتم إضافة أي خبرات بعد.",
                                  style: TextStyle(fontSize: screenWidth(24)))),
                        );
                      }

                      return Column(
                        children: controller.currentExperiences.map((exp) {
                          return Card(
                            elevation: 0.5,
                            color: AppColors.greyColor.withOpacity(0.05),
                            margin: EdgeInsets.only(bottom: screenWidth(30)),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            child: ListTile(
                              leading: Icon(Icons.work_outline,
                                  color: AppColors.maincolor),
                              title: Text(exp.jobTitle,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: screenWidth(24))),
                              subtitle: Text(
                                  "سنوات الخبرة: ${exp.yearsOfExperience}\n${exp.jobDescription}",
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: screenWidth(28), height: 1.4)),
                              trailing: IconButton(
                                icon: Icon(Icons.delete_outline,
                                    color: AppColors.redColor,
                                    size: screenWidth(18)),
                                onPressed: () =>
                                    controller.removeExperience(exp),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    }),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Obx(() {
                  return controller.isSaving.value
                      ? Center(
                          child: CircularProgressIndicator(
                              color: AppColors.maincolor))
                      : customButton(
                          text: "حفظ كل الخبرات",
                          onTap: controller.saveExperiences,
                        );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(30), top: screenWidth(40)),
      child: Text(title,
          style: TextStyle(
              fontSize: screenWidth(21), fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: CustomTextFormField(
        hintText: label,
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
      ),
    );
  }
}
