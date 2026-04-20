import 'dart:convert';
import '../models/dashboard_data.dart';
import '../models/post_model.dart';
import '../models/product_model.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class DashboardRepository {
  final ApiService _apiService = ApiService();

  Future<List<UserModel>> _fetchUsers() async {
    final res = await _apiService.getUsersRaw();
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => UserModel.fromJson(e)).toList();
    }
    throw Exception('Error Users');
  }

  Future<List<PostModel>> _fetchPosts() async {
    final res = await _apiService.getPostsRaw();
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => PostModel.fromJson(e)).toList();
    }
    throw Exception('Error Posts');
  }

  Future<List<ProductModel>> _fetchProducts() async {
    final res = await _apiService.getProductsRaw();
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    }
    throw Exception('Error Products');
  }

  Future<DashboardData> fetchDashboard() async {
    final results = await Future.wait([
      _fetchUsers(),
      _fetchPosts(),
      _fetchProducts(),
    ]);

    return DashboardData(
      users: results[0] as List<UserModel>,
      posts: results[1] as List<PostModel>,
      products: results[2] as List<ProductModel>,
    );
  }
}