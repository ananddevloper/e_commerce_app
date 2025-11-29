import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  // har item ek Map hoga: productId, price, total, quantity
  List<Map<String, dynamic>> cartItem = [];

  bool isLoading = true;
  double grandTotal = 0.0;

  // yeh bekaar tha, hata diya:
  // get productId => null;

  Future<void> orderDetails() async {
    try {
      setState(() {
        isLoading = true;
      });

      // carts list se pehla cart le rahe hain
      Uri uri = Uri.parse('https://fakestoreapi.com/carts');
      Response response = await get(uri);

      List data = jsonDecode(response.body);
      Map firstCart = data[0];
      List products = firstCart['products'];

      // yaha hum products se actual price aur total nikalenge
      List<Map<String, dynamic>> tempList = [];
      double total = 0.0;

      // simple for-loop (beginner friendly)
      for (var p in products) {
        final int id = p['productId'];
        final int qty = p['quantity'];

        // har productId se product detail (price, title, etc)
        final productRes =
            await get(Uri.parse('https://fakestoreapi.com/products/$id'));

        if (productRes.statusCode != 200) {
          continue; // agar error aaya to is item ko skip kar do
        }

        final productJson = jsonDecode(productRes.body);
        final double price = (productJson['price'] as num).toDouble();

        final double itemTotal = price * qty;

        tempList.add({
          'productId': id,
          'price': price,
          'total': itemTotal,
          'quantity': qty,
        });

        total += itemTotal;
      }

      setState(() {
        cartItem = tempList;
        grandTotal = total;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error: $e');
    }
  }

  @override
  void initState() {
    super.initState(); // pehle super.initState()
    orderDetails();    // phir apna method
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            'Cart',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  // Upar wala Total card
                  Card(
                    color: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(19),
                            ),
                            child: Text(
                              grandTotal.toStringAsFixed(2),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // yaha se ListView.builder start hoga
                  Expanded(
                    child: ListView.builder(
                      itemCount: cartItem.length,
                      itemBuilder: (context, index) {
                        final item = cartItem[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: getCartDetails(
                            tittle: item['productId'].toString(),
                            price: item['price'],
                            total: item['total'],
                            qty: item['quantity'],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Card getCartDetails({
    required String tittle,
    required double price,
    required double total,
    required int qty, // yaha String ke jagah int
  }) {
    return Card(
      color: Colors.blue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.amberAccent,
              child: Text(
                price.toStringAsFixed(2),
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tittle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  'Total ${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                borderRadius: BorderRadius.circular(19),
              ),
              child: Text(
                qty.toString(), // int ko string me convert
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
