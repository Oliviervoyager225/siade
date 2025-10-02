import 'package:flutter/foundation.dart';
import '../../../data/models/onboarding_page.dart';

class OnboardingViewModel extends ChangeNotifier {
  OnboardingViewModel(this.pages);

  final List<OnboardingPage> pages;

  int _index = 0;
  int get index => _index;
  bool get isLast => _index == pages.length - 1;

  void setIndex(int i) {
    _index = i;
    notifyListeners();
  }
}
