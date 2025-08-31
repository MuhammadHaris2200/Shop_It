import 'package:flutter/material.dart';

import '../model/product_model.dart';
import '../widgets/add_product_card_widget.dart';

class ShoppingCardScreen extends StatelessWidget {
  const ShoppingCardScreen({super.key, required this.productsList});

  final List<Product> productsList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///AppBar
      appBar: AppBar(
        title: Text(
          "Shopping Cart",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      ///body
      body: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: productsList.length,
        itemBuilder: (context, index) {
          return AddProductCardWidget(
            product: productsList[index],
          );
        },
      ),

      ///buy now button at bottom
      floatingActionButton: FloatingActionButton.extended(
        shape: StadiumBorder(),
        backgroundColor: Colors.blue,
        onPressed: () {},
        label: Text("Buy Now", style: TextStyle(color: Colors.white)),
        icon: Icon(Icons.shopping_cart, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
