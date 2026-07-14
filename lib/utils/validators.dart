class Validators {
  static String? requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? email(String? value) {
    final emptyMessage = requiredField(value, 'Email');
    if (emptyMessage != null) return emptyMessage;

    final emailRegex = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value!.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? password(String? value) {
    final emptyMessage = requiredField(value, 'Password');
    if (emptyMessage != null) return emptyMessage;

    if (value!.length < 6) return 'Use at least 6 characters';
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Use at least 1 uppercase letter';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=/\\]').hasMatch(value)) {
      return 'Use at least 1 special character';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    final emptyMessage = requiredField(value, 'Confirm password');
    if (emptyMessage != null) return emptyMessage;
    if (value != password) return 'Passwords do not match';
    return null;
  }
}
