// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/routing/routes.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../../../../core/theme/app_text_styles.dart';
//
// class SplashView extends StatefulWidget {
//   const SplashView({super.key});
//
//   @override
//   State<SplashView> createState() => _SplashViewState();
// }
//
// class _SplashViewState extends State<SplashView> {
//
//   @override
//   void initState() {
//     super.initState();
//
//     Future.delayed(
//       const Duration(seconds: 2),
//           () {
//             Navigator.pushReplacementNamed(
//                 context,
//                 Routes.onboarding,);
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//
//       body: SafeArea(
//         child: Center(
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisSize: MainAxisSize.min,
//
//             children: [
//
//               Image.asset(
//                 'assets/images/logo.png',
//
//                 width: 80.w,
//               ),
//
//               SizedBox(width: 12.w),
//
//               Text(
//                 'Stylish',
//
//                 style: AppTextStyles.logoText,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }