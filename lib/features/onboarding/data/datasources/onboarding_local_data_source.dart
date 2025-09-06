import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/firebase_auth_service.dart';
import '../../../../core/errors/failures.dart';
import '../models/onboarding_data_model.dart';
import '../models/user_credentials_model.dart';
import '../models/auth_result_model.dart';

abstract class OnboardingLocalDataSource {
  Future<List<OnboardingDataModel>> getOnboardingData();
  Future<void> markOnboardingCompleted();
  Future<bool> isOnboardingCompleted();
  Future<AuthResultModel> authenticateUser(UserCredentialsModel credentials);
  Future<AuthResultModel> signUpUser(UserCredentialsModel credentials);
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  final SharedPreferences sharedPreferences;
  final FirebaseAuthService firebaseAuthService;

  OnboardingLocalDataSourceImpl({
    required this.sharedPreferences,
    required this.firebaseAuthService,
  });

  @override
  Future<List<OnboardingDataModel>> getOnboardingData() async {
    // In a real app, this would come from a JSON file or API
    // For now, returning hardcoded data
    return [
      const OnboardingDataModel(
        title: 'Welcome to Snabbit',
        description: 'Your personal finance companion',
        imagePath: 'assets/images/onboarding_1.png',
      ),
      const OnboardingDataModel(
        title: 'Track Your Expenses',
        description: 'Monitor your spending habits',
        imagePath: 'assets/images/onboarding_2.png',
      ),
      const OnboardingDataModel(
        title: 'Achieve Your Goals',
        description: 'Set and reach your financial targets',
        imagePath: 'assets/images/onboarding_3.png',
        isLastPage: true,
      ),
    ];
  }

  @override
  Future<void> markOnboardingCompleted() async {
    await sharedPreferences.setBool(AppConstants.onboardingCompletedKey, true);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    return sharedPreferences.getBool(AppConstants.onboardingCompletedKey) ?? false;
  }

  @override
  Future<AuthResultModel> authenticateUser(UserCredentialsModel credentials) async {
    try {
      // Use Firebase authentication
      final userCredential = await firebaseAuthService.signInWithEmailAndPassword(
        email: credentials.username, // Using username as email
        password: credentials.password,
      );
      
      if (userCredential.user != null) {
        // Store user token
        final token = await userCredential.user!.getIdToken();
        if (token != null) {
          await sharedPreferences.setString(AppConstants.userTokenKey, token);
        }
        await markOnboardingCompleted();
        
        return AuthResultModel(
          isSuccess: true,
          token: token,
          isNewUser: false,
        );
      } else {
        return const AuthResultModel(
          isSuccess: false,
          errorMessage: 'Authentication failed',
        );
      }
    } on Failure catch (e) {
      return AuthResultModel(
        isSuccess: false,
        errorMessage: e.message,
      );
    } catch (e) {
      return AuthResultModel(
        isSuccess: false,
        errorMessage: 'An unexpected error occurred: $e',
      );
    }
  }

  @override
  Future<AuthResultModel> signUpUser(UserCredentialsModel credentials) async {
    try {
      // Use Firebase authentication
      final userCredential = await firebaseAuthService.createUserWithEmailAndPassword(
        email: credentials.username, // Using username as email
        password: credentials.password,
      );
      
      if (userCredential.user != null) {
        // Store user token
        final token = await userCredential.user!.getIdToken();
        if (token != null) {
          await sharedPreferences.setString(AppConstants.userTokenKey, token);
        }
        await markOnboardingCompleted();
        
        return AuthResultModel(
          isSuccess: true,
          token: token,
          isNewUser: true,
        );
      } else {
        return const AuthResultModel(
          isSuccess: false,
          errorMessage: 'Sign up failed',
        );
      }
    } on Failure catch (e) {
      return AuthResultModel(
        isSuccess: false,
        errorMessage: e.message,
      );
    } catch (e) {
      return AuthResultModel(
        isSuccess: false,
        errorMessage: 'An unexpected error occurred: $e',
      );
    }
  }
}
