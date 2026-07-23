
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/colors.dart';
import '../../../shared/custom_widgets/post_card_widget.dart';
import '../../../shared/utils.dart';
import 'booked_posts_controller.dart';

class BookedPostsView extends StatelessWidget {
  BookedPostsView({Key? key}) : super(key: key);

  final BookedPostsController controller = Get.put(BookedPostsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whitecolor,
      appBar: AppBar(
        backgroundColor: AppColors.whitecolor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "الأعمال المحجوزة",
          style: TextStyle(
              color: AppColors.blackColor,
              fontSize: screenWidth(20),
              fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(

        child: Obx(() {
          if (controller.bookedPosts.isEmpty) {
            return _buildEmptyState();
          } else {
            return _buildPostsList();
          }
        }),
      ),
    );
  }

  Widget _buildPostsList() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
          horizontal: screenWidth(25), vertical: screenWidth(20)),
      itemCount: controller.bookedPosts.length,
      itemBuilder: (context, index) {
        final post = controller.bookedPosts[index];

        return PostCardWidget(post: post);
      },
      separatorBuilder: (context, index) => SizedBox(height: screenWidth(25)),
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
              'assets/images/pngs/booked_empty.png',
              width: screenWidth(1.5),
            ),
            SizedBox(height: screenWidth(15)),
            Text(
              "لم يتم التقدم إلى وظيفة بعد",
              style: TextStyle(
                fontSize: screenWidth(18),
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
