import 'package:flutter/foundation.dart';
import '../models/prop_model.dart';
import '../services/local_storage_service.dart';

class PropProvider extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();
  
  // Ключ, під яким дані зберігаються на диску
  static const String _storageKey = 'props_data';

  List<PropModel> _props = [];
  bool _isLoading = false;

  // Гетери для UI
  List<PropModel> get props => _props;
  bool get isLoading => _isLoading;

  // Завантаження даних при старті
  Future<void> loadProps() async {
    _isLoading = true;
    notifyListeners(); // Показуємо лоадер

    try {
      final List<Map<String, dynamic>> rawData = await _storage.loadList(_storageKey);
      
      // Якщо на диску нічого немає, беремо моки
      if (rawData.isEmpty) {
        _props = _getInitialMockProps();
        await _saveToDisk();
      } else {
        _props = rawData.map((json) => PropModel.fromJson(json)).toList();
      }
    } catch (e) {
      debugPrint('Помилка завантаження реквізиту: $e');
    } finally {
      _isLoading = false;
      notifyListeners(); // оновлення ui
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
  Future<void> _saveToDisk() async {
    final List<Map<String, dynamic>> dataToSave = 
        _props.map((l) => l.toJson()).toList();
    await _storage.saveList(_storageKey, dataToSave);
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
    PropModel (
      title: 'Brown Woolen Coat',
      description: 'Over-sized autumn coat suitable for highland shooting.',
      quantity: 1,
      imageUrl: 'https://images.unsplash.com/photo-1544022613-e87ca75a784a?q=80&w=600&auto=format&fit=crop',
    ),
    PropModel (
      title: 'Earthy Ceramic Mug',
      description: 'Hand-thrown local clay mugs for outdoor warm aesthetic.',
      quantity: 4,
      imageUrl: 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?q=80&w=600&auto=format&fit=crop',
    ),
  ];
  }
}