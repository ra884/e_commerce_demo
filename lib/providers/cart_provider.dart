import 'package:flutter/material.dart';
import 'package:flutter_demo/models/cart_model.dart';
import 'package:flutter_demo/services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  CartItemsModel? cartObject;
  Future<void> RequestGetCart() async {
    cartObject = await CartService.GetCart();
    notifyListeners();
  }

  Future<void> RequestAddToCart({
    required int productId,
    required int quantity,
  }) async {
    await CartService.AddToCart(productId: productId, quantity: quantity);
    RequestGetCart();
  }

  Future<void> RequestUpdateCartItem({
    required int id,
    required int quantity,
  }) async {
    await CartService.UpadateCartItem(id: id, quantity: quantity);
    RequestGetCart();
  }

  Future<void> RequestDeleteCartItem({required int id}) async {
    await CartService.DeleteCartItem(id: id);
    RequestGetCart();
  }
}
