import 'package:flutter/foundation.dart';

class ForgotPasswordViewModel extends ChangeNotifier {
  String _email = '';
  bool _isLoading = false;
  String? _errorMessage;
  bool _emailSent = false;

  String get email => _email;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get emailSent => _emailSent;

  void setEmail(String value) {
    _email = value;
    _errorMessage = null;
    notifyListeners();
  }

  bool get isFormValid => _email.isNotEmpty && _email.contains('@');

  Future<bool> sendResetEmail() async {
    // ← Retourne bool
    if (!isFormValid) {
      _errorMessage = 'Veuillez entrer une adresse email valide';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implémenter l'envoi d'email de réinitialisation
      await Future.delayed(const Duration(seconds: 2));

      _emailSent = true;
      debugPrint('Email de réinitialisation envoyé à: $_email');
      return true; // ← Retourne true si succès
    } catch (e) {
      _errorMessage = 'Erreur lors de l\'envoi de l\'email: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
