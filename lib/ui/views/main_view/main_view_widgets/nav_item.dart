import 'package:flutter/material.dart';

import '../../../shared/colors.dart';
import '../../../shared/utils.dart';

class NavItem extends StatelessWidget {
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;
  const NavItem(
      {required this.imagePath, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: EdgeInsets.all(screenWidth(40)),
        child: Image.asset(imagePath,
            width: screenWidth(16),
            height: screenWidth(16),
            color: isSelected ? AppColors.maincolor : AppColors.blackColor),
      ),
    );
  }
}
