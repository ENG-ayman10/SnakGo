import '../models/food_item.dart';

class FoodImage {
  static const _tags = <String>[
    'snack',
    'burger',
    'pizza',
    'fries',
    'sandwich',
    'donut',
    'dessert',
    'drink',
  ];

  /// Cycles through tags based on id so results are consistent.
  static String url(FoodItem food, {int w = 900, int h = 700}) {
    final tag = _tags[food.id % _tags.length];
    // lock keeps same image per item
    return 'https://loremflickr.com/$w/$h/$tag?lock=${food.id}';
  }

  /// If you want to force a specific tag externally.
  static String urlWithTag(FoodItem food, String tag, {int w = 900, int h = 700}) {
    return 'https://loremflickr.com/$w/$h/$tag?lock=${food.id}';
  }
}
