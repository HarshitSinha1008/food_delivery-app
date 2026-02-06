import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../providers/cart_provider.dart';
import '../models/cart_item.dart';
import 'package:provider/provider.dart';

class FoodCard extends StatefulWidget {
  final FoodItem food;

  const FoodCard({super.key, required this.food});

  @override
  State<FoodCard> createState() => _FoodCardState();
}

class _FoodCardState extends State<FoodCard> {

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

  final cartItem = cart.items.firstWhere(
    (item) => item.food.id == widget.food.id,
    orElse: () => CartItem(food: widget.food, quantity: 0),
  );

  final quantity = cartItem.quantity;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              widget.food.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.food.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '₹${widget.food.price}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Column(
  children: [
    IconButton(
      icon: const Icon(Icons.add_circle, color: Colors.orange),
      onPressed: () {
        cart.addItem(widget.food);
      },
    ),

    Text(
      quantity.toString(),
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),

    IconButton(
      icon: const Icon(Icons.remove_circle, color: Colors.orange),
      onPressed: () {
        if (quantity > 0) {
          cart.decreaseQuantity(cartItem);
        }
      },
    ),
  ],
),

        ],
      ),
    );
  }
}
