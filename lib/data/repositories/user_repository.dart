import '../../core/services/mock/mock_user_source.dart';
import '../models/user/user.dart';

class UserRepository {
  UserRepository(this._source);
  final MockUserSource _source;

  Future<User> getCurrentUser() => _source.fetchCurrentUser();
}
