import 'package:flutter/material.dart';
import 'package:flutter_demo/providers/product_provider.dart';
import 'package:flutter_demo/screens/cart_screen.dart';
import 'package:flutter_demo/widgets/custom_product_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Shopping",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 16, 65, 105),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart, size: 20, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          var data = value.productsObject?.products;
          if (data == null) {
            value.RequestGetProducts();
            return Center(child: CircularProgressIndicator());
          } else {
            return Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  childAspectRatio: 1.5,
                ),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return CustomProductCard(product: data[index]);
                },
              ),
            );
          }
        },
      ),
    );
  }
}
