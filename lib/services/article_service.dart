import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class ArticleService {
  static Dio dio = Dio();

  static Future<Article> getAll() async{
    try{
      Response response = await dio.get("https://newsapi.org/v2/everything?q=&from=2026-11-01&sortBy=publishedAt&apiKey=b466261c5097448ba2ca80b94625da67");

      return Auth.fromJson(response.data);
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }
}