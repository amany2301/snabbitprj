import 'package:equatable/equatable.dart';

class UserCredentials extends Equatable {
  final String username;
  final String password;
  final String? referralCode;

  const UserCredentials({
    required this.username,
    required this.password,
    this.referralCode,
  });

  @override
  List<Object?> get props => [username, password, referralCode];
}
