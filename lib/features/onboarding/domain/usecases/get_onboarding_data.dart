import '../entities/onboarding_data.dart';
import '../repositories/onboarding_repository.dart';

class GetOnboardingData {
  final OnboardingRepository repository;

  GetOnboardingData(this.repository);

  Future<List<OnboardingData>> call() async {
    return await repository.getOnboardingData();
  }
}
