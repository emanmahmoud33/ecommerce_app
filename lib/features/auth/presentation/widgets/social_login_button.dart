import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';

class SocialLoginButton extends StatelessWidget {

  final Widget child;

  final VoidCallback onTap;

  const SocialLoginButton({
    super.key,

    required this.child,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        width: 60.w,
        height: 60.h,

        decoration: BoxDecoration(

          shape: BoxShape.circle,

          color: Color(0xFFFCF3F6),

          border: Border.all(
            color: AppColors.primaryColor.withOpacity(0.5),
            width: 2,
          ),
        ),

        child: Center(
          child: child,
        ),
      ),
    );
  }
}