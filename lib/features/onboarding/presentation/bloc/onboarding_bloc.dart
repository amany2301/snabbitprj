import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/onboarding_data.dart';
import '../../domain/entities/user_credentials.dart';
import '../../domain/usecases/get_onboarding_data.dart';
import '../../domain/usecases/mark_onboarding_completed.dart';
import '../../domain/usecases/authenticate_user.dart';
import '../../domain/usecases/sign_up_user.dart';

part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final GetOnboardingData getOnboardingData;
  final MarkOnboardingCompleted markOnboardingCompleted;
  final AuthenticateUser authenticateUser;
  final SignUpUser signUpUser;

  OnboardingBloc({
    required this.getOnboardingData,
    required this.markOnboardingCompleted,
    required this.authenticateUser,
    required this.signUpUser,
  }) : super(OnboardingInitial()) {
    on<LoadOnboardingData>(_onLoadOnboardingData);
    on<CompleteOnboarding>(_onCompleteOnboarding);
    on<LoginUser>(_onLoginUser);
    on<SignUpUserEvent>(_onSignUpUser);
    on<UpdateUsername>(_onUpdateUsername);
    on<UpdatePassword>(_onUpdatePassword);
    on<UpdateReferralCode>(_onUpdateReferralCode);
    on<ToggleReferralCode>(_onToggleReferralCode);
  }

  Future<void> _onLoadOnboardingData(
    LoadOnboardingData event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(OnboardingLoading());
    try {
      final onboardingData = await getOnboardingData();
      emit(OnboardingLoaded(onboardingData));
    } catch (e) {
      emit(OnboardingError(e.toString()));
    }
  }

  Future<void> _onCompleteOnboarding(
    CompleteOnboarding event,
    Emitter<OnboardingState> emit,
  ) async {
    try {
      await markOnboardingCompleted();
      emit(OnboardingCompleted());
    } catch (e) {
      emit(OnboardingError(e.toString()));
    }
  }

  Future<void> _onLoginUser(
    LoginUser event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(OnboardingLoading());
    try {
      final result = await authenticateUser(event.credentials);
      if (result.isSuccess) {
        emit(OnboardingCompleted());
      } else {
        emit(OnboardingError(result.errorMessage ?? 'Login failed'));
      }
    } catch (e) {
      emit(OnboardingError(e.toString()));
    }
  }

  Future<void> _onSignUpUser(
    SignUpUserEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(OnboardingLoading());
    try {
      final result = await signUpUser(event.credentials);
      if (result.isSuccess) {
        emit(OnboardingCompleted());
      } else {
        emit(OnboardingError(result.errorMessage ?? 'Sign up failed'));
      }
    } catch (e) {
      emit(OnboardingError(e.toString()));
    }
  }

  void _onUpdateUsername(
    UpdateUsername event,
    Emitter<OnboardingState> emit,
  ) {
    if (state is OnboardingFormState) {
      final currentState = state as OnboardingFormState;
      emit(currentState.copyWith(username: event.username));
    } else {
      emit(OnboardingFormState(username: event.username));
    }
  }

  void _onUpdatePassword(
    UpdatePassword event,
    Emitter<OnboardingState> emit,
  ) {
    if (state is OnboardingFormState) {
      final currentState = state as OnboardingFormState;
      emit(currentState.copyWith(password: event.password));
    } else {
      emit(OnboardingFormState(password: event.password));
    }
  }

  void _onUpdateReferralCode(
    UpdateReferralCode event,
    Emitter<OnboardingState> emit,
  ) {
    if (state is OnboardingFormState) {
      final currentState = state as OnboardingFormState;
      emit(currentState.copyWith(referralCode: event.referralCode));
    } else {
      emit(OnboardingFormState(referralCode: event.referralCode));
    }
  }

  void _onToggleReferralCode(
    ToggleReferralCode event,
    Emitter<OnboardingState> emit,
  ) {
    if (state is OnboardingFormState) {
      final currentState = state as OnboardingFormState;
      emit(currentState.copyWith(hasReferralCode: event.hasReferralCode));
    } else {
      emit(OnboardingFormState(hasReferralCode: event.hasReferralCode));
    }
  }
}
