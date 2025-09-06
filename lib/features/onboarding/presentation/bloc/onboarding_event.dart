part of 'onboarding_bloc.dart';

abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object> get props => [];
}

class LoadOnboardingData extends OnboardingEvent {}

class CompleteOnboarding extends OnboardingEvent {}

class LoginUser extends OnboardingEvent {
  final UserCredentials credentials;

  const LoginUser({required this.credentials});

  @override
  List<Object> get props => [credentials];
}

class SignUpUserEvent extends OnboardingEvent {
  final UserCredentials credentials;

  const SignUpUserEvent({required this.credentials});

  @override
  List<Object> get props => [credentials];
}

class UpdateUsername extends OnboardingEvent {
  final String username;

  const UpdateUsername(this.username);

  @override
  List<Object> get props => [username];
}

class UpdatePassword extends OnboardingEvent {
  final String password;

  const UpdatePassword(this.password);

  @override
  List<Object> get props => [password];
}

class UpdateReferralCode extends OnboardingEvent {
  final String referralCode;

  const UpdateReferralCode(this.referralCode);

  @override
  List<Object> get props => [referralCode];
}

class ToggleReferralCode extends OnboardingEvent {
  final bool hasReferralCode;

  const ToggleReferralCode(this.hasReferralCode);

  @override
  List<Object> get props => [hasReferralCode];
}
