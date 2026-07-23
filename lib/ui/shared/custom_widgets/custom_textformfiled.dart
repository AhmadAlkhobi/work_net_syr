import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../colors.dart';
import '../utils.dart';

class CustomTextFormField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final Function(String)? onChanged;
  final VoidCallback? toggleVisibility;
  final bool showVisibilityIcon;
  final int maxLines;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  const CustomTextFormField({
    super.key,
    this.hintText,
    this.controller,
    this.validator,
    this.obscureText = false,
    this.onChanged,
    this.toggleVisibility,
    this.showVisibilityIcon = false,
    this.maxLines = 1,
    this.keyboardType,
    this.inputFormatters,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      controller: controller,
      obscureText: obscureText,
      obscuringCharacter: '*',
      validator: validator,
      onChanged: onChanged,
      cursorColor: AppColors.maincolor,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        contentPadding: EdgeInsets.symmetric(
          vertical: screenWidth(40),
          horizontal: screenWidth(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Color.fromARGB(255, 253, 246, 254),
            width: 0,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey, fontSize: screenWidth(22)),
        fillColor: Color.fromARGB(34, 158, 158, 158),
        filled: true,
        suffixIcon: showVisibilityIcon
            ? IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Color.fromARGB(140, 158, 158, 158),
                ),
                onPressed: toggleVisibility,
              )
            : null,
      ),
    );
  }
}
