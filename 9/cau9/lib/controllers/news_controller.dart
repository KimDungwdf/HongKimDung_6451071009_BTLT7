import '../data/models/news_model.dart';
import '../data/repository/news_repository.dart';

class NewsController {
  final NewsRepository _repository = NewsRepository();

  Future<List<NewsModel>> getNews({bool forceRefresh = false}) {
    return _repository.fetchNews(forceRefresh: forceRefresh);
  }
}