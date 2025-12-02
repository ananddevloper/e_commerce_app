import 'package:e_commerce_app/addnewproducts.dart';
import 'package:e_commerce_app/home_page.dart';
import 'package:e_commerce_app/login_page.dart';
import 'package:e_commerce_app/order_page.dart';
import 'package:e_commerce_app/products_details_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginPage(),
    );
  }
}