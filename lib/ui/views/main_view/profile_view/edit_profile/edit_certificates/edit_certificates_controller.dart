
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../../core/data/repository/profile_repository.dart';
import '../../../../onboarding_profile/on_boarding_profile_controller.dart';

class EditCertificatesController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();

  RxList<CertificateModel> currentCertificates = <CertificateModel>[].obs;
  RxBool isSaving = false.obs;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  Rx<XFile?> selectedFile = Rx(null);

  final OnboardingProfileController? onboardingController;
  final bool isFromOnboarding;

  EditCertificatesController(List<CertificateModel> initialCertificates,
      {this.onboardingController})
      : isFromOnboarding = onboardingController != null {
    currentCertificates.assignAll(initialCertificates);
  }

  @override
  void onClose() {
    nameController.dispose();
    dateController.dispose();
    super.onClose();
  }

  Future<void> pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      dateController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
    }
  }

  Future<void> pickFile() async {
    final XFile? file =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file != null) selectedFile.value = file;
  }

  void addCertificate() {
    final name = nameController.text.trim();
    final date = dateController.text.trim();
    if (name.isNotEmpty && date.isNotEmpty) {
      final newCert = CertificateModel(id: 0, name: name, issuedAt: date);
      currentCertificates.add(newCert);

      nameController.clear();
      dateController.clear();
      selectedFile.value = null;
    } else {
      BotToast.showText(text: 'الرجاء ملء اسم وتاريخ الشهادة على الأقل');
    }
  }

  void removeCertificate(CertificateModel cert) {
    currentCertificates.remove(cert);
  }

  Future<void> saveCertificates() async {
    if (isFromOnboarding) {
      onboardingController!.certificates.assignAll(currentCertificates);
      BotToast.showText(text: 'تم إضافة الشهادات مؤقتاً');
      Get.back();
      return;
    }

    try {
      isSaving.value = true;
      Map<String, String> fields = {};

      for (int i = 0; i < currentCertificates.length; i++) {
        final cert = currentCertificates[i];
        if (cert.id > 0) {
          fields['certificates[$i][id]'] = cert.id.toString();
        }
        fields['certificates[$i][name]'] = cert.name;
        fields['certificates[$i][issued_at]'] = cert.issuedAt;
      }

      final result = await _profileRepository.updateCreateProfile(
        fields: fields,
        isUpdate: true,
      );

      result.fold((l) => BotToast.showText(text: 'فشل الحفظ: $l'), (r) {
        BotToast.showText(text: 'تم حفظ الشهادات بنجاح');
        Get.back(result: true);
      });
    } catch (e) {
      BotToast.showText(text: "حدث خطأ فادح: ${e.toString()}");
    } finally {
      isSaving.value = false;
    }
  }
}
