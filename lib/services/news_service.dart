import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsService {
  static const _apiKey = String.fromEnvironment('GNEWS_KEY');

  Future<List<dynamic>> topHeadlines(String category, String lang) async {
    final uri = Uri.https('gnews.io', '/api/v4/top-headlines', {
      'category': category,
      'lang': lang,
      'max': '10',
      'apikey': _apiKey,
    });
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw http.ClientException('HTTP ${response.statusCode}');
    }
    final body = jsonDecode(utf8.decode(response.bodyBytes));
    return body['articles'] as List<dynamic>;
  }
}
