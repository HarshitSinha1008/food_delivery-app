import 'package:flutter/material.dart';
import 'package:food_order/providers/cart_provider.dart';
import 'package:provider/provider.dart';
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    
      if (cart.items.isEmpty) {
  return Scaffold(
    appBar: AppBar(title: const Text('Your Cart')),
    body: const Center(
      child: Text(
        'Your cart is empty 🛒',
        style: TextStyle(fontSize: 18),
      ),
    ),
  );
}

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
    body: Column(
      children: [
        // 1. The List Section (Wrapped in Expanded to prevent overflow)
        Expanded(
          child: ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Column(
  children: [
    IconButton(
      icon: const Icon(Icons.add, color: Colors.orange),
      onPressed: () {
        cart.increaseQuantity(item);
      },
    ),
    Text(
      '${item.quantity}',
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
    IconButton(
      icon: const Icon(Icons.remove, color: Colors.orange),
      onPressed: () {
        cart.decreaseQuantity(item);
      },
    ),
  ],
),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.food.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text('₹${item.food.price}', style: const TextStyle(fontSize: 16, color: Colors.orange, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    Text(
                      '₹${item.totalPrice}',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ]
                )
              );
            },
          ),
        ),

        // 2. The Bottom Summary Section
       Container(
  padding: const EdgeInsets.all(20),
  decoration: const BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 10,
        offset: Offset(0, -3),
      ),
    ],
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text('Total', style: TextStyle(fontSize: 18)),
      Text(
        '₹${cart.totalPrice}',
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    ],
  ),
),

SizedBox(
  width: double.infinity,
  height: 52,
  child: ElevatedButton(
    onPressed: () {},
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.orange,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
    child: const Text(
      'Proceed to Checkout',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  ),
),

      ],
    ),
  );
}
}