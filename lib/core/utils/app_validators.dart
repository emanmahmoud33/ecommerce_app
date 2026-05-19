class AppValidators {

  static String? validateEmail(String? value) {

    if (value == null || value.trim().isEmpty) {

      return 'Please enter your email';
    }

    final emailRegex = RegExp(

      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (!emailRegex.hasMatch(value)) {

      return 'Please enter a valid email';
    }

    return null;
  }

  static String? validatePassword(String? value) {

    if (value == null || value.isEmpty) {

      return 'Please enter your password';
    }

    if (value.length < 8) {

      return 'Password must be at least 8 characters';
    }

    final passwordRegex = RegExp(

      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9]).{8,}$',
    );

    if (!passwordRegex.hasMatch(value)) {

      return
        'Password must contain:\n'
            'Uppercase, lowercase, number';
    }

    return null;
  }

  static String? validateRequired(
      String? value,
      String fieldName,
      ) {

    if (value == null || value.trim().isEmpty) {

      return 'Please enter your $fieldName';
    }

    return null;
  }
}