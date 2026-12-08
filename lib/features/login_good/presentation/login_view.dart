import 'package:flutter/material.dart';

import '../../../core/widget_view.dart';
import 'login_controller.dart';
import 'login_form.dart';
import 'widgets/password_field.dart';

/// View responsibility: pure declarative UI bound to [LoginFormController].
/// Changes only when visual layout, spacing, or typography change.
class LoginFormView extends WidgetView<LoginForm, LoginFormController> {
  const LoginFormView(super.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Clean Login (SRP + WidgetView)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Controller handles state & auth; View renders declarative UI.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.emailController,
              enabled: !controller.isLoading,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            PasswordField(
              controller: controller.passwordController,
              enabled: !controller.isLoading,
              onSubmitted: controller.handleSubmit,
            ),
            if (controller.errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                controller.errorMessage!,
                key: const Key('login_error_text'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              key: const Key('login_submit_button'),
              onPressed: controller.isLoading ? null : controller.handleSubmit,
              child: controller.isLoading
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Sign In'),
            ),
          ],
        ),
      ),
    );
  }
}
