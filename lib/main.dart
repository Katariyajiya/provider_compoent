import 'package:flutter/material.dart';
import 'pages/product_page.dart';
import 'package:provider_compoent/provider/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider_compoent/pages/cart_page.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create:(context)=>CartProvider(),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: "/products",
      routes: {
        "/products":(context)=>ProductPage(),
        "/cart":(context)=>CartPage(),
      },
      home: ProductPage(),
    );
  }
}
