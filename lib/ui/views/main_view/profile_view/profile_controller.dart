
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/data/models/post_model.dart';
import '../../../../core/data/models/profile_model.dart';
import '../../../../core/data/repository/post_repository.dart';
import '../../../../core/data/repository/profile_repository.dart';
import '../../../../core/services/saved_service.dart';
import '../../onboarding_profile/fill_personal_info_view.dart';
import '../../onboarding_profile/on_boarding_profile_controller.dart';
import 'edit_profile/edit_certificates/edit_certificates_view.dart';
import 'edit_profile/edit_cv/edit_cv_view.dart';
import 'edit_profile/edit_desired_job/edit_desired_job_view.dart';
import 'edit_profile/edit_education/edit_education_view.dart';
import 'edit_profile/edit_experiences/edit_experiences_view.dart';
import 'edit_profile/edit_personal_info/edit_personal_info_view.dart';
import 'edit_profile/edit_skills/edit_skills_view.dart';
import 'edit_profile/edit_social_links/edit_social_links_view.dart';

class ProfileController extends GetxController
    with GetTickerProviderStateMixin {
  final ProfileRepository _profileRepository = ProfileRepository();
  final PostRepository _postRepository = PostRepository();
  late TabController tabController;
  final SavedService savedService = Get.find();

  Rx<ProfileModel?> profileData = Rx(null);
  RxBool isProfileLoading = true.obs;
  RxBool isProfileEmpty = false.obs;
  RxBool hasError = false.obs;
  RxList<PostModel> userPosts = <PostModel>[].obs;
  RxBool arePostsLoading = true.obs;

  final int? userId;
  final bool shouldReload;
  bool get isMyProfile => userId == null;

  ProfileController({this.userId, this.shouldReload = false});

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
    if (shouldReload || profileData.value == null) {
      fetchProfile();
    }
  }

  void togglePostSaveStatus(PostModel post) {
    savedService.toggleSaveStatus(post);
  }

  Future<void> fetchProfile() async {
    isProfileLoading.value = true;
    hasError.value = false;
    isProfileEmpty.value = false;

    await Future.wait([
      _fetchProfileDetails(),
      _fetchUserPosts(),
    ]);

    isProfileLoading.value = false;
  }

  Future<void> _fetchProfileDetails() async {
    final result = isMyProfile
        ? await _profileRepository.getMyProfile()
        : await _profileRepository.getUserProfile(userId: userId!);
    if (isClosed) return;
    result.fold((errorMessage) {
      if (errorMessage == 'not_found' || errorMessage.contains("موجود")) {
        isProfileEmpty.value = true;
      } else {
        hasError.value = true;
      }
    }, (profileModel) {
      profileData.value = profileModel;
    });
  }

  Future<void> _fetchUserPosts() async {
    arePostsLoading.value = true;

    final result = isMyProfile
        ? await _postRepository.getMyPosts()
        : await _postRepository.getUserPosts(
            userId: userId!);

    if (isClosed) return;

    result.fold((errorMessage) {

      BotToast.showText(text: "فشل جلب المنشورات: $errorMessage");
    }, (posts) {
      for (var post in posts) {
        post.isSaved = savedService.isSaved(post.id);
      }
      userPosts.assignAll(posts);
    });
    arePostsLoading.value = false;
  }

  Future<void> changeProfileImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);

    if (image == null) return;

    BotToast.showLoading();

    final result = await _profileRepository.updateCreateProfile(
      fields: {},
      files: {'img': image.path},
      isUpdate: true,
    );

    BotToast.closeAllLoading();

    result.fold((l) => BotToast.showText(text: 'فشل تحديث الصورة: $l'), (r) {
      BotToast.showText(text: 'تم تحديث الصورة بنجاح');
      fetchProfile();
    });
  }

  void navigateToOnboarding() {

    Get.put(OnboardingProfileController(userName: 'صديقي'), permanent: true);

    Get.to(() => FillPersonalInfoView())?.then((profileWasSuccessfullyCreated) {

      if (profileWasSuccessfullyCreated == true) {
        fetchProfile();
      }
    });
  }

  void navigateToEdit(String section) async {

    if (!isMyProfile || profileData.value == null) return;

    final profile = profileData.value!;
    Future<dynamic>? navigationResult;

    switch (section) {
      case 'personal':
        navigationResult = Get.to(() => EditPersonalInfoView(profile: profile));
        break;
      case 'education':
        navigationResult = Get.to(() =>
            EditEducationView(education: profile.educationalQualification));
        break;
      case 'desired_job':
        navigationResult =
            Get.to(() => EditDesiredJobView(desiredJob: profile.desiredJob));
        break;
      case 'skills':
        navigationResult = Get.to(() => EditSkillsView(skills: profile.skills));
        break;
      case 'experiences':
        navigationResult =
            Get.to(() => EditExperiencesView(experiences: profile.experiences));
        break;
      case 'certificates':
        navigationResult = Get.to(
            () => EditCertificatesView(certificates: profile.certificates));
        break;
      case 'social_links':
        navigationResult =
            Get.to(() => EditSocialLinksView(links: profile.socialLinks));
        break;
      case 'cv':
        navigationResult = Get.to(() => EditCvView(cvUrl: profile.cvUrl));
        break;
    }

    if (navigationResult != null) {
      navigationResult.then((wasSuccessfullyUpdated) {

        if (wasSuccessfullyUpdated == true) {
          fetchProfile();
        }
      });
    }
  }
}
