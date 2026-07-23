
import 'package:flutter/material.dart';

import '../../../../core/enums/bottom_navigation_bar.dart';
import '../../../shared/colors.dart';
import '../../../shared/utils.dart';
import 'nav_item.dart';

class CustomNavigationBar extends StatelessWidget {
  final BottomNavigationEnum selected;
  final Function(BottomNavigationEnum, int) mainTap;

  const CustomNavigationBar(
      {super.key, required this.selected, required this.mainTap});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      elevation: 1.0,
      color: AppColors.whitecolor,
      child: SizedBox(
        height: 55.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NavItem(
                  onTap: () => mainTap(BottomNavigationEnum.PROFILE, 0),
                  imagePath: 'assets/images/pngs/personal_icon.png',
                  isSelected: selected == BottomNavigationEnum.PROFILE,
                ),
                SizedBox(
                  width: screenWidth(14),
                ),
                NavItem(
                  onTap: () => mainTap(BottomNavigationEnum.BOOKED, 1),
                  imagePath: 'assets/images/pngs/save_icon.png',
                  isSelected: selected == BottomNavigationEnum.BOOKED,
                ),
              ],
            ),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NavItem(
                  onTap: () => mainTap(BottomNavigationEnum.SAVED, 2),
                  imagePath: 'assets/images/pngs/Save.png',
                  isSelected: selected == BottomNavigationEnum.SAVED,
                ),
                SizedBox(
                  width: screenWidth(14),
                ),
                NavItem(
                  onTap: () => mainTap(BottomNavigationEnum.HOME, 3),
                  imagePath: 'assets/images/pngs/home_icon.png',
                  isSelected: selected == BottomNavigationEnum.HOME,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
