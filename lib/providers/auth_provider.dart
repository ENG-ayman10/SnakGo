import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/storage_service.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  static const _userKey = 'user_data';
  static const _passKey = 'user_password';
  static const _loggedInKey = 'logged_in';

  User? _currentUser;
  User? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  Future<void> initialize() async {
    final sp = await SharedPreferences.getInstance();
    final logged = sp.getBool(_loggedInKey) ?? false;
    if (!logged) return;

    final raw = sp.getString(_userKey);
    if (raw == null) return;

    _currentUser = User.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    notifyListeners();
  }

  Future<void> login({required String email, required String password}) async {
    final sp = await SharedPreferences.getInstance();

    // لازم يكون فيه حساب محفوظ مسبقًا
    final rawUser = sp.getString(_userKey);
    final savedPass = sp.getString(_passKey);

    if (rawUser == null || savedPass == null) {
      throw Exception('No account found. Please create an account first.');
    }

    final savedUser = User.fromJson(jsonDecode(rawUser) as Map<String, dynamic>);

    // تحقق من البريد
    if (savedUser.email.trim().toLowerCase() != email.trim().toLowerCase()) {
      throw Exception('Email not found. Please check your email or create an account.');
    }

    // تحقق من كلمة المرور
    if (savedPass != password) {
      throw Exception('Incorrect password.');
    }

    // نجاح
    _currentUser = savedUser;
    await sp.setBool(_loggedInKey, true);
    notifyListeners();
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    final sp = await SharedPreferences.getInstance();
    _currentUser = User(username: username, email: email);
    await sp.setString(_userKey, jsonEncode(_currentUser!.toJson()));
    await sp.setString(_passKey, password);
    await sp.setBool(_loggedInKey, true);
    notifyListeners();
  }

  Future<void> logout() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_loggedInKey, false);
    _currentUser = null;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String username,
    required String phone,
    required String address,
  }) async {
    if (_currentUser == null) return;
    final sp = await SharedPreferences.getInstance();

    _currentUser = _currentUser!.copyWith(
      username: username.trim(),
      phone: phone.trim().isEmpty ? null : phone.trim(),
      address: address.trim().isEmpty ? null : address.trim(),
    );

    await sp.setString(_userKey, jsonEncode(_currentUser!.toJson()));
    notifyListeners();
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final sp = await SharedPreferences.getInstance();
    final saved = sp.getString(_passKey);

    // إذا ما فيه باسورد محفوظ (حساب قديم) اعتبره فارغ
    final current = saved ?? '';

    if (current.isNotEmpty && current != oldPassword) {
      throw Exception('Old password is incorrect');
    }
    if (newPassword.length < 6) {
      throw Exception('New password must be at least 6 characters');
    }

    await sp.setString(_passKey, newPassword);
  }
}
