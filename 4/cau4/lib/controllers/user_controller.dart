import '../data/models/user_model.dart';
import '../data/repository/user_repository.dart';

class UserController {
  final UserRepository _repository = UserRepository();

  Future<UserModel> getUserDetail(int id) {
    return _repository.fetchUser(id);
  }

  Future<UserModel> updateUserInfo(int id, String name, String email) {
    UserModel updatedUser = UserModel(id: id, name: name, email: email);
    return _repository.updateUser(id, updatedUser);
  }
}