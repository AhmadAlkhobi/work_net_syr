

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/app_data.dart';
import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../../../shared/utils.dart';
import 'edit_desired_job_controller.dart';

class EditDesiredJobView extends StatelessWidget {
  final DesiredJobModel? desiredJob;
  late final EditDesiredJobController controller;

  EditDesiredJobView({
    Key? key,
    this.desiredJob,
  }) : super(key: key) {
    controller =
        Get.put(EditDesiredJobController(existingDesiredJob: desiredJob));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تعديل الوظيفة المرغوبة')),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: EdgeInsets.all(screenWidth(20)),
          children: [
            _buildSectionTitle('المسمى الوظيفي'),
            CustomTextFormField(
              controller: controller.jobTitleController,
              hintText: 'مثال: مهندس برمجيات',
              validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
            ),

            SizedBox(height: screenWidth(18)),
            _buildSectionTitle('موقع العمل'),
            CustomTextFormField(
              controller: controller.jobLocationController,
              hintText: 'مثال: دمشق',
              validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
            ),

            SizedBox(height: screenWidth(18)),
            _buildSectionTitle('نوع التوظيف'),

            Obx(() => DropdownButtonFormField<String>(
                  value: controller.selectedEmploymentType.value.isEmpty
                      ? null
                      : controller.selectedEmploymentType.value,
                  hint: Text('اختر نوع التوظيف'),
                  isExpanded: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                  ),
                  onChanged: (newValue) {
                    if (newValue != null) {
                      controller.selectedEmploymentType.value = newValue;
                    }
                  },
                  items: AppData.employmentTypes.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.key,
                      child: Text(entry.value),
                    );
                  }).toList(),
                  validator: (value) => value == null || value.isEmpty
                      ? 'الرجاء اختيار نوع التوظيف'
                      : null,
                )),

            SizedBox(height: screenWidth(10)),
            Obx(() {
              return controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : customButton(
                      text: 'حفظ التغييرات',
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
