import 'package:ecommerce_app/core/theme/font_weight_helper.dart';
import 'package:ecommerce_app/core/utils/app_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/dependency_injection.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_auth_button.dart';
import '../../data/apis/auth_api_service.dart';
import '../../data/models/register_request_body.dart';
import '../../data/repos/auth_repo.dart';
import '../../logic/register_cubit.dart';
import '../widgets/auth_divider_section.dart';
import '../widgets/auth_header.dart';
import '../widgets/custom_auth_text_field.dart';
import '../widgets/social_login_section.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();

    passwordController.dispose();

    confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(

              create: (context) => RegisterCubit(
                getIt<AuthRepo>(),
              ),


        child: BlocConsumer<RegisterCubit, RegisterState>(

            listener: (context, state) {
              if (state is RegisterSuccess) {

                ScaffoldMessenger.of(context).showSnackBar(

                  const SnackBar(
                    content: Text('Register Success'),
                  ),
                );

                Navigator.pushReplacementNamed(

                  context,

                  Routes.login,
                );
              }

              if (state is RegisterError) {
                ScaffoldMessenger.of(context).showSnackBar(

                  SnackBar(
                    content: Text(state.error),
                  ),
                );
              }
            },

            builder: (context, state) {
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

                            const AuthHeader(
                              title: 'Create an\naccount',
                            ),

                            SizedBox(height: 40.h),

                            CustomAuthTextField(

                              controller: emailController,

                              hintText: 'Username or Email',

                              prefixIcon: Icons.person,

                              validator: AppValidators.validateEmail,
                            ),

                            SizedBox(height: 24.h),

                            CustomAuthTextField(

                              hintText: 'Password',

                              prefixIcon: Icons.lock,

                              controller: passwordController,

                              validator: AppValidators.validatePassword,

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

                            SizedBox(height: 24.h),

                            CustomAuthTextField(

                              hintText: 'Confirm Password',

                              prefixIcon: Icons.lock,

                              controller: confirmPasswordController,

                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please confirm your password';
                                }

                                if (value != passwordController.text) {
                                  return 'Passwords do not match';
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

                            SizedBox(height: 18.h),

                            RichText(

                              text: TextSpan(

                                style: AppTextStyles.font14Regular.copyWith(
                                  color: AppColors.grey,
                                ),

                                children: [

                                  const TextSpan(
                                    text: 'By clicking the ',
                                  ),

                                  TextSpan(

                                    text: 'Register',

                                    style: AppTextStyles.font14Regular.copyWith(
                                      color: AppColors.primaryColor,
                                    ),
                                  ),

                                  const TextSpan(
                                    text: ' button, you agree\nto the public offer',
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 32.h),
                            state is RegisterLoading

                                ? const Center(
                              child: CircularProgressIndicator(),
                            ) : CustomAuthButton(

                              text: 'Create Account',

                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  context.read<RegisterCubit>().register(

                                    RegisterRequestBody(

                                      name: 'Eman',

                                      email: emailController.text,

                                      password: passwordController.text,

                                      avatar: 'https://picsum.photos/800',
                                    ),
                                  );
                                }
                              },
                            ),

                            SizedBox(height: 40.h),

                            const AuthDividerSection(
                              text: '- OR Continue with -',
                            ),

                            SizedBox(height: 30.h),

                            const SocialLoginSection(),

                            SizedBox(height: 20.h),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [

                                Text(
                                  'I Already Have an Account ',

                                  style: AppTextStyles.font14Regular.copyWith(
                                    color: AppColors.grey2,
                                    fontWeight: FontWeightHelper.medium,
                                  ),
                                ),

                                GestureDetector(

                                  onTap: () {
                                    Navigator.pop(context);
                                  },

                                  child: Text(
                                    'Login',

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
                            SizedBox(height: 40.h),

                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
        ),
    );
  }
}