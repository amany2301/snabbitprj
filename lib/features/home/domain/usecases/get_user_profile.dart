import '../entities/user_profile.dart';
import '../repositories/home_repository.dart';

class GetUserProfile {
  final HomeRepository repository;

  GetUserProfile(this.repository);

  Future<UserProfile> call() async {
    return await repository.getUserProfile();
  }
}
