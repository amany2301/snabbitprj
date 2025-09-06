import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;
  final String email;
  final double monthlyIncome;
  final double monthlyExpenses;
  final List<String> financialGoals;
  // final DateTime createdAt;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.monthlyIncome,
    required this.monthlyExpenses,
    required this.financialGoals,
    // required this.createdAt,
  });

  @override
  List<Object> get props => [
        id,
        name,
        email,
        monthlyIncome,
        monthlyExpenses,
        financialGoals,
        // createdAt,
      ];
}
