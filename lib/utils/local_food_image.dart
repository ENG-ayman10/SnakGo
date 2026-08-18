import '../models/food_item.dart';
import 'food_presenter.dart';

class LocalFoodImage {
  static const _snacks = [
    'assets/images/snack_1.jpg',
    'assets/images/snack_2.jpg',
  ];

  static const _burgers = [
    'assets/images/burger_1.jpg',
    'assets/images/burger_2.jpg',
  ];

  static const _pizzas = [
    'assets/images/pizza_1.jpg',
    'assets/images/pizza_2.jpg',
  ];

  static const _drinks = [
    'assets/images/drink_1.jpg',
  ];

  static const _desserts = [
    'assets/images/dessert_1.jpg',
  ];

  static const _others = [
    'assets/images/sandwich_1.jpg',
    'assets/images/fries_1.jpg',
  ];

  static String forItem(FoodItem food) {
    // ✅ Use the FOOD-themed title (not API title)
    final title = FoodPresenter.displayTitle(food).toLowerCase();
    final id = food.id;

    if (title.contains('burger')) {
      return _burgers[id % _burgers.length];
    }
    if (title.contains('pizza')) {
      return _pizzas[id % _pizzas.length];
    }
    if (title.contains('cola') ||
        title.contains('drink') ||
        title.contains('juice')) {
      return _drinks[id % _drinks.length];
    }
    if (title.contains('donut') ||
        title.contains('dessert') ||
        title.contains('vanilla') ||
        title.contains('chocolate')) {
      return _desserts[id % _desserts.length];
    }
    if (title.contains('sandwich')) {
      return _others[0]; // sandwich_1.jpg
    }
    if (title.contains('fries')) {
      return _others[1]; // fries_1.jpg
    }

    // Default: snack
    return _snacks[id % _snacks.length];
  }
}
