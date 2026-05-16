import 'package:ecommerce_app/core/theme/font_weight_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AuthHeader extends StatelessWidget {

  final String title;

  const AuthHeader({
    super.key,

    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Text(
      title,

      style: AppTextStyles.font36Bold.copyWith(
        fontSize: 36.sp,
        color: AppColors.black,
        fontWeight: FontWeightHelper.bold
      ),
    );
  }
}