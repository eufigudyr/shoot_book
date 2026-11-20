import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService 
{
  // Зберегти список у пам'ять
  Future<void> saveList(String key, List<Map<String, dynamic>> data) async 
  {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(data);
    await prefs.setString(key, jsonString);
  }

  // Завантажити список з пам'яті
  Future<List<Map<String, dynamic>>> loadList(String key) async 
  {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(key);
    
    if (jsonString == null) return [];
    
    try 
    {
      final List<dynamic> decoded = jsonDecode(jsonString);
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }
  }

  // Очистити дані
  Future<void> remove(String key) async 
  {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}