
import 'package:bot_toast/bot_toast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../core/data/models/post_model.dart';
import '../../../../core/data/repository/post_repository.dart';
import '../../../../core/services/saved_service.dart';

class SavedPostsController extends GetxController {
  final PostRepository _postRepository = PostRepository();

  final SavedService _savedService = Get.find();

  RxList<PostModel> savedPosts = <PostModel>[].obs;
  RxBool isLoading = true.obs;
  RxBool hasError = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSavedPosts();

    _savedService.savedPostIds.listen((_) {
      fetchSavedPosts();
    });
  }

  Future<void> fetchSavedPosts() async {
    isLoading.value = true;
    hasError.value = false;

    final result = await _postRepository.getMyFavorites();

    isLoading.value = false;
    result.fold((errorMessage) {
      hasError.value = true;
      BotToast.showText(text: "فشل: $errorMessage");
    }, (posts) {
      savedPosts.assignAll(posts);
    });
  }

}
