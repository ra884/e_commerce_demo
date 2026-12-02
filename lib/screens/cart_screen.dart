import 'package:flutter/material.dart';
import 'package:flutter_demo/providers/cart_provider.dart';
import 'package:flutter_demo/widgets/custom_listtile.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Your Cart",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 16, 65, 105),
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          var data = value.cartObject?.CartItems;
          if (data == null) {
            value.RequestGetCart();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return CustomListtile(cartItem: data[index]);
              },
            );
          }
        },
      ),
    );
  }
}
