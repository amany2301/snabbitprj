import 'package:equatable/equatable.dart';

class SkillsData extends Equatable {
  final List<String> completedTasks;
  final bool hasSmartphone;
  final bool hasUsedGoogleMaps;
  final DateTime? dateOfBirth;
  final bool? canGetPhoneForJob; // Conditional field

  const SkillsData({
    required this.completedTasks,
    required this.hasSmartphone,
    required this.hasUsedGoogleMaps,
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

  SkillsData copyWith({
    List<String>? completedTasks,
    bool? hasSmartphone,
    bool? hasUsedGoogleMaps,
    DateTime? dateOfBirth,
    bool? canGetPhoneForJob,
  }) {
    return SkillsData(
      completedTasks: completedTasks ?? this.completedTasks,
      hasSmartphone: hasSmartphone ?? this.hasSmartphone,
      hasUsedGoogleMaps: hasUsedGoogleMaps ?? this.hasUsedGoogleMaps,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      canGetPhoneForJob: canGetPhoneForJob ?? this.canGetPhoneForJob,
    );
  }
}
