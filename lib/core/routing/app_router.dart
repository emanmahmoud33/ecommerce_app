import 'package:ecommerce_app/features/auth/presentation/views/forgot_password_view.dart';
import 'package:ecommerce_app/features/auth/presentation/views/signup_view.dart';
import 'package:flutter/material.dart';

import '../../features/auth/presentation/views/login_view.dart';
import '../../features/onboarding/presentation/views/onboarding_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';

import 'routes.dart';

class AppRouter {

  Route generateRoute(RouteSettings settings) {

    switch (settings.name) {

      // case Routes.splash:
      //
      //   return MaterialPageRoute(
      //     builder: (_) => const SplashView(),
      //   );

      case Routes.onboarding:

        return MaterialPageRoute(
          builder: (_) => const OnboardingView(),
        );

      case Routes.login:

        return MaterialPageRoute(
          builder: (_) => const LoginView(),
        );
      case Routes.signup:

        return MaterialPageRoute(
          builder: (_) => const SignupView(),
        );
      case Routes.forgotpassword:

        return MaterialPageRoute(
          builder: (_) => const ForgotPasswordView(),
        );
      default:

        return MaterialPageRoute(
          builder: (_) => const Scaffold(),
        );
    }
  }
}