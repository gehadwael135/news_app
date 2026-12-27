import '../models/article.dart';
import '../services/news_service.dart';

class NewsRepository {
  NewsRepository(this._service);

  final NewsService _service;
  final Map<String, List<Article>> _cache = {};

  Future<List<Article>> headlines(String category, String lang,
      {bool refresh = false}) async {
    final key = '$category-$lang';
    if (!refresh && _cache.containsKey(key)) return _cache[key]!;
    final json = await _service.topHeadlines(category, lang);
    return _cache[key] = [
      for (final item in json) Article.fromJson(item as Map<String, dynamic>)
    ];
  }
}
