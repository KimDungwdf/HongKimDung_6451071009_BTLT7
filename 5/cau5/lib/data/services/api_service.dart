import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<http.Response> getTasksRaw() async {
    return await http.get(
      Uri.parse('$baseUrl/todos?_limit=10'),
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0",
      },
    );
  }

  Future<http.Response> deleteTaskRaw(int id) async {
    return await http.delete(
      Uri.parse('$baseUrl/posts/$id'),
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0",
      },
    );
  }
}