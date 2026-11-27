import 'package:flutter/foundation.dart';

import '../models/prop_model.dart';
import '../services/local_storage_service.dart';
import 'user_scoped_provider.dart';

class PropProvider extends UserScopedProvider {
  // Ключ, під яким дані зберігаються на диску
  static const String _storageKey = 'props_data';

  List<PropModel> _props = [];
  bool _isLoading = false;

  // Гетери для UI
  List<PropModel> get props => _props;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _props = [];
    _isLoading = false;
    notifyListeners();
    await loadProps();
  }

  // Завантаження даних при старті
  Future<void> loadProps() async {
    final loadUserId = userId;
    final loadVersion = beginLoad();
    final storage = LocalStorageService(userId: loadUserId);
    _isLoading = true;
    notifyListeners(); // Показуємо лоадер

    try {
      final List<Map<String, dynamic>> rawData = await storage.loadList(
        _storageKey,
      );
      if (!isCurrentLoad(loadVersion, loadUserId)) return;

      if (rawData.isEmpty) {
        final initialized = await storage.isInitialized(_storageKey);
        if (!isCurrentLoad(loadVersion, loadUserId)) return;

        if (initialized) {
          _props = [];
        } else {
          _props = _getInitialMockProps();
          await _saveToDisk(storage: storage);
        }
      } else {
        _props = rawData.map((json) => PropModel.fromJson(json)).toList();
        if (rawData.any(
          (json) => json['id'] == null || json['id'].toString().isEmpty,
        )) {
          await _saveToDisk(storage: storage);
        }
      }
    } catch (e) {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        debugPrint('Помилка завантаження реквізиту: $e');
      }
    } finally {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        _isLoading = false;
        notifyListeners(); // оновлення ui
      }
    }
  }

  // Додавання
  Future<void> addProp(PropModel prop) async {
    _props.add(prop);
    await _saveToDisk();
    notifyListeners();
  }

  // Видалення
  Future<void> deleteProp(int index) async {
    _props.removeAt(index);
    await _saveToDisk();
    notifyListeners();
  }

  // Редагування
  Future<void> updateProp(int index, PropModel updatedProp) async {
    _props[index] = updatedProp;
    await _saveToDisk();
    notifyListeners();
  }

  // Допоміжний метод для збереження
  Future<void> _saveToDisk({LocalStorageService? storage}) async {
    final List<Map<String, dynamic>> dataToSave = _props
        .map((l) => l.toJson())
        .toList();
    await (storage ?? LocalStorageService(userId: userId)).saveList(
      _storageKey,
      dataToSave,
    );
  }

  // Тимчасові дані
  List<PropModel> _getInitialMockProps() {
    return [
      PropModel(
        title: 'Vintage Leather Chair',
        description: 'Brown mahogany frame, distressed leather cushioning.',
        quantity: 1,
        imageUrl: 'https://images.unsplash.com/photo-1598300042247-d088f8ab3a91?q=80&w=600&auto=format&fit=crop',
      ),
      PropModel(
        title: 'Brown Woolen Coat',
        description: 'Over-sized autumn coat suitable for highland shooting.',
        quantity: 1,
        imageUrl: 'https://images.unsplash.com/photo-1544022613-e87ca75a784a?q=80&w=600&auto=format&fit=crop',
      ),
      PropModel(
        title: 'Earthy Ceramic Mug',
        description: 'Hand-thrown local clay mugs for outdoor warm aesthetic.',
        quantity: 4,
        imageUrl: 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?q=80&w=600&auto=format&fit=crop',
      ),
    ];
  }
}
