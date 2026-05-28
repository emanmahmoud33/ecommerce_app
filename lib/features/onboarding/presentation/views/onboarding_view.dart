import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/storage/shared_pref_helper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/onboarding_data.dart';
import '../widgets/custom_page_indicator.dart';
import '../widgets/onboarding_page_item.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {

  late PageController pageController;

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    pageController = PageController();
  }

  @override
  void dispose() {

    pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(

          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 20.h,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  RichText(

                    text: TextSpan(

                      children: [

                        TextSpan(

                          text: '${currentIndex + 1}',

                          style: AppTextStyles.font18SemiBold.copyWith(
                            color: AppColors.black,
                          ),
                        ),

                        TextSpan(

                          text: '/3',

                          style: AppTextStyles.font18SemiBold.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  GestureDetector(

                    onTap: () {

                      pageController.animateToPage(

                        onboardingData.length - 1,

                        duration: const Duration(milliseconds: 400),

                        curve: Curves.easeInOut,
                      );
                    },

                    child: Text(
                      'Skip',

                      style: AppTextStyles.skipText,
                    ),
                  ),
                ],
              ),
            ),



            Expanded(
              child: PageView.builder(

                controller: pageController,

                onPageChanged: (index) {

                  setState(() {

                    currentIndex = index;

                  });
                },

                itemCount: onboardingData.length,

                itemBuilder: (context, index) {

                  final item = onboardingData[index];

                  return OnboardingPageItem(

                    image: item.image,

                    title: item.title,

                    description: item.description,
                  );

                },
              ),

            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
                vertical: 30.h,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  currentIndex == 0

                      ? SizedBox(width: 40.w)

                      : GestureDetector(

                    onTap: () {

                      pageController.previousPage(

                        duration: const Duration(milliseconds: 400),

                        curve: Curves.easeInOut,
                      );
                    },

                    child: Text(
                      'Prev',

                      style: AppTextStyles.font18SemiBold.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  /// indicators

                  CustomPageIndicator(

                    currentIndex: currentIndex,

                    itemCount: onboardingData.length,
                  ),

                  /// next

                  GestureDetector(

                    onTap: () async {

                      if (currentIndex == onboardingData.length - 1) {
                        await SharedPrefHelper
                            .setOnboardingSeen();
                        Navigator.pushReplacementNamed(
                          context,
                          Routes.login,
                        );

                      } else {

                        pageController.nextPage(

                          duration: const Duration(milliseconds: 400),

                          curve: Curves.easeInOut,
                        );
                      }
                    },

                    child: Text(
                      'Next',

                      style: AppTextStyles.font18SemiBold.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}