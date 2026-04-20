import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsRepository {
  final ApiService _apiService = ApiService();
  final String _cacheKey = 'news_cache_data';

  Future<List<NewsModel>> fetchNews({bool forceRefresh = false}) async {
    final prefs = await SharedPreferences.getInstance();

    if (!forceRefresh) {
      final cachedData = prefs.getString(_cacheKey);
      if (cachedData != null) {
        List<dynamic> data = jsonDecode(cachedData);
        return data.map((json) => NewsModel.fromJson(json)).toList();
      }
    }

    try {
      final response = await _apiService.getNewsRaw();
      if (response.statusCode == 200) {
        await prefs.setString(_cacheKey, response.body);
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => NewsModel.fromJson(json)).toList();
      } else {
        throw Exception('Server Error');
      }
    } catch (e) {
      final cachedData = prefs.getString(_cacheKey);
      if (cachedData != null) {
        List<dynamic> data = jsonDecode(cachedData);
        return data.map((json) => NewsModel.fromJson(json)).toList();
      }
      throw Exception('Network Error & No Cache');
    }
  }
}