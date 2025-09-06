import '../../domain/entities/skills_question.dart';

class SkillsQuestionModel extends SkillsQuestion {
  const SkillsQuestionModel({
    required super.id,
    required super.text,
    required super.type,
    super.options,
    super.isRequired,
    super.conditionalOn,
    super.conditionalValue,
  });

  factory SkillsQuestionModel.fromJson(Map<String, dynamic> json) {
    return SkillsQuestionModel(
      id: json['id'],
      text: json['text'],
      type: QuestionType.values.firstWhere(
        (e) => e.toString() == 'QuestionType.${json['type']}',
      ),
      options: json['options']?.cast<String>(),
      isRequired: json['isRequired'] ?? true,
      conditionalOn: json['conditionalOn'],
      conditionalValue: json['conditionalValue'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'type': type.toString().split('.').last,
      'options': options,
      'isRequired': isRequired,
      'conditionalOn': conditionalOn,
      'conditionalValue': conditionalValue,
    };
  }
}
