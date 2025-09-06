import 'package:equatable/equatable.dart';

class OnboardingData extends Equatable {
  final String title;
  final String description;
  final String imagePath;
  final bool isLastPage;

  const OnboardingData({
    required this.title,
    required this.description,
    required this.imagePath,
    this.isLastPage = false,
  });

  @override
  List<Object> get props => [title, description, imagePath, isLastPage];
}
