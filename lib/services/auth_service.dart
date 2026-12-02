import 'package:dio/dio.dart';
import 'package:flutter_demo/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();
  static String baseUrl = "https://e-shoppingapi.runasp.net/api";
  static Future<AuthModel> SignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "$baseUrl/auth/register",
        data: {
          "name": name,
          "email": email,
          "password": password,
          "phone": phone,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }

  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      Response response = await dio.post(
        "$baseUrl/auth/login",
        data: {"email": email, "password": password},
      );
      var model = response.data;
      prefs.setString("token", model["data"]["token"]);
      return AuthModel.fromJson(model);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }
}
