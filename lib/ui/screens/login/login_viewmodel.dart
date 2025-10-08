import 'package:flutter/foundation.dart';

class LoginViewModel extends ChangeNotifier {
  String _email = '';
  String _password = '';
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  String? _errorMessage;

  String get email => _email;
  String get password => _password;
  bool get isPasswordVisible => _isPasswordVisible;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  bool get isFormValid => _email.isNotEmpty && _password.isNotEmpty;

  Future<void> login() async {
    if (!isFormValid) {
      _errorMessage = 'Veuillez remplir tous les champs';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implémenter la logique de connexion réelle
      await Future.delayed(const Duration(seconds: 2));

      // Simuler une connexion réussie
      if (_email.contains('@') && _password.length >= 6) {
        // Navigation sera gérée dans l'UI
      } else {
        _errorMessage = 'Email ou mot de passe incorrect';
      }
    } catch (e) {
      _errorMessage = 'Une erreur est survenue: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loginWithSocial(String provider) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implémenter la connexion sociale
      await Future.delayed(const Duration(seconds: 1));
      debugPrint('Connexion avec $provider');
    } catch (e) {
      _errorMessage = 'Erreur de connexion avec $provider';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> forgotPassword() async {
    if (_email.isEmpty) {
      _errorMessage = 'Veuillez entrer votre email';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implémenter la réinitialisation du mot de passe
      await Future.delayed(const Duration(seconds: 1));
      debugPrint('Email de réinitialisation envoyé à: $_email');
    } catch (e) {
      _errorMessage = 'Erreur lors de l\'envoi de l\'email';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
