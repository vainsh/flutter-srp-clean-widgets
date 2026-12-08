import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_srp_clean_widgets/features/login_good/domain/login_validator.dart';

void main() {
  const validator = LoginValidator();

  group('LoginValidator', () {
    test('returns error when email is empty', () {
      expect(validator.validateEmail('   '), 'Email is required.');
    });

    test('returns error when email format is invalid', () {
      expect(
        validator.validateEmail('not-an-email'),
        'Please enter a valid email address.',
      );
    });

    test('returns null for valid email with surrounding whitespace', () {
      expect(validator.validateEmail('  dev@vainshlabs.com  '), isNull);
    });

    test('returns error when password is shorter than 8 characters', () {
      expect(
        validator.validatePassword('1234567'),
        'Password must be at least 8 characters long.',
      );
    });

    test('returns null when both email and password are valid', () {
      expect(
        validator.validateForm(
          email: 'dev@vainshlabs.com',
          password: 'clean-widgets',
        ),
        isNull,
      );
    });
  });
}
