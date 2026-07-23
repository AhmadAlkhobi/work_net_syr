
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/colors.dart';
import '../../../shared/utils.dart';

class SettingsToggleRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final RxBool controllerValue;
  final Function(bool) onChanged;
  final RxBool? isLoading;

  const SettingsToggleRow({
    Key? key,
    required this.icon,
    required this.text,
    required this.controllerValue,
    required this.onChanged,
    this.isLoading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenWidth(6.5),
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
          Obx(() {

            if (isLoading != null && isLoading!.value) {
              return SizedBox(
                width: 25,
                height: 25,
                child: Center(
                    child: CircularProgressIndicator(
                        strokeWidth: 2.0, color: AppColors.maincolor)),
              );
            }

            return Transform.scale(
              scale: 0.8,
              child: Switch(
                value: controllerValue.value,
                onChanged: onChanged,
                activeColor: AppColors.maincolor,
              ),
            );
          }),
        ],
      ),
    );
  }
}
