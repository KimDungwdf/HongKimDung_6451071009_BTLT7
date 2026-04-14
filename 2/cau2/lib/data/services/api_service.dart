import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://fakestoreapi.com';

  // Lấy dữ liệu thô của 1 sản phẩm dựa vào ID
  Future<http.Response> getProductRaw(int id) async {
    final url = Uri.parse('$baseUrl/products/$id');
    return await http.get(url);
  }
}