import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<http.Response> getUsersRaw() async {
    final url = Uri.parse('$baseUrl/users');
    
    // Thêm headers vào request để tránh bị server chặn (Lỗi 403)
    return await http.get(
      url,
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36"
      },
    );
  }
}