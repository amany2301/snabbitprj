import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/skills_data.dart';
import '../bloc/skills_bloc.dart';
import '../../domain/entities/skills_question.dart';
import '../../../../core/utils/app_state_manager.dart';

class SkillsForm extends StatefulWidget {
  const SkillsForm({super.key});

  @override
  State<SkillsForm> createState() => _SkillsFormState();
}

class _SkillsFormState extends State<SkillsForm> {
  final TextEditingController _dayController = TextEditingController();
  final TextEditingController _monthController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  List<String> _selectedTasks = [];
  String? _smartphoneAnswer;
  String? _googleMapsAnswer;
  String? _phoneForJobAnswer;

  @override
  void dispose() {
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  // Save current progress
  void _saveProgress() {
    final progress = {
      'selectedTasks': _selectedTasks,
      'smartphoneAnswer': _smartphoneAnswer,
      'googleMapsAnswer': _googleMapsAnswer,
      'phoneForJobAnswer': _phoneForJobAnswer,
      'day': _dayController.text,
      'month': _monthController.text,
      'year': _yearController.text,
    };
    AppStateManager.saveQuestionnaireProgress(progress);
  }

  double _calculateProgress() {
    int completedQuestions = 0;
    int totalQuestions = 4; // Total number of questions

    // Question 1: Tasks selection
    if (_selectedTasks.isNotEmpty) completedQuestions++;

    // Question 2: Smartphone
    if (_smartphoneAnswer != null) completedQuestions++;

    // Question 3: Google Maps (always visible)
    if (_googleMapsAnswer != null) completedQuestions++;

    // Question 4: Date of birth
    if (_dayController.text.isNotEmpty && 
        _monthController.text.isNotEmpty && 
        _yearController.text.isNotEmpty) {
      completedQuestions++;
    }

    return completedQuestions / totalQuestions;
  }

  bool _canContinue() {
    // Check if all required questions are answered
    bool tasksAnswered = _selectedTasks.isNotEmpty;
    bool smartphoneAnswered = _smartphoneAnswer != null;
    bool googleMapsAnswered = _googleMapsAnswer != null;
    bool dateAnswered = _dayController.text.isNotEmpty && 
                      _monthController.text.isNotEmpty && 
                      _yearController.text.isNotEmpty;

    return tasksAnswered && smartphoneAnswered && googleMapsAnswered && dateAnswered;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SkillsBloc, SkillsState>(
      listener: (context, state) {
        if (state is SkillsCompleted) {
          // Save that user completed questionnaire and is now on home screen
          AppStateManager.saveCurrentScreen(AppStateManager.homeScreen);
          context.go('/home');
        } else if (state is SkillsError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is SkillsLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.white),
          );
        }

        if (state is SkillsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${state.message}',
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<SkillsBloc>().add(LoadSkillsQuestions());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (state is SkillsLoaded) {
          return Column(
            children: [
              // Progress bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: LinearProgressIndicator(
                  value: _calculateProgress(), // Dynamic progress based on answers
                  backgroundColor: Colors.grey,
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF371382)),
                ),
              ),
              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Text(
                          'Skills',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tell us a bit more about yourself.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Tasks question
                        _buildMultipleChoiceQuestion(
                          context,
                          state.questions.firstWhere((q) => q.id == 'tasks'),
                          _selectedTasks,
                          (selectedTasks) {
                            setState(() {
                              _selectedTasks = selectedTasks;
                              _saveProgress();
                            });
                          },
                        ),
                        const SizedBox(height: 24),

                        // Smartphone question
                        _buildSingleChoiceQuestion(
                          context,
                          state.questions.firstWhere((q) => q.id == 'smartphone'),
                          _smartphoneAnswer,
                          (value) {
                            setState(() {
                              _smartphoneAnswer = value;
                              // Reset phone for job answer when smartphone changes to Yes
                              if (value == 'Yes') {
                                _phoneForJobAnswer = null;
                              }
                              _saveProgress();
                            });
                          },
                        ),
                        const SizedBox(height: 16),

                        // Conditional phone for job question
                        if (_smartphoneAnswer == 'No') ...[
                          _buildSingleChoiceQuestion(
                            context,
                            state.questions.firstWhere((q) => q.id == 'phone_for_job'),
                            _phoneForJobAnswer,
                            (value) {
                              setState(() {
                                _phoneForJobAnswer = value;
                                _saveProgress();
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Google Maps question (always visible)
                        _buildSingleChoiceQuestion(
                          context,
                          state.questions.firstWhere((q) => q.id == 'google_maps'),
                          _googleMapsAnswer,
                          (value) {
                            setState(() {
                              _googleMapsAnswer = value;
                              _saveProgress();
                            });
                          },
                        ),
                        const SizedBox(height: 24),

                        // Date of birth
                        _buildDateOfBirthSection(context),
                        const SizedBox(height: 32),

                        // Continue button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _canContinue()
                                ? () {
                                    // Create SkillsData from current form state
                                    final skillsData = SkillsData(
                                      completedTasks: _selectedTasks,
                                      hasSmartphone: _smartphoneAnswer == 'Yes',
                                      hasUsedGoogleMaps: _googleMapsAnswer == 'Yes',
                                      canGetPhoneForJob: _phoneForJobAnswer == 'Yes',
                                      dateOfBirth: _dayController.text.isNotEmpty && 
                                                  _monthController.text.isNotEmpty && 
                                                  _yearController.text.isNotEmpty
                                          ? DateTime(
                                              int.parse(_yearController.text),
                                              int.parse(_monthController.text),
                                              int.parse(_dayController.text),
                                            )
                                          : null,
                                    );
                                    
                                    print('📝 Submitting skills data: $skillsData');
                                    context.read<SkillsBloc>().add(CompleteSkillsQuestionnaire(skillsData: skillsData));
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _canContinue()
                                  ? const Color(0xFF371382)
                                  : const Color(0xFFE8D5F2),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: state is SkillsLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : const Text('Continue'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        return const Center(
          child: Text('Something went wrong', style: TextStyle(color: Colors.white)),
        );
      },
    );
  }

  Widget _buildMultipleChoiceQuestion(
    BuildContext context,
    SkillsQuestion question,
    List<String> selectedValues,
    Function(List<String>) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question.text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: question.options!.map((option) {
            final isSelected = selectedValues.contains(option);
            return GestureDetector(
              onTap: () {
                List<String> newSelection = List.from(selectedValues);
                if (isSelected) {
                  newSelection.remove(option);
                } else {
                  newSelection.add(option);
                }
                onChanged(newSelection);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF371382) : Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? const Color(0xFF371382) : Colors.grey[300]!,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isSelected ? Icons.check : Icons.check_box_outline_blank,
                      color: isSelected ? Colors.white : Colors.grey[600],
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      option,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSingleChoiceQuestion(
    BuildContext context,
    SkillsQuestion question,
    String? selectedValue,
    Function(String) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question.text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: question.options!.map((option) {
            final isSelected = selectedValue == option;
            return Expanded(
              child: GestureDetector(
                onTap: () => onChanged(option),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF371382) : Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF371382) : Colors.grey[300]!,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                        color: isSelected ? Colors.white : Colors.grey[600],
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        option,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDateOfBirthSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Date of birth',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDateField(
                controller: _dayController,
                hintText: 'DD',
                maxLength: 2,
                onChanged: (value) => setState(() {
                  _saveProgress();
                }),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDateField(
                controller: _monthController,
                hintText: 'MM',
                maxLength: 2,
                onChanged: (value) => setState(() {
                  _saveProgress();
                }),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDateField(
                controller: _yearController,
                hintText: 'YYYY',
                maxLength: 4,
                onChanged: (value) => setState(() {
                  _saveProgress();
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String hintText,
    required int maxLength,
    required Function(String) onChanged,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      maxLength: maxLength,
      onChanged: onChanged,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF371382), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        counterText: '',
      ),
    );
  }

}
