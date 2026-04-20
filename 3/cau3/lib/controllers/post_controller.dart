import '../data/models/post_model.dart';
import '../data/repository/post_repository.dart';

class PostController {
  final PostRepository _repository = PostRepository();

  Future<PostModel> createNewPost(String title, String body) {
   
    PostModel newPost = PostModel(title: title, body: body, userId: 1);
    return _repository.createPost(newPost);
  }
}