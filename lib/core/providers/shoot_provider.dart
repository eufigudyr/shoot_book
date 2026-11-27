import 'package:flutter/foundation.dart';

import '../models/shoot_model.dart';
import '../services/local_storage_service.dart';
import 'user_scoped_provider.dart';

class ShootProvider extends UserScopedProvider {
  // Ключ для збереження даних
  static const String _storageKey = 'shoots_data';

  List<ShootModel> _shoots = [];
  bool _isLoading = false;

  // Гетери для UI
  List<ShootModel> get shoots => _shoots;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _shoots = [];
    _isLoading = false;
    notifyListeners();
    await loadShoots();
  }

  // Завантаження зйомок
  Future<void> loadShoots() async {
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
          _shoots = [];
        } else {
          _shoots = _getInitialMockShoots();
          await _saveToDisk(storage: storage);
        }
      } else {
        _shoots = rawData.map((json) => ShootModel.fromJson(json)).toList();
      }
    } catch (e) {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        debugPrint('Помилка завантаження зйомок: $e');
      }
    } finally {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  // Додавання зйомки
  Future<void> addShoot(ShootModel shoot) async {
    _shoots.add(shoot);

    await _saveToDisk();
    notifyListeners();
  }

  // Видалення за індексом
  Future<void> deleteShoot(int index) async {
    if (index < 0 || index >= _shoots.length) return;

    _shoots.removeAt(index);

    await _saveToDisk();
    notifyListeners();
  }

  // Редагування за індексом
  Future<void> updateShoot(int index, ShootModel updatedShoot) async {
    if (index < 0 || index >= _shoots.length) return;

    _shoots[index] = updatedShoot;

    await _saveToDisk();
    notifyListeners();
  }

  // Пошук зйомки за ID
  ShootModel? getShootById(String id) {
    try {
      return _shoots.firstWhere((shoot) => shoot.id == id);
    } catch (_) {
      return null;
    }
  }

  // Збереження на диск
  Future<void> _saveToDisk({LocalStorageService? storage}) async {
    final List<Map<String, dynamic>> dataToSave = _shoots
        .map((shoot) => shoot.toJson())
        .toList();

    await (storage ?? LocalStorageService(userId: userId)).saveList(
      _storageKey,
      dataToSave,
    );
  }

  // Початкові тестові зйомки
  List<ShootModel> _getInitialMockShoots() {
    return [
      ShootModel(
        title: 'Autumn Portrait',
        type: 'Portrait',
        date: DateTime(2026, 11, 25),
        timeFrame: '03:00 PM - 05:00 PM',
        locations: ['Forest Cabin'],
        participants: [],
        props: [],
        notes: 'Natural lighting and autumn atmosphere.',
        moodboardImages: [],
      ),
    ];
  }
}
