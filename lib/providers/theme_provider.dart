import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const _key = 'theme_mode'; // 'system' | 'light' | 'dark'
  ThemeMode _mode = ThemeMode.system;

  ThemeMode get mode => _mode;

  Future<void> load() async {
    final sp = await SharedPreferences.getInstance();
    final v = sp.getString(_key) ?? 'system';
    _mode = _fromString(v);
    notifyListeners();
  }

  Future<void> toggleDark() async {
    _mode = (_mode == ThemeMode.dark) ? ThemeMode.light : ThemeMode.dark;
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_key, _toString(_mode));
    notifyListeners();
  }

  static ThemeMode _fromString(String v) {
    switch (v) {
      case 'dark':
        return ThemeMode.dark;
      case 'light':
        return ThemeMode.light;
      default:
        return ThemeMode.system;
    }
  }

  static String _toString(ThemeMode m) {
    if (m == ThemeMode.dark) return 'dark';
    if (m == ThemeMode.light) return 'light';
    return 'system';
  }
}
