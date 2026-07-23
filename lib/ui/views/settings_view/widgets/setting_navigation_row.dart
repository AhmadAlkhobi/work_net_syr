
import 'package:flutter/material.dart';

import '../../../shared/colors.dart';
import '../../../shared/utils.dart';

class SettingsNavigationRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const SettingsNavigationRow({
    Key? key,
    required this.icon,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(

        height: screenWidth(6.4),

        padding: EdgeInsets.symmetric(horizontal: screenWidth(25)),

        decoration: BoxDecoration(
          color: AppColors.greyColor.withOpacity(0.15),
          borderRadius: BorderRadius.circular(15),
        ),

        child: Row(
          children: [
            Icon(icon, color: AppColors.blackColor),
            SizedBox(width: screenWidth(25)),
            Text(text),
            Spacer(),
            Icon(Icons.chevron_right,
                color: Color.fromARGB(199, 158, 158, 158)),
          ],
        ),
      ),
    );
  }
}
