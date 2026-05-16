import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'font_weight_helper.dart';

class AppTextStyles {

  /// Libre Caslon Text
  static TextStyle font40Bold = GoogleFonts.libreCaslonText(
    fontSize: 40.sp,
    fontWeight: FontWeightHelper.bold,
  );

  /// Montserrat
  static TextStyle font18SemiBold = GoogleFonts.montserrat(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.semiBold,
  );
  static TextStyle font36Bold = GoogleFonts.montserrat(
    fontSize: 36.sp,
    fontWeight: FontWeightHelper.bold,
  );
  static TextStyle font24maxBold = GoogleFonts.montserrat(
    fontSize: 24.sp,
    fontWeight: FontWeightHelper.maxBoldBold,
  );
  static TextStyle skipText = GoogleFonts.montserrat(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.semiBold,
    color: AppColors.black,
  );

  static TextStyle font16Medium = GoogleFonts.montserrat(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.medium,
  );
  static TextStyle font12Medium = GoogleFonts.montserrat(
    fontSize: 12.sp,
    fontWeight: FontWeightHelper.medium,
  );

  static TextStyle font14Regular = GoogleFonts.montserrat(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColors.grey2,

  );
  static TextStyle logoText = GoogleFonts.libreCaslonText(
    fontSize: 40.sp,
    fontWeight: FontWeightHelper.bold,
    color: AppColors.primaryColor,
  );
}