import '../domain/auth_result.dart';
import '../domain/login_credentials.dart';

/// Contract for authentication transport.
/// Changes only when auth API/protocol contracts change.
abstract interface class AuthService {
  Future<AuthResult> signIn(LoginCredentials credentials);
}

/// Demo implementation used by the sample application.
class DemoAuthService implements AuthService {
  const DemoAuthService();

  @override
  Future<AuthResult> signIn(LoginCredentials credentials) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (credentials.email == 'dev@vainshlabs.com' &&
        credentials.password == 'clean-widgets') {
      return const AuthSuccess(userId: 'usr_vainsh_01');
    }

    return const AuthFailure(message: 'Invalid email or password.');
  }
}
