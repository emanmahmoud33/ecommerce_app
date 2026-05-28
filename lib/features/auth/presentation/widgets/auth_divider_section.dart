import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AuthDividerSection extends StatelessWidget {

  final String text;

  const AuthDividerSection({
    super.key,

    required this.text,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      children: [

        Expanded(
          child: Divider(
            color: Colors.grey,
            thickness: 0,
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),

          child: Text(
            text,

            style: AppTextStyles.font16Medium.copyWith(
              color: AppColors.grey2,
            ),
          ),
        ),

        Expanded(
          child: Divider(
            color: Colors.grey,
            thickness: 0,
          ),
        ),
      ],
    );
  }
}