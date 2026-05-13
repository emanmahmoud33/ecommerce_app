import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';

class CustomPageIndicator extends StatelessWidget {

  final int currentIndex;

  final int itemCount;

  const CustomPageIndicator({
    super.key,

    required this.currentIndex,

    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      children: List.generate(

        itemCount,

            (index) {

          return Container(

            margin: EdgeInsets.only(right: 6.w),

            width: currentIndex == index
                ? 24.w
                : 8.w,

            height: 8.h,

            decoration: BoxDecoration(

              color: currentIndex == index
                  ? AppColors.black
                  : Colors.grey.shade300,

              borderRadius: BorderRadius.circular(12.r),
            ),
          );
        },
      ),
    );
  }
}