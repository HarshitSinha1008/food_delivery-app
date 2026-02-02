import 'package:flutter/material.dart';
import 'package:food_order/models/food_item.dart';
import 'package:food_order/widgets/food_item.dart';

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
        flexibleSpace: const Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SizedBox(height: 5),
            Divider(
              color: Colors.black,
              height: 1,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(24),
          itemCount: foodItems.length,
          itemBuilder: (context, index) {
            return FoodCard(food: foodItems[index]);
          },
        ),
      ),
    );
  }
}
