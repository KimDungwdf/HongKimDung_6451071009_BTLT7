import '../data/models/user_model.dart';
import '../data/repository/user_repository.dart';

class UserController {
  final UserRepository _repository = UserRepository();

  // Hàm này sẽ cung cấp Future cho FutureBuilder ở View
  Future<List<UserModel>> getUsers() {
    return _repository.fetchUsers();
  }
}