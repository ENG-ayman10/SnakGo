import 'package:flutter/foundation.dart';

import '../models/food_item.dart';
import '../services/api_service.dart';

class FoodProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<FoodItem> _foods = [];
  bool _loading = false;
  String? _error;

  List<FoodItem> get foods => _foods;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchFoods() async {
    try {
      _loading = true;
      _error = null;
      notifyListeners();
      final items = await _api.fetchFoods();
      _foods = items;
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
