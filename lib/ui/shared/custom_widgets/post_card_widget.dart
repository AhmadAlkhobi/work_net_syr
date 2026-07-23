
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/models/post_model.dart';
import '../../../core/services/saved_service.dart';
import '../../views/job_application_view/job_application_view.dart';
import '../colors.dart';
import '../utils.dart';

class PostCardWidget extends StatelessWidget {
  final PostModel post;
  final SavedService savedService = Get.find();

  PostCardWidget({
    Key? key,
    required this.post,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: () {

        if (post.type == 'job_creation') {
          Get.to(() => JobApplicationView(post: post));
        } else {

          print("Navigating to user profile... (ensure post.userId exists)");
        }
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: EdgeInsets.all(screenWidth(25)),
        decoration: BoxDecoration(
            color: AppColors.whitecolor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade200, width: 1.5),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 5.0,
                  offset: Offset(0, 3))
            ]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: screenWidth(18),
                        backgroundColor: AppColors.greyColor.withOpacity(0.2),
                        backgroundImage: post.userImage != null
                            ? CachedNetworkImageProvider(post.userImage!)
                            : null,
                        child: post.userImage == null
                            ? Icon(Icons.person, color: Colors.grey)
                            : null,
                      ),
                      SizedBox(width: screenWidth(40)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(post.userName,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWidth(24))),
                            Text(
                              post.jobTitle ?? 'باحث عن عمل',
                              style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: screenWidth(28)),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(() => IconButton(
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                      icon: Icon(
                          savedService.isSaved(post.id)
                              ? Icons.bookmark
                              : Icons.bookmark_border_rounded,
                          color: savedService.isSaved(post.id)
                              ? AppColors.maincolor
                              : Colors.grey.shade500),
                      onPressed: () => savedService.toggleSaveStatus(post),
                    )),
              ],
            ),
            SizedBox(height: screenWidth(25)),
            Text(
              post.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: screenWidth(26),
                  color: Colors.black87,
                  height: 1.5),
            ),
            if (post.skills.isNotEmpty) ...[
              SizedBox(height: screenWidth(20)),
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: post.skills
                    .take(3)
                    .map((tag) => Chip(

                          label: Text(tag,
                              style: TextStyle(fontSize: screenWidth(30))),
                          backgroundColor: AppColors.maincolor.withOpacity(0.1),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        ))
                    .toList(),
              ),
            ],
            Divider(height: screenWidth(15)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(children: [
                    Icon(Icons.location_on_outlined,
                        color: Colors.grey.shade500, size: screenWidth(22)),
                    SizedBox(width: screenWidth(80)),
                    Text(post.governorate,
                        style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: screenWidth(28))),
                  ]),
                ),
                Text(
                  post.createdAt,
                  style: TextStyle(
                      color: Colors.grey.shade600, fontSize: screenWidth(28)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
