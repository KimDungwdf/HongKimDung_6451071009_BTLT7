import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<http.Response> getNewsRaw() async {
    return await http.get(
      Uri.parse('$baseUrl/posts?_limit=15'),
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0",
      },
    );
  }
}