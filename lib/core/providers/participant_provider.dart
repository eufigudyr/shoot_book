import 'package:flutter/foundation.dart';
import 'package:shoot_book/core/models/participant_model.dart';

import '../services/local_storage_service.dart';
import 'user_scoped_provider.dart';

class ParticipantProvider extends UserScopedProvider {
  // Ключ, під яким дані зберігаються на диску
  static const String _storageKey = 'participants_data';

  List<ParticipantModel> _participants = [];
  bool _isLoading = false;

  // Гетери для UI
  List<ParticipantModel> get participants => _participants;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _participants = [];
    _isLoading = false;
    notifyListeners();
    await loadParticipants();
  }

  // Завантаження даних при старті
  Future<void> loadParticipants() async {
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
          _participants = [];
        } else {
          _participants = _getInitialMockParticipants();
          await _saveToDisk(storage: storage);
        }
      } else {
        _participants = rawData
            .map((json) => ParticipantModel.fromJson(json))
            .toList();
        if (rawData.any(
          (json) => json['id'] == null || json['id'].toString().isEmpty,
        )) {
          await _saveToDisk(storage: storage);
        }
      }
    } catch (e) {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        debugPrint('Помилка завантаження учасника: $e');
      }
    } finally {
      if (isCurrentLoad(loadVersion, loadUserId)) {
        _isLoading = false;
        notifyListeners(); // оновлення ui
      }
    }
  }

  // Додавання
  Future<void> addParticipant(ParticipantModel participant) async {
    _participants.add(participant);
    await _saveToDisk();
    notifyListeners();
  }

  // Видалення
  Future<void> deleteParticipant(int index) async {
    _participants.removeAt(index);
    await _saveToDisk();
    notifyListeners();
  }

  // Редагування
  Future<void> updateParticipant(
    int index,
    ParticipantModel updatedParticipant,
  ) async {
    _participants[index] = updatedParticipant;
    await _saveToDisk();
    notifyListeners();
  }

  // Допоміжний метод для збереження
  Future<void> _saveToDisk({LocalStorageService? storage}) async {
    final List<Map<String, dynamic>> dataToSave = _participants
        .map((l) => l.toJson())
        .toList();
    await (storage ?? LocalStorageService(userId: userId)).saveList(
      _storageKey,
      dataToSave,
    );
  }

  // Тимчасові дані
  List<ParticipantModel> _getInitialMockParticipants() {
    return [
      ParticipantModel(
        name: 'Alisha Miller',
        role: 'Model',
        notes: 'Vanguard Models Management • Seattle Agency',
        contactInfo: 'alisha@vanguard.com',
        imageUrl: '',
      ),
      ParticipantModel(
        name: 'David Ling',
        role: 'Photographer',
        notes: 'Freelance wardrobe curator • Rustic and vintage specialist',
        contactInfo: '(555) 293-1104',
        imageUrl: '',
      ),
      ParticipantModel(
        name: 'Kevin Porter',
        role: 'Stylist',
        notes: 'Vanguard Models Management • Seattle Agency',
        contactInfo: 'alisha@vanguard.com',
        imageUrl: '',
      ),
    ];
  }
}
