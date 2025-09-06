import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/question_model.dart';
import '../models/question_response_model.dart';
import '../models/skills_question_model.dart';
import '../models/skills_data_model.dart';
import '../../domain/entities/skills_question.dart';

abstract class QuestionnaireLocalDataSource {
  Future<List<QuestionModel>> getQuestions();
  Future<void> saveResponse(QuestionResponseModel response);
  Future<void> completeQuestionnaire();
  Future<bool> isQuestionnaireCompleted();
  Future<List<SkillsQuestionModel>> getSkillsQuestions();
  Future<void> saveSkillsData(SkillsDataModel skillsData);
  Future<SkillsDataModel?> getSkillsData();
}

class QuestionnaireLocalDataSourceImpl implements QuestionnaireLocalDataSource {
  final SharedPreferences sharedPreferences;

  QuestionnaireLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<QuestionModel>> getQuestions() async {
    // In a real app, this would come from a JSON file or API
    return [
      const QuestionModel(
        id: '1',
        text: 'What is your primary financial goal?',
        type: QuestionType.singleChoice,
        options: [
          'Save for emergency fund',
          'Pay off debt',
          'Save for retirement',
          'Buy a house',
          'Start a business',
        ],
      ),
      const QuestionModel(
        id: '2',
        text: 'What is your monthly income range?',
        type: QuestionType.singleChoice,
        options: [
          'Less than \$2,000',
          '\$2,000 - \$5,000',
          '\$5,000 - \$10,000',
          'More than \$10,000',
        ],
      ),
      const QuestionModel(
        id: '3',
        text: 'How much do you typically spend on non-essential items per month?',
        type: QuestionType.number,
      ),
      const QuestionModel(
        id: '4',
        text: 'Do you have any existing investments?',
        type: QuestionType.boolean,
      ),
      const QuestionModel(
        id: '5',
        text: 'What is your biggest financial challenge?',
        type: QuestionType.text,
      ),
    ];
  }

  @override
  Future<void> saveResponse(QuestionResponseModel response) async {
    final responses = await getResponses();
    responses[response.questionId] = response.toJson();
    await sharedPreferences.setString(
      'questionnaire_responses',
      responses.toString(),
    );
  }

  @override
  Future<void> completeQuestionnaire() async {
    await sharedPreferences.setBool(AppConstants.questionnaireCompletedKey, true);
  }

  @override
  Future<bool> isQuestionnaireCompleted() async {
    return sharedPreferences.getBool(AppConstants.questionnaireCompletedKey) ?? false;
  }

  Future<Map<String, dynamic>> getResponses() async {
    final responsesString = sharedPreferences.getString('questionnaire_responses');
    if (responsesString != null) {
      // Parse the responses string back to Map
      // This is a simplified implementation
      return {};
    }
    return {};
  }

  @override
  Future<List<SkillsQuestionModel>> getSkillsQuestions() async {
    // Return the Skills questions based on your design
    return [
      const SkillsQuestionModel(
        id: 'tasks',
        text: 'How many of these tasks have you done before? (select all that apply)',
        type: QuestionType.multipleChoice,
        options: [
          'Cutting vegetables',
          'Sweeping',
          'Mopping',
          'Cleaning bathrooms',
          'Laundry',
          'Washing dishes',
          'None of the above',
        ],
      ),
      const SkillsQuestionModel(
        id: 'smartphone',
        text: 'Do you have your own smartphone?',
        type: QuestionType.singleChoice,
        options: ['Yes', 'No'],
      ),
      const SkillsQuestionModel(
        id: 'phone_for_job',
        text: 'Will you be able to get a phone for the job?',
        type: QuestionType.singleChoice,
        options: ['Yes', 'No'],
        conditionalOn: 'smartphone',
        conditionalValue: 'No',
      ),
      const SkillsQuestionModel(
        id: 'google_maps',
        text: 'Have you ever used google maps?',
        type: QuestionType.singleChoice,
        options: ['Yes', 'No'],
      ),
      const SkillsQuestionModel(
        id: 'date_of_birth',
        text: 'Date of birth',
        type: QuestionType.date,
      ),
    ];
  }

  @override
  Future<void> saveSkillsData(SkillsDataModel skillsData) async {
    await sharedPreferences.setString('skills_data', skillsData.toJson().toString());
  }

  @override
  Future<SkillsDataModel?> getSkillsData() async {
    final skillsDataString = sharedPreferences.getString('skills_data');
    if (skillsDataString != null) {
      // In a real app, you would parse JSON here
      // For now, returning null to indicate no saved data
      return null;
    }
    return null;
  }
}
