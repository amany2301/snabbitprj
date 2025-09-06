import '../../domain/entities/onboarding_data.dart';
import '../../domain/entities/user_credentials.dart';
import '../../domain/entities/auth_result.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_local_data_source.dart';
import '../models/user_credentials_model.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource localDataSource;

  OnboardingRepositoryImpl({required this.localDataSource});

  @override
  Future<List<OnboardingData>> getOnboardingData() async {
    return await localDataSource.getOnboardingData();
  }

  @override
  Future<void> markOnboardingCompleted() async {
    return await localDataSource.markOnboardingCompleted();
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    return await localDataSource.isOnboardingCompleted();
  }

  @override
  Future<AuthResult> authenticateUser(UserCredentials credentials) async {
    final credentialsModel = UserCredentialsModel(
      username: credentials.username,
      password: credentials.password,
      referralCode: credentials.referralCode,
    );
    return await localDataSource.authenticateUser(credentialsModel);
  }

  @override
  Future<AuthResult> signUpUser(UserCredentials credentials) async {
    final credentialsModel = UserCredentialsModel(
      username: credentials.username,
      password: credentials.password,
      referralCode: credentials.referralCode,
    );
    return await localDataSource.signUpUser(credentialsModel);
  }
}
