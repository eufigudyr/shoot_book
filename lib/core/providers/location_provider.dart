import 'package:flutter/foundation.dart';
import '../models/location_model.dart';
import '../services/local_storage_service.dart';

class LocationProvider extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();
  
  // Ключ, під яким дані зберігаються на диску
  static const String _storageKey = 'locations_data';

  List<LocationModel> _locations = [];
  bool _isLoading = false;

  // Гетери для UI
  List<LocationModel> get locations => _locations;
  bool get isLoading => _isLoading;

  // Завантаження даних при старті
  Future<void> loadLocations() async {
    _isLoading = true;
    notifyListeners(); // Показуємо лоадер

    try {
      final List<Map<String, dynamic>> rawData = await _storage.loadList(_storageKey);
      
      // Якщо на диску нічого немає, беремо ваші стартові дані
      if (rawData.isEmpty) {
        _locations = _getInitialMockLocations();
        await _saveToDisk();
      } else {
        _locations = rawData.map((json) => LocationModel.fromJson(json)).toList();
      }
    } catch (e) {
      debugPrint('Помилка завантаження локацій: $e');
    } finally {
      _isLoading = false;
      notifyListeners(); // оновлення ui
    }
  }

  // Додавання
  Future<void> addLocation(LocationModel location) async {
    _locations.add(location);
    await _saveToDisk();
    notifyListeners();
  }

  // Видалення
  Future<void> deleteLocation(int index) async {
    _locations.removeAt(index);
    await _saveToDisk();
    notifyListeners();
  }

  // Редагування
  Future<void> updateLocation(int index, LocationModel updatedLocation) async {
    _locations[index] = updatedLocation;
    await _saveToDisk();
    notifyListeners();
  }

  // Допоміжний метод для збереження
  Future<void> _saveToDisk() async {
    final List<Map<String, dynamic>> dataToSave = 
        _locations.map((l) => l.toJson()).toList();
    await _storage.saveList(_storageKey, dataToSave);
  }

  // Тимчасові дані
  List<LocationModel> _getInitialMockLocations() {
    return [
      LocationModel(
        title: 'Forest Cabin',
        subtitle: 'Highland Forest Reserve, Cabin 4B',
        notes: '400\$ a day',
        imageUrl: 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?q=80&w=600&auto=format&fit=crop',
      ),
      LocationModel(
        title: 'Studio 11',
        subtitle: '1102 Broadway, New York',
        notes: '\$120 an hour',
        imageUrl: 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?q=80&w=600&auto=format&fit=crop',
      ),
      LocationModel(
        title: 'Arts District Alleys',
        subtitle: '4th Street Alleys, Los Angeles, CA',
        notes: 'Public • Crowded after 4 PM',
        imageUrl: 'https://images.unsplash.com/photo-1513694203232-719a280e022f?q=80&w=600&auto=format&fit=crop',
      ),
    ];
  }
}