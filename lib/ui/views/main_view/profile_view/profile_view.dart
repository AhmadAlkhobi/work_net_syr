
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/data/app_data.dart';
import '../../../../core/data/models/post_model.dart';
import '../../../../core/data/models/profile_model.dart';
import '../../../shared/colors.dart';
import '../../../shared/custom_widgets/custom_container_button.dart';
import '../../../shared/custom_widgets/post_card_widget.dart';
import '../../../shared/utils.dart';
import '../../notifications_view.dart/notifications-view.dart';
import '../../settings_view/settings_view.dart';
import 'profile_controller.dart';
import 'widgets/profile_info_card.dart';

class ProfileView extends StatelessWidget {
  final int? userId;
  final bool shouldReload;

  ProfileView({Key? key, this.userId, this.shouldReload = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String tag = userId?.toString() ?? 'my_profile';
    final ProfileController controller = Get.put(
        ProfileController(userId: userId, shouldReload: shouldReload),
        tag: tag);
    return Padding(
      padding: EdgeInsetsDirectional.only(bottom: screenWidth(4)),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Obx(() {

          if (controller.isProfileLoading.value &&
              controller.profileData.value == null) {
            return Center(
                child: CircularProgressIndicator(color: AppColors.maincolor));
          }

          if (controller.isProfileEmpty.value) {
            return _buildCreateProfilePrompt(controller);
          }

          if (controller.hasError.value) {
            return _buildErrorState(controller);
          }

          if (controller.profileData.value == null) {
            return _buildErrorState(controller);
          }

          return _buildProfileContent(
              controller.profileData.value!, controller);
        }),
      ),
    );
  }

