import 'package:flutter/material.dart';

import '../domain/auth_result.dart';
import '../domain/login_credentials.dart';
import 'login_form.dart';
import 'login_view.dart';

/// Controller responsibility: owns lifecycle, mutable form state, and
/// coordinates validation + authentication without knowing widget layout.
class LoginFormController extends State<LoginForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> handleSubmit() async {
    if (isLoading) return;

    final email = emailController.text.trim();
    final password = passwordController.text;

    final validationError = widget.validator.validateForm(
      email: email,
      password: password,
    );

    if (validationError != null) {
      setState(() => errorMessage = validationError);
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final result = await widget.authService.signIn(
      LoginCredentials(email: email, password: password),
    );

    if (!mounted) return;

    switch (result) {
      case AuthSuccess(:final userId):
        setState(() => isLoading = false);
        widget.onLoginSuccess(userId);
      case AuthFailure(:final message):
        setState(() {
          isLoading = false;
          errorMessage = message;
        });
    }
  }

  @override
  Widget build(BuildContext context) => LoginFormView(this);
}
