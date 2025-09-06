import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/dependency_injection.dart';
import '../../domain/usecases/get_skills_questions.dart';
import '../../domain/usecases/save_skills_data.dart';
import '../../domain/usecases/complete_questionnaire.dart';
import '../bloc/skills_bloc.dart';
import '../widgets/skills_form.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Dark gray background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => context.go('/'),
        ),
        title: const Text(
          'Skills',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (context) => SkillsBloc(
          getSkillsQuestions: sl<GetSkillsQuestions>(),
          saveSkillsData: sl<SaveSkillsData>(),
          completeQuestionnaire: sl<CompleteQuestionnaire>(),
        )..add(LoadSkillsQuestions()),
        child: const SkillsForm(),
      ),
    );
  }
}
