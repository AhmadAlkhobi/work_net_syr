
import 'package:flutter/material.dart';

import '../../../../shared/colors.dart';
import '../../../../shared/utils.dart';

class ProfileInfoCard extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback? onEdit;

  const ProfileInfoCard({
    Key? key,
    required this.title,
    required this.child,
    this.onEdit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.greyColor.withOpacity(0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: EdgeInsets.only(bottom: screenWidth(25)),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth(25), vertical: screenWidth(30)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                      fontSize: screenWidth(20), fontWeight: FontWeight.bold),
                ),

                if (onEdit != null)
                  IconButton(
                    icon: Icon(Icons.edit_outlined,
                        color: AppColors.maincolor, size: screenWidth(18)),

                    onPressed: onEdit,

                    tooltip: 'تعديل',
                    constraints: BoxConstraints(),
                    padding: EdgeInsets.zero,
                  )
              ],
            ),
            if (onEdit != null)
              Divider(height: screenWidth(15), color: Colors.grey.shade300)
            else
              SizedBox(height: screenWidth(30)),
            child,
          ],
        ),
      ),
    );
  }
}
