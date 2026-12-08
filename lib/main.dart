import 'package:flutter/material.dart';

import 'features/login_bad/login_form_bad.dart';
import 'features/login_good/data/auth_service.dart';
import 'features/login_good/presentation/login_form.dart';

void main() {
  runApp(const SrpCleanWidgetsApp());
}

class SrpCleanWidgetsApp extends StatelessWidget {
  const SrpCleanWidgetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter SRP & WidgetView Demo',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const SrpComparisonScreen(),
    );
  }
}

class SrpComparisonScreen extends StatelessWidget {
  const SrpComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter SRP & WidgetView'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Good (SRP + WidgetView)'),
              Tab(text: 'Bad (Monolithic Widget)'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: LoginForm(
                  authService: const DemoAuthService(),
                  onLoginSuccess: (userId) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Signed in user: $userId')),
                    );
                  },
                ),
              ),
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: const LoginFormBad(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
