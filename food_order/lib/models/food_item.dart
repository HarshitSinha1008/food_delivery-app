class FoodItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String image;

  FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
  });
}

// Dummy Food List

final List<FoodItem> foodItems = [
  FoodItem(
    id: '1',
    name: 'Burger',
    category: 'Fast Food',
    price: 149.0,
    image: 'assets/food_item/burgers.jpg',
  ),
  FoodItem(
    id: '2', 
    name: 'Pizza', 
    category: 'Fast Food', 
    price: 199.0,
    image: 'assets/food_item/pizza.jpg',),
  FoodItem(
    id: "3", 
    name: 'French Fries', 
    category: 'Snacks', 
    price: 99.0, 
    image: 'assets/food_item/french-fries.jpg',),
  FoodItem(
    id: '4', 
    name: 'Cold Coffee', 
    category: 'Drinks', 
    price: 79.0, 
    image: 'assets/food_item/latte.jpg',),
  FoodItem(
    id: '5',
    name: 'Ice Cream',
    category: 'Dessert',
    price: 62.0,
    image: 'assets/food_item/dessert.jpg',
  ),
  
];
