import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/font_weight_helper.dart';

class OnboardingPageItem extends StatelessWidget {

  final String image;
  final String title;
  final String description;

  const OnboardingPageItem({
    super.key,

    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,

        children: [

          Image.asset(
            image,

            height: 300.h,
          ),

          SizedBox(height: 60.h),

          Text(
            title,

            style: AppTextStyles.font24maxBold = GoogleFonts.montserrat(
              fontSize: 24.sp,
              fontWeight: FontWeightHelper.maxBold,
              color: AppColors.black,
            ),
          ),

          SizedBox(height: 16.h),

          Text(
            description,

            textAlign: TextAlign.center,

            style: AppTextStyles.font18SemiBold = GoogleFonts.montserrat(
              fontSize: 18.sp,
              fontWeight: FontWeightHelper.semiBold,
              color: AppColors.grey
            ),
          ),
        ],
      ),
    );
  }
}