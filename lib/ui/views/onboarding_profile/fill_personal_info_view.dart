
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';
import 'fill_education_view.dart';
import 'on_boarding_profile_controller.dart';
import 'widgets/selection_list_view.dart';

class FillPersonalInfoView extends StatelessWidget {
  final OnboardingProfileController controller =
      Get.find<OnboardingProfileController>();

  FillPersonalInfoView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
          children: [
            SizedBox(height: screenWidth(20)),
            Center(
              child: Text(
                "أهلاً بك يا ${controller.nameController.text},\nقم بإضافة معلوماتك الشخصية",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: screenWidth(20),
                    height: 1.5,
                    fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: screenWidth(15)),

            Center(
              child: Stack(alignment: Alignment.bottomRight, children: [
                Obx(() => CircleAvatar(
                      radius: screenWidth(7),
                      backgroundColor: AppColors.greyColor.withOpacity(0.1),
                      backgroundImage:
                          controller.selectedImageFile.value != null
                              ? FileImage(controller.selectedImageFile.value!)
                              : null,
                      child: controller.selectedImageFile.value == null
                          ? Icon(Icons.person,
                              size: screenWidth(6), color: Colors.grey.shade400)
                          : null,
                    )),
                InkWell(
                    onTap: controller.pickProfileImage,
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      padding: EdgeInsets.all(screenWidth(90)),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.maincolor,
                          border: Border.all(color: Colors.white, width: 2)),
                      child: Icon(Icons.camera_alt,
                          color: Colors.white, size: screenWidth(25)),
                    ))
              ]),
            ),
            SizedBox(height: screenWidth(12)),

            Obx(() => _buildSelectionField(
                  label: "مكان الإقامة (المحافظة)",
                  value: controller.selectedGovernorate.value?.name,
                  onTap: () => Get.to(() => SelectionListView<Governorate>(
                        title: "اختر المحافظة",
                        items: controller.governorates,
                        selectedItem: controller.selectedGovernorate.value,
                        onSave: (governorate) =>
                            controller.updateGovernorateSelection(governorate),
                        itemBuilder: (item, isSelected) => ListTile(
                            title: Text(item.name),
                            tileColor: isSelected
                                ? AppColors.maincolor.withOpacity(0.1)
                                : null),
                      )),
                )),

            _buildTextField(
                label: "المنطقة السكنية",
                controller: controller.residenceController),

            Obx(() => _buildSelectionField(
                  label: "الوضع المهني",
                  value: controller.employmentStatuses[
                      controller.selectedEmploymentStatus.value],
                  onTap: () => Get.to(() => SelectionListView<String>(
                        title: "اختر الوضع المهني",
                        items: controller.employmentStatuses.keys.toList(),
                        selectedItem: controller.selectedEmploymentStatus.value,
                        onSave: (key) => controller.updateSelection(
                            controller.selectedEmploymentStatus, key),
                        itemBuilder: (key, isSelected) => ListTile(
                            title: Text(controller.employmentStatuses[key]!),
                            tileColor: isSelected
                                ? AppColors.maincolor.withOpacity(0.1)
                                : null),
                      )),
                )),

            _buildDateField(
                context: context,
                label: "تاريخ الميلاد",
                controller: controller.birthDateController),

            SizedBox(height: screenWidth(15)),
            Text("الجنس",
                style: TextStyle(
                    fontSize: screenWidth(22), fontWeight: FontWeight.bold)),
            SizedBox(height: screenWidth(40)),

            Row(children: [
              Expanded(child: _buildGenderOption("ذكر", 'male')),
              SizedBox(width: screenWidth(20)),
              Expanded(child: _buildGenderOption("أنثى", 'female'))
            ]),

            SizedBox(height: screenWidth(8)),
            Padding(
              padding: EdgeInsets.symmetric(vertical: screenWidth(20)),
              child: customButton(
                  text: "التالي",
                  onTap: () => Get.to(() => FillEducationView())),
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

  Widget _buildTextField(
      {required String label, required TextEditingController controller}) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: CustomTextFormField(hintText: label, controller: controller),
    );
  }

  Widget _buildDateField(
      {required BuildContext context,
      required String label,
      required TextEditingController controller}) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
            hintText: label,
            hintStyle: TextStyle(
                fontSize: screenWidth(24), color: Colors.grey.shade600),
            filled: true,
            fillColor: AppColors.greyColor.withOpacity(0.08),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none),
            suffixIcon:
                Icon(Icons.add_circle_outline, color: Colors.grey.shade400),
            contentPadding: EdgeInsets.symmetric(
                vertical: screenWidth(28), horizontal: screenWidth(20))),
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

  Widget _buildGenderOption(String title, String value) {
    return InkWell(
      onTap: () => controller.setGender(value),
      borderRadius: BorderRadius.circular(20),
      child: Obx(() {
        bool isSelected = controller.selectedGender.value == value;
        return Container(
          padding: EdgeInsets.symmetric(vertical: screenWidth(30)),
          decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.maincolor.withOpacity(0.1)
                  : AppColors.greyColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: isSelected ? AppColors.maincolor : Colors.transparent,
                  width: 1.5)),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                    isSelected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color:
                        isSelected ? AppColors.maincolor : Colors.grey.shade400,
                    size: screenWidth(20)),
                SizedBox(width: screenWidth(40)),
                Text(title,
                    style: TextStyle(
                        color:
                            isSelected ? AppColors.maincolor : Colors.black)),
              ],
            ),
          ),
        );
      }),
    );
  }
}
