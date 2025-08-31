import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_it/provider/data_provider.dart';

import 'screens/add_products_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => DataProvider())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Shop It",
      theme: ThemeData(
        primarySwatch: Colors.blue, // primary color change (toolbar, buttons)
        scaffoldBackgroundColor: Colors.grey.shade300, // background color
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue, // app bar ka color
          foregroundColor: Colors.white, // app bar text/icon color
        ),
      ),
      home: AddProductsScreen(),
    );
  }
}
