import 'dart:convert';
import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsRepository {
  final ApiService _apiService = ApiService();

  Future<List<NewsModel>> fetchNews() async {
    final response = await _apiService.getNewsRaw();

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => NewsModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}