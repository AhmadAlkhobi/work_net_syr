
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../../core/data/repository/profile_repository.dart';

class EditEducationController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController educationLevelController;
  late TextEditingController institutionNameController;
  late TextEditingController majorController;
  late TextEditingController graduationDateController;

  RxBool isLoading = false.obs;

  final EducationalQualificationModel? existingEducation;

  EditEducationController({this.existingEducation});

  @override
  void onInit() {
    super.onInit();
    educationLevelController =
        TextEditingController(text: existingEducation?.educationLevel);
    institutionNameController =
        TextEditingController(text: existingEducation?.institutionName);
    majorController = TextEditingController(text: existingEducation?.major);
    graduationDateController =
        TextEditingController(text: existingEducation?.graduationDate);
  }

  @override
  void onClose() {
    educationLevelController.dispose();
    institutionNameController.dispose();
    majorController.dispose();
    graduationDateController.dispose();
    super.onClose();
  }

  void saveChanges() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      Map<String, String> fields = {
        'educational_qualification[education_level]':
            educationLevelController.text,
        'educational_qualification[institution_name]':
            institutionNameController.text,
        'educational_qualification[major]': majorController.text,
        'educational_qualification[graduation_date]':
            graduationDateController.text,
      };

      final result = await _profileRepository.updateCreateProfile(
        fields: fields,
        isUpdate: true,
      );

      result.fold(
        (errorMessage) => BotToast.showText(text: 'فشل: $errorMessage'),
        (profileModel) {
          BotToast.showText(text: 'تم حفظ المؤهل العلمي بنجاح');
          Get.back(result: true);
        },
      );
    } catch (e) {
      BotToast.showText(text: "حدث خطأ فادح: ${e.toString()}");
    } finally {

      isLoading.value = false;
    }
  }
}
