import 'dart:convert';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductRepository {
  final ApiService _apiService = ApiService();

  Future<ProductModel> fetchProduct(int id) async {
    try {
      final response = await _apiService.getProductRaw(id);

      if (response.statusCode == 200) {
       
        Map<String, dynamic> data = jsonDecode(response.body);
        return ProductModel.fromJson(data);
      } else {
        throw Exception('Lỗi server: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Không thể tải chi tiết sản phẩm. Lỗi: $e');
    }
  }
}