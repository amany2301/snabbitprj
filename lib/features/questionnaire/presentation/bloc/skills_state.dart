part of 'skills_bloc.dart';

abstract class SkillsState extends Equatable {
  const SkillsState();

  @override
  List<Object> get props => [];
}

class SkillsInitial extends SkillsState {}

class SkillsLoading extends SkillsState {}

class SkillsLoaded extends SkillsState {
  final List<SkillsQuestion> questions;
  final SkillsData skillsData;

  const SkillsLoaded({
    required this.questions,
    required this.skillsData,
  });

  SkillsLoaded copyWith({
    List<SkillsQuestion>? questions,
    SkillsData? skillsData,
  }) {
    return SkillsLoaded(
      questions: questions ?? this.questions,
      skillsData: skillsData ?? this.skillsData,
    );
  }

  bool get canContinue {
    // Check if all required fields are filled
    if (skillsData.completedTasks.isEmpty) return false;
    if (!skillsData.hasSmartphone && skillsData.canGetPhoneForJob == null) return false;
    if (skillsData.dateOfBirth == null) return false;
    return true;
  }

  @override
  List<Object> get props => [questions, skillsData];
}

class SkillsCompleted extends SkillsState {}

class SkillsError extends SkillsState {
  final String message;

  const SkillsError(this.message);

  @override
  List<Object> get props => [message];
}
