
import 'package:bot_toast/bot_toast.dart';
import 'package:get/get.dart';

import '../data/models/post_model.dart';
import '../data/repository/post_repository.dart';
import '../data/repository/shared_prefrence_repository.dart';

class SavedService extends GetxService {
  final PostRepository _postRepository = PostRepository();
  final SharedPrefrenceRepository _storage = SharedPrefrenceRepository();

  final RxSet<int> savedPostIds = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedIdsFromStorage();
  }

  void _loadSavedIdsFromStorage() {
    final ids = _storage.getSavedPostIds();
    savedPostIds.assignAll(ids);
  }

  bool isSaved(int postId) {
    return savedPostIds.contains(postId);
  }

  Future<void> syncWithServer() async {
    final result = await _postRepository.getMyFavorites();
    result.fold(
      (errorMessage) {
        print("Failed to sync saved posts: $errorMessage");
      },
      (postsFromServer) {
        final serverIds = postsFromServer.map((post) => post.id).toSet();
        savedPostIds.assignAll(serverIds);
        _storage.setSavedPostIds(serverIds.toList());
      },
    );
  }

  Future<void> toggleSaveStatus(PostModel post) async {
    final bool isCurrentlySaved = isSaved(post.id);

    if (isCurrentlySaved) {
      savedPostIds.remove(post.id);
      _storage.removePostId(post.id);
    } else {
      savedPostIds.add(post.id);
      _storage.savePostId(post.id);
    }

    final result = !isCurrentlySaved
        ? await _postRepository.savePost(postId: post.id)
        : await _postRepository.removeFavorite(postId: post.id);

    result.fold(
      (errorMessage) {
        BotToast.showText(text: "فشل: $errorMessage");
        if (isCurrentlySaved) {
          savedPostIds.add(post.id);
          _storage.savePostId(post.id);
        } else {
          savedPostIds.remove(post.id);
          _storage.removePostId(post.id);
        }
      },
      (successMessage) {
        BotToast.showText(text: successMessage);
      },
    );
  }
}
