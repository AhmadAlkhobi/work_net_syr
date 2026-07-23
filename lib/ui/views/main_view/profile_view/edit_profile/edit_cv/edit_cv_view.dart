
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as path;

import '../../../../../shared/colors.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/utils.dart';
import 'edit_cv_controller.dart';

class EditCvView extends StatelessWidget {
  final String? cvUrl;

  EditCvView({Key? key, this.cvUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final EditCvController controller = Get.put(EditCvController(cvUrl));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("إضافة السيرة الذاتية",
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(screenWidth(25)),
                decoration: BoxDecoration(
                  color: AppColors.maincolor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "قم بإرفاق ملف السيرة الذاتية الخاص بك، مما يتيح لأصحاب العمل التعرف عليك بشكل أفضل.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.maincolor,
                      fontSize: screenWidth(26),
                      height: 1.5),
                ),
              ),
              SizedBox(height: screenWidth(12)),

              InkWell(
                onTap: controller.pickCvFile,
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenWidth(20), vertical: screenWidth(35)),
                  decoration: BoxDecoration(
                    color: AppColors.greyColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.upload_file_outlined,
                          color: AppColors.maincolor, size: screenWidth(18)),
                      SizedBox(width: screenWidth(30)),
                      Expanded(

                        child: Obx(() => Text(
                              controller.selectedFile.value != null
                                  ? path.basename(controller.selectedFile.value!
                                      .path!)
                                  : "تحميل السيرة الذاتية",
                              style: TextStyle(
                                  fontSize: screenWidth(22),
                                  color: Colors.grey.shade700),
                              overflow: TextOverflow.ellipsis,
                            )),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: screenWidth(25)),

              Obx(() {
                if (controller.currentCvUrl.value != null) {
                  return TextButton.icon(
                    onPressed: controller.deleteCv,
                    icon: Icon(Icons.delete_forever_outlined,
                        color: AppColors.redColor),
                    label: controller.isDeleting.value
                        ? CircularProgressIndicator(strokeWidth: 2)
                        : Text("حذف الملف الحالي",
                            style: TextStyle(
                                color: AppColors.redColor,
                                fontSize: screenWidth(24))),
                  );
                }
                return SizedBox.shrink();
              }),

              Spacer(),

              Obx(() {
                return controller.isSaving.value
                    ? Center(
                        child: CircularProgressIndicator(
                            color: AppColors.maincolor))
                    : customButton(
                        text: "حفظ",
                        onTap: controller.saveCv,
                      );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
