
import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../core/data/app_data.dart';
import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../../core/data/repository/profile_repository.dart';

class EditPersonalInfoController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();
  final bool isCreating;
  final ProfileModel? existingProfile;

  EditPersonalInfoController({this.isCreating = false, this.existingProfile});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController nameController,
      birthDateController,
      residenceAreaController;
  Rx<File?> selectedImage = Rx<File?>(null);
  Rxn<int> selectedGovernorateId = Rxn<int>();
  RxnString selectedGender = RxnString();
  RxnString selectedEmploymentStatus = RxnString();
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    nameController = TextEditingController(text: existingProfile?.name);
    birthDateController =
        TextEditingController(text: existingProfile?.birthDate);
    residenceAreaController =
        TextEditingController(text: existingProfile?.residenceArea);

    if (existingProfile?.governorate != null) {
      final foundGov = AppData.governorates.firstWhere(
        (g) => g.name == existingProfile!.governorate,
        orElse: () => Governorate(id: 0, name: ''),
      );
      if (foundGov.id != 0) {
        selectedGovernorateId.value = foundGov.id;
      }
    }

    selectedGender.value = existingProfile?.gender;
    selectedEmploymentStatus.value = existingProfile?.employmentStatus;
  }

  @override
  void onClose() {
    nameController.dispose();
    birthDateController.dispose();
    residenceAreaController.dispose();
    super.onClose();
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  void saveChanges() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    Map<String, String> fields = {
      'name': nameController.text,
      'BD': birthDateController.text,
      'residence_area': residenceAreaController.text,
    };

    if (selectedGender.value != null) {
      fields['gender'] = selectedGender.value!;
    }
    if (selectedGovernorateId.value != null) {
      fields['governorate_id'] = selectedGovernorateId.value!.toString();
    }
    if (selectedEmploymentStatus.value != null) {
      fields['employment_status'] = selectedEmploymentStatus.value!;
    }

    Map<String, String> files = {};
    if (selectedImage.value != null) {
      files['img'] = selectedImage.value!.path;
    }

    fields.removeWhere((key, value) => value.isEmpty);

    final result = await _profileRepository.updateCreateProfile(
      fields: fields,
      files: files,
      isUpdate: !isCreating,
    );

    isLoading.value = false;

    result.fold(
      (errorMessage) => BotToast.showText(text: 'فشل: $errorMessage'),
      (profileModel) {
        BotToast.showText(
            text: isCreating
                ? 'تم إنشاء الملف بنجاح'
                : 'تم تحديث البيانات بنجاح');
        Get.back(result: true);
      },
    );
  }
}
