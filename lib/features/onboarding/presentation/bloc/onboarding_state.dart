part of 'onboarding_bloc.dart';

abstract class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object> get props => [];
}

class OnboardingInitial extends OnboardingState {}

class OnboardingLoading extends OnboardingState {}

class OnboardingLoaded extends OnboardingState {
  final List<OnboardingData> onboardingData;

  const OnboardingLoaded(this.onboardingData);

  @override
  List<Object> get props => [onboardingData];
}

class OnboardingFormState extends OnboardingState {
  final String username;
  final String password;
  final String referralCode;
  final bool hasReferralCode;

  const OnboardingFormState({
    this.username = '',
    this.password = '',
    this.referralCode = '',
    this.hasReferralCode = false,
  });

  OnboardingFormState copyWith({
    String? username,
    String? password,
    String? referralCode,
    bool? hasReferralCode,
  }) {
    return OnboardingFormState(
      username: username ?? this.username,
      password: password ?? this.password,
      referralCode: referralCode ?? this.referralCode,
      hasReferralCode: hasReferralCode ?? this.hasReferralCode,
    );
  }

  bool get canContinue => username.isNotEmpty && password.isNotEmpty;

  @override
  List<Object> get props => [username, password, referralCode, hasReferralCode];
}

class OnboardingCompleted extends OnboardingState {}

class OnboardingError extends OnboardingState {
  final String message;

  const OnboardingError(this.message);

  @override
  List<Object> get props => [message];
}
