import 'package:siade/core/services/mock/mock_user_source.dart';

import '../../data/models/user/user.dart';

class AuthService {
  final MockUserSource _userSource;

  AuthService(this._userSource);

  Future<User> login(String email, String password) async {
    // Simuler une vérification
    await Future.delayed(const Duration(seconds: 1));

    if (email.contains('@') && password.length >= 6) {
      return await _userSource.fetchCurrentUser();
    } else {
      throw Exception('Email ou mot de passe incorrect');
    }
  }

  Future<User> loginWithSocial(String provider) async {
    await Future.delayed(const Duration(seconds: 1));
    return await _userSource.fetchCurrentUser();
  }

  Future<void> forgotPassword(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simuler l'envoi d'email
  }
}
