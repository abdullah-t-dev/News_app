//import 'package:http/http.dart';
import 'package:news_app/models/Categories_news_model.dart';
import 'package:news_app/models/news_channel_headline.dart';
import 'package:news_app/repos/news_repository.dart';

class NewsViewModel {
  final _rep = NewsRepository();
  Future<NewsChannelHeadlineModel> fetchNewsChannelHeadlinesApi(
    String channelName,
  ) async {
    final response = await _rep.fetchNewsChannelHeadlinesApi(channelName);
    return response;
  }

  Future<CategoriesNewsModel> fetchCategoriesNewsApi(String category) async {
    final response = await _rep.fetchCategoriesNewsApi(category);
    return response;
  }
}
