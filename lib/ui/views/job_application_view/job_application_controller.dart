
import 'dart:io';
import 'package:bot_toast/bot_toast.dart';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/models/post_model.dart';
import '../../../core/services/booked_jobs_service.dart';

class JobApplicationController extends GetxController {
  final PostModel post;
  JobApplicationController({required this.post});
  final BookedJobsService _bookedJobsService = Get.find();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  var isLoading = false.obs;
  Rx<File?> selectedCvFile = Rx<File?>(null);

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> pickCvFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null) {
      selectedCvFile.value = File(result.files.single.path!);
    } else {
      BotToast.showText(text: 'لم يتم اختيار ملف');
    }
  }

  Future<void> applyForJob() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedCvFile.value == null) {
      BotToast.showText(text: 'الرجاء تحميل سيرتك الذاتية أولاً');
      return;
    }

    isLoading.value = true;

    await Future.delayed(Duration(seconds: 2));
    _bookedJobsService.bookJob(post);

    isLoading.value = false;

    BotToast.showText(text: 'تم التقديم على الوظيفة بنجاح!');

    Get.back();
  }
}
