import 'package:dio/dio.dart';
import 'package:flutter_demo/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartItemsModel> GetCart() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return CartItemsModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }

  static Future<void> AddToCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {"ProductId": productId, "Quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }

  static Future<void> UpadateCartItem({
    required int id,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"quantity": quantity},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }

  static Future<void> DeleteCartItem({required int id}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }
}
