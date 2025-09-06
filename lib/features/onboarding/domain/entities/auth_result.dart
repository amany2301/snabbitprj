import 'package:equatable/equatable.dart';

class AuthResult extends Equatable {
  final bool isSuccess;
  final String? token;
  final String? errorMessage;
  final bool isNewUser;

  const AuthResult({
    required this.isSuccess,
    this.token,
    this.errorMessage,
    this.isNewUser = false,
  });

  @override
  List<Object?> get props => [isSuccess, token, errorMessage, isNewUser];
}