  Widget _buildProfileContent(
      ProfileModel profile, ProfileController controller) {
    return RefreshIndicator(
      onRefresh: controller.fetchProfile,
      color: AppColors.maincolor,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return <Widget>[
            SliverToBoxAdapter(child: _buildHeader(profile, controller)),
            SliverPersistentHeader(
              delegate: _SliverTabBarDelegate(TabBar(
                controller: controller.tabController,
                labelColor: AppColors.maincolor,
                unselectedLabelColor: Colors.grey,
                indicatorColor: AppColors.maincolor,
                tabs: [
                  Tab(text: "ملف التعريف"),
                  Tab(text: "المنشورات"),
                ],
              )),
              pinned: true,
            ),
          ];
        },
        body: TabBarView(
          controller: controller.tabController,
          children: [
            _buildProfileDetailsTab(
                profile, controller),
            _buildPostsTab(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ProfileModel profile, ProfileController controller) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(
              end: screenWidth(35),
              start: screenWidth(35),
              top: screenWidth(50)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              if (!controller.isMyProfile)
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  icon: Icon(Icons.arrow_back, color: AppColors.blackColor),
                  onPressed: Get.back,
                )
              else

                Opacity(
                  opacity: 0,
                  child: IconButton(
                      icon: Icon(Icons.arrow_back), onPressed: () {}),
                ),

              if (controller.isMyProfile)
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: screenWidth(20),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.settings_outlined,
                            size: screenWidth(16)),
                        onPressed: () {
                          Get.to(() => SettingsView());
                        },
                        tooltip: 'الإعدادات',
                      ),
                      IconButton(
                        icon: Icon(Icons.notifications_outlined,
                            size: screenWidth(16)),
                        onPressed: () {
                          Get.to(() => NotificationsView());
                        },
                        tooltip: 'الإشعارات',
                      )
                    ],
                  ),
                )
            ],
          ),
        ),
        InkWell(
          onTap: controller.isMyProfile ? controller.changeProfileImage : null,
          borderRadius: BorderRadius.circular(screenWidth(8)),
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: screenWidth(8),
                backgroundColor: AppColors.greyColor.withOpacity(0.2),
                backgroundImage: profile.imageUrl != null
                    ? CachedNetworkImageProvider(profile.imageUrl!)
                    : null,
                child: profile.imageUrl == null
                    ? Icon(Icons.person,
                        size: screenWidth(6), color: Colors.grey)
                    : null,
              ),
              if (controller.isMyProfile)
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.maincolor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2)),
                  padding: EdgeInsets.all(screenWidth(90)),
                  child: Icon(Icons.edit,
                      color: Colors.white, size: screenWidth(25)),
                )
            ],
          ),
        ),
        SizedBox(height: screenWidth(35)),
        Text(profile.name,
            style: TextStyle(
                fontSize: screenWidth(20), fontWeight: FontWeight.bold)),
        SizedBox(height: screenWidth(35)),
      ],
    );
  }

  Widget _buildProfileDetailsTab(
      ProfileModel profile, ProfileController controller) {
    return ListView(
      padding: EdgeInsets.all(screenWidth(25)),
      children: [
        if (controller.isMyProfile)
          _buildSectionOrEmptyState(
            controller: controller,
            title: "المعلومات الشخصية",
            hasData: profile.governorate != null,
            onEdit: () => controller.navigateToEdit('personal'),
            child: Column(children: [
              _buildInfoRow("مكان الإقامة:", profile.governorate),
              _buildInfoRow("المنطقة السكنية:", profile.residenceArea),
              _buildInfoRow("تاريخ الميلاد:", profile.birthDate),
              _buildInfoRow("الحالة المهنية:",
                  AppData.getEmploymentStatusDisplay(profile.employmentStatus)),
            ]),
          ),

        _buildSectionOrEmptyState(
            controller: controller,
            title: "المؤهل العلمي",
            hasData: profile.educationalQualification != null,
            onEdit: () => controller.navigateToEdit('education'),
            child: _buildRichText(
                AppData.getEducationLevelDisplay(
                    profile.educationalQualification?.educationLevel),
                profile.educationalQualification?.major)),

        _buildSectionOrEmptyState(
          controller: controller,
          title: "الوظيفة المرغوبة",
          hasData: profile.desiredJob != null,
          onEdit: () => controller.navigateToEdit('desired_job'),
          child: Column(
            children: [

              _buildInfoRow("المسمى الوظيفي:", profile.desiredJob?.jobTitle),

              _buildInfoRow("الموقع:", profile.desiredJob?.jobLocation),

              _buildInfoRow(
                  "نوع التوظيف:",
                  AppData.getEmploymentTypeDisplay(
                      profile.desiredJob?.employmentType)),
            ],
          ),
        ),
        _buildSectionOrEmptyState(
          controller: controller,
          title: "المهارات",
          hasData: profile.skills.isNotEmpty,
          onEdit: () => controller.navigateToEdit('skills'),
          child: Wrap(
              spacing: screenWidth(40),
              runSpacing: screenWidth(50),
              children: profile.skills
                  .map((s) => Chip(
                      label: Text(s),
                      backgroundColor: AppColors.maincolor.withOpacity(0.1)))
                  .toList()),
        ),
        _buildSectionOrEmptyState(
          controller: controller,
          title: "الخبرات العملية",
          hasData: profile.experiences.isNotEmpty,
          onEdit: () => controller.navigateToEdit('experiences'),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: profile.experiences
                  .map((exp) => _buildExperienceItem(exp))
                  .toList()),
        ),
        _buildSectionOrEmptyState(
          controller: controller,
          title: "الشهادات",
          hasData: profile.certificates.isNotEmpty,
          onEdit: () => controller.navigateToEdit('certificates'),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: profile.certificates
                  .map((cert) => _buildCertificateItem(cert))
                  .toList()),
        ),
        _buildSectionOrEmptyState(
          controller: controller,
          title: "حسابات التواصل",
          hasData: profile.socialLinks.isNotEmpty,
          onEdit: () => controller.navigateToEdit('social_links'),
          child: Column(
              children: profile.socialLinks
                  .map((link) => _buildSocialLinkItem(link))
                  .toList()),
        ),
        if (controller.isMyProfile)
          _buildSectionOrEmptyState(
            controller: controller,
            title: "السيرة الذاتية",
            hasData: profile.cvUrl != null,
            buttonText: profile.cvUrl != null ? 'تحديث الملف' : 'إضافة ملف',
            onEdit: () => controller.navigateToEdit('cv'),
            child: InkWell(
              onTap: () async {
                if (profile.cvUrl != null) {
                  final uri = Uri.parse(profile.cvUrl!);
                  if (await canLaunchUrl(uri)) await launchUrl(uri);
                }
              },
              child: Row(children: [
                Icon(Icons.file_present_rounded, color: AppColors.maincolor),
                SizedBox(width: screenWidth(40)),
                Text("عرض السيرة الذاتية المحملة",
                    style: TextStyle(
                        color: AppColors.maincolor,
                        decoration: TextDecoration.underline))
              ]),
            ),
          ),
      ],
    );
  }

  Widget _buildSectionOrEmptyState({
    required ProfileController controller,
    required String title,
    required bool hasData,
    required VoidCallback onEdit,
    required Widget child,
    String? buttonText,
  }) {

    return ProfileInfoCard(
        title: title,

        onEdit: (hasData && controller.isMyProfile) ? onEdit : null,

        child: hasData
            ? child
            : (

                controller.isMyProfile
                    ? Center(

                        child: SizedBox(
                          width: screenWidth(2.5),
                          height: screenWidth(10),
                          child: customButton(
                            onTap: onEdit,
                            text: buttonText ?? "أضف $title",

                            fontSize: screenWidth(28),
                          ),
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          "لا توجد معلومات متاحة في هذا القسم.",
                          style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: screenWidth(28)),
                        ),
                      )));
  }
}

