
import 'package:bot_toast/bot_toast.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/repository/profile_repository.dart';

class EditCvController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();

  late Rx<String?> currentCvUrl;
  final Rx<PlatformFile?> selectedFile = Rx(null);
  final RxBool isSaving = false.obs;
  final RxBool isDeleting = false.obs;

  EditCvController(String? initialCvUrl) {
    currentCvUrl = Rx(initialCvUrl);
  }

  Future<void> pickCvFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (result != null && result.files.single.path != null) {
      selectedFile.value = result.files.single;
    } else {
      BotToast.showText(text: 'لم يتم اختيار ملف أو المسار غير صالح');
    }
  }

  Future<void> deleteCv() async {
    isDeleting.value = true;

    await Future.delayed(const Duration(seconds: 1));
    isDeleting.value = false;

    currentCvUrl.value = null;
    BotToast.showText(text: 'تم الحذف (محلياً)');
  }

  Future<void> saveCv() async {
    if (selectedFile.value == null || selectedFile.value!.path == null) {
      BotToast.showText(text: 'الرجاء اختيار ملف سيرة ذاتية أولاً');
      return;
    }

    try {
      isSaving.value = true;

      final files = {
        'cv_path': selectedFile.value!.path!,
      };

      final result = await _profileRepository.updateCreateProfile(
        fields: {},
        files: files,
        isUpdate: true,
      );

      result.fold((l) => BotToast.showText(text: 'فشل الرفع: $l'), (r) {
        BotToast.showText(text: 'تم رفع السيرة الذاتية بنجاح');
        Get.back(result: true);
      });
    } catch (e) {
      BotToast.showText(text: "حدث خطأ فادح أثناء الرفع: ${e.toString()}");
    } finally {
      isSaving.value = false;
    }
  }
}
