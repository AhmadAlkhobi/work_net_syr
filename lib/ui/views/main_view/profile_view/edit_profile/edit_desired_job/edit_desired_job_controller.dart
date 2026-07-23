
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../../core/data/repository/profile_repository.dart';

class EditDesiredJobController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();
  final DesiredJobModel? existingDesiredJob;

  EditDesiredJobController({this.existingDesiredJob});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController jobTitleController;
  late TextEditingController jobLocationController;

  var selectedEmploymentType = ''.obs;

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    jobTitleController =
        TextEditingController(text: existingDesiredJob?.jobTitle);
    jobLocationController =
        TextEditingController(text: existingDesiredJob?.jobLocation);
    selectedEmploymentType.value = existingDesiredJob?.employmentType ?? '';
  }

  @override
  void onClose() {
    jobTitleController.dispose();
    jobLocationController.dispose();
    super.onClose();
  }

  void saveChanges() async {
    if (!formKey.currentState!.validate()) return;
    if (selectedEmploymentType.value.isEmpty) {
      BotToast.showText(text: 'الرجاء اختيار نوع التوظيف');
      return;
    }

    isLoading.value = true;

    Map<String, String> fields = {
      'desired_job[job_title]': jobTitleController.text,
      'desired_job[job_location]': jobLocationController.text,

      'desired_job[employment_type]': selectedEmploymentType.value,
    };

    fields.removeWhere((key, value) => value.isEmpty);

    final result = await _profileRepository.updateCreateProfile(
      fields: fields,
      isUpdate: true,
    );

    isLoading.value = false;

    result.fold(
      (errorMessage) => BotToast.showText(text: 'فشل: $errorMessage'),
      (profileModel) {
        BotToast.showText(text: 'تم حفظ التغييرات بنجاح');
        Get.back(result: true);
      },
    );
  }
}
