import 'dart:convert';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductRepository {
  final ApiService _apiService = ApiService();

  Future<ProductModel> fetchProduct(int id) async {
    try {
      final response = await _apiService.getProductRaw(id);

      if (response.statusCode == 200) {
        // Vì API trả về 1 Object JSON (bắt đầu bằng ngoặc nhọn {}) nên ta parse thẳng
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