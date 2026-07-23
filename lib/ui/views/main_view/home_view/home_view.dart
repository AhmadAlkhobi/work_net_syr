
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/colors.dart';
import '../../../shared/custom_widgets/post_card_widget.dart';
import '../../../shared/custom_widgets/profile_card_widget.dart';
import '../../../shared/utils.dart';
import '../../notifications_view.dart/notifications-view.dart';
import 'filter_view.dart';
import 'home_controller.dart';

class HomeView extends StatelessWidget {
  final VoidCallback openDrawer;
  final HomeController controller = Get.put(HomeController());

  HomeView({Key? key, required this.openDrawer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whitecolor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth(25)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenWidth(35)),
              _buildTopBar(),
              SizedBox(height: screenWidth(20)),
              _buildSearchBar(),
              SizedBox(height: screenWidth(20)),
              Obx(() {

                if (controller.isSearchActive) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Text(
                      controller.isPostSearch
                          ? "نتائج البحث في المنشورات"
                          : "نتائج البحث في المستخدمين",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  );
                }
                return SizedBox.shrink();
              }),
              Expanded(child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(
                      child: CircularProgressIndicator(
                          color: AppColors.maincolor));
                }
                if (controller.hasError.value) {
                  return Center(
                      child: Text("حدث خطأ ما. يرجى المحاولة مرة أخرى."));
                }
                if (controller.isListEmpty) {
                  return Center(
                      child: Text(controller.isSearchActive
                          ? "لا توجد نتائج تطابق بحثك"
                          : "لا توجد منشورات لعرضها"));
                }

                if (controller.isProfileSearch) {
                  return _buildProfilesGrid();
                } else {
                  return _buildPostsList();
                }
              })),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.notifications_none_rounded, size: screenWidth(15)),
          onPressed: () => Get.to(() => NotificationsView()),
        ),
        Text("الرئيسية",
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: screenWidth(20))),
        Opacity(
            opacity: 0,
            child: IconButton(icon: Icon(Icons.abc), onPressed: () {})),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: screenWidth(30)),
      decoration: BoxDecoration(
          color: AppColors.greyColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(30)),
      child: Row(children: [
        Expanded(
          child: TextField(
            controller: controller.searchController,
            onSubmitted: (value) =>
                controller.performTextSearch(value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: "ابحث عن مهارة، وظيفة...",
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
              suffixIcon: Obx(() => controller.isSearchActive
                  ? IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: controller.clearSearchAndFilters,
                    )
                  : SizedBox.shrink()),
            ),
          ),
        ),
        IconButton(
          icon: Icon(Icons.filter_list_rounded, color: Colors.grey.shade800),
          onPressed: () => Get.bottomSheet(
            FilterView(),
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
          ),
        ),
      ]),
    );
  }

  Widget _buildPostsList() {
    return RefreshIndicator(
      onRefresh: controller.fetchAllPosts,
      child: ListView.separated(
        itemCount: controller.postList.length,
        itemBuilder: (c, i) => PostCardWidget(post: controller.postList[i]),
        separatorBuilder: (c, i) => SizedBox(height: screenWidth(25)),
      ),
    );
  }

  Widget _buildProfilesGrid() {
    return RefreshIndicator(
      onRefresh: controller.performSearch,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: screenWidth(20),
          crossAxisSpacing: screenWidth(20),
          childAspectRatio: 0.8,
        ),
        itemCount: controller.profileList.length,
        itemBuilder: (context, index) {
          return ProfileCardWidget(profile: controller.profileList[index]);
        },
      ),
    );
  }
}
