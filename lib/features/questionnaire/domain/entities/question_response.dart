import 'package:equatable/equatable.dart';

class QuestionResponse extends Equatable {
  final String questionId;
  final dynamic answer;
  final DateTime timestamp;

  const QuestionResponse({
    required this.questionId,
    required this.answer,
    required this.timestamp,
  });

  @override
  List<Object> get props => [questionId, answer, timestamp];
}
