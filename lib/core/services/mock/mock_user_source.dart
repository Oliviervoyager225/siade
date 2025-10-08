import 'dart:async';
import '../../../data/models/user/user.dart';

class MockUserSource {
  Future<User> fetchCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return User(id: '1', name: 'Invité', email: 'invite@demo.com');
  }
}
