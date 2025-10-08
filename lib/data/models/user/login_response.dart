// Modèle de réponse de connexion

import 'user.dart';

class LoginResponse {
  final String token;
  final User user;
  final String? refreshToken;

  LoginResponse({required this.token, required this.user, this.refreshToken});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      refreshToken: json['refresh_token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': user.toJson(),
      'refresh_token': refreshToken,
    };
  }
}
