
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/data/app_data.dart';
import '../../../../../core/data/repository/post_repository.dart';
import '../../../../../core/enums/bottom_navigation_bar.dart';
import '../../../../shared/colors.dart';
import '../../../onboarding_profile/widgets/selection_list_view.dart';
import '../../main_controller.dart';
import '../../profile_view/edit_profile/edit_skills/edit_skills_view.dart';
import '../home_controller.dart';

class CreatePostController extends GetxController {
  final PostRepository _postRepository = PostRepository();
  final String postType;

  CreatePostController({required this.postType});

  RxBool isLoading = false.obs;
  RxnString jobTitle = RxnString();
  RxnString description = RxnString();
  Rxn<Governorate> selectedLocation = Rxn<Governorate>();
  RxnString selectedJobType = RxnString();
  RxList<String> selectedSkills = <String>[].obs;
  RxnString salary = RxnString();
  RxBool isRemote = false.obs;

  void selectJobTitle() {
    Get.dialog(_InputTextDialog(
        title: "الخبرة / المسمى الوظيفي",
        initialValue: jobTitle.value,
        onSubmit: (value) => jobTitle.value = value,
        hintText: 'مثال: مبتدئ، خبير، مهندس برمجيات...'));
  }

  void selectDescription() {
    Get.dialog(_InputTextDialog(
        title: "الوصف",
        initialValue: description.value,
        onSubmit: (value) => description.value = value,
        isMultiLine: true,
        hintText: 'اكتب وصفاً مفصلاً للمهارات والخبرات...'));
  }

  void selectLocation() {
    Get.to(() => SelectionListView<Governorate>(
        title: "اختر موقع الوظيفة",
        items: AppData.governorates,
        selectedItem: selectedLocation.value,
        onSave: (gov) {
          selectedLocation.value = gov;
          Get.back();
        },
        itemBuilder: (item, isSelected) => ListTile(
            title: Text(item.name),
            tileColor:
                isSelected ? AppColors.maincolor.withOpacity(0.1) : null)));
  }

  void selectJobType() {
    Get.to(() => SelectionListView<String>(
        title: "اختر نوع التوظيف",
        items: AppData.employmentTypes.keys.toList(),
        selectedItem: selectedJobType.value,
        onSave: (key) {
          selectedJobType.value = key;
          Get.back();
        },
        itemBuilder: (key, isSelected) => ListTile(
            title: Text(AppData.employmentTypes[key]!),
            tileColor:
                isSelected ? AppColors.maincolor.withOpacity(0.1) : null)));
  }

  void selectSkills() {
    Get.to(() => EditSkillsView(
        skills: selectedSkills.toList(),
        isForCreatingPost: true))?.then((skills) {
      if (skills is List<String>) selectedSkills.assignAll(skills);
    });
  }

  void selectSalary() {
    Get.dialog(_InputTextDialog(
        title: "الراتب",
        initialValue: salary.value,
        onSubmit: (value) => salary.value = value,
        hintText: 'مثال: 5-8 مليون ل.س'));
  }

  Future<void> createPost() async {

    if (description.value == null || description.value!.isEmpty) {
      BotToast.showText(text: 'الرجاء إدخال الوصف');
      return;
    }
    if (selectedLocation.value == null) {
      BotToast.showText(text: 'الرجاء تحديد الموقع');
      return;
    }
    if (jobTitle.value == null || jobTitle.value!.isEmpty) {
      BotToast.showText(text: 'الرجاء إدخال الخبرة');
      return;
    }
    if (selectedSkills.isEmpty) {
      BotToast.showText(text: 'الرجاء إضافة المهارات');
      return;
    }

    try {
      isLoading.value = true;
      Map<String, dynamic> body = {
        'type': postType == 'job_request' ? 'jop_request' : 'job_creation',
        'description': description.value,
        'governorate_id': selectedLocation.value!.id.toString(),
        'experience': jobTitle.value,
        'skills': selectedSkills.toList(),
      };
      if (selectedJobType.value != null)
        body['job_type'] = selectedJobType.value;
      if (postType == 'job_creation') {
        if (salary.value != null) body['salary'] = salary.value;
        body['online'] = isRemote.value;
      }

      final result = await _postRepository.createPost(body: body);

      result.fold((l) => BotToast.showText(text: "فشل إنشاء المنشور: $l"), (r) {
        BotToast.showText(text: "تم النشر بنجاح!");

        if (Get.isRegistered<MainController>()) {
          final mainController = Get.find<MainController>();

          mainController.onBottomNavigationTap(BottomNavigationEnum.HOME, 3);
        }

        if (Get.isRegistered<HomeController>()) {

          Get.find<HomeController>().fetchAllPosts();
        }

        Get.back();
      });
    } catch (e) {
      BotToast.showText(text: "حدث خطأ فادح: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }
}

class _InputTextDialog extends StatelessWidget {
  final String title, hintText;
  final String? initialValue;
  final Function(String) onSubmit;
  final bool isMultiLine;
  final TextInputType keyboardType;

  _InputTextDialog(
      {required this.title,
      this.initialValue,
      required this.hintText,
      required this.onSubmit,
      this.isMultiLine = false,
      this.keyboardType = TextInputType.text});

  @override
  Widget build(BuildContext context) {
    final TextEditingController textController =
        TextEditingController(text: initialValue);
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: Text(title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      content: TextFormField(
        controller: textController,
        autofocus: true,
        maxLines: isMultiLine ? 5 : 1,
        minLines: isMultiLine ? 3 : 1,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.maincolor, width: 2)),
          contentPadding: EdgeInsets.all(12),
        ),
      ),
      actions: [
        TextButton(
            onPressed: Get.back,
            child:
                Text("إلغاء", style: TextStyle(color: Colors.grey.shade600))),
        ElevatedButton(
          onPressed: () {
            if (textController.text.trim().isNotEmpty) {
              onSubmit(textController.text.trim());
              Get.back();
            } else {
              BotToast.showText(text: "الحقل لا يمكن أن يكون فارغاً");
            }
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.maincolor,
              foregroundColor: Colors.white),
          child: Text("حفظ"),
        ),
      ],
    );
  }
}
