import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../../core/data/models/notification_model.dart';
import '../../../shared/colors.dart';
import '../../../shared/custom_widgets/custom_container_button.dart';
import '../../../shared/utils.dart';


class NotificationCard extends StatelessWidget {
  final NotificationModel notification;

  const NotificationCard({Key? key, required this.notification})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(screenWidth(25)),
      decoration: BoxDecoration(
        color: notification.isRead
            ? AppColors.greyColor.withOpacity(0.08)
            : AppColors.whitecolor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: notification.isRead
              ? Colors.transparent
              : AppColors.maincolor.withOpacity(0.5),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          if (!notification.isRead)
            Align(
              alignment: Alignment.centerLeft,
              child: Text("التمييز كمقروءة",
                  style: TextStyle(
                      color: AppColors.maincolor, fontSize: screenWidth(30))),
            ),

          if (!notification.isRead) SizedBox(height: screenWidth(30)),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Expanded(
                child: _buildRichText(notification.body),
              ),
              SizedBox(width: screenWidth(30)),
              if (notification.relatedUser != null)
                CircleAvatar(
                  radius: screenWidth(18),

                ),
            ],
          ),

          SizedBox(height: screenWidth(25)),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                timeago.format(notification.createdAt, locale: 'ar'),
                style: TextStyle(color: Colors.grey, fontSize: screenWidth(28)),
              ),
              if (notification.postId != null)
                SizedBox(
                  height: screenWidth(10),
                  width: screenWidth(3.5),
                  child: customButton(
                    text: "عرض المنشور",
                    onTap: () {

                      print("Navigate to post: ${notification.postId}");
                    },
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRichText(String text) {
    final parts = text.split(RegExp(r"(قام '|قام )| بنشر| بحجز"));
    if (parts.length < 2) {
      return Text(text,
          style: TextStyle(fontSize: screenWidth(25), height: 1.5));
    }

    final userPart = parts[0].replaceAll("قام", "").trim();

    final actionPart = text.substring(parts[0].length);

    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: screenWidth(25),
          height: 1.5,
          color: Colors.black,
        ),
        children: [
          TextSpan(text: "قام "),
          TextSpan(
              text: userPart, style: TextStyle(fontWeight: FontWeight.bold)),
          TextSpan(text: actionPart),
        ],
      ),
    );
  }
}
