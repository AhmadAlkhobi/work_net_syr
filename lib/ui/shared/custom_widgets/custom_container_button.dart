import 'package:flutter/material.dart';

import '../colors.dart';
import '../utils.dart';

class customButton extends StatelessWidget {
  final VoidCallback? onTap;

  final String text;
  final Color? color;
  final Color? colorText;
  final Color? colorBorder;
  final bool? boldText;
  final double? fontSize;
  const customButton({
    super.key,
    this.onTap,
    required this.text,
    this.color,
    this.colorText,
    this.colorBorder,
    this.boldText = false,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: color ?? AppColors.maincolor,
            border: Border.all(
                width: screenWidth(380),
                color: colorBorder ?? Colors.transparent)),
        width: screenWidth(1.15),
        height: screenWidth(8.5),
        child: Center(
            child: Text(
          text,
          style: TextStyle(
            color: colorText ?? Colors.white,
            fontWeight: boldText! ? FontWeight.bold : FontWeight.normal,
            fontSize: fontSize,
          ),
        )),
      ),
    );
  }
}
