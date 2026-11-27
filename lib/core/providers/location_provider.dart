import 'package:flutter/foundation.dart';

import '../models/location_model.dart';
import '../services/local_storage_service.dart';
import 'user_scoped_provider.dart';

class LocationProvider extends UserScopedProvider {
  // Ключ, під яким дані зберігаються на диску
  static const String _storageKey = 'locations_data';

  List<LocationModel> _locations = [];
  bool _isLoading = false;

  // Гетери для UI
  List<LocationModel> get locations => _locations;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _locations = [];
    _isLoading = false;
    notifyListeners();
    await loadLocations();
  }

  // Завантаження даних
  Future<void> loadLocations() async {
    final loadUserId = userId;
    final loadVersion = beginLoad();
    final storage = LocalStorageService(userId: loadUserId);
    _isLoading = true;
    notifyListeners();

    try {
      final List<Map<String, dynamic>> rawData = await storage.loadList(
        _storageKey,
      );
      if (!isCurrentLoad(loadVersion, loadUserId)) return;

      if (rawData.isEmpty) {
        final initialized = await storage.isInitialized(_storageKey);
        if (!isCurrentLoad(loadVersion, loadUserId)) return;

        if (initialized) {
          _locations = [];
        } else {
          _locations = _getInitialMockLocations();
          await _saveToDisk(storage: storage);
        }
      } else {
        _locations = rawData
            .map((json) => LocationModel.fromJson(json))
            .toList();
        if (rawData.any(
          (json) => json['id'] == null || json['id'].toString().isEmpty,
        )) {
          await _saveToDisk(storage: storage);
        }
      }
    } catch (e) {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        debugPrint('Помилка завантаження локацій: $e');
      }
    } finally {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        _isLoading = false;
        notifyListeners(); // оновлення ui
      }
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
  Future<void> _saveToDisk({LocalStorageService? storage}) async {
    final List<Map<String, dynamic>> dataToSave = _locations
        .map((l) => l.toJson())
        .toList();
    await (storage ?? LocalStorageService(userId: userId)).saveList(
      _storageKey,
      dataToSave,
    );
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
