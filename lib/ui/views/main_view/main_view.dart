
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/colors.dart';
import '../../shared/custom_widgets/custom_container_button.dart';
import '../../shared/utils.dart';
import 'booked_view/booked_posts_view.dart';
import 'home_view/create_post/create_post_view.dart';
import 'home_view/home_controller.dart';
import 'home_view/home_view.dart';
import 'main_controller.dart';
import 'main_view_widgets/bottom_navigition_bar.dart';
import 'profile_view/profile_view.dart';
import 'saved_posts_view/saved_posts_view.dart';

class MainView extends StatelessWidget {
  final bool shouldReloadProfile;
  final bool forceHomeReload;
  MainView({
    Key? key,
    this.shouldReloadProfile = false,
    this.forceHomeReload = false,
  }) : super(key: key);

  final MainController controller = Get.put(MainController());

  final HomeController homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      ProfileView(shouldReload: shouldReloadProfile),
      BookedPostsView(),
      SavedPostsView(),
      HomeView(
        openDrawer: () {},
      ),
    ];

    return Scaffold(

      resizeToAvoidBottomInset: false,

      extendBody: true,

      floatingActionButton: Padding(
        padding: EdgeInsetsDirectional.only(top: screenWidth(4.55)),
        child: FloatingActionButton(
          onPressed: () => _showPostTypeSelectionSheet(),
          child: Icon(
            Icons.add,
            size: screenWidth(14),
            color: AppColors.whitecolor,
          ),
          backgroundColor: AppColors.maincolor,
          shape: CircleBorder(),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Obx(() => CustomNavigationBar(
            selected: controller.selectedView.value,
            mainTap: (selectedEnum, index) =>
                controller.onBottomNavigationTap(selectedEnum, index),
          )),

      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: controller.pageController,
        children: screens,
      ),
    );
  }

  void _showPostTypeSelectionSheet() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(screenWidth(20)),
        decoration: BoxDecoration(
          color: AppColors.whitecolor,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25), topRight: Radius.circular(25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: screenWidth(25)),
            Text("ما الذي تود إضافته؟",
                style: TextStyle(
                    fontSize: screenWidth(18), fontWeight: FontWeight.bold)),
            SizedBox(height: screenWidth(15)),
            customButton(
              text: "طلب وظيفة",
              onTap: () {
                Get.back();
                Get.to(() => CreatePostView(postType: 'job_request'));
              },
            ),
            SizedBox(height: screenWidth(25)),
            customButton(
              text: "طلب توظيف",
              onTap: () {
                Get.back();
                Get.to(() => CreatePostView(postType: 'job_creation'));
              },
            ),
            SizedBox(height: screenWidth(20)),
          ],
        ),
      ),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
    );
  }
}
