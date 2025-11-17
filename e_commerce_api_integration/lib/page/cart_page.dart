import 'dart:convert';

import 'package:e_commerce_api_integration/models.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  // final String url = 'http://10.0.2.2:8000/Orders/';

  void removeItemsFromCart(ProductModel pro) {
    cartItems.remove(pro);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("cart Page",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: cartItems.isEmpty
            ? Center(
                child: Text(
                  "Cart is Empty",
                  style: TextStyle(color: Colors.deepPurple, fontSize: 30),
                ),
              )
            : ListView.builder(
                shrinkWrap: true,
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                    child: Card(
                      elevation: 5,
                      child: ListTile(
                        leading: Image.network(cartItems[index].image),
                        title: Text(
                          cartItems[index].name,
                          style: TextStyle(color: Colors.deepPurple),
                        ),
                        subtitle: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '\$'
                                  "${cartItems[index].price*cartItems[index].quantity}",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '\$'
                                  "${cartItems[index].quantity}",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            setState(() {
                              removeItemsFromCart(cartItems[index]);
                            });
                          },
                          icon: Icon(
                            Icons.delete,
                            color: Colors.deepPurple,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
      bottomSheet: Padding(
        padding: EdgeInsets.symmetric(vertical: 25, horizontal: 10),
        child: Container(
          height: 60,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: 10, right: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$ ${totalPrice}",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Buying Not Support Yet")),
                    );
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width / 4,
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(
                        "Buy Now",
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
