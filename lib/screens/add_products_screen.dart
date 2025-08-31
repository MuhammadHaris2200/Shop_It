import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_it/provider/data_provider.dart';
import 'package:shop_it/screens/shopping_card_screen.dart';
import '../model/product_model.dart';
import '../widgets/add_product_card_widget.dart';

///for device width & height
late Size mq;

class AddProductsScreen extends StatefulWidget {
  const AddProductsScreen({super.key});

  @override
  State<AddProductsScreen> createState() => _AddProductsScreenState();
}

class _AddProductsScreenState extends State<AddProductsScreen> {
  ///list of products which shown in card
  final List<Product> productList = [
    Product(title: "Airpods", image: "airpods.png", price: "100"),
    Product(title: "Cap", image: "cap.png", price: "200"),
    Product(title: "Puzzle", image: "puzzle.png", price: "300"),
    Product(title: "Sport shoes", image: "running-shoes.png", price: "400"),
    Product(title: "School bag", image: "school.png", price: "500"),
    Product(title: "Formal shoes", image: "shoes.png", price: "600"),
    Product(title: "Woman bag", image: "woman-bag.png", price: "700"),
    Product(title: "Chair", image: "swivel-chair.png", price: "800"),
    Product(title: "Water bottle", image: "water-bottle.png", price: "900"),
    Product(title: "Laptop bag", image: "laptop bag.png", price: "1000"),
  ];

  @override
  Widget build(BuildContext context) {
    ///we give value to (mq) variable here!
    mq = MediaQuery.of(context).size;

    return Consumer<DataProvider>(builder: (context, value, child) => Scaffold(
      appBar: AppBar(
        ///home icon
        leading: Icon(CupertinoIcons.home),
        actions: [
          ///shopping cart button
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  ///yaha navigator se dusri class ma jane k bd kaha ha k sirf vhi element bhejo
                  ///(ShoppingCardScreen) ma jin element ka isAdded true ho mtlb vo user ne select ki ho
                  builder: (context) => ShoppingCardScreen(
                    productsList: productList
                        .where((element) => element.isAdded == true)
                        .toList(),
                  ),
                ),
              ).then((value) {
                setState(() {
                  productList;
                });
              });
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
        title: Text(
          "Add Products",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      ///FAB button for open cart
      floatingActionButton: Stack(
        children: [
          FloatingActionButton.extended(
            shape: StadiumBorder(),
            backgroundColor: Colors.blue,

            ///on press function
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  ///yaha navigator se dusri class ma jane k bd kaha ha k sirf vhi element bhejo
                  ///(ShoppingCardScreen) ma jin element ka isAdded true ho mtlb vo user ne select ki ho
                  builder: (context) => ShoppingCardScreen(
                    productsList: productList
                        .where((element) => element.isAdded == true)
                        .toList(),
                  ),
                ),
              ).then((value) {
                setState(() {
                  productList;
                });
              });
            },
            label: Text("open cart", style: TextStyle(color: Colors.white)),
            icon: Icon(Icons.shopping_cart, color: Colors.white),
          ),

          ///if condition for selectedCount
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: BoxConstraints(minWidth: 16, minHeight: 16),

              ///selectedCount which shown in container top right
              child: Text(
                //"${productList.where((element) => element.isAdded).length}",
                "${value.count}",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        ],
      ),

      ///FAB btn location
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      ///body
      body: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: productList.length,
        itemBuilder: (context, index) {
          return AddProductCardWidget(
            product: productList[index],
          );
        },
      ),
    ),
    );
  }
}
