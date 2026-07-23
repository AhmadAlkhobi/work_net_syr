

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../../../shared/utils.dart';
import 'edit_education_controller.dart';

class EditEducationView extends StatelessWidget {
  final EducationalQualificationModel? education;
  late final EditEducationController controller;

  EditEducationView({
    Key? key,
    this.education,
  }) : super(key: key) {
    controller = Get.put(EditEducationController(existingEducation: education));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تعديل المؤهل العلمي'),
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(25)),
          children: [
            _buildSectionTitle('المستوى التعليمي'),
            CustomTextFormField(
              controller: controller.educationLevelController,
              hintText: 'مثال: بكالوريوس، ماجستير...',
              validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
            ),
            SizedBox(height: screenWidth(18)),
            _buildSectionTitle('اسم الجامعة أو المؤسسة'),
            CustomTextFormField(
              controller: controller.institutionNameController,
              hintText: 'مثال: جامعة دمشق',
              validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
            ),
            SizedBox(height: screenWidth(18)),
            _buildSectionTitle('الاختصاص'),
            CustomTextFormField(
              controller: controller.majorController,
              hintText: 'مثال: هندسة المعلوماتية',
              validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
            ),
            SizedBox(height: screenWidth(18)),
            _buildSectionTitle('تاريخ التخرج'),
            CustomTextFormField(
              controller: controller.graduationDateController,
              hintText: 'مثال: 2023-08',

            ),
            SizedBox(height: screenWidth(10)),
            Obx(() {
              return controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : customButton(
                      text: 'حفظ',
                      onTap: controller.saveChanges,
                    );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(40)),
      child: Text(title,
          style: TextStyle(
              fontSize: screenWidth(22), fontWeight: FontWeight.bold)),
    );
  }
}
