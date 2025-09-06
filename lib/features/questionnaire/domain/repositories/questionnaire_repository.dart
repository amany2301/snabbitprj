import '../entities/question.dart';
import '../entities/question_response.dart';
import '../entities/skills_question.dart';
import '../entities/skills_data.dart';

abstract class QuestionnaireRepository {
  Future<List<Question>> getQuestions();
  Future<void> saveResponse(QuestionResponse response);
  Future<void> completeQuestionnaire();
  Future<bool> isQuestionnaireCompleted();
  Future<List<SkillsQuestion>> getSkillsQuestions();
  Future<void> saveSkillsData(SkillsData skillsData);
  Future<SkillsData?> getSkillsData();
}
