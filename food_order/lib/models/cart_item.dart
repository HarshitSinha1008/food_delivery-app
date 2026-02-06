import 'food_item.dart';

class CartItem {
  final FoodItem food;
  int quantity;

  CartItem({
    required this.food,
    this.quantity = 1
  });

  double get totalPrice => food.price * quantity;

  @override
  String toString() => '${food.name} (x${quantity})';
}