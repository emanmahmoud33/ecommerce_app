import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'social_login_button.dart';

class SocialLoginSection extends StatelessWidget {

  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        SocialLoginButton(

          onTap: () {

          },

          child: Image.asset(
            'assets/images/google.png',

            width: 24.w,
          ),
        ),

        SizedBox(width: 18.w),

        SocialLoginButton(

          onTap: () {

          },

          child: Image.asset(
            'assets/images/apple.png',

            width: 24.w,
          ),
        ),

        SizedBox(width: 18.w),

        SocialLoginButton(

          onTap: () {

          },

          child: Image.asset(
            'assets/images/facebook.png',

            width: 24.w,
          ),
        ),
      ],
    );
  }
}