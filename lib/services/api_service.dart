import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class ApiService {
  static const String _apiKey = 'f4e79221a4054aa8bd95cd562f3d0f9d';
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<Article>> fetchTopHeadlines() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/top-headlines?country=us&apiKey=$_apiKey'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      if (json['status'] == 'ok') {
        final List<dynamic> articlesJson = json['articles'];
        return articlesJson.map((e) => Article.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load news: ${json['message']}');
      }
    } else {
      throw Exception('Failed to load news. Status Code: ${response.statusCode}');
    }
  }
}
