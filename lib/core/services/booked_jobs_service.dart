
import 'package:e_commerce/core/data/models/post_model.dart';
import 'package:get/get.dart';

class BookedJobsService extends GetxService {

  final RxList<PostModel> bookedJobs = <PostModel>[].obs;

  void bookJob(PostModel post) {

    if (!bookedJobs.any((p) => p.id == post.id)) {
      bookedJobs.add(post);
    }
  }

}
