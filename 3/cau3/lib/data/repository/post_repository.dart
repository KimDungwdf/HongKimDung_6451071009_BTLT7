import 'dart:convert';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostRepository {
  final ApiService _apiService = ApiService();

  Future<PostModel> createPost(PostModel newPost) async {
    try {
      // 1. Chuyển Object thành chuỗi JSON
      String jsonBody = jsonEncode(newPost.toJson());

      // 2. Gửi request
      final response = await _apiService.createPostRaw(jsonBody);

      // 3. Status code 201 (Created) báo hiệu tạo thành công
      if (response.statusCode == 201) {
        // Trả về Object mà server vừa confirm
        Map<String, dynamic> data = jsonDecode(response.body);
        return PostModel.fromJson(data);
      } else {
        throw Exception('Lỗi server: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Không thể tạo bài viết. Lỗi: $e');
    }
  }
}