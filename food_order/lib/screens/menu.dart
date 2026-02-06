import 'package:flutter/material.dart';
import 'package:food_order/models/food_item.dart';
import 'package:food_order/widgets/food_item.dart';
import 'package:food_order/screens/cart.dart';


class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF3E8),
        centerTitle: true,
        title: const Text(
          'Hello, John',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      actions: [
        IconButton(
        icon: const Icon(
          Icons.shopping_cart,
          color: Colors.black,
        ),
        onPressed: () {
          Navigator.push(
            context,
          MaterialPageRoute(
            builder: (context) => const CartPage(),
          ),
        );
      },
    ),
  ],

),
body: SafeArea(
  child: Column(
    children: [
      const Divider(
        thickness: 1,
        height: 1,
      ),
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.all(24),
          itemCount: foodItems.length,
          itemBuilder: (context, index) {
            return FoodCard(food: foodItems[index]);
          },
        ),
      ),
    ],
  ),
),
);



  }
}
