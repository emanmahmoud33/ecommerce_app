import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_auth_button.dart';
import '../widgets/auth_header.dart';
import '../widgets/custom_auth_text_field.dart';

class ForgotPasswordView extends StatefulWidget {

  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() =>
      _ForgotPasswordViewState();
}

class _ForgotPasswordViewState
    extends State<ForgotPasswordView> {

  final emailController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {

    emailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.white,

      resizeToAvoidBottomInset: true,

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding: EdgeInsets.symmetric(horizontal: 28.w),

            child: Form(

              key: formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  SizedBox(height: 40.h),

                  const AuthHeader(
                    title: 'Forgot\npassword?',
                  ),

                  SizedBox(height: 40.h),

                  CustomAuthTextField(

                    controller: emailController,

                    hintText: 'Enter your email address',

                    prefixIcon: Icons.email,

                    validator: (value) {

                      if (value == null || value.isEmpty) {

                        return 'Please enter your email';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 20.h),

                  RichText(

                    text: TextSpan(

                      style: AppTextStyles.font14Regular.copyWith(
                        color: AppColors.grey,
                        height: 1.6,
                      ),

                      children: [

                        TextSpan(

                          text: '* ',

                          style: AppTextStyles.font14Regular.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),

                        const TextSpan(
                          text:
                          'We will send you a message to set or reset your new password',
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 50.h),

                  CustomAuthButton(

                    text: 'Submit',

                    onPressed: () {

                      if (formKey.currentState!.validate()) {

                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}