import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/dependency_injection.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../bloc/home_bloc.dart';
import '../widgets/break_management_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => HomeBloc(
          getUserProfile: sl<GetUserProfile>(),
        )..add(LoadUserProfile()),
        child: const BreakManagementScreen(),
      ),
    );
  }
}
