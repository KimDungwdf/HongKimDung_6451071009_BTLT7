import 'dart:convert';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostRepository {
  final ApiService _apiService = ApiService();

  Future<List<PostModel>> fetchPosts(int page, int limit) async {
    final response = await _apiService.getPostsRaw(page, limit);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => PostModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }
}