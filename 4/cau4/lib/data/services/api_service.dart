import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<http.Response> getUserRaw(int id) async {
    final url = Uri.parse('$baseUrl/users/$id');
    return await http.get(url);
  }

  Future<http.Response> updateUserRaw(int id, String jsonBody) async {
    final url = Uri.parse('$baseUrl/users/$id');
    return await http.put(
      url,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonBody,
    );
  }
}