import 'dart:convert';
import 'package:e_commerce_app/order_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class productDetails extends StatefulWidget {
  const productDetails({super.key, required this.fullDetails});
  final Map<String, dynamic> fullDetails;
  @override
  State<productDetails> createState() => _productDetailsState();
}

class _productDetailsState extends State<productDetails> {
  bool isIncart = false;
  bool isLoading = true;

  GestureTapCallback? get _toggleCart => null;

  void adAnewCart() async {
    Uri uri = Uri.parse('https://fakestoreapi.com/carts');
    Response response = await get(uri);
    List data = jsonDecode(response.body);
    Map cart = data[0];
    List products = cart['products'];
    print(products);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isIncart ? 'Products added Succssfully' : 'See here Product Details',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    adAnewCart();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.fullDetails;
    isLoading = false;
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'About Product',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      widget.fullDetails['image'],
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      color: Colors.black45.withOpacity(0.8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Rs ${widget.fullDetails['price'].toString()}",
                              style: TextStyle(
                                fontSize: 30,
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            widget.fullDetails['category'].toString(),
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.orange,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Rating:-',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                  Text(
                    data['rating']['rate'].toString(),
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Product Details :-',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),

                  SizedBox(height: 15),
                  Text(
                    widget.fullDetails['description'],
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 60,
                width: double.infinity,
                child: Row(
                  children: [
                    //ADD REMOVE TO CART BUTTON
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => OrderPage()),
                        );
                      },
                      child: Card(
                        color: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: InkWell(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Product added successfully"),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Text(
                              // data['rating']['rate'].toString(),
                              isIncart ? 'Remove from Cart' : 'Add To Cart',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    Card(
                      color: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrderPage(),
                              ),
                            );
                          },
                          child: Text(
                            'Buy Now',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
