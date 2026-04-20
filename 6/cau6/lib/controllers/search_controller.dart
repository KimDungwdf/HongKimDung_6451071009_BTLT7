import '../data/models/product_model.dart';
import '../data/repository/product_repository.dart';

class SearchProductController {
  final ProductRepository _repository = ProductRepository();

  Future<List<ProductModel>> search(String query) {
    return _repository.searchProducts(query);
  }
}