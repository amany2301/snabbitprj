import '../entities/skills_data.dart';
import '../repositories/questionnaire_repository.dart';

class SaveSkillsData {
  final QuestionnaireRepository repository;

  SaveSkillsData(this.repository);

  Future<void> call(SkillsData skillsData) async {
    return await repository.saveSkillsData(skillsData);
  }
}
