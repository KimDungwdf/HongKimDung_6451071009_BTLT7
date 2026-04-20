import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<http.Response> getPostsRaw(int page, int limit) async {
    final url = Uri.parse('$baseUrl/posts?_page=$page&_limit=$limit');
    return await http.get(
      url,
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0",
      },
    );
  }
}