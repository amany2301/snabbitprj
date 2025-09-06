import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_local_data_source.dart';
import '../models/user_profile_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeLocalDataSource localDataSource;

  HomeRepositoryImpl({required this.localDataSource});

  @override
  Future<UserProfile> getUserProfile() async {
    return await localDataSource.getUserProfile();
  }

  @override
  Future<void> updateUserProfile(UserProfile profile) async {
    final profileModel = UserProfileModel(
      id: profile.id,
      name: profile.name,
      email: profile.email,
      monthlyIncome: profile.monthlyIncome,
      monthlyExpenses: profile.monthlyExpenses,
      financialGoals: profile.financialGoals,
    );
    return await localDataSource.updateUserProfile(profileModel);
  }
}
