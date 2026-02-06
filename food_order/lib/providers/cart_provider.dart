import 'package:flutter/material.dart';
import 'package:food_order/models/cart_item.dart';
import 'package:food_order/models/food_item.dart';
class CartProvider extends ChangeNotifier{

    final List<CartItem> _items = [];
    List<CartItem> get items => _items;

    void addItem(FoodItem food) {
        final index = _items.indexWhere(
            (item) => item.food.id == food.id);

            if (index >= 0) {
                _items[index].quantity += 1;
            } else {
                _items.add(CartItem(food: food));
            }
            notifyListeners();
    }
    void removeItem(CartItem item) {
        _items.remove(item);
        notifyListeners();
    }
    void increaseQuantity(CartItem item) {
        final index = _items.indexWhere((cartItem) => cartItem == item);
        if (index >= 0) {
            _items[index].quantity += 1;
            notifyListeners();
        }
    }
    void decreaseQuantity(CartItem item) {
        final index = _items.indexWhere((cartItem) => cartItem == item);
        if (index >= 0 && _items[index].quantity > 1) {
            _items[index].quantity -= 1;
            notifyListeners();
        } else if (index >= 0 && _items[index].quantity == 1) {
            _items.removeAt(index);
            notifyListeners();
        }
    }

    int get totalItems => _items.fold(0, (count, item) => count + item.quantity);

    double get totalPrice => _items.fold(0, (total, item) => total + item.totalPrice);
 }