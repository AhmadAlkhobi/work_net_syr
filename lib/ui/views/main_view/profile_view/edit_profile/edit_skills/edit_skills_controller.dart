
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/repository/profile_repository.dart';
import '../../../../onboarding_profile/on_boarding_profile_controller.dart';

class EditSkillsController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();
  final TextEditingController skillController = TextEditingController();

  RxList<String> currentSkills = <String>[].obs;
  RxBool isSaving = false.obs;

  final OnboardingProfileController? onboardingController;
  final bool isForCreatingPost;

  bool get isFromOnboarding => onboardingController != null;

  EditSkillsController(
    List<String> initialSkills, {
    this.onboardingController,
    this.isForCreatingPost = false,
  }) {
    currentSkills.assignAll(initialSkills);
  }

  void addSkill() {
    final skill = skillController.text.trim();
    if (skill.isNotEmpty && !currentSkills.contains(skill)) {
      currentSkills.add(skill);
      skillController.clear();
    } else {
      BotToast.showText(text: 'المهارة فارغة أو مضافة مسبقاً');
    }
  }

  void removeSkill(String skill) {
    currentSkills.remove(skill);
  }

  Future<void> saveSkills() async {

    if (isForCreatingPost) {
      Get.back(result: currentSkills.toList());
      return;
    }

    if (isFromOnboarding) {
      onboardingController!.skills.assignAll(currentSkills);
      BotToast.showText(text: 'تم حفظ المهارات مؤقتاً');
      Get.back();
      return;
    }

    try {
      isSaving.value = true;
      Map<String, String> fields = {};
      for (int i = 0; i < currentSkills.length; i++) {
        fields['skills[$i]'] = currentSkills[i];
      }

      final result = await _profileRepository.updateCreateProfile(
        fields: fields,
        isUpdate: true,
      );

      result.fold((l) => BotToast.showText(text: 'فشل الحفظ: $l'), (r) {
        BotToast.showText(text: 'تم حفظ المهارات بنجاح');
        Get.back(result: true);
      });
    } catch (e) {
      BotToast.showText(text: 'حدث خطأ غير متوقع: ${e.toString()}');
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    skillController.dispose();
    super.onClose();
  }
}
