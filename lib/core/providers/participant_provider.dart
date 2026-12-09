import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/participant_model.dart';
import '../services/firestore_service.dart';
import 'user_scoped_provider.dart';

class ParticipantProvider extends UserScopedProvider {
  final FirestoreService _firestore = FirestoreService();
  StreamSubscription<List<ParticipantModel>>? _subscription;

  List<ParticipantModel> _participants = [];
  bool _isLoading = false;

  List<ParticipantModel> get participants => _participants;
  bool get isLoading => _isLoading;

  @override
  Future<void> onUserChanged() async {
    _participants = [];
    _isLoading = false;
    notifyListeners();
    await loadParticipants();
  }

  Future<void> loadParticipants() async {
    final loadUserId = userId;
    final loadVersion = beginLoad();
    final previousSubscription = _subscription;
    _subscription = null;
    await previousSubscription?.cancel();
    if (!isCurrentLoad(loadVersion, loadUserId)) return;

    if (loadUserId == null) {
      _participants = [];
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();
    _subscription = _firestore
        .getParticipantsStream(loadUserId)
        .listen(
          (participants) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            _participants = participants;
            _isLoading = false;
            notifyListeners();
          },
          onError: (Object error) {
            if (!isCurrentLoad(loadVersion, loadUserId)) return;
            debugPrint('Помилка завантаження учасників: $error');
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  Future<void> addParticipant(ParticipantModel participant) {
    _firestore.addParticipant(_requireUserId(), participant);
    return Future<void>.value();
  }

  Future<void> deleteParticipant(int index) {
    if (index < 0 || index >= _participants.length) return Future<void>.value();
    _firestore.deleteParticipant(_requireUserId(), _participants[index].id);
    return Future<void>.value();
  }

  Future<void> updateParticipant(
    int index,
    ParticipantModel updatedParticipant,
  ) {
    if (index < 0 || index >= _participants.length) {
      return Future<void>.value();
    }
    _firestore.updateParticipant(
      _requireUserId(),
      _participants[index].id,
      updatedParticipant,
    );
    return Future<void>.value();
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  String _requireUserId() {
    final currentUserId = userId;
    if (currentUserId == null) {
      throw StateError('A signed-in user is required to modify participants.');
    }
    return currentUserId;
  }
}
