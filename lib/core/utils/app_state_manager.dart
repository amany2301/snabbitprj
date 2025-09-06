import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class AppStateManager {
  static const String _currentScreenKey = AppConstants.currentScreenKey;
  static const String _questionnaireProgressKey = AppConstants.questionnaireProgressKey;
  static const String _onboardingCompletedKey = AppConstants.onboardingCompletedKey;
  static const String _questionnaireCompletedKey = AppConstants.questionnaireCompletedKey;
  static const String _userTokenKey = AppConstants.userTokenKey;

  // Screen constants
  static const String loginScreen = '/';
  static const String questionnaireScreen = '/questionnaire';
  static const String homeScreen = '/home';

  // Save current screen
  static Future<void> saveCurrentScreen(String screen) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentScreenKey, screen);
  }

  // Get current screen
  static Future<String> getCurrentScreen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_currentScreenKey) ?? loginScreen;
  }

  // Save questionnaire progress
  static Future<void> saveQuestionnaireProgress(Map<String, dynamic> progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_questionnaireProgressKey, progress.toString());
  }

  // Get questionnaire progress
  static Future<Map<String, dynamic>?> getQuestionnaireProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final progressString = prefs.getString(_questionnaireProgressKey);
    if (progressString != null && progressString != 'null') {
      // Simple parsing - in a real app you'd use proper JSON serialization
      try {
        // This is a simplified approach - you might want to use proper JSON
        return <String, dynamic>{};
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  // Check if user is authenticated
  static Future<bool> isUserAuthenticated() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_userTokenKey);
    return token != null && token.isNotEmpty;
  }

  // Check if onboarding is completed
  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingCompletedKey) ?? false;
  }

  // Check if questionnaire is completed
  static Future<bool> isQuestionnaireCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_questionnaireCompletedKey) ?? false;
  }

  // Determine the correct screen to show based on app state
  static Future<String> getInitialScreen() async {
    final isAuthenticated = await isUserAuthenticated();
    final isOnboardingDone = await isOnboardingCompleted();
    final isQuestionnaireDone = await isQuestionnaireCompleted();

    if (!isAuthenticated || !isOnboardingDone) {
      return loginScreen;
    } else if (!isQuestionnaireDone) {
      return questionnaireScreen;
    } else {
      return homeScreen;
    }
  }

  // Clear all app state (for logout)
  static Future<void> clearAppState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentScreenKey);
    await prefs.remove(_questionnaireProgressKey);
    await prefs.remove(_onboardingCompletedKey);
    await prefs.remove(_questionnaireCompletedKey);
    await prefs.remove(_userTokenKey);
  }
}
