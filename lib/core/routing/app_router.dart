import 'package:flutter/material.dart';

import '../../features/login/presentation/view/login_view.dart';
import '../../features/onboarding/presentation/views/onboarding_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';

import 'routes.dart';

class AppRouter {

  Route generateRoute(RouteSettings settings) {

    switch (settings.name) {

      case Routes.splash:

        return MaterialPageRoute(
          builder: (_) => const SplashView(),
        );

      case Routes.onboarding:

        return MaterialPageRoute(
          builder: (_) => const OnboardingView(),
        );

      case Routes.login:

        return MaterialPageRoute(
          builder: (_) => const LoginView(),
        );
      default:

        return MaterialPageRoute(
          builder: (_) => const Scaffold(),
        );
    }
  }
}