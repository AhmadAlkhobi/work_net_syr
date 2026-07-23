
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/data/models/post_model.dart';
import '../../../../core/data/models/profile_model.dart';
import '../../../../core/data/repository/post_repository.dart';
import '../../../../core/data/repository/profile_repository.dart';
import '../../../../core/services/saved_service.dart';

enum SearchType { POSTS, PROFILES }

class HomeController extends GetxController {
  final PostRepository _postRepository = PostRepository();
  final ProfileRepository _profileRepository = ProfileRepository();
  final SavedService _savedService = Get.find();

  var searchType = SearchType.POSTS.obs;
  var isLoading = true.obs;
  var hasError = false.obs;
  RxList<PostModel> postList = <PostModel>[].obs;
  RxList<ProfileModel> profileList = <ProfileModel>[].obs;

  TextEditingController searchController = TextEditingController();

  RxList<int> selectedPostGovernorates = <int>[].obs;
  RxList<String> selectedPostJobTypes = <String>[].obs;

  RxList<int> selectedProfileGovernorates = <int>[].obs;
  TextEditingController profileJobTitleController = TextEditingController();
  TextEditingController profileSkillsController = TextEditingController();

  bool get isSearchActive {
    if (searchController.text.isNotEmpty) return true;
    if (isPostSearch &&
        (selectedPostGovernorates.isNotEmpty ||
            selectedPostJobTypes.isNotEmpty)) return true;
    if (isProfileSearch &&
        (selectedProfileGovernorates.isNotEmpty ||
            profileJobTitleController.text.isNotEmpty ||
            profileSkillsController.text.isNotEmpty)) return true;
    return false;
  }

  bool get isPostSearch => searchType.value == SearchType.POSTS;
  bool get isProfileSearch => searchType.value == SearchType.PROFILES;
  bool get isListEmpty => isPostSearch ? postList.isEmpty : profileList.isEmpty;

  @override
  void onInit() {
    super.onInit();
    _savedService.savedPostIds.listen((_) => postList.refresh());
    fetchAllPosts();
  }

  Future<void> performSearch() async {
    isLoading.value = true;
    hasError.value = false;
    postList.clear();
    profileList.clear();

    if (isPostSearch) {
      await _fetchFilteredPosts();
    } else {
      await _fetchFilteredProfiles();
    }
    isLoading.value = false;
  }

  Future<void> fetchAllPosts() async {
    searchType.value = SearchType.POSTS;
    isLoading.value = true;
    hasError.value = false;
    profileList.clear();

    final result = await _postRepository.getAllPosts();
    isLoading.value = false;

    result.fold(
      (error) {
        hasError.value = true;
        postList.clear();
        BotToast.showText(text: error);
      },
      (posts) {
        posts.forEach((p) => p.isSaved = _savedService.isSaved(p.id));
        postList.assignAll(posts);
      },
    );
  }

  Future<void> performTextSearch(String query) async {
    searchType.value = SearchType.POSTS;
    performSearch();
  }

  Future<void> _fetchFilteredPosts() async {
    Map<String, dynamic> queryParams = {};
    if (searchController.text.isNotEmpty)
      queryParams['experience'] = searchController.text;

    selectedPostGovernorates.asMap().forEach((index, id) {
      queryParams['governorates[$index]'] = id.toString();
    });
    selectedPostJobTypes.asMap().forEach((index, type) {
      queryParams['job_type[$index]'] = type;
    });

    final result = await _postRepository.filterPosts(queryParams: queryParams);
    result.fold(
      (error) {
        hasError.value = true;
        postList.clear();
        BotToast.showText(text: "خطأ في فلترة المنشورات: $error");
      },
      (posts) {
        posts.forEach((p) => p.isSaved = _savedService.isSaved(p.id));
        postList.assignAll(posts);
      },
    );
  }

  Future<void> _fetchFilteredProfiles() async {
    Map<String, dynamic> queryParams = {};
    if (profileJobTitleController.text.isNotEmpty)
      queryParams['job_title'] = profileJobTitleController.text;
    if (profileSkillsController.text.isNotEmpty)
      queryParams['skills'] = profileSkillsController.text;

    selectedProfileGovernorates.asMap().forEach((index, id) {
      queryParams['governorates[$index]'] = id.toString();
    });

    final result =
        await _profileRepository.filterUsers(queryParams: queryParams);
    result.fold(
      (error) {
        hasError.value = true;
        profileList.clear();
        BotToast.showText(text: "خطأ في فلترة المستخدمين: $error");
      },
      (profiles) {
        profileList.assignAll(profiles);
      },
    );
  }

  void clearSearchAndFilters() {
    searchController.clear();
    selectedPostGovernorates.clear();
    selectedPostJobTypes.clear();
    selectedProfileGovernorates.clear();
    profileJobTitleController.clear();
    profileSkillsController.clear();
    fetchAllPosts();
  }

  @override
  void onClose() {
    searchController.dispose();
    profileJobTitleController.dispose();
    profileSkillsController.dispose();
    super.onClose();
  }
}
