import 'package:flutter/foundation.dart';
import '../../data/models/user/user.dart';
import '../../../data/repositories/user_repository.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._repo);
  final UserRepository _repo;

  User? user;
  bool loading = false;
  String? error;

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      user = await _repo.getCurrentUser();
      loading = false;
      notifyListeners();
    } catch (e) {
      error = e.toString();
      loading = false;
      notifyListeners();
    }
  }
}
