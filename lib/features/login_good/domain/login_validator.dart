/// Pure Dart validator with zero Flutter framework imports.
/// Changes only when credential formatting rules change.
class LoginValidator {
  const LoginValidator();

  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  String? validateEmail(String rawEmail) {
    final email = rawEmail.trim();
    if (email.isEmpty) {
      return 'Email is required.';
    }
    if (!_emailPattern.hasMatch(email)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password is required.';
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    return null;
  }

  String? validateForm({required String email, required String password}) {
    return validateEmail(email) ?? validatePassword(password);
  }
}
