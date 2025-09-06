import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/dependency_injection.dart';
import '../../domain/usecases/get_onboarding_data.dart';
import '../../domain/usecases/mark_onboarding_completed.dart';
import '../../domain/usecases/authenticate_user.dart';
import '../../domain/usecases/sign_up_user.dart';
import '../bloc/onboarding_bloc.dart';
import '../widgets/onboarding_content.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => OnboardingBloc(
          getOnboardingData: sl<GetOnboardingData>(),
          markOnboardingCompleted: sl<MarkOnboardingCompleted>(),
          authenticateUser: sl<AuthenticateUser>(),
          signUpUser: sl<SignUpUser>(),
        )..add(LoadOnboardingData()),
        child: const OnboardingContent(),
      ),
    );
  }
}
