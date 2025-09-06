import '../entities/user_credentials.dart';
import '../entities/auth_result.dart';
import '../repositories/onboarding_repository.dart';

class AuthenticateUser {
  final OnboardingRepository repository;

  AuthenticateUser(this.repository);

  Future<AuthResult> call(UserCredentials credentials) async {
    return await repository.authenticateUser(credentials);
  }
}
