import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CustomAuthTextField extends StatelessWidget {

  final String hintText;

  final IconData prefixIcon;

  final Widget? suffixIcon;

  final bool obscureText;
  final String? Function(String?)? validator;

  final TextEditingController? controller;

  const CustomAuthTextField({
    super.key,

    required this.hintText,

    required this.prefixIcon,

    this.suffixIcon,

    this.obscureText = false,
    this.validator,

    this.controller,
  });

  @override
  Widget build(BuildContext context) {


    return TextFormField(
      controller: controller,

      validator: validator,
      obscureText: obscureText,

      decoration: InputDecoration(
        filled: true,

        fillColor: AppColors.grey3,

        hintText: hintText,

        hintStyle: AppTextStyles.font12Medium.copyWith(
          color: AppColors.grey2,
        ),

        prefixIcon: Icon(
          prefixIcon,
          color: AppColors.grey2,
          size: 22.sp,
        ),

        suffixIcon: suffixIcon,

        // filled: true,
        //
        // fillColor: Colors.transparent,

        contentPadding: EdgeInsets.symmetric(
          vertical: 20.h,
        ),

        enabledBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(14.r),

          borderSide: BorderSide(
            color: Colors.grey.shade400,
          ),
        ),

        focusedBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(10.r),

          borderSide: const BorderSide(
            color: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }
}