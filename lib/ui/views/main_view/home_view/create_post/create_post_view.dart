
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/data/app_data.dart';
import '../../../../shared/colors.dart';
import '../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../shared/utils.dart';
import 'create_post_controller.dart';

class CreatePostView extends StatelessWidget {
  final String postType;
  late final CreatePostController controller;

  CreatePostView({Key? key, required this.postType}) : super(key: key) {
    controller = Get.put(CreatePostController(postType: postType));
  }

  @override
  Widget build(BuildContext context) {
    final String title = postType == 'job_request'
        ? "إضافة منشور طلب وظيفة"
        : "إضافة منشور عرض وظيفة";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(title,
            style: TextStyle(
                color: AppColors.blackColor,
                fontSize: screenWidth(20),
                fontWeight: FontWeight.bold)),
        leading: IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.blackColor),
            onPressed: () {
              Get.delete<CreatePostController>();
              Get.back();
            }),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(25)),
          children: [

            Obx(() => _buildSelectionField(
                label: "المسمى الوظيفي",
                value: controller.jobTitle.value,
                onTap: controller.selectJobTitle)),
            Obx(() => _buildSelectionField(
                label: "الوصف الوظيفي",
                value: controller.description.value,
                onTap: controller.selectDescription)),
            Obx(() => _buildSelectionField(
                label: "موقع الوظيفة",
                value: controller.selectedLocation.value?.name,
                onTap: controller.selectLocation)),
            Obx(() => _buildSelectionField(
                label: "نوع التوظيف",
                value:
                    AppData.employmentTypes[controller.selectedJobType.value],
                onTap: controller.selectJobType)),
            Obx(() => _buildSelectionField(
                label: postType == 'job_request'
                    ? "المهارات"
                    : "المهارات المطلوبة",
                value: controller.selectedSkills.isNotEmpty
                    ? controller.selectedSkills.join(', ')
                    : null,
                onTap: controller.selectSkills)),

            if (postType == 'job_creation') ...[
              SizedBox(height: screenWidth(15)),
              Divider(),
              SizedBox(height: screenWidth(15)),
              Obx(() => _buildSelectionField(
                  label: "الراتب",
                  value: controller.salary.value,
                  onTap: controller.selectSalary)),
              _buildCheckboxField(
                  label: "العمل عن بعد", value: controller.isRemote),
            ],

            SizedBox(height: screenWidth(10)),

            Padding(
              padding: EdgeInsets.symmetric(vertical: screenWidth(20)),
              child: Obx(() => controller.isLoading.value
                  ? Center(
                      child:
                          CircularProgressIndicator(color: AppColors.maincolor))
                  : customButton(text: "نشر", onTap: controller.createPost)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionField(
      {required String label, String? value, required VoidCallback onTap}) {
    bool hasValue = value != null && value.isNotEmpty;
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(30)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(25), vertical: screenWidth(30)),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade300),
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.shade100,
                    blurRadius: 4,
                    offset: Offset(0, 2))
              ]),
          child: Row(
            children: [
              Icon(
                  hasValue
                      ? Icons.check_circle_rounded
                      : Icons.add_circle_outline_rounded,
                  color: hasValue ? AppColors.maincolor : Colors.grey.shade500,
                  size: screenWidth(18)),
              SizedBox(width: screenWidth(30)),
              Expanded(
                child: Text(
                  value ?? label,
                  style: TextStyle(
                      fontSize: screenWidth(22),
                      color: hasValue ? Colors.black : Colors.grey.shade600),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckboxField({required String label, required RxBool value}) {
    return Obx(() => CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label, style: TextStyle(fontSize: screenWidth(22))),
          value: value.value,
          onChanged: (newValue) {
            if (newValue != null) value.value = newValue;
          },
          activeColor: AppColors.maincolor,
          controlAffinity: ListTileControlAffinity.leading,
        ));
  }
}
