import '../entities/onboarding_data.dart';
import '../entities/user_credentials.dart';
import '../entities/auth_result.dart';

abstract class OnboardingRepository {
  Future<List<OnboardingData>> getOnboardingData();
  Future<void> markOnboardingCompleted();
  Future<bool> isOnboardingCompleted();
  Future<AuthResult> authenticateUser(UserCredentials credentials);
  Future<AuthResult> signUpUser(UserCredentials credentials);
}
