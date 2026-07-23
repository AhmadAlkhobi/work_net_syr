
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/app_data.dart';
import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../shared/colors.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../../../shared/utils.dart';
import 'edit_personal_info_controller.dart';

class EditPersonalInfoView extends StatelessWidget {
  final ProfileModel? profile;
  final bool isCreating;
  late final EditPersonalInfoController controller;

  EditPersonalInfoView({
    Key? key,
    this.profile,
    this.isCreating = false,
  }) : super(key: key) {
    controller = Get.put(EditPersonalInfoController(
        existingProfile: profile, isCreating: isCreating));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            isCreating ? 'إكمال بياناتك الشخصية' : 'تعديل المعلومات الشخصية'),
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(

          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(25)),
          children: [
            Center(
              child: Stack(
                children: [
                  Obx(() => CircleAvatar(
                        radius: screenWidth(6),
                        backgroundColor: AppColors.greyColor.withOpacity(0.2),
                        backgroundImage: controller.selectedImage.value != null
                            ? FileImage(controller.selectedImage.value!)
                            : (profile?.imageUrl != null
                                ? NetworkImage(profile!.imageUrl!)
                                : null) as ImageProvider?,
                        child: (controller.selectedImage.value == null &&
                                profile?.imageUrl == null)
                            ? Icon(Icons.person,
                                size: screenWidth(8),
                                color: AppColors.greyColor)
                            : null,
                      )),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: controller.pickImage,
                      child: CircleAvatar(
                        radius: screenWidth(20),
                        backgroundColor: AppColors.maincolor,
                        child: Icon(Icons.camera_alt,
                            color: Colors.white, size: screenWidth(25)),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: screenWidth(15)),
            _buildSectionTitle('الاسم الكامل*'),
            CustomTextFormField(
              controller: controller.nameController,
              hintText: 'مثال: أحمد خليل',
              validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
            ),
            _buildSectionTitle('تاريخ الميلاد*'),
            CustomTextFormField(
              controller: controller.birthDateController,
              hintText: 'YYYY-MM-DD',
              validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
            ),
            _buildSectionTitle('الجنس'),
            _buildDropdown(
              hint: 'اختر الجنس',
              value: controller.selectedGender.value,
              items: ['male', 'female']
                  .map((gender) => DropdownMenuItem<String>(
                        value: gender,
                        child: Text(gender == 'male' ? 'ذكر' : 'أنثى'),
                      ))
                  .toList(),
              onChanged: (value) {
                controller.selectedGender.value = value;
              },
            ),
            _buildSectionTitle('مكان الإقامة'),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Obx(() => _buildDropdown(
                        hint: 'اختر المحافظة',
                        value: controller.selectedGovernorateId.value,
                        items: AppData.governorates
                            .map((gov) => DropdownMenuItem<int>(
                                  value: gov.id,
                                  child: Text(gov.name),
                                ))
                            .toList(),
                        onChanged: (value) {
                          controller.selectedGovernorateId.value = value;
                        },
                      )),
                ),
                SizedBox(width: screenWidth(20)),
                Expanded(
                  child: CustomTextFormField(
                      controller: controller.residenceAreaController,
                      hintText: 'منطقة السكن'),
                ),
              ],
            ),
            _buildSectionTitle('الحالة المهنية'),
            Obx(() => _buildDropdown(
                  hint: 'اختر الحالة المهنية',
                  value: controller.selectedEmploymentStatus.value,
                  items: AppData.employmentStatuses.entries
                      .map((entry) => DropdownMenuItem<String>(
                            value: entry.key,
                            child: Text(entry.value),
                          ))
                      .toList(),
                  onChanged: (value) {
                    controller.selectedEmploymentStatus.value = value;
                  },
                )),
            SizedBox(height: screenWidth(10)),
            Obx(() => controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : customButton(
                    text: 'حفظ التغييرات',
                    onTap: controller.saveChanges,
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(top: screenWidth(18), bottom: screenWidth(40)),
      child: Text(title,
          style: TextStyle(
              fontSize: screenWidth(22), fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildDropdown<T>({
    required String hint,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required void Function(T?) onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      hint: Text(hint),
      isExpanded: true,
      items: items,
      onChanged: onChanged,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: EdgeInsets.symmetric(horizontal: 12),
      ),
    );
  }
}
