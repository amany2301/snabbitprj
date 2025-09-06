import '../entities/skills_question.dart';
import '../repositories/questionnaire_repository.dart';

class GetSkillsQuestions {
  final QuestionnaireRepository repository;

  GetSkillsQuestions(this.repository);

  Future<List<SkillsQuestion>> call() async {
    return await repository.getSkillsQuestions();
  }
}
