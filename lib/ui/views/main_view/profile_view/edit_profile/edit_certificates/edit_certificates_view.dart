
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../shared/colors.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../../../shared/utils.dart';
import '../../../../onboarding_profile/on_boarding_profile_controller.dart';
import 'edit_certificates_controller.dart';

class EditCertificatesView extends StatelessWidget {
  final List<CertificateModel> certificates;
  final OnboardingProfileController? onboardingController;

  EditCertificatesView({
    Key? key,
    required this.certificates,
    this.onboardingController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final EditCertificatesController controller = Get.put(
        EditCertificatesController(certificates,
            onboardingController: onboardingController));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("إضافة الشهادات",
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
              horizontal: screenWidth(20), vertical: screenWidth(35)),
          child: Column(
            children: [

              _buildInputField(
                label: "اسم الشهادة",
                controller: controller.nameController,
              ),
              _buildDateField(
                context: context,
                label: "تاريخ الإصدار",
                controller: controller.dateController,
                onTap: () => controller.pickDate(context),
              ),
              _buildFilePickerField(
                onTap: controller.pickFile,
                file: controller.selectedFile,
              ),

              SizedBox(height: screenWidth(35)),

              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: ElevatedButton.icon(
                  onPressed: controller.addCertificate,
                  icon: Icon(Icons.add),
                  label: Text("إضافة الشهادة"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.maincolor.withOpacity(0.15),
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

              Expanded(
                child: Obx(() {
                  if (controller.currentCertificates.isEmpty) {
                    return Center(
                        child: Text("لم تتم إضافة أي شهادات.",
                            style: TextStyle(fontSize: screenWidth(24))));
                  }
                  return ListView.builder(
                    padding: EdgeInsets.only(top: screenWidth(30)),
                    itemCount: controller.currentCertificates.length,
                    itemBuilder: (context, index) {
                      final cert = controller.currentCertificates[index];
                      return Card(
                        elevation: 0.5,
                        color: AppColors.greyColor.withOpacity(0.05),
                        margin: EdgeInsets.only(bottom: screenWidth(30)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                        child: ListTile(
                          leading: Icon(Icons.school_outlined,
                              color: AppColors.maincolor),
                          title: Text(cert.name,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWidth(24))),
                          subtitle: Text("تاريخ الإصدار: ${cert.issuedAt}",
                              style: TextStyle(fontSize: screenWidth(28))),
                          trailing: IconButton(
                            icon: Icon(Icons.delete_outline,
                                color: AppColors.redColor,
                                size: screenWidth(18)),
                            onPressed: () => controller.removeCertificate(cert),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Obx(() {
                  return controller.isSaving.value
                      ? Center(
                          child: CircularProgressIndicator(
                              color: AppColors.maincolor))
                      : customButton(

                          text: "حفظ كل الشهادات",
                          onTap: controller.saveCertificates,
                        );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(
      {required String label, required TextEditingController controller}) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: CustomTextFormField(
          hintText: label,
          controller: controller),
    );
  }

  Widget _buildDateField({
    required BuildContext context,
    required String label,
    required TextEditingController controller,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        onTap: onTap,
        decoration: InputDecoration(
          prefixIcon:
              Icon(Icons.calendar_today_outlined, color: Colors.grey.shade600),
          contentPadding: EdgeInsets.symmetric(
            vertical: screenWidth(40),
            horizontal: screenWidth(20),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          hintText: label,
        ),
      ),
    );
  }

  Widget _buildFilePickerField(
      {required VoidCallback onTap, required Rx<XFile?> file}) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(30)),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(40)),
          decoration: BoxDecoration(
            color: AppColors.greyColor.withOpacity(0.08),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Obx(() => Row(
                children: [
                  Icon(Icons.upload_file,
                      color: Colors.grey.shade600, size: screenWidth(18)),
                  SizedBox(width: screenWidth(30)),
                  Expanded(
                    child: Text(
                      file.value != null
                          ? path.basename(file.value!.path)
                          : "تحميل مرفق الشهادة",
                      style: TextStyle(
                          fontSize: screenWidth(22),
                          color: file.value != null
                              ? Colors.black
                              : Colors.grey.shade700),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
