import 'package:flutter/material.dart';
import 'package:flutter_demo/models/cart_model.dart';
import 'package:flutter_demo/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CustomListtile extends StatelessWidget {
  final CartItemModel cartItem;

  const new({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    var provider = context.read<CartProvider>();
    return Card(
      elevation: 5,
      child: ListTile(
        leading: Image.network(cartItem.image),
        title: Text(cartItem.productName),
        subtitle: Text("\$${cartItem.price}"),
        trailing: Row(
          mainAxisSize: .min,
          spacing: 5,
          children: [
            Container(
              child: Row(
                mainAxisSize: .min,
                children: [
                  IconButton(
                    onPressed: () {
                      provider.RequestUpdateCartItem(
                        id: cartItem.id,
                        quantity: cartItem.quantity + 1,
                      );
                    },
                    icon: Icon(Icons.add),
                  ),
                  Text("${cartItem.quantity}"),
                  IconButton(
                    onPressed: () {
                      provider.RequestUpdateCartItem(
                        id: cartItem.id,
                        quantity: cartItem.quantity - 1,
                      );
                    },
                    icon: Icon(Icons.remove),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                provider.RequestDeleteCartItem(id: cartItem.id);
              },
              icon: Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
