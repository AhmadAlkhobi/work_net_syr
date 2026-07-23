
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../../core/data/repository/profile_repository.dart';

class EditSocialLinksController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();

  RxBool isSaving = false.obs;

  final TextEditingController facebookController = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController whatsappController = TextEditingController();

  EditSocialLinksController(List<SocialLinkModel> initialLinks) {
    for (var link in initialLinks) {
      switch (link.platform.toLowerCase()) {
        case 'facebook':
          facebookController.text = link.url;
          break;
        case 'instagram':
          instagramController.text = link.url;
          break;
        case 'whatsapp':
          whatsappController.text = link.url;
          break;
      }
    }
  }

  @override
  void onClose() {
    facebookController.dispose();
    instagramController.dispose();
    whatsappController.dispose();
    super.onClose();
  }

  Future<void> saveLinks() async {
    try {
      isSaving.value = true;

      Map<String, String> fields = {};
      int index = 0;

      if (facebookController.text.isNotEmpty) {
        fields['social_links[$index][platform]'] = 'facebook';
        fields['social_links[$index][url]'] = facebookController.text;
        index++;
      }
      if (instagramController.text.isNotEmpty) {
        fields['social_links[$index][platform]'] = 'instagram';
        fields['social_links[$index][url]'] = instagramController.text;
        index++;
      }
      if (whatsappController.text.isNotEmpty) {
        fields['social_links[$index][platform]'] = 'whatsapp';
        fields['social_links[$index][url]'] = whatsappController.text;
        index++;
      }

      final result = await _profileRepository.updateCreateProfile(
        fields: fields,
        isUpdate: true,
      );

      result.fold((l) => BotToast.showText(text: 'فشل الحفظ: $l'), (r) {
        BotToast.showText(text: 'تم حفظ الروابط بنجاح');
        Get.back(result: true);
      });
    } catch (e) {
      BotToast.showText(text: "حدث خطأ غير متوقع: ${e.toString()}");
    } finally {

      isSaving.value = false;
    }
  }
}
