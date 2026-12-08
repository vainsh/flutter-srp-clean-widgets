import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_srp_clean_widgets/features/login_good/data/auth_service.dart';
import 'package:flutter_srp_clean_widgets/features/login_good/domain/auth_result.dart';
import 'package:flutter_srp_clean_widgets/features/login_good/domain/login_credentials.dart';
import 'package:flutter_srp_clean_widgets/features/login_good/presentation/login_form.dart';

class FakeAuthService implements AuthService {
  FakeAuthService(this.result);

  final AuthResult result;
  LoginCredentials? lastCredentials;

  @override
  Future<AuthResult> signIn(LoginCredentials credentials) async {
    lastCredentials = credentials;
    return result;
  }
}

void main() {
  testWidgets('shows validation error without calling AuthService', (
    tester,
  ) async {
    final fakeAuth = FakeAuthService(const AuthSuccess(userId: 'usr_1'));
    String? signedInUser;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoginForm(
            authService: fakeAuth,
            onLoginSuccess: (id) => signedInUser = id,
          ),
        ),
      ),
    );

    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pump();

    expect(find.text('Email is required.'), findsOneWidget);
    expect(fakeAuth.lastCredentials, isNull);
    expect(signedInUser, isNull);
  });

  testWidgets('invokes onLoginSuccess when AuthService succeeds', (
    tester,
  ) async {
    final fakeAuth = FakeAuthService(const AuthSuccess(userId: 'usr_42'));
    String? signedInUser;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoginForm(
            authService: fakeAuth,
            onLoginSuccess: (id) => signedInUser = id,
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField).first, 'dev@vainshlabs.com');
    await tester.enterText(find.byType(TextField).last, 'clean-widgets');
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    expect(fakeAuth.lastCredentials?.email, 'dev@vainshlabs.com');
    expect(signedInUser, 'usr_42');
    expect(find.byKey(const Key('login_error_text')), findsNothing);
  });

  testWidgets('displays error message when AuthService returns failure', (
    tester,
  ) async {
    final fakeAuth = FakeAuthService(
      const AuthFailure(message: 'Invalid credentials.'),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoginForm(authService: fakeAuth, onLoginSuccess: (_) {}),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField).first, 'dev@vainshlabs.com');
    await tester.enterText(find.byType(TextField).last, 'wrong-password');
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    expect(find.text('Invalid credentials.'), findsOneWidget);
  });
}
