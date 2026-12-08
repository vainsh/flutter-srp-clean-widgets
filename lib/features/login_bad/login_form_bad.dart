import 'package:flutter/material.dart';

/// Anti-pattern example: one State class handles validation, auth API calls,
/// loading state, error banners, navigation, and declarative UI layout.
class LoginFormBad extends StatefulWidget {
  const LoginFormBad({super.key});

  @override
  State<LoginFormBad> createState() => _LoginFormBadState();
}

class _LoginFormBadState extends State<LoginFormBad> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // 1. Validation logic embedded directly inside UI State.
    if (!email.contains('@') || !email.contains('.')) {
      setState(() => _errorMessage = 'Please enter a valid email address.');
      return;
    }
    if (password.length < 8) {
      setState(
        () => _errorMessage = 'Password must be at least 8 characters long.',
      );
      return;
    }

    // 2. State orchestration mixed with simulated network/auth logic.
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    await Future<void>.delayed(const Duration(milliseconds: 500));

    final isAuthorized =
        email == 'dev@vainshlabs.com' && password == 'clean-widgets';

    if (!mounted) return;

    if (!isAuthorized) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Invalid email or password.';
      });
      return;
    }

    setState(() => _isLoading = false);

    // 3. Direct UI side-effects and navigation coupled into the form.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signed in via monolithic widget')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 4. Full layout tree living next to validation and network handling.
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Monolithic Login (SRP Violation)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'UI, validation, state, auth, and feedback all live in one class.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: 'Password',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  icon: Icon(
                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _isLoading ? null : _submit,
              child: _isLoading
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
