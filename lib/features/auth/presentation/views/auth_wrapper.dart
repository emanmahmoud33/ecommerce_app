import 'package:flutter/material.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/storage/shared_pref_helper.dart';


class AuthWrapper extends StatefulWidget {

  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() =>
      _AuthWrapperState();
}

class _AuthWrapperState
    extends State<AuthWrapper> {

  @override
  void initState() {

    super.initState();

    checkUserLoggedIn();
  }

  void checkUserLoggedIn() async {

    final token =
    await SecureStorageService.getAccessToken();

    final onboardingSeen =
    await SharedPrefHelper.isOnboardingSeen();

    if (!mounted) return;

    if (!onboardingSeen) {

      Navigator.pushReplacementNamed(

        context,

        Routes.onboarding,
      );

    } else if (token != null) {

      Navigator.pushReplacementNamed(

        context,

        Routes.home,
      );

    } else {

      Navigator.pushReplacementNamed(

        context,

        Routes.login,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return const Scaffold(

      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}