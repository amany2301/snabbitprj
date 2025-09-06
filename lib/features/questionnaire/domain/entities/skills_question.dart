import 'package:equatable/equatable.dart';

class SkillsQuestion extends Equatable {
  final String id;
  final String text;
  final QuestionType type;
  final List<String>? options;
  final bool isRequired;
  final String? conditionalOn; // Question ID this depends on
  final String? conditionalValue; // Value that triggers this question

  const SkillsQuestion({
    required this.id,
    required this.text,
    required this.type,
    this.options,
    this.isRequired = true,
    this.conditionalOn,
    this.conditionalValue,
  });

  @override
  List<Object?> get props => [
        id,
        text,
        type,
        options,
        isRequired,
        conditionalOn,
        conditionalValue,
      ];
}

enum QuestionType {
  multipleChoice,
  singleChoice,
  text,
  number,
  boolean,
  date,
}
