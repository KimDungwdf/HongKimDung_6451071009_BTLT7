import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<http.Response> createPostRaw(String jsonBody) async {
    final url = Uri.parse('$baseUrl/posts');
    
    // Gọi lệnh POST
    return await http.post(
      url,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8', 
      },
      body: jsonBody,
    );
  }
}