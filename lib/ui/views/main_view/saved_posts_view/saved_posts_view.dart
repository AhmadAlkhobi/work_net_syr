
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/colors.dart';
import '../../../shared/custom_widgets/post_card_widget.dart';
import '../../../shared/utils.dart';
import 'saved_posts_controller.dart';

class SavedPostsView extends StatelessWidget {
  final SavedPostsController controller = Get.put(SavedPostsController());

  SavedPostsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whitecolor,
      appBar: AppBar(
        backgroundColor: AppColors.whitecolor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "المحفوظات",
          style: TextStyle(
              color: AppColors.blackColor,
              fontSize: screenWidth(20),
              fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(
                child: CircularProgressIndicator(color: AppColors.maincolor));
          }
          if (controller.hasError.value) {
            return Center(
              child: Text("حدث خطأ ما، يرجى المحاولة مرة أخرى."),

            );
          }
          if (controller.savedPosts.isEmpty) {
            return _buildEmptyState();
          }

          return _buildPostsList();
        }),
      ),
    );
  }

  Widget _buildPostsList() {
    return RefreshIndicator(
      onRefresh: controller.fetchSavedPosts,
      color: AppColors.maincolor,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth(25), vertical: screenWidth(20)),
        itemCount: controller.savedPosts.length,
        itemBuilder: (context, index) {
          final post = controller.savedPosts[index];

          post.isSaved = true;
          return PostCardWidget(
            post: post,
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: screenWidth(25)),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth(25)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/pngs/saved_empty.png',
              width: screenWidth(1.5),
            ),
            SizedBox(height: screenWidth(15)),
            Text(
              "لا يوجد محفوظات",
              style: TextStyle(
                fontSize: screenWidth(18),
                fontWeight: FontWeight.bold,
                color: AppColors.blackColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
