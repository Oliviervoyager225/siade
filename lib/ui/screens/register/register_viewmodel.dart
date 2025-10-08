import 'package:flutter/foundation.dart';

class RegisterViewModel extends ChangeNotifier {
  String _nom = '';
  String _prenom = '';
  String _email = '';
  String _password = '';
  String _confirmPassword = '';
  String _typeParticipant = '';
  bool _acceptConditions = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;
  String? _errorMessage;

  String get nom => _nom;
  String get prenom => _prenom;
  String get email => _email;
  String get password => _password;
  String get confirmPassword => _confirmPassword;
  String get typeParticipant => _typeParticipant;
  bool get acceptConditions => _acceptConditions;
  bool get isPasswordVisible => _isPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setNom(String value) {
    _nom = value;
    notifyListeners();
  }

  void setPrenom(String value) {
    _prenom = value;
    notifyListeners();
  }

  void setEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  void setConfirmPassword(String value) {
    _confirmPassword = value;
    notifyListeners();
  }

  void setTypeParticipant(String value) {
    _typeParticipant = value;
    notifyListeners();
  }

  void setAcceptConditions(bool value) {
    _acceptConditions = value;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  bool get isFormValid =>
      _nom.isNotEmpty &&
      _prenom.isNotEmpty &&
      _email.isNotEmpty &&
      _password.isNotEmpty &&
      _confirmPassword.isNotEmpty &&
      _typeParticipant.isNotEmpty &&
      _acceptConditions;

  Future<void> register() async {
    if (!isFormValid) {
      _errorMessage = 'Veuillez remplir tous les champs';
      notifyListeners();
      return;
    }

    if (_password != _confirmPassword) {
      _errorMessage = 'Les mots de passe ne correspondent pas';
      notifyListeners();
      return;
    }

    if (_password.length < 6) {
      _errorMessage = 'Le mot de passe doit contenir au moins 6 caractères';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implémenter la logique d'inscription réelle
      await Future.delayed(const Duration(seconds: 2));

      // Simuler une inscription réussie
      if (_email.contains('@')) {
        // Navigation sera gérée dans l'UI
        debugPrint('Inscription réussie pour: $_email');
      } else {
        _errorMessage = 'Email invalide';
      }
    } catch (e) {
      _errorMessage = 'Une erreur est survenue: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> registerWithSocial(String provider) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implémenter l'inscription sociale
      await Future.delayed(const Duration(seconds: 1));
      debugPrint('Inscription avec $provider');
    } catch (e) {
      _errorMessage = 'Erreur d\'inscription avec $provider';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
