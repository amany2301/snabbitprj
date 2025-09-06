import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/onboarding_bloc.dart';
import '../../domain/entities/user_credentials.dart';
import '../../../../core/utils/app_state_manager.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _referralCodeController = TextEditingController();
  final FocusNode _usernameFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _referralCodeFocusNode = FocusNode();

  bool _hasReferralCode = false;
  final bool _isSignUpMode = false;

  @override
  void initState() {
    super.initState();
    // Initialize with form state
    context.read<OnboardingBloc>().add(const UpdateUsername(''));
    context.read<OnboardingBloc>().add(const UpdatePassword(''));
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _referralCodeController.dispose();
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    _referralCodeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingCompleted) {
          // Save that user is now on questionnaire screen
          AppStateManager.saveCurrentScreen(AppStateManager.questionnaireScreen);
          context.go('/questionnaire');
        } else if (state is OnboardingError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
            child: Column(
              children: [
                const SizedBox(height: 60),

                // Main content area - takes available space
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    // Header

                    Text(
                      'Sign up or Login to continue',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Email field
                    _buildInputField(
                      controller: _usernameController,
                      focusNode: _usernameFocusNode,
                      hintText: 'Enter your email address',
                      onChanged: (value) {
                        context.read<OnboardingBloc>().add(UpdateUsername(value));
                      },
                    ),
                    const SizedBox(height: 20),

                    // Password field
                    _buildInputField(
                      controller: _passwordController,
                      focusNode: _passwordFocusNode,
                      hintText: 'Enter password',
                      obscureText: true,
                      onChanged: (value) {
                        context.read<OnboardingBloc>().add(UpdatePassword(value));
                      },
                    ),
                    const SizedBox(height: 20),

                    // Referral code checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: _hasReferralCode,
                          onChanged: (value) {
                            setState(() {
                              _hasReferralCode = value ?? false;
                            });
                            context.read<OnboardingBloc>().add(ToggleReferralCode(_hasReferralCode));
                          },
                          activeColor: const Color(0xFF8E44AD), // Purple color
                        ),
                        const Text(
                          'I have a referral code (optional)',
                          style: TextStyle(color: Colors.black),
                        ),
                      ],
                    ),

                    // Referral code field (conditional)
                    if (_hasReferralCode) ...[
                      const SizedBox(height: 8),
                      _buildInputField(
                        controller: _referralCodeController,
                        focusNode: _referralCodeFocusNode,
                        hintText: 'Enter referral code',
                        onChanged: (value) {
                          context.read<OnboardingBloc>().add(UpdateReferralCode(value));
                        },
                      ),
                    ],

                    const SizedBox(height: 32),
                  ],
                ),
                ),

                // Terms and Privacy Policy - always at bottom
                RichText(
                  text: const TextSpan(
                    style: TextStyle(color: Colors.black, fontSize: 14),
                    children: [
                      TextSpan(text: 'By clicking, I accept the '),
                      TextSpan(
                        text: 'Terms of Use',
                        style: TextStyle(decoration: TextDecoration.underline),
                      ),
                      TextSpan(text: ' & '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: TextStyle(decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Continue button always at bottom of screen
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: state is OnboardingFormState && state.canContinue
                        ? () => _handleContinue(context, state)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: state is OnboardingFormState && state.canContinue
                          ? const Color(0xFF8E44AD) // Dark purple when active
                          : const Color(0xFFE8D5F2), // Light purple when inactive
                      foregroundColor: state is OnboardingFormState && state.canContinue
                          ? Colors.white
                          : Colors.grey.shade600,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: state is OnboardingLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(_isSignUpMode ? 'Sign Up' : 'Continue'),
                  ),
                ),
                
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required Function(String) onChanged,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      onChanged: onChanged,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: focusNode.hasFocus
                ? const Color(0xFF8E44AD)
                : Colors.grey.shade300,
            width: focusNode.hasFocus ? 2 : 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF8E44AD),
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  void _handleContinue(BuildContext context, OnboardingFormState state) {
    final credentials = UserCredentials(
      username: state.username,
      password: state.password,
      referralCode: state.hasReferralCode ? state.referralCode : null,
    );

    if (_isSignUpMode) {
      context.read<OnboardingBloc>().add(SignUpUserEvent(credentials: credentials));
    } else {
      context.read<OnboardingBloc>().add(LoginUser(credentials: credentials));
    }
  }
}
