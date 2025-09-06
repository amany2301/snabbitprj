import '../repositories/questionnaire_repository.dart';

class CompleteQuestionnaire {
  final QuestionnaireRepository repository;

  CompleteQuestionnaire(this.repository);

  Future<void> call() async {
    return await repository.completeQuestionnaire();
  }
}
