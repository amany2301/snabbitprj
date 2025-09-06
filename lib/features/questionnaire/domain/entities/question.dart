import 'package:equatable/equatable.dart';

class Question extends Equatable {
  final String id;
  final String text;
  final QuestionType type;
  final List<String>? options;
  final bool isRequired;

  const Question({
    required this.id,
    required this.text,
    required this.type,
    this.options,
    this.isRequired = true,
  });

  @override
  List<Object?> get props => [id, text, type, options, isRequired];
}

enum QuestionType {
  multipleChoice,
  singleChoice,
  text,
  number,
  boolean,
  date,
}
