import '../../domain/entities/auth_result.dart';

class AuthResultModel extends AuthResult {
  const AuthResultModel({
    required super.isSuccess,
    super.token,
    super.errorMessage,
    super.isNewUser,
  });

  factory AuthResultModel.fromJson(Map<String, dynamic> json) {
    return AuthResultModel(
      isSuccess: json['isSuccess'],
      token: json['token'],
      errorMessage: json['errorMessage'],
      isNewUser: json['isNewUser'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'token': token,
      'errorMessage': errorMessage,
      'isNewUser': isNewUser,
    };
  }
}
