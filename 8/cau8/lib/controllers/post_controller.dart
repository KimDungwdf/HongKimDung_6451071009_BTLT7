import '../data/models/post_model.dart';
import '../data/repository/post_repository.dart';

class PostController {
  final PostRepository _repository = PostRepository();

  Future<List<PostModel>> getPosts(int page, int limit) {
    return _repository.fetchPosts(page, limit);
  }
}