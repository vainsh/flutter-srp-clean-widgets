import 'package:flutter/material.dart';

import '../data/auth_service.dart';
import '../domain/login_validator.dart';
import 'login_controller.dart';

/// Public entry point for the SRP-compliant login form.
/// Dependencies are injected instead of hard-coded inside State.
class LoginForm extends StatefulWidget {
  const LoginForm({
    required this.authService,
    required this.onLoginSuccess,
    this.validator = const LoginValidator(),
    super.key,
  });

  final AuthService authService;
  final LoginValidator validator;
  final ValueChanged<String> onLoginSuccess;

  @override
  State<LoginForm> createState() => LoginFormController();
}
