import 'package:ecommerce_app/core/theme/font_weight_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_auth_button.dart';
import '../widgets/auth_divider_section.dart';
import '../widgets/auth_header.dart';
import '../widgets/custom_auth_text_field.dart';
import '../widgets/social_login_section.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;
  @override

  void dispose() {

    emailController.dispose();

    passwordController.dispose();


    super.dispose();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.white,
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

                  const AuthHeader(title: 'Welcome\nBack!'),
                  SizedBox(height: 60.h),

                  CustomAuthTextField(

                    controller: emailController,

                    hintText: 'Username or Email',

                    prefixIcon: Icons.person,

                    validator: (value) {

                      if (value == null || value.isEmpty) {

                        return 'Please enter your email';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 24.h),

                  CustomAuthTextField(

                    hintText: 'Password',

                    prefixIcon: Icons.lock,
                    controller: passwordController,

                    validator: (value) {

                      if (value == null || value.isEmpty) {

                        return 'Please enter your password';
                      }

                      if (value.length < 6) {

                        return 'Password must be at least 6 characters';
                      }

                      return null;
                    },

                    obscureText: !isPasswordVisible,

                    suffixIcon: IconButton(

                      onPressed: () {

                        setState(() {

                          isPasswordVisible = !isPasswordVisible;

                        });
                      },

                      icon: Icon(

                        isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,

                        color: AppColors.grey,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),

                  Align(
                    alignment: Alignment.centerRight,

                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          Routes.forgotpassword,
                        );
                      },

                      child: Text(
                        'Forgot Password?',
                        style: AppTextStyles.font12Medium.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),

                  CustomAuthButton(text: 'Login',onPressed: () {

                    if (formKey.currentState!.validate()) {

                    }
                  },),
                  SizedBox(height: 40.h),

                  const AuthDividerSection(
                    text: '- OR Continue with -',
                  ),
                  SizedBox(height: 30.h),

                  const SocialLoginSection(),
                  SizedBox(height: 30.h),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      Text(
                        'Create An Account ',

                        style: AppTextStyles.font14Regular.copyWith(
                          color: AppColors.grey2,
                          fontWeight: FontWeightHelper.medium

                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          Navigator.pushNamed(
                            context,
                            Routes.signup,
                          );
                        },

                        child: Text(
                          'Sign Up',

                          style: AppTextStyles.font16Medium.copyWith(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeightHelper.bold,

                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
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
