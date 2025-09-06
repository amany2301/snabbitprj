import '../../domain/entities/onboarding_data.dart';

class OnboardingDataModel extends OnboardingData {
  const OnboardingDataModel({
    required super.title,
    required super.description,
    required super.imagePath,
    super.isLastPage,
  });

  factory OnboardingDataModel.fromJson(Map<String, dynamic> json) {
    return OnboardingDataModel(
      title: json['title'],
      description: json['description'],
      imagePath: json['imagePath'],
      isLastPage: json['isLastPage'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'isLastPage': isLastPage,
    };
  }
}
