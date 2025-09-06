import '../repositories/onboarding_repository.dart';

class MarkOnboardingCompleted {
  final OnboardingRepository repository;

  MarkOnboardingCompleted(this.repository);

  Future<void> call() async {
    return await repository.markOnboardingCompleted();
  }
}
