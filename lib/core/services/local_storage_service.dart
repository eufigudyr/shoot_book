import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  final String? userId;

  const LocalStorageService({required this.userId});

  String _scopedKey(String key) => 'shoot_book.${userId ?? 'anonymous'}.$key';
  String _initializationKey(String key) => '${_scopedKey(key)}.initialized';

  // Зберегти список у пам'ять
  Future<void> saveList(String key, List<Map<String, dynamic>> data) async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(data);
    await prefs.setString(_scopedKey(key), jsonString);
    await prefs.setBool(_initializationKey(key), true);
  }

  Future<bool> isInitialized(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_initializationKey(key)) ?? false;
  }

  // Завантажити список з пам'яті
  Future<List<Map<String, dynamic>>> loadList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_scopedKey(key));

    if (jsonString == null) return [];

    try {
      final List<dynamic> decoded = jsonDecode(jsonString);
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }
  }

  // Очистити дані
  Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_scopedKey(key));
    await prefs.remove(_initializationKey(key));
  }
}
