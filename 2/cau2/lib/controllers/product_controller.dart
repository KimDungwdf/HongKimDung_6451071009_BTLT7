import '../data/models/product_model.dart';
import '../data/repository/product_repository.dart';

class ProductController {
  final ProductRepository _repository = ProductRepository();

  Future<ProductModel> getProductDetail(int id) {
    return _repository.fetchProduct(id);
  }
}
