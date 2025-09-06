import '../../domain/entities/question.dart';
import '../../domain/entities/question_response.dart';
import '../../domain/entities/skills_question.dart' as skills;
import '../../domain/entities/skills_data.dart';
import '../../domain/repositories/questionnaire_repository.dart';
import '../datasources/questionnaire_local_data_source.dart';
import '../models/question_response_model.dart';
import '../models/skills_data_model.dart';

class QuestionnaireRepositoryImpl implements QuestionnaireRepository {
  final QuestionnaireLocalDataSource localDataSource;

  QuestionnaireRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Question>> getQuestions() async {
    final questionModels = await localDataSource.getQuestions();
    return questionModels.map((model) => Question(
      id: model.id,
      text: model.text,
      type: _convertQuestionType(model.type),
      options: model.options,
      isRequired: model.isRequired,
    )).toList();
  }

  QuestionType _convertQuestionType(skills.QuestionType skillsType) {
    switch (skillsType) {
      case skills.QuestionType.multipleChoice:
        return QuestionType.multipleChoice;
      case skills.QuestionType.singleChoice:
        return QuestionType.singleChoice;
      case skills.QuestionType.text:
        return QuestionType.text;
      case skills.QuestionType.number:
        return QuestionType.number;
      case skills.QuestionType.boolean:
        return QuestionType.boolean;
      case skills.QuestionType.date:
        return QuestionType.date;
    }
  }

  @override
  Future<void> saveResponse(QuestionResponse response) async {
    final responseModel = QuestionResponseModel(
      questionId: response.questionId,
      answer: response.answer,
      timestamp: response.timestamp,
    );
    return await localDataSource.saveResponse(responseModel);
  }

  @override
  Future<void> completeQuestionnaire() async {
    return await localDataSource.completeQuestionnaire();
  }

  @override
  Future<bool> isQuestionnaireCompleted() async {
    return await localDataSource.isQuestionnaireCompleted();
  }

  @override
  Future<List<skills.SkillsQuestion>> getSkillsQuestions() async {
    return await localDataSource.getSkillsQuestions();
  }

  @override
  Future<void> saveSkillsData(SkillsData skillsData) async {
    final skillsDataModel = SkillsDataModel(
      completedTasks: skillsData.completedTasks,
      hasSmartphone: skillsData.hasSmartphone,
      hasUsedGoogleMaps: skillsData.hasUsedGoogleMaps,
      dateOfBirth: skillsData.dateOfBirth,
      canGetPhoneForJob: skillsData.canGetPhoneForJob,
    );
    return await localDataSource.saveSkillsData(skillsDataModel);
  }

  @override
  Future<SkillsData?> getSkillsData() async {
    final skillsDataModel = await localDataSource.getSkillsData();
    if (skillsDataModel != null) {
      return SkillsData(
        completedTasks: skillsDataModel.completedTasks,
        hasSmartphone: skillsDataModel.hasSmartphone,
        hasUsedGoogleMaps: skillsDataModel.hasUsedGoogleMaps,
        dateOfBirth: skillsDataModel.dateOfBirth,
        canGetPhoneForJob: skillsDataModel.canGetPhoneForJob,
      );
    }
    return null;
  }
}
