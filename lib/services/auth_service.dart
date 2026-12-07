import 'package:dio/dio.dart';
import 'package:news_app/models/auth_model.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<Auth> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try{
      Response response = await dio.post("https://elsewedyteam.runasp.net/api/Regester/AddUser", data: {
        "name": name,
        "phone": phone,
        "email": email,
        "password": password
      });

      return Auth.fromJson(response.data);
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }


  static Future<Auth> login({
    required String email,
    required String password,
  }) async {
    try{
      Response response = await dio.post("https://elsewedyteam.runasp.net/api/Login/CheckUser", data: {
        
        "email": email,
        "password": password
      });

      return Auth.fromJson(response.data);
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }
}
