import '../../domain/entities/question_response.dart';

class QuestionResponseModel extends QuestionResponse {
  const QuestionResponseModel({
    required super.questionId,
    required super.answer,
    required super.timestamp,
  });

  factory QuestionResponseModel.fromJson(Map<String, dynamic> json) {
    return QuestionResponseModel(
      questionId: json['questionId'],
      answer: json['answer'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'questionId': questionId,
      'answer': answer,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
