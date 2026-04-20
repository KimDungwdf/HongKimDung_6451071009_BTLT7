import 'package:http/http.dart' as http;

class ApiService {
  Future<http.Response> getUsersRaw() async {
    return await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users?_limit=3'),
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0",
      },
    );
  }

  Future<http.Response> getPostsRaw() async {
    return await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=3'),
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0",
      },
    );
  }

  Future<http.Response> getProductsRaw() async {
    return await http.get(Uri.parse('https://fakestoreapi.com/products?limit=3'));
  }
}