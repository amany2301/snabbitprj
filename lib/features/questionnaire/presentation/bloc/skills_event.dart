part of 'skills_bloc.dart';

abstract class SkillsEvent extends Equatable {
  const SkillsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSkillsQuestions extends SkillsEvent {}

class UpdateSkillsData extends SkillsEvent {
  final List<String>? completedTasks;
  final bool? hasSmartphone;
  final bool? hasUsedGoogleMaps;
  final DateTime? dateOfBirth;
  final bool? canGetPhoneForJob;

  const UpdateSkillsData({
    this.completedTasks,
    this.hasSmartphone,
    this.hasUsedGoogleMaps,
    this.dateOfBirth,
    this.canGetPhoneForJob,
  });

  @override
  List<Object?> get props => [
        completedTasks,
        hasSmartphone,
        hasUsedGoogleMaps,
        dateOfBirth,
        canGetPhoneForJob,
      ];
}

class CompleteSkillsQuestionnaire extends SkillsEvent {
  final SkillsData? skillsData;

  const CompleteSkillsQuestionnaire({this.skillsData});

  @override
  List<Object?> get props => [skillsData];
}
