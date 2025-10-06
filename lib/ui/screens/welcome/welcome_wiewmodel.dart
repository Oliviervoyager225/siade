// lib/ui/screens/welcome/welcome_viewmodel.dart
import 'package:flutter/foundation.dart';
import '../../../data/models/welcome_page.dart';

class WelcomePageViewModel extends ChangeNotifier {
  WelcomePageViewModel(this._page);

  WelcomePage _page;
  WelcomePage get page => _page;

  // Méthode pour changer l'image centrale
  void changeImage(String newAsset) {
    _page = WelcomePage(
      imageAsset: newAsset,
      title: _page.title,
      description: _page.description,
    );
    notifyListeners();
  }

  // Tu peux ajouter d'autres méthodes pour changer le titre, la description, etc.
}
