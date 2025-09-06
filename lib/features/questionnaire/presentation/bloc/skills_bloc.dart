import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/skills_question.dart';
import '../../domain/entities/skills_data.dart';
import '../../domain/usecases/get_skills_questions.dart';
import '../../domain/usecases/save_skills_data.dart';
import '../../domain/usecases/complete_questionnaire.dart';

part 'skills_event.dart';
part 'skills_state.dart';

class SkillsBloc extends Bloc<SkillsEvent, SkillsState> {
  final GetSkillsQuestions getSkillsQuestions;
  final SaveSkillsData saveSkillsData;
  final CompleteQuestionnaire completeQuestionnaire;

  SkillsBloc({
    required this.getSkillsQuestions,
    required this.saveSkillsData,
    required this.completeQuestionnaire,
  }) : super(SkillsInitial()) {
    on<LoadSkillsQuestions>(_onLoadSkillsQuestions);
    on<UpdateSkillsData>(_onUpdateSkillsData);
    on<CompleteSkillsQuestionnaire>(_onCompleteSkillsQuestionnaire);
  }

  Future<void> _onLoadSkillsQuestions(
    LoadSkillsQuestions event,
    Emitter<SkillsState> emit,
  ) async {
    emit(SkillsLoading());
    try {
      final questions = await getSkillsQuestions();
      emit(SkillsLoaded(
        questions: questions,
        skillsData: const SkillsData(
          completedTasks: [],
          hasSmartphone: false,
          hasUsedGoogleMaps: false,
        ),
      ));
    } catch (e) {
      emit(SkillsError(e.toString()));
    }
  }

  void _onUpdateSkillsData(
    UpdateSkillsData event,
    Emitter<SkillsState> emit,
  ) {
    if (state is SkillsLoaded) {
      final currentState = state as SkillsLoaded;
      final updatedSkillsData = currentState.skillsData.copyWith(
        completedTasks: event.completedTasks,
        hasSmartphone: event.hasSmartphone,
        hasUsedGoogleMaps: event.hasUsedGoogleMaps,
        dateOfBirth: event.dateOfBirth,
        canGetPhoneForJob: event.canGetPhoneForJob,
      );
      
      emit(currentState.copyWith(skillsData: updatedSkillsData));
    }
  }

  Future<void> _onCompleteSkillsQuestionnaire(
    CompleteSkillsQuestionnaire event,
    Emitter<SkillsState> emit,
  ) async {
    print('🚀 CompleteSkillsQuestionnaire event received');
    print('📊 Skills data from event: ${event.skillsData}');
    emit(SkillsLoading());
    
    try {
      if (event.skillsData != null) {
        await saveSkillsData(event.skillsData!);
        await completeQuestionnaire();
        print('✅ Skills data saved and questionnaire marked as completed');
        emit(SkillsCompleted());
      } else {
        print('❌ No skills data provided in event');
        emit(SkillsError('No skills data provided'));
      }
    } catch (e) {
      print('❌ Error saving skills data: $e');
      emit(SkillsError(e.toString()));
    }
  }
}
