import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_it/model/product_model.dart';
import 'package:shop_it/provider/data_provider.dart';

import '../screens/add_products_screen.dart';

class AddProductCardWidget extends StatefulWidget {
  const AddProductCardWidget({super.key, required this.product});

  ///is variable ka mtlb ha k jb ye class call hogi tw product variable ma kuch na kuch dena lazmi ha
  ///bcz required laga hova ha
  final Product product;

  @override
  State<AddProductCardWidget> createState() => _AddProductCardWidgetState();
}

class _AddProductCardWidgetState extends State<AddProductCardWidget> {
  @override
  Widget build(BuildContext context) {
    DataProvider dataProvider = Provider.of<DataProvider>(context);
    ///card widget for showing products in it
    return Card(
      ///when item is added card color is lighter green else grey shade
      color: widget.product.isAdded
          ? const Color.fromARGB(255, 192, 255, 194)
          : Colors.grey.shade200,
      margin: EdgeInsets.symmetric(
        vertical: mq.height * 0.01,
        horizontal: mq.width * .04,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      elevation: 5,
      child: ListTile(
        ///list tile for showing product in sequence or discipline
        contentPadding: EdgeInsets.only(
          left: mq.width * 0.03,
          right: mq.width * 0.03,
          top: mq.height * 0.02,
          bottom: mq.height * 0.02,
        ),

        ///ye list tile k leading ma image model se arha ha
        leading: Image.asset("assets/images/${widget.product.image}"),

        ///ye list tile k title ma data model se arha ha
        title: Text(widget.product.title,
        style: TextStyle(fontWeight: FontWeight.w600),),

        ///ye list tile k subtitle ma data model se arha ha
        subtitle: Text(
          "\$${widget.product.price}.00"),

        ///elevated btn for add item in cart
        trailing: widget.product.isAdded
            ? IconButton(
                onPressed: () {
                  dataProvider.decrement();
                  print("decrement");
                  ///remove item from shopping cart when this button is pressed
                  setState(() {
                    widget.product.isAdded = false;
                  });
                  ///snack bar for showing items removed from cart
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: Duration(milliseconds: 500),
                      content: Text("Removed from cart"),
                      backgroundColor: Colors.black,
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.all(16),
                      shape: StadiumBorder(),
                    ),
                  );
                },
                icon: Image.asset("assets/images/done.png"),
              )
            : ElevatedButton.icon(
          ///add item in shopping cart when this button is pressed
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellowAccent.shade700,
                ),
                onPressed: () {
                  dataProvider.increment();
                  print("increment");
                  ///items added in cart when this button is pressed
                  setState(() {
                    widget.product.isAdded = true;
                  });
                  ///snack bar for showing items added to cart
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: Duration(milliseconds: 500),
                      content: Text("Added to cart"),
                      backgroundColor: Colors.blue,
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.all(16), // screen se gap
                      shape: StadiumBorder()
                    ),
                  );
                },
                label: const Text("Add"),
                icon: const Icon(Icons.shopping_cart_checkout_outlined),
              ),
      ),
    );
  }
}
