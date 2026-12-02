import 'package:flutter/material.dart';
import 'package:flutter_demo/models/product_model.dart';
import 'package:flutter_demo/services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? productsObject;
  Future<void> RequestGetProducts() async {
    productsObject = await ProductService.GetProducts();
    notifyListeners();
  }
}
