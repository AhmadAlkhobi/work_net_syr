
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';
import 'fill_desired_job_view.dart';
import 'on_boarding_profile_controller.dart';
import 'widgets/selection_list_view.dart';

class FillEducationView extends StatelessWidget {
  final OnboardingProfileController controller =
      Get.find<OnboardingProfileController>();

  FillEducationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("تفاصيل المؤهل العلمي",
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
            Obx(() => _buildSelectionField(
                  label: "المستوى التعليمي",
                  value: controller
                      .educationLevels[controller.selectedEducationLevel.value],
                  onTap: () => Get.to(() => SelectionListView<String>(
                        title: "اختر المستوى التعليمي",
                        items: controller.educationLevels.keys.toList(),
                        selectedItem: controller.selectedEducationLevel.value,
                        onSave: (key) => controller.updateSelection(
                            controller.selectedEducationLevel, key),
                        itemBuilder: (key, isSelected) => ListTile(
                          title: Text(controller.educationLevels[key]!),
                          tileColor: isSelected
                              ? AppColors.maincolor.withOpacity(0.1)
                              : null,
                        ),
                      )),
                )),
            _buildTextField(
              label: "الجامعة، المؤسسة التعليمية، أو المدرسة",
              controller: controller.institutionController,
            ),
            _buildTextField(
              label: "التخصص الدراسي",
              controller: controller.majorController,
            ),
            _buildDateField(
              context: context,
              label: "تاريخ التخرج",
              controller: controller.graduationDateController,
            ),
            SizedBox(height: screenWidth(10)),
            Padding(
              padding: EdgeInsets.symmetric(vertical: screenWidth(20)),
              child: customButton(
                text: "التالي",
                onTap: () => Get.to(() => FillDesiredJobView()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionField({
    required String label,
    String? value,
    required VoidCallback onTap,
  }) {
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
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value ?? label,
                style: TextStyle(
                    fontSize: screenWidth(22),
                    color: value != null ? Colors.black : Colors.grey.shade600),
              ),
              Icon(Icons.add_circle_outline, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: CustomTextFormField(
        hintText: label,
        controller: controller,
      ),
    );
  }

  Widget _buildDateField({
    required BuildContext context,
    required String label,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          hintText: label,
          hintStyle:
              TextStyle(fontSize: screenWidth(24), color: Colors.grey.shade600),
          filled: true,
          fillColor: AppColors.greyColor.withOpacity(0.08),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none),
          suffixIcon:
              Icon(Icons.add_circle_outline, color: Colors.grey.shade400),
          contentPadding: EdgeInsets.symmetric(
              vertical: screenWidth(28), horizontal: screenWidth(20)),
        ),
        onTap: () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1950),
            lastDate: DateTime.now(),
            builder: (context, child) => Theme(
                data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                        primary: AppColors.maincolor, onPrimary: Colors.white)),
                child: child!),
          );
          if (pickedDate != null) {
            controller.text = DateFormat('yyyy-MM-dd').format(pickedDate);
          }
        },
      ),
    );
  }
}
