sealed class AuthResult {
  const AuthResult();
}

final class AuthSuccess extends AuthResult {
  const AuthSuccess({required this.userId});

  final String userId;
}

final class AuthFailure extends AuthResult {
  const AuthFailure({required this.message});

  final String message;
}
