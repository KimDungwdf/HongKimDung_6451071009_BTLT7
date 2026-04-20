import 'user_model.dart';
import 'post_model.dart';
import 'product_model.dart';

class DashboardData {
  final List<UserModel> users;
  final List<PostModel> posts;
  final List<ProductModel> products;

  DashboardData({
    required this.users,
    required this.posts,
    required this.products,
  });
}