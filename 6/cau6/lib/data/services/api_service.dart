import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://dummyjson.com';

  Future<http.Response> searchProductsRaw(String query) async {
    final url = Uri.parse('$baseUrl/products/search?q=$query');
    return await http.get(url);
  }
}