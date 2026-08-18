import '../models/food_item.dart';

class FoodPresenter {
  static String displayTitle(FoodItem food) {
    return _capitalize(food.title.trim());
  }

  static String displayDescription(FoodItem food) {
    final desc = food.description.trim();
    if (desc.isEmpty) {
      return 'Delicious snack prepared fresh and served hot.';
    }
    if (desc.length > 220) {
      return '${desc.substring(0, 220)}...';
    }
    return desc;
  }

  static double displayPrice(FoodItem food) {
    return double.parse(food.price.toStringAsFixed(2));
  }

  static String displayCategory(FoodItem food) {
    final c = food.category.trim();
    if (c.isEmpty) return 'Snack';
    return c[0].toUpperCase() + c.substring(1);
  }

  static String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}
