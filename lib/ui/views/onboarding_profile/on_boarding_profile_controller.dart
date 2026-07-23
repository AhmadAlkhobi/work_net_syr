
import 'dart:io';
import 'package:bot_toast/bot_toast.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/data/app_data.dart';
import '../../../core/data/models/profile_model.dart';
import '../../../core/data/repository/profile_repository.dart';
import '../main_view/main_view.dart';

class Governorate {
  final int id;
  final String name;
  Governorate({required this.id, required this.name});
}

class OnboardingProfileController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();

  final String? userName;
  OnboardingProfileController({this.userName});

  late TextEditingController nameController;
  final TextEditingController residenceController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();
  final TextEditingController institutionController = TextEditingController();
  final TextEditingController majorController = TextEditingController();
  final TextEditingController graduationDateController =
      TextEditingController();
  final TextEditingController desiredJobTitleController =
      TextEditingController();

  Rxn<Governorate> selectedGovernorate = Rxn<Governorate>();
  Rxn<String> selectedEmploymentStatus = Rxn<String>();
  Rxn<String> selectedEducationLevel = Rxn<String>();
  Rxn<String> selectedJobLocation = Rxn<String>();
  Rxn<String> selectedEmploymentType = Rxn<String>();
  RxString selectedGender = 'male'.obs;

  RxList<String> skills = <String>[].obs;
  RxList<CertificateModel> certificates = <CertificateModel>[].obs;
  RxList<ExperienceModel> experiences = <ExperienceModel>[].obs;

  Rx<File?> selectedImageFile = Rx<File?>(null);
  Rx<File?> selectedCvFile = Rx<File?>(null);

  RxBool isSaving = false.obs;

  final Map<String, String> employmentStatuses = AppData.employmentStatuses;
  final Map<String, String> educationLevels = AppData.educationLevels;
  final Map<String, String> employmentTypes = AppData.employmentTypes;
  final List<Governorate> governorates = [
    Governorate(id: 1, name: 'دمشق'),
    Governorate(id: 2, name: 'ريف دمشق'),
    Governorate(id: 3, name: 'حمص'),
    Governorate(id: 4, name: 'حماه'),
    Governorate(id: 5, name: 'درعا'),
    Governorate(id: 6, name: 'حلب'),
    Governorate(id: 7, name: 'ادلب'),
    Governorate(id: 8, name: 'اللاذقية'),
    Governorate(id: 9, name: 'طرطوس'),
    Governorate(id: 10, name: 'القنيطرة'),
    Governorate(id: 11, name: 'السويداء '),
    Governorate(id: 12, name: 'الرقة'),
    Governorate(id: 13, name: 'الحسكة'),
    Governorate(id: 14, name: 'دير الزور'),
  ];
  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController(text: userName ?? '');
  }

  @override
  void onClose() {

    nameController.dispose();
    residenceController.dispose();
    birthDateController.dispose();
    institutionController.dispose();
    majorController.dispose();
    graduationDateController.dispose();
    desiredJobTitleController.dispose();
    super.onClose();
  }

  void updateGovernorateSelection(Governorate newValue) {
    selectedGovernorate.value = newValue;
    Get.back();
  }

  void updateSelection(Rxn<String> variable, String newKey) {
    variable.value = newKey;
    Get.back();
  }

  void setGender(String? value) {
    if (value != null) selectedGender.value = value;
  }

  Future<void> pickProfileImage() async {
    final XFile? image = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (image != null) selectedImageFile.value = File(image.path);
  }

  Future<void> pickCvFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom, allowedExtensions: ['pdf', 'doc', 'docx']);
    if (result != null && result.files.single.path != null) {
      selectedCvFile.value = File(result.files.single.path!);
    }
  }

  Future<void> submitProfile() async {
    if (selectedGovernorate.value == null) {
      BotToast.showText(text: 'الرجاء اختيار محافظة الإقامة');
      return;
    }
    if (selectedEmploymentStatus.value == null) {
      BotToast.showText(text: 'الرجاء اختيار الحالة المهنية');
      return;
    }

    try {
      isSaving.value = true;

      Map<String, String> fields = {
        'name': nameController.text,
        'governorate_id': selectedGovernorate.value!.id.toString(),
        'employment_status': selectedEmploymentStatus.value!,
        'residence_area': residenceController.text,
        'BD': birthDateController.text,
        'gender': selectedGender.value,
        if (selectedEducationLevel.value != null)
          'educational_qualification[education_level]':
              selectedEducationLevel.value!,
        'educational_qualification[institution_name]':
            institutionController.text,
        'educational_qualification[major]': majorController.text,
        'educational_qualification[graduation_date]':
            graduationDateController.text,
        'desired_job[job_title]': desiredJobTitleController.text,
        if (selectedJobLocation.value != null)
          'desired_job[job_location]': selectedJobLocation.value!,
        if (selectedEmploymentType.value != null)
          'desired_job[employment_type]': selectedEmploymentType.value!,
      };

      for (int i = 0; i < skills.length; i++) {
        fields['skills[$i]'] = skills[i];
      }
      for (int i = 0; i < certificates.length; i++) {
        fields['certificates[$i][name]'] = certificates[i].name;
        fields['certificates[$i][issued_at]'] = certificates[i].issuedAt;
      }
      for (int i = 0; i < experiences.length; i++) {
        fields['experiences[$i][job_title]'] = experiences[i].jobTitle;
        fields['experiences[$i][years_of_experience]'] =
            experiences[i].yearsOfExperience.toString();
        fields['experiences[$i][job_description]'] =
            experiences[i].jobDescription;
      }

      fields.removeWhere((key, value) => value.isEmpty);

      Map<String, String> files = {};
      if (selectedImageFile.value != null) {
        files['img'] = selectedImageFile.value!.path;
      }
      if (selectedCvFile.value != null) {
        files['cv_path'] = selectedCvFile.value!.path;
      }

      final result = await _profileRepository.updateCreateProfile(
          fields: fields, files: files, isUpdate: false);

      result.fold((l) => BotToast.showText(text: 'فشل الإنشاء: $l'), (r) {
        BotToast.showText(text: 'تم إنشاء ملفك الشخصي بنجاح!');
        Get.delete<OnboardingProfileController>(force: true);
        Get.offAll(
            () => MainView(shouldReloadProfile: true));
      });
    } catch (e) {
      BotToast.showText(text: "حدث خطأ فادح: ${e.toString()}");
    } finally {
      isSaving.value = false;
    }
  }
}
