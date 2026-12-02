import 'package:flutter/material.dart';
import 'package:flutter_demo/models/product_model.dart';
import 'package:flutter_demo/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CustomProductCard extends StatelessWidget {
  final ProductModel product;

  const new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    var provider = context.read<CartProvider>();
    return Container(
      width: 100,
      height: 100,
      child: Card(
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            spacing: 10,
            mainAxisAlignment: .center,
            children: [
              Image.network(
                product.image,
                width: 100,
                height: 100,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.broken_image),
              ),
              Text(product.name, style: TextStyle(fontWeight: .bold)),
              Text(product.description),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: .center,
                spacing: 20,
                children: [
                  Text(
                    "\$${product.price}",
                    style: TextStyle(fontWeight: .bold),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      provider.RequestAddToCart(
                        productId: product.id,
                        quantity: 1,
                      );
                    },
                    child: Row(
                      children: [Icon(Icons.shopping_cart), Text("Add")],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
