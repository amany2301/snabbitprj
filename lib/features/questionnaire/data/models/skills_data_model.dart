import '../../domain/entities/skills_data.dart';

class SkillsDataModel extends SkillsData {
  const SkillsDataModel({
    required super.completedTasks,
    required super.hasSmartphone,
    required super.hasUsedGoogleMaps,
    super.dateOfBirth,
    super.canGetPhoneForJob,
  });

  factory SkillsDataModel.fromJson(Map<String, dynamic> json) {
    return SkillsDataModel(
      completedTasks: List<String>.from(json['completedTasks']),
      hasSmartphone: json['hasSmartphone'],
      hasUsedGoogleMaps: json['hasUsedGoogleMaps'],
      dateOfBirth: json['dateOfBirth'] != null 
          ? DateTime.parse(json['dateOfBirth']) 
          : null,
      canGetPhoneForJob: json['canGetPhoneForJob'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'completedTasks': completedTasks,
      'hasSmartphone': hasSmartphone,
      'hasUsedGoogleMaps': hasUsedGoogleMaps,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'canGetPhoneForJob': canGetPhoneForJob,
    };
  }
}
