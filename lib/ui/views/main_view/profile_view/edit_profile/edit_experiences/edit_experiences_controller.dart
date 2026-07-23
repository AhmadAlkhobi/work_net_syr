
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../../core/data/repository/profile_repository.dart';
import '../../../../onboarding_profile/on_boarding_profile_controller.dart';

class EditExperiencesController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();

  RxList<ExperienceModel> currentExperiences = <ExperienceModel>[].obs;
  RxBool isSaving = false.obs;

  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController yearsController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final OnboardingProfileController? onboardingController;
  final bool isFromOnboarding;

  EditExperiencesController(List<ExperienceModel> initialExperiences,
      {this.onboardingController})
      : isFromOnboarding = onboardingController != null {
    currentExperiences.assignAll(initialExperiences);
  }

  @override
  void onClose() {
    jobTitleController.dispose();
    yearsController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  void addExperience() {
    final jobTitle = jobTitleController.text.trim();
    final years = int.tryParse(yearsController.text.trim());
    final description = descriptionController.text.trim();

    if (jobTitle.isNotEmpty && years != null && description.isNotEmpty) {
      final newExp = ExperienceModel(
          id: 0,
          jobTitle: jobTitle,
          yearsOfExperience: years,
          jobDescription: description);
      currentExperiences.add(newExp);

      jobTitleController.clear();
      yearsController.clear();
      descriptionController.clear();
    } else {
      BotToast.showText(text: 'الرجاء ملء كل حقول الخبرة بشكل صحيح');
    }
  }

  void removeExperience(ExperienceModel exp) {
    currentExperiences.remove(exp);
  }

  Future<void> saveExperiences() async {

    if (isFromOnboarding) {
      onboardingController!.experiences.assignAll(currentExperiences);
      BotToast.showText(text: 'تم حفظ الخبرات مؤقتاً');
      Get.back();
      return;
    }

    try {
      isSaving.value = true;
      Map<String, String> fields = {};

      for (int i = 0; i < currentExperiences.length; i++) {
        final exp = currentExperiences[i];
        if (exp.id > 0) {
          fields['experiences[$i][id]'] = exp.id.toString();
        }
        fields['experiences[$i][job_title]'] = exp.jobTitle;
        fields['experiences[$i][years_of_experience]'] =
            exp.yearsOfExperience.toString();
        fields['experiences[$i][job_description]'] = exp.jobDescription;
      }

      final result = await _profileRepository.updateCreateProfile(
        fields: fields,
        isUpdate: true,
      );

      result.fold((l) => BotToast.showText(text: 'فشل الحفظ: $l'), (r) {
        BotToast.showText(text: 'تم حفظ الخبرات بنجاح');
        Get.back(result: true);
      });
    } catch (e) {
      BotToast.showText(text: "حدث خطأ فادح: ${e.toString()}");
    } finally {
      isSaving.value = false;
    }
  }
}
