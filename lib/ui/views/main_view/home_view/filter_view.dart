
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/data/app_data.dart';
import '../../../shared/colors.dart';
import '../../../shared/custom_widgets/custom_container_button.dart';
import '../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../shared/utils.dart';
import 'home_controller.dart';

class FilterView extends StatefulWidget {
  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> with TickerProviderStateMixin {
  final HomeController controller = Get.find<HomeController>();
  late final TabController tabController;

  late RxList<int> tempPostGovs;
  late RxList<String> tempJobTypes;
  late RxList<int> tempProfileGovs;
  late TextEditingController tempProfileJobTitleController;
  late TextEditingController tempProfileSkillsController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(
        length: 2,
        vsync: this,
        initialIndex: controller.searchType.value.index);

    tempPostGovs = controller.selectedPostGovernorates.toList().obs;
    tempJobTypes = controller.selectedPostJobTypes.toList().obs;

    tempProfileGovs = controller.selectedProfileGovernorates.toList().obs;
    tempProfileJobTitleController =
        TextEditingController(text: controller.profileJobTitleController.text);
    tempProfileSkillsController =
        TextEditingController(text: controller.profileSkillsController.text);
  }

  @override
  void dispose() {
    tabController.dispose();
    tempProfileJobTitleController.dispose();
    tempProfileSkillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.9,
      minChildSize: 0.5,
      builder: (_, scrollController) => Container(
        padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
        decoration: BoxDecoration(
          color: AppColors.whitecolor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: Column(children: [
          SizedBox(height: screenWidth(40)),
          Container(
            height: 5,
            width: 40,
            decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(5)),
          ),
          SizedBox(height: screenWidth(20)),
          Text("تصفية نتائج البحث",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: screenWidth(20)),
          TabBar(
            controller: tabController,
            labelColor: AppColors.maincolor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColors.maincolor,
            indicatorWeight: 3,
            tabs: const [
              Tab(text: "فلترة المنشورات"),
              Tab(text: "فلترة الملفات الشخصية"),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                _buildPostFilters(scrollController, tempPostGovs, tempJobTypes),
                _buildProfileFilters(scrollController),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: screenWidth(30)),
            child: customButton(
              text: "تطبيق",
              onTap: () {
                if (tabController.index == 0) {
                  controller.searchType.value = SearchType.POSTS;
                  controller.selectedPostGovernorates.assignAll(tempPostGovs);
                  controller.selectedPostJobTypes.assignAll(tempJobTypes);
                } else {
                  controller.searchType.value = SearchType.PROFILES;
                  controller.selectedProfileGovernorates
                      .assignAll(tempProfileGovs);
                  controller.profileJobTitleController.text =
                      tempProfileJobTitleController.text;
                  controller.profileSkillsController.text =
                      tempProfileSkillsController.text;
                }

                controller.performSearch();
                Get.back();
              },
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildPostFilters(ScrollController scrollController,
      RxList<int> tempGovs, RxList<String> tempJobTypes) {
    return ListView(controller: scrollController, children: [
      _buildFilterSection(
          title: "المدينة",
          isExpanded: true,
          child: _buildGovernorateList(tempGovs)),
      _buildFilterSection(
        title: "نوع التوظيف",
        isExpanded: true,
        child: Column(
          children: AppData.employmentTypes.entries.map((entry) {
            return Obx(() => CheckboxListTile(
                  title: Text(entry.value,
                      style: TextStyle(fontSize: screenWidth(26))),
                  value: tempJobTypes.contains(entry.key),
                  onChanged: (_) {
                    if (tempJobTypes.contains(entry.key)) {
                      tempJobTypes.remove(entry.key);
                    } else {
                      tempJobTypes.add(entry.key);
                    }
                  },
                ));
          }).toList(),
        ),
      ),
      _buildSectionTitle("المسمى الوظيفي"),
      CustomTextFormField(
          controller: tempProfileJobTitleController,
          hintText: 'أدخل المسمى الوظيفي'),
      SizedBox(height: screenWidth(20)),
      _buildSectionTitle("المهارات"),
      CustomTextFormField(
          controller: tempProfileSkillsController,
          hintText: 'أدخل المهارات (مثال: flutter, laravel)'),
      SizedBox(height: screenWidth(20)),
    ]);
  }

  Widget _buildProfileFilters(ScrollController scrollController) {
    return ListView(
        controller: scrollController,
        padding: EdgeInsets.symmetric(vertical: screenWidth(25)),
        children: [
          _buildFilterSection(
            title: "المدينة",
            isExpanded: true,
            child: _buildGovernorateList(tempProfileGovs),
          ),
          SizedBox(height: screenWidth(20)),
          _buildSectionTitle("المسمى الوظيفي"),
          CustomTextFormField(
              controller: tempProfileJobTitleController,
              hintText: 'أدخل المسمى الوظيفي'),
          SizedBox(height: screenWidth(20)),
          _buildSectionTitle("المهارات"),
          CustomTextFormField(
              controller: tempProfileSkillsController,
              hintText: 'أدخل المهارات (مثال: flutter, laravel)'),
          SizedBox(height: screenWidth(20)),
        ]);
  }

  Widget _buildGovernorateList(RxList<int> selectionList) {
    return Column(
      children: AppData.governorates.map((gov) {
        return Obx(() => CheckboxListTile(
              title:
                  Text(gov.name, style: TextStyle(fontSize: screenWidth(26))),
              value: selectionList.contains(gov.id),
              onChanged: (_) {
                if (selectionList.contains(gov.id)) {
                  selectionList.remove(gov.id);
                } else {
                  selectionList.add(gov.id);
                }
              },
            ));
      }).toList(),
    );
  }

  Widget _buildSectionTitle(String title) =>
      Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16));

  Widget _buildFilterSection(
      {required String title, required Widget child, bool isExpanded = false}) {
    return ExpansionTile(
      title: _buildSectionTitle(title),
      initiallyExpanded: isExpanded,
      childrenPadding: EdgeInsets.zero,
      tilePadding: EdgeInsets.zero,
      children: [child],
    );
  }
}
