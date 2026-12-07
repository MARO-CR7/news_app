import 'package:flutter/widgets.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/article_service.dart';

class ArticleProvider extends ChangeNotifier {
  Article? model;
  Article? search;

  Future<void> getAllProvider() async {
    model = await ArticleService.getAll();
    notifyListeners();
  }

  Future<void> getBySearchProvider(String title) async {
    search = await ArticleService.getBySearch(title);
    notifyListeners();
  }
}
