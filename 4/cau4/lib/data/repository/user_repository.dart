import 'dart:convert';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserRepository {
  final ApiService _apiService = ApiService();

  Future<UserModel> fetchUser(int id) async {
    final response = await _apiService.getUserRaw(id);
    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load user');
    }
  }

  Future<UserModel> updateUser(int id, UserModel user) async {
    String jsonBody = jsonEncode(user.toJson());
    final response = await _apiService.updateUserRaw(id, jsonBody);
    
    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update user');
    }
  }
}