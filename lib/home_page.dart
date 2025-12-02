import 'dart:convert';
import 'package:e_commerce_app/addnewproducts.dart';
import 'package:e_commerce_app/order_page.dart';
import 'package:e_commerce_app/products_details_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class OnlineShoping extends StatefulWidget {
  OnlineShoping({super.key});

  @override
  State<OnlineShoping> createState() => _OnlineShopingState();
}

class _OnlineShopingState extends State<OnlineShoping> {
  List products = [];
  
  VoidCallback? get _incrementCounter => null;
  void productsAbouts() async {
    Uri uri = Uri.parse('https://fakestoreapi.com/products');
    print(uri);
    Response response = await get(uri);
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      setState(() {
        products = data;
      });

      print('Total products:${products.length}');
    } else {
      print('Error: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    productsAbouts();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Text(
          'Online Shopping',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrderPage()),
              );
            },
            child: Icon(Icons.shopping_cart),
          ),
          SizedBox(width: 16),
          Icon(Icons.more_vert),
          SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              GridView.builder(
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.80, // Height adjust
                ),
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                productDetails(fullDetails: products[index]),
                          ),
                        );
                      },
                      child: changeDetails(
                        image: products[index]['image'],
                        title: products[index]['title'],
                        price: products[index]['price'].toString(),
                        category: products[index]['category'].toString(),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: InkWell(
        onTap: () {
          Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddNewProducts(),
                          ),
                        );
        },
        child: FloatingActionButton(
          onPressed: _incrementCounter,
          tooltip: 'Increment',
          child: Center(child: Text('Add +')),
        ),
      ),
    );
  }

  ClipRRect changeDetails({
    required String image,
    required String title,
    required String price,
    required String category,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          /// IMAGE
          Positioned.fill(child: Image.network(image, fit: BoxFit.cover)),

          /// BLACK STRIP WITH TEXT + ICONS
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              color: Colors.black.withOpacity(0.7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Rs. $price',
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                      ),
                      Text(
                        category,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
