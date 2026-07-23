
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/models/profile_model.dart';
import '../../views/main_view/profile_view/profile_view.dart';
import '../colors.dart';
import '../utils.dart';

class ProfileCardWidget extends StatelessWidget {
  final ProfileModel profile;

  const ProfileCardWidget({Key? key, required this.profile}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => ProfileView(userId: profile.id));
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.whitecolor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade200, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: screenWidth(10),
              backgroundColor: AppColors.greyColor.withOpacity(0.2),
              backgroundImage: profile.imageUrl != null
                  ? CachedNetworkImageProvider(profile.imageUrl!)
                  : null,
              child: profile.imageUrl == null
                  ? Icon(Icons.person,
                      size: screenWidth(12), color: Colors.grey)
                  : null,
            ),
            SizedBox(height: screenHeight(80)),
            Text(
              profile.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: screenWidth(26),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: screenHeight(200)),
            Text(
              profile.desiredJob?.jobTitle ?? 'مهنة غير محددة',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: screenWidth(30),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: screenHeight(100)),
            Text(
              profile.governorate ?? 'مكان غير محدد',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: screenWidth(32),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
