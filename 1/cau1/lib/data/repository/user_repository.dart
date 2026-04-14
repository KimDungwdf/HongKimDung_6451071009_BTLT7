import 'dart:convert';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserRepository {
  final ApiService _apiService = ApiService();

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await _apiService.getUsersRaw();

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => UserModel.fromJson(json)).toList();
      } else {
        throw Exception('Lỗi server: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Không thể tải dữ liệu. Lỗi: $e');
    }
  }
}