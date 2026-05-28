import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CustomAuthButton extends StatelessWidget {

  final String text;

  final VoidCallback onPressed;

  const CustomAuthButton({
    super.key,

    required this.text,

    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      width: double.infinity,

      height: 56.h,

      child: ElevatedButton(

        onPressed: onPressed,

        style: ElevatedButton.styleFrom(

          backgroundColor: AppColors.primaryColor,

          elevation: 0,

          shape: RoundedRectangleBorder(

            borderRadius: BorderRadius.circular(4.r),
          ),
        ),

        child: Text(
          text,

          style: AppTextStyles.font18SemiBold.copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}