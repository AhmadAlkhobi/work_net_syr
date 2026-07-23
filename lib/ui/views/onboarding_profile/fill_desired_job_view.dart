
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';
import 'on_boarding_profile_controller.dart';
import 'widgets/selection_list_view.dart';

class FillDesiredJobView extends StatelessWidget {
  final OnboardingProfileController controller =
      Get.find<OnboardingProfileController>();

  FillDesiredJobView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("تفاصيل الوظيفة المرغوبة",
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
        child: ListView(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(25)),
          children: [
            Container(
              padding: EdgeInsets.all(screenWidth(25)),
              decoration: BoxDecoration(
                  color: AppColors.maincolor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15)),
              child: Text(
                  "إن إضافة هذه التفاصيل سيساعدنا في اقتراح وظائف أكثر تناسباً مع اهتماماتك.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.maincolor,
                      fontSize: screenWidth(26),
                      height: 1.5)),
            ),
            SizedBox(height: screenWidth(15)),

            _buildTextField(
                label: "المسمى الوظيفي",
                controller: controller.desiredJobTitleController),

            Obx(() => _buildSelectionField(
                  label: "موقع الوظيفة",
                  value: controller.selectedJobLocation.value,
                  onTap: () => Get.to(() => SelectionListView<String>(
                        title: "اختر موقع الوظيفة",
                        items: controller.governorates
                            .map((g) => g.name)
                            .toList(),
                        selectedItem: controller.selectedJobLocation.value,

                        onSave: (val) => controller.updateSelection(
                            controller.selectedJobLocation, val),
                        itemBuilder: (item, isSelected) => ListTile(
                            title: Text(item),
                            tileColor: isSelected
                                ? AppColors.maincolor.withOpacity(0.1)
                                : null),
                      )),
                )),

            Obx(() => _buildSelectionField(
                  label: "نوع التوظيف",
                  value: controller
                      .employmentTypes[controller.selectedEmploymentType.value],
                  onTap: () => Get.to(() => SelectionListView<String>(
                        title: "اختر نوع التوظيف",
                        items: controller.employmentTypes.keys.toList(),
                        selectedItem: controller.selectedEmploymentType.value,

                        onSave: (key) => controller.updateSelection(
                            controller.selectedEmploymentType, key),
                        itemBuilder: (key, isSelected) => ListTile(
                            title: Text(controller.employmentTypes[key]!),
                            tileColor: isSelected
                                ? AppColors.maincolor.withOpacity(0.1)
                                : null),
                      )),
                )),

            SizedBox(height: screenWidth(8)),

            Padding(
              padding: EdgeInsets.symmetric(vertical: screenWidth(20)),
              child: Obx(() {
                return controller.isSaving.value
                    ? Center(
                        child: CircularProgressIndicator(
                            color: AppColors.maincolor))
                    : customButton(
                        text: "حفظ وإنشاء الملف الشخصي",
                        onTap: controller.submitProfile);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionField(
      {required String label, String? value, required VoidCallback onTap}) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(25), vertical: screenWidth(28)),
          decoration: BoxDecoration(
              color: AppColors.greyColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value ?? label,
                  style: TextStyle(
                      fontSize: screenWidth(22),
                      color:
                          value != null ? Colors.black : Colors.grey.shade600)),
              Icon(Icons.add_circle_outline, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      {required String label, required TextEditingController controller}) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: CustomTextFormField(hintText: label, controller: controller),
    );
  }
}
