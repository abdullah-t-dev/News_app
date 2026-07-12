import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/models/Categories_news_model.dart';
import 'package:news_app/models/news_channel_headline.dart';

class NewsRepository {
  Future<NewsChannelHeadlineModel> fetchNewsChannelHeadlinesApi(
    String channelName,
  ) async {
    String url =
        'https://newsapi.org/v2/top-headlines?sources=$channelName&apiKey=df267f3614d94f43a4e0d5472be0ef01';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsChannelHeadlineModel.fromJson(body);
    }
    throw Exception('Error');
  }

  Future<CategoriesNewsModel> fetchCategoriesNewsApi(String category) async {
    String url =
        'https://newsapi.org/v2/everything?q=${category}&apiKey=df267f3614d94f43a4e0d5472be0ef01';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return CategoriesNewsModel.fromJson(body);
    }
    throw Exception('Error');
  }
}
