
import 'package:flutter/foundation.dart';

import '../models/shoot_model.dart';
import '../services/local_storage_service.dart';

class ShootProvider extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();

  // Ключ для збереження даних
  static const String _storageKey = 'shoots_data';

  List<ShootModel> _shoots = [];
  bool _isLoading = false;

  // Гетери для UI
  List<ShootModel> get shoots => _shoots;
  bool get isLoading => _isLoading;

  // Завантаження зйомок
  Future<void> loadShoots() async {
    _isLoading = true;
    notifyListeners();

    try {
      final List<Map<String, dynamic>> rawData =
          await _storage.loadList(_storageKey);

      // Якщо даних немає, використовуємо початкові моки
      if (rawData.isEmpty) {
        _shoots = _getInitialMockShoots();
        await _saveToDisk();
      } else {
        _shoots = rawData
            .map((json) => ShootModel.fromJson(json))
            .toList();
      }
    } catch (e) {
      debugPrint('Помилка завантаження зйомок: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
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
  Future<void> updateShoot(
    int index,
    ShootModel updatedShoot,
  ) async {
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
  Future<void> _saveToDisk() async {
    final List<Map<String, dynamic>> dataToSave =
        _shoots.map((shoot) => shoot.toJson()).toList();

    await _storage.saveList(_storageKey, dataToSave);
  }

  // Початкові тестові зйомки
  List<ShootModel> _getInitialMockShoots() {
    return [
      ShootModel(
        title: 'Vintage Streetwear Session',
        type: 'Fashion',
        date: DateTime(2026, 11, 22),
        timeFrame: '10:00 AM - 02:00 PM',
        locations: ['Studio 11'],
        participants: ['Alex Morgan'],
        props: ['Vintage Camera'],
        notes: 'Focus on vintage streetwear aesthetics.',
        moodboardImages: [
          'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?q=80&w=600&auto=format&fit=crop',
        ],
      ),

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
