import '../entities/user_credentials.dart';
import '../entities/auth_result.dart';
import '../repositories/onboarding_repository.dart';

class SignUpUser {
  final OnboardingRepository repository;

  SignUpUser(this.repository);

  Future<AuthResult> call(UserCredentials credentials) async {
    return await repository.signUpUser(credentials);
  }
}
