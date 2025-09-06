import '../entities/user_profile.dart';

abstract class HomeRepository {
  Future<UserProfile> getUserProfile();
  Future<void> updateUserProfile(UserProfile profile);
}
