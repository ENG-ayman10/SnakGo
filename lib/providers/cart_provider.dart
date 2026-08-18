import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/food_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _items = {}; // key: food.id

  List<CartItem> get items => _items.values.toList();

  int get totalItems => _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0.0, (sum, item) => sum + item.food.price * item.quantity);

  void addToCart(FoodItem food, {int quantity = 1}) {
    final existing = _items[food.id];
    if (existing != null) {
      existing.quantity += quantity;
    } else {
      _items[food.id] = CartItem(food: food, quantity: quantity);
    }
    notifyListeners();
  }

  void updateQuantity(int foodId, int quantity) {
    final item = _items[foodId];
    if (item != null) {
      item.quantity = quantity.clamp(1, 99);
      notifyListeners();
    }
  }

  void removeFromCart(int foodId) {
    _items.remove(foodId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}