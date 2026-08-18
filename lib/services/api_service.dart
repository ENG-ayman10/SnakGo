import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/food_item.dart';

class ApiService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  Future<List<FoodItem>> fetchFoods() async {
    final uri = Uri.parse('$_baseUrl/products');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Failed to load items: ${res.statusCode}');
    }
    final List<dynamic> data = jsonDecode(res.body) as List<dynamic>;
    return data.map((e) => FoodItem.fromJson(e as Map<String, dynamic>)).toList();
  }
}