Widget _buildInfoRow(String label, String? value) {
  if (value == null || value.isEmpty) return SizedBox.shrink();
  return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("$label ",
            style:
                TextStyle(color: Colors.grey[600], fontSize: screenWidth(26))),
        Expanded(
            child: Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.w500, fontSize: screenWidth(26)))),
      ]));
}

Widget _buildRichText(String? boldText, String? regularText) {
  if ((boldText ?? '').isEmpty && (regularText ?? '').isEmpty)
    return SizedBox.shrink();
  return RichText(
      text: TextSpan(
          style: TextStyle(
              fontSize: screenWidth(26),
              color: Colors.black,
              fontFamily: 'Almarai'),
          children: [
        TextSpan(
            text: boldText ?? '',
            style: TextStyle(fontWeight: FontWeight.bold)),
        if ((boldText ?? '').isNotEmpty && (regularText ?? '').isNotEmpty)
          TextSpan(text: " - "),
        TextSpan(text: regularText ?? ''),
      ]));
}

Widget _buildExperienceItem(ExperienceModel exp) {
  return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(exp.jobTitle,
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: screenWidth(24))),
        Text("سنوات الخبرة: ${exp.yearsOfExperience}",
            style: TextStyle(
                color: Colors.grey.shade600, fontSize: screenWidth(28))),
        SizedBox(height: screenWidth(50)),
        Text(exp.jobDescription,
            style: TextStyle(fontSize: screenWidth(26), height: 1.4)),
        Divider(height: screenWidth(15))
      ]));
}

Widget _buildCertificateItem(CertificateModel cert) {
  return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(30)),
      child: Row(children: [
        Icon(Icons.workspace_premium_outlined,
            color: AppColors.maincolor, size: screenWidth(18)),
        SizedBox(width: screenWidth(30)),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(cert.name,
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: screenWidth(25))),
          Text("تاريخ الإصدار: ${cert.issuedAt}",
              style: TextStyle(
                  color: Colors.grey.shade600, fontSize: screenWidth(28)))
        ]))
      ]));
}

Widget _buildSocialLinkItem(SocialLinkModel link) {
  return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(30)),
      child: InkWell(
          onTap: () async {
            final uri = Uri.parse(link.url);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            }
          },
          child: Row(children: [
            Icon(Icons.link, color: AppColors.maincolor),
            SizedBox(width: screenWidth(30)),
            Text(link.platform,
                style: TextStyle(
                    color: Colors.grey.shade700, fontSize: screenWidth(26)))
          ])));
}

Widget _buildPostsTab(ProfileController controller) {
  return Obx(() {
    if (controller.arePostsLoading.value) {
      return Center(
          child: CircularProgressIndicator(color: AppColors.maincolor));
    }
    if (controller.userPosts.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.article_outlined, size: 60, color: Colors.grey.shade300),
          SizedBox(height: 16),
          Text("لا يوجد منشورات",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          Text("هذا المستخدم لم يقم بنشر أي شيء بعد.",
              style: TextStyle(color: Colors.grey)),
        ]),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.all(screenWidth(25)),
      itemCount: controller.userPosts.length,
      itemBuilder: (context, index) {
        final PostModel post = controller.userPosts[index];

        return PostCardWidget(
          post: post,
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: screenWidth(20)),
    );
  });
}

Widget _buildCreateProfilePrompt(ProfileController controller) {
  return Center(
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.person_add_alt_1_rounded,
                size: screenWidth(5), color: Colors.grey.shade400),
            SizedBox(height: 20),
            Text("ملفك الشخصي غير مكتمل",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text("قم بإنشاء ملفك الشخصي الآن للاستفادة من كامل ميزات التطبيق.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, height: 1.5)),
            SizedBox(height: 30),
            customButton(
                text: "البدء الآن", onTap: controller.navigateToOnboarding),
          ])));
}

Widget _buildErrorState(ProfileController controller) {
  return Center(
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.error_outline_rounded,
                size: screenWidth(5),
                color: AppColors.redColor.withOpacity(0.7)),
            SizedBox(height: 20),
            Text("حدث خطأ ما",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text(
                "لم نتمكن من جلب البيانات، يرجى التحقق من اتصالك بالشبكة والمحاولة مرة أخرى.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, height: 1.5)),
            SizedBox(height: 30),
            customButton(
                text: "إعادة المحاولة", onTap: controller.fetchProfile),
          ])));
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverTabBarDelegate(this._tabBar);
  final TabBar _tabBar;
  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;
  @override
  Widget build(
          BuildContext context, double shrinkOffset, bool overlapsContent) =>
      Container(color: Colors.white, child: _tabBar);
  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) => false;
}
