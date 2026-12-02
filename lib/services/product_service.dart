import 'package:dio/dio.dart';
import 'package:flutter_demo/models/product_model.dart';

class ProductService {
  static Dio dio = Dio();
  static Future<ProductsModel> GetProducts() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return ProductsModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }
}
