
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as path;

import '../../../core/data/models/post_model.dart';
import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/custom_widgets/custom_textformfiled.dart';
import '../../shared/utils.dart';
import 'job_application_controller.dart';

class JobApplicationView extends StatelessWidget {
  final PostModel post;
  late final JobApplicationController controller;

  JobApplicationView({Key? key, required this.post}) : super(key: key) {
    controller = Get.put(JobApplicationController(post: post));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whitecolor,
      body: ListView(

        padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: screenWidth(1.25),
              top: screenWidth(12),
              bottom: screenWidth(35),
            ),
            child: IconButton(
              onPressed: () => Get.back(),
              icon: Image.asset(
                'assets/images/pngs/back_icon.png',
              ),
            ),
          ),
          Center(
            child: Text(
              post.jobTitle ?? 'تفاصيل الوظيفة',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.maincolor),
            ),
          ),
          SizedBox(height: screenWidth(15)),
          _buildSection(title: "الوصف الوظيفي:", content: post.description),
          _buildSection(
              title: "المهارات المطلوبة:",
              child: _buildSkillsList(post.skills)),
          _buildInfoRow(
              title: "موقع الوظيفة:",
              value: post.governorate,
              icon: Icons.location_on_outlined),
          _buildInfoRow(
              title: "نوع التوظيف:",
              value: post.jobType,
              icon: Icons.work_outline),
          SizedBox(height: screenWidth(12)),
          Divider(),
          _buildApplyForm(),
          SizedBox(height: screenWidth(20)),
          Obx(() => controller.isLoading.value
              ? Center(
                  child: CircularProgressIndicator(color: AppColors.maincolor))
              : customButton(
                  text: 'التقدم للعمل الآن',
                  onTap: controller.applyForJob,
                )),
          SizedBox(height: screenWidth(15)),
        ],
      ),
    );
  }

  Widget _buildSection(
      {required String title, String? content, Widget? child}) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          SizedBox(height: 8),
          if (content != null)
            Text(content,
                style: TextStyle(
                    fontSize: 16, color: Colors.grey.shade700, height: 1.5)),
          if (child != null) child,
        ],
      ),
    );
  }

  Widget _buildSkillsList(List<String> skills) {
    if (skills.isEmpty)
      return Text("لم يتم تحديد مهارات",
          style: TextStyle(color: Colors.grey.shade600));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: skills
          .map((skill) => Text("• $skill",
              style: TextStyle(
                  fontSize: 16, color: Colors.grey.shade700, height: 1.6)))
          .toList(),
    );
  }

  Widget _buildInfoRow(
      {required String title, String? value, required IconData icon}) {
    if (value == null) return SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: Row(
        children: [
          Icon(icon, color: AppColors.maincolor, size: 20),
          SizedBox(width: 8),
          Text("$title ",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(value,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
        ],
      ),
    );
  }

  Widget _buildApplyForm() {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: screenWidth(20)),
          Text("إذا كنت مهتمًا، قم بإدراج ملف سيرتك الذاتية وتواصل معنا",
              style: TextStyle(fontSize: 15, color: Colors.grey.shade800)),
          SizedBox(height: screenWidth(20)),
          InkWell(
            onTap: controller.pickCvFile,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyColor),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Obx(() => Row(
                    children: [
                      Icon(Icons.file_upload_outlined,
                          color: AppColors.maincolor),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          controller.selectedCvFile.value != null
                              ? path.basename(
                                  controller.selectedCvFile.value!.path)
                              : 'تحميل السيرة الذاتية',
                          style: TextStyle(
                              color: controller.selectedCvFile.value != null
                                  ? AppColors.blackColor
                                  : Colors.grey.shade700),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )),
            ),
          ),
          SizedBox(height: screenWidth(15)),
          CustomTextFormField(
            controller: controller.emailController,
            hintText: 'البريد الإلكتروني',
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty || !GetUtils.isEmail(value)) {
                return 'الرجاء إدخال بريد إلكتروني صحيح';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
