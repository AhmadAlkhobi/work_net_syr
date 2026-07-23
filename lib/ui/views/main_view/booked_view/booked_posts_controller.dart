
import 'package:get/get.dart';

import '../../../../core/data/models/post_model.dart';
import '../../../../core/services/booked_jobs_service.dart';

class BookedPostsController extends GetxController {
  final BookedJobsService _bookedJobsService = Get.find();

  RxList<PostModel> bookedPosts = <PostModel>[].obs;

  @override
  void onInit() {
    super.onInit();

    bookedPosts.assignAll(_bookedJobsService.bookedJobs);

    _bookedJobsService.bookedJobs.listen((newBookedList) {
      bookedPosts.assignAll(newBookedList);
    });
  }
}
