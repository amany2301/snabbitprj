import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.name,
    required super.email,
    required super.monthlyIncome,
    required super.monthlyExpenses,
    required super.financialGoals,
    // required super.createdAt,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      monthlyIncome: (json['monthlyIncome'] as num).toDouble(),
      monthlyExpenses: (json['monthlyExpenses'] as num).toDouble(),
      financialGoals: List<String>.from(json['financialGoals']),
      // createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'monthlyIncome': monthlyIncome,
      'monthlyExpenses': monthlyExpenses,
      'financialGoals': financialGoals,
      // 'createdAt': createdAt.toIso8601String(),
    };
  }
}
