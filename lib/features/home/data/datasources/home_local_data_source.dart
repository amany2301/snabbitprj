import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile_model.dart';

abstract class HomeLocalDataSource {
  Future<UserProfileModel> getUserProfile();
  Future<void> updateUserProfile(UserProfileModel profile);
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final SharedPreferences sharedPreferences;

  HomeLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<UserProfileModel> getUserProfile() async {
    final profileString = sharedPreferences.getString('user_profile');
    if (profileString != null) {
      // In a real app, you would parse JSON here
      // For now, returning a default profile
      return const UserProfileModel(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        monthlyIncome: 5000.0,
        monthlyExpenses: 3000.0,
        financialGoals: ['Save for emergency fund', 'Pay off debt'],
        // createdAt: DateTime.parse('2024-01-01T00:00:00.000Z'),
      );
    }
    
    // Return default profile if none exists
    return const UserProfileModel(
      id: '1',
      name: 'John Doe',
      email: 'john@example.com',
      monthlyIncome: 5000.0,
      monthlyExpenses: 3000.0,
      financialGoals: ['Save for emergency fund', 'Pay off debt'],
      // createdAt: DateTime.parse('2024-01-01T00:00:00.000Z'),
    );
  }

  @override
  Future<void> updateUserProfile(UserProfileModel profile) async {
    await sharedPreferences.setString('user_profile', profile.toJson().toString());
  }
}
