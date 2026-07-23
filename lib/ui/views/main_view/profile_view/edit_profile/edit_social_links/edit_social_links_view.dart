
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/data/models/profile_model.dart';
import '../../../../../shared/colors.dart';
import '../../../../../shared/custom_widgets/custom_container_button.dart';
import '../../../../../shared/custom_widgets/custom_textformfiled.dart';
import '../../../../../shared/utils.dart';
import 'edit_social_links_controller.dart';

class EditSocialLinksView extends StatelessWidget {
  final List<SocialLinkModel> links;

  EditSocialLinksView({Key? key, required this.links}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final EditSocialLinksController controller =
        Get.put(EditSocialLinksController(links));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("تعديل الحسابات",
            style: TextStyle(
                color: AppColors.blackColor,
                fontSize: screenWidth(20),
                fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.blackColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenWidth(25)),
              Container(
                padding: EdgeInsets.all(screenWidth(25)),
                decoration: BoxDecoration(
                  color: AppColors.maincolor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "تساعدك حساباتك المهنية والاجتماعية على التعبير عن نفسك بشكل أفضل أمام الجميع.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.maincolor,
                      fontSize: screenWidth(26),
                      height: 1.5),
                ),
              ),
              SizedBox(height: screenWidth(12)),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(top: screenWidth(20)),
                  children: [
                    _buildSocialLinkField(
                      controller: controller.facebookController,
                      icon: Icons.facebook,
                      iconColor: Color(0xFF1877F2),
                      hintText: 'facebook.com/',
                    ),
                    _buildSocialLinkField(
                      controller: controller.instagramController,
                      icon: Icons.camera_alt_outlined,
                      iconColor: Color(0xFFC13584),
                      hintText: 'instagram.com/',
                    ),
                    _buildSocialLinkField(
                      controller: controller.whatsappController,
                      icon: Icons.message,
                      iconColor: Color(0xFF25D366),
                      hintText: 'wa.me/',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: screenWidth(25)),
                child: Obx(() {
                  return controller.isSaving.value
                      ? Center(
                          child: CircularProgressIndicator(
                              color: AppColors.maincolor))
                      : customButton(

                          text: "حفظ",
                          onTap: controller.saveLinks,
                        );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinkField({
    required TextEditingController controller,
    required IconData icon,
    required Color iconColor,
    required String hintText,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth(25)),
      child: CustomTextFormField(

        controller: controller,
        prefixIcon: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth(30)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: iconColor, size: screenWidth(18)),
              SizedBox(width: screenWidth(40)),
              Text(hintText,
                  style: TextStyle(
                      color: Colors.grey.shade600, fontSize: screenWidth(24))),
            ],
          ),
        ),
      ),
    );
  }
}
