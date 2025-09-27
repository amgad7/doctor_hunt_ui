import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final Color? borderColor;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final double? width;
  final int? maxLines;
  final bool? isPassword;
  const CustomTextField({
    super.key,
    this.hintText,
    this.borderColor,
    this.suffixIcon,
    this.width,
    this.isPassword,
    this.controller,
    this.validator,
    this.maxLines,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 331.w,
      child: TextFormField(
        keyboardType: keyboardType ?? TextInputType.text,
        maxLines: maxLines ?? 1,
        controller: controller,
        validator: validator,
        obscureText: isPassword ?? false,
        cursorColor: AppColors.primaryColor,
        style: TextStyle(
          color: AppColors.black,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide:  BorderSide(color: Colors.grey
            )

          ),
          hintText: hintText ?? "",
          contentPadding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 18),
          filled: true,
          fillColor: AppColors.white,
          suffixIcon: suffixIcon,
          prefixIcon: Icon(Icons.search,color: AppColors.lightGrey)

        ),
      ),
    );
  }
}
